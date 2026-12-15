/*
 * pard3.c: P.PARD3.p (PLZ/SYS): the declarations of variables: data, parameters, locals; the types
 */
#include "plzsys.h"

static OBJ *dimension;
static WORD nextern; /* the number of the next EXTERNAL object in use */
WORD datasize;

/* The bytes before a variable of the type t at pos. */
WORD typepad(OBJ *t, WORD pos)
{
	WORD r;
	BYTE n, max;

	r = 0;
	if (t == NULL) /* a wrong type, reported */
		return 0;
	if (evenalign > 1) {
		switch (basetype(t)) {
		case BARRAY:
			r = t->link == NULL ? 0 : typepad(t->link->typ, pos);
			break;
		case BRECORD:
			max = 1;
			for (;;) {
				t = t->link;
				if (t != NULL) {
					n = (BYTE)typepad(t->typ, 1) + 1;
					if (n > max)
						max = n;
					if (max != evenalign)
						continue;
				}
				break;
			}
			r = padding(pos, max);
			break;
		default:
			max = (BYTE)t->val;
			if (evenalign > max)
				r = padding(pos, max);
			else
				r = padding(pos, evenalign);
			break;
		}
	}
	return r;
}

/* Whether a structure has unused bytes. */
static BYTE hasgaps(OBJ *t)
{
	BYTE r;
	OBJ *f;
	WORD pos;

	r = 0;
	switch (basetype(t)) {
	case BRECORD:
		f = t->link;
		pos = 0;
		while (f != NULL) {
			if (f->val > pos)
				return 1;
			r = hasgaps(f->typ);
			if (r == 1)
				return r;
			pos += f->typ->val;
			f = f->link;
		}
		if (t->val > pos)
			r = 1;
		break;
	case BARRAY:
		r = t->link == NULL ? 0 : hasgaps(t->link->typ);
		break;
	}
	return r;
}

/* n bytes without a value (0 for a structure with gaps). */
void fillrest(OBJ *t, WORD n)
{
	if (evenalign == 1)
		dataspace(n);
	else if (hasgaps(t) == 1)
		databyte(0, n);
	else
		dataspace(n);
}

/* Type and kind for all names of the list. */
static void settypes(OBJ *t, BYTE kind)
{
	OBJ *o;

	o = firstid();
	while (o != NULL) {
		o->typ = t;
		o->kind = kind;
		o = nextid(o);
	}
}

/* datasize += n; error 237 beyond 64 KB. */
void adddata(WORD n)
{
	if (overflow(datasize, n) == 1)
		errorp(237);
	datasize += n;
}

/* An EXTERNAL object gets its number at its first use. */
void useextern(OBJ *o)
{
	if (o->kind == OEXTERN && o->val == 0xFFFF) {
		o->val = nextern;
		nextern++;
		dbgsym(o);
	}
}

/* The names of the list become variables: their address; star 1: the size is not known yet (ARRAY [* ...]). */
BYTE allocate(OBJ *t, BYTE kind)
{
	BYTE star;
	OBJ *o;
	WORD n;

	star = 0;
	for (;;) {
		o = takeid();
		if (o == NULL)
			break;
		o->typ = t;
		o->kind = kind;
		switch (kind) {
		case OEXTERN:
			continue;
		case OINTERN: case OGLOBAL:
			n = typepad(t, datasize);
			dataspace(n);
			adddata(n);
			o->val = datasize;
			if (t->val == 0xFFFF)
				star = 1;
			else
				adddata(t->val);
			break;
		case OLOCAL:
			localsize += typepad(t, localsize);
			o->val = localsize;
			localsize += t->val;
			break;
		default:
			errorp(245);
			break;
		}
		dbgsym(o);
	}
	return star;
}

