/*
 * pard6.c: P.PARD6.p (PLZ/SYS): the list of tokens of the initial values: written and read
 */
#include "plzsys.h"

BYTE itok; /* the current token of the list */
static WORD iwide; /* %8000: the numbers of the run are words, 0: bytes, 1: no run is open */
static BYTE *runpos; /* the place of the length of a run */
static WORD runleft;

/* The next token of the list. */
void rdtok(void)
{
	iwide = 1;
	if (codeptr < &codeend) {
		codeptr++;
		itok = *codeptr;
	} else {
		errorp(243);
		itok = RBRACK; /* the end of the list (the original goes on without end) */
	}
}

/* The address behind a #; *ap: of an external variable its object (objref). */
OBJ *rdaddr(WORD *ap, WORD *offp, BYTE *kindp)
{
	OBJ *t;

	iwide = 1;
	codeptr++;
	t = refobj(rdword());
	*ap = rdword();
	*offp = rdword();
	*kindp = rdbyte();
	itok = *codeptr;
	return t;
}

/* The next number of a run. */
WORD rdnum(void)
{
	WORD v, w;

	if (iwide == 1) {
		if (*codeptr != 2)
			errorp(254);
		codeptr++;
		w = rdword();
		runleft = w & 0x7FFF;
		iwide = w & 0x8000;
	}
	if (iwide == 0x8000)
		v = rdword();
	else
		v = rdbyte();
	runleft--;
	if (runleft == 0) {
		itok = *codeptr;
		iwide = 1;
	}
	return v;
}

/* The place in the list, */
BYTE *markinit(WORD *widep, BYTE *tp, WORD *leftp)
{
	BYTE *p, t;
	WORD wide, left;

	p = codeptr;
	wide = iwide;
	t = itok;
	left = runleft;
	*widep = wide;
	*tp = t;
	*leftp = left;
	return p;
}

/* back to it. */
void resetinit(BYTE *p, WORD wide, BYTE t, WORD left)
{
	codeptr = p;
	iwide = wide;
	itok = t;
	runleft = left;
}

/* A byte into the list (error 234: full). */
static BYTE wrbyte(BYTE b)
{
	BYTE bad;

	bad = 0;
	if (codeptr < &codeend) {
		*codeptr = b;
		codeptr++;
	} else {
		errorp(234);
		bad = 1;
	}
	return bad;
}

BYTE wrword(WORD w)
{
	wrbyte(w >> 8);
	return wrbyte((BYTE)w);
}

/* A constant expression. */
static BYTE initconst(WORD *vp, WORD *offp, BYTE *kindp, BYTE *badp)
{
	BYTE op, kind, bad;
	WORD v, off, w;

	bad = 0;
	op = constexpr(&w);
	v = w;
	kind = OCONST;
	off = 0;
	if (op != NUMBER) {
		error(80);
		bad = 1;
		next();
	}
	*vp = v;
	*offp = off;
	*kindp = kind;
	*badp = bad;
	return op;
}

/* One value: constant, #variable, #'text', INC and DEC of it, ?, NIL; %92 and %93 stand for an external
   variable. */
BYTE initprim(OBJ **tp, WORD *vp, WORD *offp, BYTE *kindp, BYTE *badp)
{
	BYTE op = 0, kind = 0, bad, op2;
	OBJ *t = NULL, *base, *o = NULL;
	WORD v = 0, off = 0, w;

	bad = 0;
	switch (tok) {
	case NUMSGN:
		next();
		if (tok == IDENT)
			o = lookup();
		t = addrconst(0, &w, &off, &kind);
		v = w;
		if (t == NULL) {
			bad = 1;
			errorp(80);
		} else if (t == taddr) {
			t = t->link;
			if (v == 0xFFFF) {
				v = objref(o);
				op = 0x92;
			} else {
				op = NUMSGN;
			}
		} else if (t == tstring) {
			op = KTYPE;
		} else {
			errorp(253);
		}
		break;
	case KINC: case KDEC:
		op2 = tok;
		next();
		op = initprim(&t, &v, &off, &kind, &bad);
		if (bad != 1) {
			base = roottype(t);
			if ((op == KTYPE || op == 0x93) && base != NULL && base->typ == tpointer) {
				base = base->link;
			} else {
				if (op == NUMSGN || op == 0x92) {
				} else {
					errorp(151);
					bad = 1;
					*tp = t;
					*vp = v;
					*offp = off;
					*kindp = kind;
					*badp = bad;
					return op;
				}
			}
			if (base == NULL)
				;
			else if (op2 == KINC)
				off += base->val;
			else
				off -= base->val;
		}
		break;
	case IDENT:
		o = lookup();
		if (o != NULL && o->kind == OTYPE)
			op = initconv(&t, &v, &off, &kind, &bad);
		else
			op = initconst(&v, &off, &kind, &bad);
		break;
	case KNIL: case QUEST:
		op = tok;
		next();
		if (op == KNIL)
			t = tpointer;
		else
			t = NULL;
		v = 0;
		off = 0;
		kind = OCONST;
		break;
	case KBYTE: case KSINT: case KWORD: case KINTEGER: case KLONG: case KLINT:
		op = initconv(&t, &v, &off, &kind, &bad);
		break;
	case NUMBER:
		op = initconst(&v, &off, &kind, &bad);
		break;
	default:
		op = initconst(&v, &off, &kind, &bad);
		break;
	}
	*tp = t;
	*vp = v;
	*offp = off;
	*kindp = kind;
	*badp = bad;
	return op;
}

/* A number: runs of bytes or words with their length. */
static BYTE wrnum(WORD n)
{
	BYTE bad;
	WORD w;

	if (n > 0xFF)
		w = 0x8000;
	else
		w = 0;
	if (w != iwide) {
		bad = wrbyte(NUMBER);
		runpos = codeptr;
		bad = wrword(w);
		iwide = w;
	}
	if (iwide == 0x8000)
		bad = wrword(n);
	else
		bad = wrbyte((BYTE)n);
	putwat(runpos, getw(runpos) + 1);
	return bad;
}

/* The whole initial value into the list. */
BYTE readinit(void)
{
	BYTE bad, op, kind;
	WORD v, depth, off;
	OBJ *t;

	bad = 0;
	codeptr = codebuf;
	depth = 0;
	iwide = 1;
	do {
		switch (tok) {
		case LBRACK:
			depth++;
			bad = wrbyte(tok);
			iwide = 1;
			next();
			break;
		case RBRACK:
			depth--;
			bad = wrbyte(tok);
			iwide = 1;
			next();
			break;
		case QUEST: case DOTS3: case KNIL:
			bad = wrbyte(tok);
			iwide = 1;
			next();
			break;
		default:
			op = initprim(&t, &v, &off, &kind, &bad);
			if (bad == 0) {
				switch (op) {
				case NUMSGN: case KTYPE: case 0x92: case 0x93:
					iwide = 1;
					bad = wrbyte(op);
					bad = wrword(objref(t));
					bad = wrword(v);
					bad = wrword(off);
					bad = wrbyte(kind);
					break;
				case NUMBER:
					bad = wrnum(v);
					break;
				default:
					errorp(251);
					break;
				}
			}
			break;
		}
	} while (bad != 1 && depth != 0);
	codeptr = codebuf - 1;
	rdtok();
	return bad;
}

/* The value of a variable or element of the type t. */
BYTE inittype(OBJ *t)
{
	if (typesize(t) != 0)
		return initvalue(t);
	else
		return initlist(basetype(t), t);
}
