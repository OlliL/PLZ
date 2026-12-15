/*
 * parp3.c: P.PARP3.p (PLZ/SYS): one statement; expressions: sum, term, conditions. An expression returns its type
 * (POBJ 1: a condition) and chains of jumps: jtrue, jfalse, last the jump of the last relation
 */
#include "plzsys.h"

void statement(void)
{
	newstmt(0);
	switch (tok) {
	case IDENT:
		idstmt();
		break;
	case KIF:
		next();
		ifstmt();
		break;
	case KDO:
		next();
		dostmt();
		break;
	case KRETURN:
		next();
		returnstmt();
		break;
	case KEXIT:
		next();
		if (loopstart == 0xFFFF)
			errorp(23);
		else
			exitstmt();
		break;
	case KREPEAT:
		next();
		if (loopstart == 0xFFFF)
			errorp(22);
		else
			repeatstmt();
		break;
	case KFI:
		error(30);
		next();
		break;
	case KOD:
		error(20);
		next();
		break;
	default:
		error(90);
		skipstmt();
		break;
	}
}

/* The field of the current identifier. */
OBJ *findfield(OBJ *o)
{
	while (o != NULL && same(ident, o->id, 0) != 1)
		o = o->link;
	return o;
}

/* factor { * / AND MOD factor }; want the type that a constant gets. */
static OBJ *term(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t, *t2;
	WORD jtrue, jfalse, last, nerr;
	BYTE op;

	t = factor(want, &jtrue, &jfalse, &last);
	if (t != NULL) {
		for (;;) {
			op = mulop();
			if (op == NONE)
				break;
			nerr = nerrors;
			if (t != tconst)
				want = t;
			t2 = factor(want, &jtrue, &jfalse, &last);
			if (nerr == nerrors) {
				if (t2 == NULL)
					errorp(110);
				else
					t = binary(op, t, t2, want);
			}
		}
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}

/* term { + - OR XOR term } */
OBJ *expr(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t, *t2;
	WORD jtrue, jfalse, last, nerr;
	BYTE op;

	t = term(want, &jtrue, &jfalse, &last);
	if (t != NULL) {
		for (;;) {
			op = addop();
			if (op == NONE)
				break;
			nerr = nerrors;
			if (t != tconst)
				want = t;
			t2 = term(want, &jtrue, &jfalse, &last);
			if (nerr == nerrors) {
				if (t2 == NULL)
					errorp(110);
				else
					t = binary(op, t, t2, want);
			}
		}
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}

/* relation { ANDIF relation } */
static OBJ *andcond(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t;
	WORD jtrue, jfalse, last, j;

	jfalse = 0;
	t = relation(want, &jtrue, &j, &last);
	if (t == BADOBJ) {
		for (;;) {
			jfalse = joinchain(jfalse, j);
			if (tok != KANDIF)
				break;
			jfalse = joinchain(jfalse, last);
			next();
			setlabel(jtrue);
			t = relation(want, &jtrue, &j, &last);
			if (t != BADOBJ)
				errorp(111);
		}
		negjump(last);
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}

/* andcond { ORIF andcond } */
OBJ *orcond(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t;
	WORD jtrue, jfalse, last, j;

	jtrue = 0;
	t = andcond(want, &j, &jfalse, &last);
	if (t == BADOBJ) {
		for (;;) {
			jtrue = joinchain(jtrue, j);
			if (tok != KORIF)
				break;
			jtrue = joinchain(jtrue, last);
			next();
			setlabel(jfalse);
			t = andcond(want, &j, &jfalse, &last);
			if (t != BADOBJ)
				errorp(111);
		}
		negjump(last);
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}
