/*
 * eval.c: Eval.p (PLZ/SYS): the code of a tree
 */
#include "plzcg.h"

static void dumpsons(NODE *p, BYTE n)
{
	BYTE k;
	NODE *q;

	dumpnode(p, n);
	k = 0;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		dumpsons(q, n + 1);
		k++;
	}
}

void dumptree(NODE *p)
{
	dumpsons(p, 0);
}

/* The code of the tree p; s: how its value is wanted. */
DESC *eval(NODE *p, SPEC *s)
{
	DESC *r = NULL;

	switch (nodeop(p)) {
	case ZLDC:
		r = literal(p, s);
		break;
	case ZLD:
		r = variable(p, s);
		break;
	case ZLDI:
		r = indirect(p, s);
		break;
	case ZLDA:
		r = address(p, s);
		break;
	case ZSTI:
		r = assign(p, s);
		break;
	case ZSHIFT:
		r = shift(p, s);
		break;
	case ZBIN:
		switch (nodesub(p)) {
		case ZMUL:
			r = multiply(p, s);
			break;
		case ZDIV: case ZMOD:
			r = divide(p, s);
			break;
		case ZDISP:
			r = displace(p, s);
			break;
		default:
			r = binary(p, s);
			break;
		}
		break;
	case ZUOP:
		if (nodesub(p) == ZKCUF)
			r = uneg(p, s);
		else
			r = unary(p, s);
		break;
	case ZCNV:
		r = convert(p, s);
		break;
	case ZCJP:
		r = condjump(p, s);
		break;
	case ZJMP:
		r = jump(p, s);
		break;
	case ZCALL:
		r = call(p, s);
		break;
	case ZMST:
		r = marker(p, s);
		break;
	case ZENT:
		r = enter(p, s);
		break;
	case ZRET:
		r = leave(p, s);
		break;
	case ZLABEL:
		r = label(p, s);
		break;
	case ZNOP:
		break;
	case ZRTNTYP:
		r = eval(son(p, 0), s);
		break;
	case ZSJP:
		r = casejump(p, s);
		break;
	case ZCASE:
		r = casetab(p, s);
		break;
	case ZIAS:
		r = addassign(p, s);
		break;
	case ZJM:
		r = cmpblock(p, s);
		break;
	case ZJMV:
		r = cmpstack(p, s);
		break;
	case ZMOV:
		r = moveblock(p, s);
		break;
	case ZLDM:
		r = pushblock(p, s);
		break;
	case ZSTM:
		r = popblock(p, s);
		break;
	default:
		fatal(85);
		break;
	}
	return r;
}
