/*
 * pard1.c: P.PARD1.p (PLZ/SYS): the way out of errors, operators, constant expressions (sum)
 */
#include "plzsys.h"

/* The next token; only 4 times for one token (a loop of errors). */
static void skip1(void)
{
	if (nskipped >= 4)
		next();
	else
		nskipped++;
}

/* Up to the next class of declarations. */
void skipdecl(void)
{
	for (;;) {
		switch (tok) {
		case KGLOBAL: case KCONST: case KEXTERN: case KINTERN: case KTYPE:
			goto out;
		}
		next();
	}
out:
	skip1();
}

/* Up to the token t. */
void skipto(BYTE t)
{
	while (t != tok)
		next();
	skip1();
}

/* Up to the next statement; an assignment or call is read on. */
void skipstmt(void)
{
	OBJ *t;
	WORD w;

	skip1();
	for (;;) {
		switch (tok) {
		case KIF: case KTHEN: case KCASE: case KDO: case KFI: case KOD: case KRETURN: case KEXIT:
		    case KREPEAT: case KEND:
			goto out;
		case KELSE:
			next();
			goto out;
		case ASSIGN: case ADDTO: case SUBFROM:
			next();
			if (tok == IDENT) {
				t = lookup();
				if (t != NULL && basetype(t) == BPROC) {
					next();
					if (tok != LPAR)
						goto out;
					skipto(RPAR);
					next();
					goto out;
				}
			}
			t = expr(tconst, &w, &w, &w);
			goto out;
		}
		next();
	}
out:
	;
}

/* + - OR XOR, or NONE. */
BYTE addop(void)
{
	BYTE op;

	switch (tok) {
	case PLUS: case MINUS:
		if (signalone() == 1)
			error(0);
		op = tok;
		next();
		break;
	case KOR: case KXOR:
		op = tok;
		next();
		break;
	default:
		op = NONE;
		break;
	}
	return op;
}

/* * / AND MOD */
BYTE mulop(void)
{
	BYTE op;

	switch (tok) {
	case STAR: case SLASH: case KMOD: case KAND:
		op = tok;
		next();
		break;
	default:
		op = NONE;
		break;
	}
	return op;
}

/* = <> < > <= >= */
BYTE relop(void)
{
	BYTE op;

	switch (tok) {
	case EQ: case NE: case LT: case GT: case LE: case GE:
		op = tok;
		next();
		break;
	default:
		op = NONE;
		break;
	}
	return op;
}

/* + - ABS NOT INC DEC */
BYTE unaryop(void)
{
	BYTE op;

	switch (tok) {
	case PLUS: case MINUS: case KABS: case KNOT: case KINC: case KDEC:
		op = tok;
		next();
		break;
	default:
		op = NONE;
		break;
	}
	return op;
}

/* A constant expression: its value; t NONE: there is none. */
BYTE constexpr(WORD *vp)
{
	BYTE t, op;
	WORD v, w;

	t = constterm(&v);
	if (t != NONE) {
		for (;;) {
			op = addop();
			if (op == NONE)
				break;
			t = constterm(&w);
			if (t != NONE) {
				switch (op) {
				case PLUS:
					v += w;
					break;
				case MINUS:
					v -= w;
					break;
				case KOR:
					v |= w;
					break;
				case KXOR:
					v ^= w;
					break;
				}
			} else {
				errorp(112);
			}
		}
	}
	*vp = v;
	return t;
}
