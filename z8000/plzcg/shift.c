/*
 * shift.c: Shift.p (PLZ/SYS): shifts; a value that is in a register already
 */
#include "plzcg.h"

DESC *notedreg(DESC *o)
{
	DESC *r;
	RN *n;

	r = o;
	if (isvar(o) != 0) {
		n = notes.next;
		while (n != NULL) {
			if (dtag(o) == n->tag && doff(o) == n->off) {
				r = newdesc(MREG, dsize(o));
				setreg(r, n->reg);
				freedesc(o);
				break;
			}
			n = n->next;
		}
	}
	return r;
}

DESC *shift(NODE *p, SPEC *s)
{
	DESC *r;
	SPEC *s1;
	BYTE size, op = 0;

	size = nodesize(p);
	s1 = newspec(WREG, size, smin(s), sbyter(s), snot0(s));
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	r = coerce(r, s1);
	setsize(&dconst, size);
	setval(&dconst, nodeval(p));
	switch (nodesub(p)) {
	case ZSLA:
		op = ISLA;
		break;
	case ZSRA:
		op = ISRA;
		break;
	case ZSLL:
		op = ISLL;
		break;
	case ZSRL:
		op = ISRL;
		break;
	}
	gen2(op, size, r, &dconst);
	freespec(s1);
	return r;
}
