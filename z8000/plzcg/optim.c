/*
 * optim.c: Optim.p (PLZ/SYS): multiplication and division by powers of 2
 */
#include "plzcg.h"

BYTE revcmp1[] = "$&%(')+*-,";

static BYTE ispower(NODE *p, BYTE *np)
{
	BYTE yes, n = 0;
	WORD v;

	yes = 0;
	if (isconst(p) != 0 && nodeval(p) >= 2) {
		v = nodeval(p);
		n = 0;
		for (;;) {
			if ((v & 1) != 0) {
				if (v / 2 != 0)
					break;
				yes = 1;
				break;
			}
			n++;
			v /= 2;
		}
	}
	*np = n;
	return yes;
}

static WORD power(BYTE n)
{
	WORD r;

	r = 1;
	while (n != 0) {
		r += r;
		n--;
	}
	return r;
}

static NODE *optmul(NODE *p)
{
	NODE *r, *q;
	BYTE yes, n, k;

	q = son(p, 1);
	if (iszero(q) == 1) {
		r = q;
	} else if (isone(q) == 1) {
		r = son(p, 0);
	} else {
		yes = ispower(q, &n);
		if (yes == 1) {
			pushval(son(p, 0));
			if (nodesign(p) == 1)
				k = 0x99;
			else
				k = 0x9B;
			r = newnode(k, n, 0);
			clearops();
			setnsize(r, nodesize(p));
		} else {
			r = p;
		}
	}
	return r;
}

static NODE *optdiv(NODE *p)
{
	NODE *r, *q;
	BYTE yes, n, k;

	q = son(p, 1);
	if (isone(q) == 1) {
		r = son(p, 0);
	} else {
		yes = ispower(q, &n);
		if (yes == 1) {
			pushval(son(p, 0));
			if (nodesign(p) == 1)
				k = 0x9A;
			else
				k = 0x9C;
			r = newnode(k, n, 0);
			clearops();
			setnsize(r, nodesize(p));
		} else {
			r = p;
		}
	}
	return r;
}

static NODE *optmod(NODE *p)
{
	NODE *r, *q;
	BYTE yes, n;

	q = son(p, 1);
	yes = ispower(q, &n);
	if (yes == 1) {
		pushval(son(p, 0));
		pushval(son(p, 1));
		setnval(son(p, 1), power(n) - 1);
		r = newnode(0x6C, 0, 0);
		clearops();
		setnsize(r, nodesize(p));
	} else {
		r = p;
	}
	return r;
}

NODE *optimize(NODE *p)
{
	NODE *r;
	BYTE k;

	for (k = 0; son(p, k) != NULL; k++)
		setson(p, k, optimize(son(p, k)));
	r = p;
	if (nodeop(p) == ZBIN) {
		switch (nodesub(p)) {
		case ZMUL:
			r = optmul(p);
			break;
		case ZDIV:
			r = optdiv(p);
			break;
		case ZMOD:
			if (nodesign(p) == 0)
				r = optmod(p);
			break;
		}
	}
	return r;
}

void revcomp(NODE *p)
{
	BYTE op;

	op = nodesub(p);
	op = revcmp2[(BYTE)(op - 0x24)];
	setsub(p, op);
}

void swapsons(NODE *p)
{
	NODE *q;

	q = son(p, 0);
	setson(p, 0, son(p, 1));
	setson(p, 1, q);
}
