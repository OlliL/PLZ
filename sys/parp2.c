/*
 * parp2.c: P.PARP2.p (PLZ/SYS): the statements: DO, EXIT, REPEAT, RETURN, IF, CASE, labels
 */
#include "plzsys.h"

WORD retjumps; /* the jumps of the RETURN */
WORD loopstart = 0xFFFF; /* the start of the innermost loop, %FFFF none */
static WORD loopexits; /* the jumps of its EXIT */

/* EXIT [FROM label] */
void exitstmt(void)
{
	OBJ *o;

	if (tok != KFROM) {
		jumpfwd(0xF8, 2, &loopexits, 0);
	} else {
		next();
		o = lookup();
		if (o != NULL && o->kind == OLABEL) {
			next();
			jumpfwd(0xF8, 2, &o->exits, 0);
		} else {
			errorp(24);
			next();
		}
	}
}

void returnstmt(void)
{
	jumpfwd(0xF8, 2, &retjumps, 0);
}

/* REPEAT [FROM label] */
void repeatstmt(void)
{
	OBJ *o;

	if (tok == KFROM) {
		next();
		o = lookup();
		if (o != NULL && o->kind == OLABEL) {
			next();
			jumpback(0xF8, 2, o->val, 0);
		} else {
			errorp(24);
			next();
		}
	} else {
		jumpback(0xF8, 2, loopstart, 0);
	}
}

/* DO ... OD */
void dostmt(void)
{
	WORD exits, start;

	exits = loopexits;
	start = loopstart;
	label(0);
	loopstart = pc;
	loopexits = 0;
	for (;;) {
		if (tok == KOD) {
			jumpback(0xF8, 2, loopstart, 0);
			next();
			break;
		}
		if (tok == KEND) {
			errorp(21);
			break;
		}
		statement();
	}
	setlabel(loopexits);
	loopexits = exits;
	loopstart = start;
}

/* label: DO ... OD; the label has the start in val, the jumps of EXIT in link. */
static void labelstmt(OBJ *o)
{
	next();
	if (tok != KDO) {
		errorp(50);
		skipstmt();
	} else {
		next();
		o->val = pc;
		o->kind = OLABEL;
		o->typ = tlabel;
		o->exits = 0;
		dostmt();
		setlabel(o->exits);
	}
	o->id = NULL;
}

/* A statement that begins with a name: a label (not declared), a call, or an assignment. */
void idstmt(void)
{
	OBJ *o, *p;

	o = lookup();
	if (o != NULL) {
		if (basetype(o) == BPROC) {
			p = o->link;
			for (;;) {
				if (p == NULL) {
					p = call(o, 0);
					return;
				}
				if (p->kind == ORESULT) {
					assignment(o);
					return;
				}
				p = p->link;
			}
		}
		assignment(o);
	} else {
		o = newobj(ident, 1);
		labelstmt(o);
	}
}

/* IF expression CASE ... : the values with their jumps on the stack of P.GENP2.p, the table behind the
   statements. */
static void selectstmt(OBJ *t)
{
	WORD n, total, swref, swpc, size, v, jumps;
	BYTE k;

	jumps = 0;
	casepush(0);
	size = typesize(t);
	if (size == 0)
		errorp(113); /* a structure (the original accepts it, plzcg gives error 28) */
	swref = casejump(size, &swpc);
	total = 0;
	for (;;) {
		n = 0;
		next();
		for (;;) {
			if (tok == KTHEN) {
				next();
			} else {
				k = constexpr(&v);
				casepush(v);
				n++;
				if (k != NONE) {
					switch (basetype(t)) {
					case BLONG:
						casepush(0);
						continue;
					case BLINT:
						if (v < 0x8000) {
							casepush(0);
							continue;
						}
						casepush(0xFFFF);
						continue;
					case BBYTE:
						if (v <= 0xFF)
							continue;
						errorp(120);
						continue;
					case BSHORT:
						if (v <= 0x7F || v >= 0xFF80)
							continue;
						errorp(120);
						continue;
					}
					continue;
				}
				error(113);
				skipstmt();
				if (tok != KTHEN)
					errorp(32);
				else
					next();
			}
			break;
		}
		label(0);
		if (n == 0)
			errorp(113);
		casepush(pc);
		casepush(n);
		for (;;) {
			if (tok == KELSE || tok == KFI || tok == KCASE || tok == KEND)
				break;
			statement();
		}
		jumpfwd(0xF8, 2, &jumps, 0);
		total += n;
		if (tok == KELSE || tok == KFI || tok == KEND)
			break;
	}
	label(0);
	if (swref != 0 && swref != 0xFFFF)
		storew((pc - swpc) | 0x8000, &codebuf[swref]);
	casetable(size, total);
	if (tok == KELSE) {
		next();
		for (;;) {
			if (tok == KFI) {
				next();
				break;
			}
			if (tok == KEND) {
				errorp(31);
				break;
			}
			statement();
		}
	} else if (tok == KFI) {
		next();
	} else {
		errorp(31);
	}
	setlabel(jumps);
}

/* IF condition THEN ... ELSE ... FI, or a CASE. */
void ifstmt(void)
{
	OBJ *t;
	WORD w, jfalse, last, jumps, nerr;
	BYTE isif, err;

	jumps = 0;
	nerr = nerrors;
	t = orcond(tconst, &jfalse, &w, &last);
	fixlongs(t);
	w = joinchain(last, w);
	if (tok == KTHEN || tok == KCASE) {
		err = 0;
	} else {
		err = 1;
		skipstmt();
	}
	switch (tok) {
	case KTHEN:
		if (t != BADOBJ || err == 1) {
			isif = 1;
			if (nerr == nerrors)
				errorp(111);
		} else {
			setlabel(jfalse);
			isif = 0;
		}
		next();
		for (;;) {
			if (tok == KELSE) {
				jumpfwd(0xF8, 2, &jumps, 0);
				break;
			} else if (tok == KFI || tok == KEND) {
				break;
			}
			statement();
		}
		if (isif == 0)
			setlabel(w);
		switch (tok) {
		case KELSE:
			next();
			for (;;) {
				if (tok == KFI) {
					next();
					break;
				}
				if (tok == KEND) {
					errorp(31);
					break;
				}
				statement();
			}
			setlabel(jumps);
			break;
		case KFI:
			next();
			break;
		default:
			errorp(31);
			break;
		}
		break;
	case KCASE:
		if ((t == NULL || t == BADOBJ || basetype(t) == BPTR || err == 1) && nerr == nerrors)
			errorp(110);
		selectstmt(t);
		break;
	default:
		errorp(32);
		break;
	}
}