/* The name of a type that is no structure, or NIL. */
OBJ *simpletype(void)
{
	OBJ *t;

	switch (tok) {
	case KBYTE:
		next();
		t = tbyte;
		break;
	case KWORD:
		next();
		t = tword;
		break;
	case KLONG:
		next();
		t = tlong;
		break;
	case KINTEGER:
		next();
		t = tint;
		break;
	case KSINT:
		next();
		t = tshort;
		break;
	case KLINT:
		next();
		t = tlint;
		break;
	case IDENT:
		t = lookup();
		if (t != NULL) {
			if (t->kind == OTYPE) {
				if (basetype(t) < BPTR)
					next();
				else
					t = NULL;
			} else {
				t = NULL;
			}
		}
		break;
	default:
		t = NULL;
		break;
	}
	return t;
}

/* A type; kind what is declared with it (OFIELD ..; 9 the target of a pointer or the elements of an array). */
OBJ *gettype(BYTE kind)
{
	OBJ *t;

	t = simpletype();
	if (t == NULL) {
		t = arraytype(kind);
		if (t == NULL) {
			t = recordtype(kind);
			if (t == NULL)
				t = pointertype(kind);
		}
	}
	return t;
}

/* The current string as data. */
void putstring(void)
{
	if (overflow(datasize, *ident) == 1)
		error(237);
	datasize += *ident;
	datastring();
	next();
}

/* Behind a # (size 0): a variable with constant selectors, or a string: its type, its number or address, the
   offset; behind SIZEOF (size 1). */
OBJ *addrconst(BYTE size, WORD *valp, WORD *offp, BYTE *kindp)
{
	OBJ *t, *o;
	WORD val = 0, off;
	BYTE kind = 0, mode;

	off = 0;
	t = taddr;
	taddr->link = NULL;
	switch (tok) {
	case IDENT:
		o = lookup();
		next();
		if (o != NULL) {
			kind = o->kind;
			switch (kind) {
			case OLABEL: case 9: case ODIM: case OFWDTYP:
				errorp(101);
				break;
			case OTYPE: case OCONST:
				if (size == 1) {
					if (kind == OTYPE)
						taddr->link = o;
					else
						taddr->link = tconst;
				} else {
					errorp(101);
				}
				break;
			default:
				if (size == 1) {
					mode = 0;
				} else {
					mode = 1;
					useextern(o);
					val = o->val;
				}
				off = selectors(o->typ, mode, &taddr->link);
				break;
			}
		} else {
			errorp(50);
		}
		break;
	case STRTOK:
		if (size == 1)
			errorp(101);
		t = tstring;
		val = datasize;
		kind = OINTERN;
		putstring();
		break;
	default:
		if (size == 1)
			taddr->link = simpletype();
		if (taddr->link == NULL) {
			error(101);
			next();
		}
		break;
	}
	*valp = val;
	*offp = off;
	*kindp = kind;
	return t;
}

/* The declarations of a GLOBAL, INTERNAL or EXTERNAL class. */
void vardecls(void)
{
	OBJ *t;
	BYTE n;

	while (tok == IDENT) {
		idlist(0);
		if (tok == KPROC) {
			procdecl();
		} else {
			t = gettype(declclass);
			if (t != NULL) {
				if (declclass != OEXTERN) {
					if (tok == ASSIGN) {
						next();
						settypes(t, declclass);
						initvars(t, declclass);
					} else {
						n = idcount;
						allocate(t, declclass);
						fillrest(t, (LONG)t->val * n);
						if (t->typ == tarray) {
							dimension = t->link;
							if (dimension != NULL && dimension->id == STARDIM)
								error(64);
						}
					}
				} else {
					allocate(t, declclass);
					if (tok == ASSIGN) {
						error(82);
						skipdecl();
					}
				}
			} else {
				error(60);
			}
		}
	}
}

/* An object to the list of the names being declared. */
void addid(OBJ *o)
{
	if (idlast == NULL) {
		idlast = o;
		idfirst = idlast;
	} else {
		idlast->link = o;
		idlast = o;
	}
	idlast->link = NULL;
	idcount++;
}
