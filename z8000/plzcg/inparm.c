/*
 * inparm.c: InParm.p (PLZ/SYS): the parameters of a call
 */
#include "plzcg.h"

/* The size of an address in three templates: Z8001. */
void setshort(void)
{
	if (segment == 1) {
		templates[0x23][2] = 7;
		templates[0x24][2] = 7;
		templates[0x25][2] = 7;
	}
}

/* ADD or SUB of the stack pointer. */
void movesp(WORD n)
{
	BYTE op;

	if (n != 0) {
		if (S16(n) > 0)
			op = 0x23;
		if (S16(n) < 0) {
			op = 0;
			n = -n;
		}
		puttb(0xFF);
		puttb(op);
		puttb(3);
		puttb(2);
		puttb(0x0F);
		puttb(1);
		puttb(0);
		puttb(1);
		puttw(n);
	}
}

WORD resreg(WORD size, WORD *lenp)
{
	WORD reg, len;

	switch (size) {
	case 1:
		reg = 9;
		len = 0;
		break;
	case 2:
		reg = 0x0A;
		len = 0;
		break;
	case 4:
		reg = 0x0C;
		len = 0;
		break;
	case 8:
		reg = 0x108;
		len = 0;
		break;
	default:
		reg = 0xFFFF;
		len = size;
		len += len & 1;
		break;
	}
	*lenp = len;
	return reg;
}

BYTE height(NODE *p)
{
	BYTE h, h2, k;
	NODE *q;

	h = 0;
	k = 0;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		h2 = height(q);
		if (h2 > h)
			h = h2;
		k++;
	}
	return h + 1;
}

static void placeparm(NODE *p, BYTE k)
{
	WORD reg, off, size;
	BYTE d;
	NODE *q;

	if (k == 0) {
		initparms();
		initstkoff();
	}
	if (nodesize(p) == SVOID) {
		setnreg(p, 0xFFFF);
		setnoff(p, 0xFFFF);
		setndepth(p, 0);
		setnlen(p, 0);
	} else {
		switch (nodesize(p)) {
		case SBYTE:
			size = 1;
			break;
		case SWORD:
			size = 2;
			break;
		case SLONG:
			size = 4;
			break;
		case SLCALL:
			size = 4;
			break;
		case SQUAD:
			size = 8;
			break;
		default:
			size = nodeval(p);
			break;
		}
		q = son(p, 0);
		if (q != NULL && nodesize(q) == SVOID)
			size = nodeval2(q);
		reg = takeparm(size, 0, &off);
		setnreg(p, reg);
		setnoff(p, off);
		setnlen(p, size);
		d = height(p);
		setndepth(p, d);
	}
}

/* By the height of their trees: the deepest first. */
static void sortparms(NODE *p)
{
	BYTE k, j, n;
	NODE *q, *q1;

	q1 = son(p, 0);
	if (nodesize(q1) == SVOID)
		n = p->nsons - 1;
	else
		n = p->nsons;
	for (k = 1; k < n; k++) {
		for (j = k; j != 0 && p->sons[j]->depth < p->sons[(BYTE)(j - 1)]->depth; j--) {
			q = p->sons[j];
			p->sons[j] = p->sons[(BYTE)(j - 1)];
			p->sons[(BYTE)(j - 1)] = q;
		}
	}
}

WORD placeparms(NODE *p)
{
	WORD len, off, size;
	BYTE k;
	NODE *q;

	k = 0;
	off = 0xFFFF;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		placeparm(q, k);
		off = nodeoff(q);
		size = nodelen(q);
		k++;
	}
	sortparms(p);
	if (off == 0xFFFF) {
		len = 0;
	} else {
		len = off + size;
		len += len & 1;
	}
	return len;
}
