/*
 * pard5.c: P.PARD5.p (PLZ/SYS): the initial values: they are first read into codebuf as a list of tokens
 * (readinit), then given to the variables by their types
 */
#include "plzsys.h"

/* A number for a simple type. */
static BYTE initsimple(BYTE base, WORD v, BYTE isnum)
{
	BYTE bad;
	WORD hi;

	bad = 0;
	switch (base) {
	case BBYTE: case BSHORT:
		if (v > 0xFF && v < 0xFF80) {
			errorp(120);
			bad = 1;
		} else {
			databyte((BYTE)v, 1);
		}
		break;
	case BWORD: case BINT:
		dataword(v, 1);
		break;
	case BLONG:
		datalong(0, v);
		break;
	case BLINT:
		if (v < 0x8000)
			hi = 0;
		else
			hi = 0xFFFF;
		datalong(hi, v);
		break;
	case BPTR:
		if (isnum == 0) {
			if (tpointer->val == 2)
				dataword(v, 1);
			else
				datalong(0, v);
		} else {
			errorp(141);
			bad = 1;
		}
		break;
	default:
		errorp(141);
		bad = 1;
		break;
	}
	return bad;
}

/* The value of a simple variable: a number, an address, ? or NIL. */
BYTE initvalue(OBJ *t)
{
	BYTE bad, kind, op;
	WORD a, off;
	OBJ *t2;

	bad = 0;
	switch (itok) {
	case 0x0E: case 0x92:
		if (basetype(t) != BPTR) {
			errorp(141);
			bad = 1;
		} else {
			op = itok;
			t2 = rdaddr(&a, &off, &kind);
			if (compatible(t2, t->link) == 0) {
				errorp(141);
				bad = 1;
			} else {
				if (op == 0x92)
					a = refobj(a)->val;
				dataaddr(a, off, kind, 1);
			}
		}
		break;
	case 0x51: case 0x93:
		op = itok;
		t2 = rdaddr(&a, &off, &kind);
		if (compatible(t2, t) == 0) {
			errorp(141);
			bad = 1;
		} else {
			if (op == 0x93)
				a = refobj(a)->val;
			if (kind != 8 && typesize(t2) == tpointer->val)
				dataaddr(a, off, kind, 1);
			else
				bad = initsimple(basetype(t2), a + off, 0);
		}
		break;
	case 0x13:
		dataspace(t->val);
		rdtok();
		break;
	case 0x3F:
		rdtok();
		if (basetype(t) != BPTR) {
			errorp(141);
			bad = 1;
		} else {
			databyte(0, tpointer->val);
		}
		break;
	case 0x0C: case 0x0B:
		errorp(80);
		bad = 1;
		break;
	case 2:
		a = rdnum();
		bad = initsimple(basetype(t), a, 1);
		break;
	default:
		errorp(252);
		break;
	}
	return bad;
}

/* The first element of a structure (base %10: of the list of variables). */
static WORD firstelem(BYTE base, OBJ *t, OBJ **elemp, OBJ **fieldp)
{
	WORD size;
	OBJ *elem, *field = NULL;

	if (base == 0x10) {
		size = (LONG)idcount * t->val;
		elem = t;
	} else {
		size = t->val;
		field = t->link;
		elem = field == NULL ? NULL : field->typ;
	}
	*elemp = elem;
	*fieldp = field;
	return size;
}

/* The next one. */
static WORD nextelem(BYTE base, WORD pos, OBJ *elem, OBJ *field, OBJ *t, OBJ **elem2p, OBJ **field2p)
{
	WORD newpos, n;
	OBJ *elem2, *field2;

	if (base == BRECORD) {
		field2 = field->link;
		if (field2 != NULL) {
			elem2 = field2->typ;
			n = field2->val - field->val;
		} else {
			elem2 = NULL;
			n = t->val - field->val;
		}
		databyte(0, n - elem->val);
		newpos = pos + n;
	} else {
		newpos = elem->val + pos;
		field2 = field;
		elem2 = elem;
	}
	*elem2p = elem2;
	*field2p = field2;
	return newpos;
}

/* A list [...] for a structure; ... repeats the last value. */
BYTE initlist(BYTE base, OBJ *t)
{
	BYTE bad, op, *p = NULL;
	WORD pos, size, wide = 0, left = 0;
	OBJ *elem, *field;

	bad = 0;
	if (itok != 0x0B) {
		errorp(43);
		bad = 1;
	} else {
		op = 0xFF;
		rdtok();
		pos = 0;
		size = firstelem(base, t, &elem, &field);
		while (itok != 0x0C && pos < size) {
			if (itok == 0x26) {
				if (base == BARRAY && field->id == STARDIM) {
					errorp(82);
					pos = size;
				} else {
					if (op == 0xFF || op == 0x13) {
						fillrest(t, size - pos);
					} else if (base == BARRAY && basetype(elem) < BPTR && typesize(elem)
					    <= 2) {
						datarep(size - pos);
					} else {
						while (pos < size && bad != 1) {
							resetinit(p, wide, op, left);
							bad = inittype(elem);
							pos = nextelem(base, pos, elem, field, t, &elem,
							    &field);
						}
					}
					pos = size;
				}
				rdtok();
				break;
			}
			p = markinit(&wide, &op, &left);
			bad = inittype(elem);
			if (size == 0xFFFF && codeptr == p)
				rdtok(); /* what is no value; ARRAY [* ...] has no other end */
			pos = nextelem(base, pos, elem, field, t, &elem, &field);
		}
		if (itok != 0x0C) {
			errorp(82);
			do {
				rdtok();
			} while (itok != 0x0C && codeptr < &codeend);
		}
		rdtok();
		if (base == BARRAY && field->id == STARDIM) {
			t->val = pos;
			field->val = pos / elem->val;
			if (pos == 0)
				errorp(2);
		} else {
			fillrest(t, size - pos);
		}
	}
	return bad;
}

/* Strings for an ARRAY [* BYTE]. */
static void initstring(OBJ *t)
{
	WORD n;
	BYTE b;

	b = basetype(t->link->typ);
	if (b != BBYTE && b != BSHORT)
		error(140);
	n = 0;
	while (tok == STRTOK) {
		n += *ident;
		datastring();
		next();
	}
	t->val = n;
	t->link->val = n;
}

/* Behind :=, the values of the variables of the list. */
void initvars(OBJ *t, BYTE kind)
{
	BYTE bad, star;

	if (tok == STRTOK && basetype(t) == BARRAY && t->link->id == STARDIM) {
		initstring(t);
		star = allocate(t, kind);
	} else {
		bad = readinit();
		star = allocate(t, kind);
		if (bad == 0) {
			if (idcount > 1)
				bad = initlist(0x10, t);
			else
				bad = inittype(t);
			if (star == 1) {
				if (bad == 1)
					t->val = 0;
				adddata(t->val);
			}
		} else {
			errorp(82);
			skipdecl();
		}
	}
}

/* From the list of tokens: a byte, */
BYTE rdbyte(void)
{
	BYTE b = 0;

	if (codeptr <= &codeend) {
		b = *codeptr;
		codeptr++;
	} else {
		errorp(243);
	}
	return b;
}

/* a word. */
WORD rdword(void)
{
	BYTE hi = rdbyte();

	return hi << 8 | rdbyte();
}
