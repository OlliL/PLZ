/*
 * pard4.c: P.PARD4.p (PLZ/SYS): the list of the names being declared, the structured types
 */
#include "plzsys.h"

static OBJ *dim;
OBJ *idlast;
OBJ *idfirst; /* the list of the names being declared */
BYTE idcount;

/* Takes the first name of the list. */
OBJ *takeid(void)
{
	OBJ *o;

	o = idfirst;
	if (o != NULL) {
		idfirst = idfirst->link;
		o->link = NULL;
	}
	return o;
}

OBJ *firstid(void)
{
	return idfirst;
}

OBJ *nextid(OBJ *o)
{
	if (o == NULL)
		return NULL;
	else
		return o->link;
}

void clearids(void)
{
	idcount = 0;
	idlast = NULL;
	idfirst = NULL;
}

/* The declarations of a TYPE class. */
void typedecls(void)
{
	OBJ *t, *o;
	BYTE err;

	while (tok == IDENT) {
		clearids();
		o = declare(&err);
		if (err != 255 && o->kind != OFWDTYP)
			error(err);
		addid(o);
		next();
		t = gettype(OTYPE);
		if (t == NULL) {
			error(60);
			skipdecl();
		} else if (t != o) {
			o = takeid();
			o->typ = t;
			o->val = t->val;
			o->kind = OTYPE;
			o->link = t->link;
		}
	}
}

/* ^TYPE, also of a type declared later, or the name of a pointer type. */
OBJ *pointertype(BYTE kind)
{
	OBJ *t, *t2;
	BYTE err, named;

	switch (tok) {
	case CARET:
		named = 0;
		switch (kind) {
		case OTYPE:
			t = takeid();
			break;
		case OLOCAL: case OPARM: case ORESULT:
			named = 1;
			t = newobj(NULL, 1);
			break;
		default:
			t = newobj(NULL, 1);
			break;
		}
		t->typ = tpointer;
		t->val = tpointer->val;
		t->kind = OTYPE;
		next();
		t2 = gettype(9);
		if (t2 != NULL) {
			switch (t2->kind) {
			case OTYPE: case OFWDTYP: case 0xFF:
				break;
			default:
				errorp(68);
				t2 = NULL;
				break;
			}
		} else if (tok == IDENT) {
			t2 = declare(&err);
			next();
			if (err == 255) {
				t2->kind = OFWDTYP;
			} else if (t2->kind != OFWDTYP) {
				errorp(68);
				t2 = NULL;
			}
		} else {
			errorp(68);
			t2 = NULL;
		}
		t->link = t2;
		dbgtype(t, named);
		break;
	case IDENT:
		t = lookup();
		if (t != NULL) {
			if (basetype(t) != BPTR)
				t = NULL;
			else
				next();
		}
		break;
	default:
		t = NULL;
		break;
	}
	return t;
}

/* Error 97 when the record has a field of the name. */
static void chkfield(OBJ *rec)
{
	do {
		rec = rec->link;
		if (rec == NULL)
			return;
	} while (same(ident, rec->id, 0) != 1);
	error(97);
}

/* The fields of a record. */
static WORD fields(OBJ *rec)
{
	WORD size, pad;
	OBJ *t, *o, *first, *last;
	BYTE max, a;

	first = rec;
	last = first;
	size = 0;
	max = 1;
	while (tok == IDENT) {
		while (tok == IDENT) {
			o = lookup();
			if (o != NULL && o->kind == OTYPE)
				break;
			chkfield(rec);
			o = newobj(ident, 1);
			first->link = o;
			first = o;
			first->link = NULL;
			next();
		}
		t = gettype(OFIELD);
		if (t == NULL || t == rec) {
			error(67);
			t = tbyte;
		}
		while (last->link != NULL) {
			last = last->link;
			last->typ = t;
			a = (BYTE)typepad(t, 1) + 1;
			if (a > max)
				max = a;
			pad = padding(size, a);
			last->val = size + pad;
			size += t->val + pad;
			last->kind = OFIELD;
		}
	}
	size += padding(size, max);
	return size;
}

OBJ *recordtype(BYTE kind)
{
	OBJ *t;
	WORD n;
	BYTE named;

	switch (tok) {
	case KRECORD:
		named = 0;
		switch (kind) {
		case OTYPE:
			t = takeid();
			break;
		case OPARM: case ORESULT: case OLOCAL:
			t = newobj(NULL, 1);
			named = 1;
			break;
		default:
			t = newobj(NULL, 1);
			break;
		}
		t->typ = trecord;
		t->kind = OTYPE;
		next();
		if (tok != LBRACK)
			errorp(43);
		else
			next();
		n = fields(t);
		if (n == 0)
			error(3);
		t->val = n;
		if (tok != RBRACK)
			errorp(42);
		else
			next();
		dbgtype(t, named);
		break;
	case IDENT:
		t = lookup();
		if (t != NULL) {
			if (basetype(t) != BRECORD)
				t = NULL;
			else
				next();
		}
		break;
	default:
		t = NULL;
		break;
	}
	return t;
}

/* ARRAY [n .. TYPE]; [* TYPE] takes its size from the initial values. */
OBJ *arraytype(BYTE kind)
{
	OBJ *t, *elem, *prev;
	BYTE ndim, k, named;
	WORD n, dimval;

	switch (tok) {
	case KARRAY:
		named = 0;
		switch (kind) {
		case OTYPE:
			t = takeid();
			break;
		case OPARM: case ORESULT: case OLOCAL:
			t = newobj(NULL, 1);
			named = 1;
			break;
		default:
			t = newobj(NULL, 1);
			break;
		}
		t->typ = tarray;
		t->kind = OTYPE;
		next();
		if (tok != LBRACK)
			errorp(43);
		else
			next();
		if (tok == STAR) {
			if (idcount != 1 || (kind != OINTERN && kind != OGLOBAL))
				error(63);
			ndim = 1;
			n = 0xFFFF;
			t->link = newobj(NULL, 1);
			dim = t->link;
			dim->kind = ODIM;
			dim->id = STARDIM;
			dim->link = NULL;
			dim->val = 0xFFFF;
			next();
		} else {
			ndim = 0;
			n = 1;
			prev = t;
			for (;;) {
				k = constexpr(&dimval);
				if (k == NONE)
					break;
				if (dimval == 0)
					error(2);
				ndim++;
				dim = newobj(NULL, 1);
				prev->link = dim;
				dim->val = dimval;
				dim->kind = ODIM;
				dim->id = NULL;
				prev = dim;
				n = (LONG)n * dimval;
			}
			prev->link = NULL;
			if (ndim == 0) {
				error(65);
				t->typ = tbyte;
				t->val = 1;
				skipto(RBRACK);
				next();
				return t;
			}
		}
		elem = gettype(9);
		if (elem == NULL || elem == t) {
			error(66);
			skipto(RBRACK);
			elem = tbyte;
		}
		dim = t->link;
		dim->typ = elem;
		if (n != 0xFFFF)
			t->val = (LONG)elem->val * n;
		if (tok != RBRACK)
			errorp(42);
		else
			next();
		dbgtype(t, named);
		break;
	case IDENT:
		t = lookup();
		if (t != NULL) {
			if (basetype(t) != BARRAY)
				t = NULL;
			else
				next();
		}
		break;
	default:
		t = NULL;
		break;
	}
	return t;
}
