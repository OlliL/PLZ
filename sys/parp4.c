/*
 * parp4.c: P.PARP4.p (PLZ/SYS): calls and assignments
 */
#include "plzsys.h"

static OBJ *targets[16]; /* the types of the variables before the := (a, b := f) */
static OBJ **targget;
static OBJ **targput;
static BYTE targcnt;

static void notargets(void)
{
	targcnt = 0;
	targget = targets;
	targput = targets;
}

/* Error 233 at 16. */
static void addtarget(OBJ *t)
{
	if (targcnt == 0x10) {
		error(233);
	} else {
		*targput = t;
		targput++;
		targcnt++;
	}
}

static OBJ *nexttarget(void)
{
	OBJ *t;

	if (targget == targput) {
		t = NULL;
	} else {
		t = *targget;
		targget++;
	}
	return t;
}

/* A call; use 0: as a statement, 1: in an expression (one result), 2: behind :=. */
OBJ *call(OBJ *p, BYTE use)
{
	OBJ *t, *o, *parm, *res, *t2;
	WORD nparm, nres, size, rsize, w, n;
	BYTE psize, b;

	next();
	nparm = 0;
	nres = 0;
	size = 0;
	rsize = 0;
	o = p->link;
	parm = o;
	while (o != NULL && o->kind == OPARM) {
		nparm++;
		o = o->link;
	}
	res = o;
	while (o != NULL) {
		nres++;
		n = o->typ->val;
		size += (n & 1) + n;
		if (machine != U80)
			rsize += n;
		o = o->link;
	}
	psize = 5;
	if (use == 1) {
		if (nres != 1) {
			errorp(130);
			skipstmt();
			return NULL;
		}
		psize = typesize(res);
	}
	if (use == 0 && nres != 0) {
		errorp(131);
		skipstmt();
		t = NULL;
	} else {
		reserve(size);
		if (size != 0)
			store_pseudo(5, rsize);
		if (tok == LPAR) {
			next();
			while (tok != RPAR) {
				if (nparm == 0) {
					error(136);
					skipto(RPAR);
				} else {
					nparm--;
					t2 = expr(parm->typ, &w, &w, &w);
					if (t2 == tconst) {
						b = basetype(parm->typ);
						if (b == BBYTE || b == BSHORT)
							store_pseudo(4, 0);
					}
					if (t2 != NULL) {
						if (compatible(t2, parm->typ) == 0)
							errorp(156);
					} else {
						error(157);
						if (tok != RPAR)
							next();
					}
				}
				if (parm != NULL)
					parm = parm->link;
			}
			next();
		}
		if (nparm > 0)
			errorp(135);
		useextern(p);
		gencall(p, psize);
		if (use == 1) {
			t = res->typ;
		} else {
			t = NULL;
			if (use != 0) {
				for (;;) {
					o = nexttarget();
					if (o == NULL)
						break;
					if (nres == 0) {
						errorp(134);
						break;
					}
					if (compatible(res->typ, o) == 0)
						errorp(158);
					nres--;
					res = res->link;
				}
				if (nres > 0)
					errorp(133);
			}
		}
	}
	return t;
}

/* v := e, v += e, v -= e; a, b := f(...). */
void assignment(OBJ *o)
{
	OBJ *t, *t2;
	WORD w, nerr;
	BYTE op, size, isstr, *p1, *p2;

	notargets();
	beginleft();
	t = leftside(o);
	size = typesize(t);
	if (tok == EQ) {
		error(44);
		tok = ASSIGN;
	}
	switch (tok) {
	case ASSIGN: case ADDTO: case SUBFROM:
		if (tok != ASSIGN && (basetype(t) == BPTR || size == 0))
			error(44);
		op = tok;
		next();
		endleft();
		nerr = nerrors;
		t2 = expr(t, &w, &w, &w);
		if (nerrors == nerr) {
			if (t2 != NULL) {
				if (t2 != BADOBJ) {
					if (compatible(t2, t) == 1) {
						isstr = isstruct(&p1, &p2);
						if (isstr == 1)
							dropcode(p1, p2);
						copyleft();
						if (noext != 0 && size == 0)
							errorp(153);
						if (isstr == 1)
							copystruct(t->val);
						else
							assign(op, t);
					} else {
						errorp(160);
					}
				} else {
					errorp(115);
				}
			} else {
				error(115);
			}
		}
		break;
	case IDENT:
		addtarget(t);
		for (;;) {
			if (size != 0)
				store(size);
			else
				storestruct(t->val);
			if (tok != IDENT)
				break;
			o = lookup();
			if (o == NULL) {
				error(50);
				next();
			} else {
				t = leftside(o);
				addtarget(t);
				size = typesize(t);
			}
		}
		if (tok == ASSIGN) {
			endleft();
			next();
			o = lookup();
			if (o == NULL) {
				error(51);
				skipstmt();
			} else if (o->typ == tproc) {
				o = call(o, 2);
				copyleft();
			} else {
				error(132);
				skipstmt();
			}
		} else {
			error(44);
		}
		break;
	default:
		error(44);
		break;
	}
}
