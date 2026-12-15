/*
 * mimic.c: Mimic.p (PLZ/SYS): the stack of the Z code machine, from which the trees grow
 */
#include "plzcg.h"

static STK opstack[21]; /* the trees not used yet: 1 value, 2 with len words behind it, 3 start of a call */
static WORD nopstack;
/* by the operator: the sons it takes (%FF: up to the start of the call), what it puts on the stack */
static SB arity[36] = {
	{ 0, 1 }, { 0, 1 }, { 1, 1 }, { 1, 1 }, { 2, 1 }, { 1, 4 }, { 2, 4 }, { 2, 4 }, { 3, 4 }, { 0, 1 },
	{ 2, 1 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 2, 0 }, { 2, 1 }, { 1, 1 }, { 1, 1 }, { 1, 1 }, { 2, 0 },
	{ 0, 0 }, { 1, 0 }, { 0xFF, 2 }, { 0, 3 }, { 0, 0 }, { 0, 0 }, { 0, 5 }, { 1, 1 }, { 0, 0 },
	{ 0, 0 }, { 1, 1 }, { 2, 0 }, { 2, 0 }, { 2, 0 }, { 1, 1 }, { 2, 4 }
};

static void addto(BYTE op, DESC *o1, DESC *o2)
{
	DESC *o;
	SPEC *s1;
	BYTE size, inst;

	size = dsize(o2);
	s1 = newspec(WREG, size, SNONE, 0, 0);
	pushregs();
	usedesc(o2);
	usedesc(o1);
	o = regdesc(s1);
	popregs();
	gen2(ILD, size, o, o1);
	if (op == ZIAS)
		inst = IADD;
	else
		inst = ISUB;
	gen2(inst, size, o, o2);
	gen2(IST, size, o1, o);
	freedesc(o);
	freespec(s1);
}

DESC *addassign(NODE *p, SPEC *s)
{
	DESC *r, *o2;
	SPEC *s1, *s2;
	BYTE inst;

	(void)s;
	setorder(p);
	s1 = newspec(WDEST, adrsize, SNONE, 0, 0);
	s2 = newspec(WSRC, nodesize(p), SNONE, 0, 0);
	s1 = orderspec(p, s1, s2, &s2);
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(r);
	o2 = eval(son(p, 1), s2);
	popregs();
	r = order4(p, r, s1, o2, s2, &s1, &o2, &s2);
	pushregs();
	usedesc(o2);
	r = coerce(r, s1);
	popregs();
	pushregs();
	usedesc(r);
	o2 = coerce(o2, s2);
	popregs();
	if (isstep(o2) == 1) {
		if (nodesub(p) == ZIAS)
			inst = IINC;
		else
			inst = IDEC;
		gen2(inst, dsize(o2), r, o2);
	} else if (addmem(nodesub(p), r, o2) != 1) {
		addto(nodesub(p), r, o2);
	}
	freespec(s1);
	freespec(s2);
	freedesc(o2);
	freedesc(r);
	r = NULL;
	return r;
}

static WORD popops(NODE *p, WORD n)
{
	WORD len = 0;

	while (n != 0) {
		if (nopstack == 0)
			fatal(26);
		addson(p, opstack[nopstack].p);
		switch (opstack[nopstack].kind) {
		case 2:
			len = opstack[nopstack].len;
			break;
		case 3:
			fatal(27);
			break;
		default:
			len = 0;
			break;
		}
		nopstack--;
		n--;
	}
	return len;
}

static WORD popcall(NODE *p)
{
	WORD len, k;

	for (;;) {
		if (nopstack == 0) {
			len = 0;
			break;
		}
		k = nopstack;
		nopstack--;
		addson(p, opstack[k].p);
		if (opstack[k].kind == 3) {
			len = opstack[k].len;
			break;
		}
	}
	return len;
}

static void pushop(NODE *p, BYTE kind, WORD len)
{
	nopstack++;
	if (nopstack > 0x14)
		fatal(25);
	opstack[nopstack].kind = kind;
	opstack[nopstack].p = p;
	if (kind == 2 || kind == 3)
		opstack[nopstack].len = len;
}

BYTE isempty(void)
{
	if (nopstack == 0)
		return 1;
	else
		return 0;
}

void clearops(void)
{
	nopstack = 0;
}

void pushval(NODE *p)
{
	pushop(p, 1, 0);
}

/* The sons of p from the stack, p onto it. */
void linksons(NODE *p)
{
	WORD len = 0, n, l = 0;

	n = arity[nodeop(p)].nsons;
	if (n == 0xFF)
		len = popcall(p);
	else
		len = popops(p, n);
	switch (arity[nodeop(p)].act) {
	case 1:
		pushop(p, 1, 0);
		break;
	case 5:
		break;
	case 0:
		if (isempty() == 0)
			fatal(28);
		break;
	case 3:
		pushop(p, 3, nodeval(p));
		break;
	case 4:
		switch (nodesize(p)) {
		case SBYTE:
			l = 2;
			break;
		case SWORD:
			l = 2;
			break;
		case SLONG:
			l = 4;
			break;
		case SMULT:
			l = (nodeval(p) + 1) & 0xFFFE;
			break;
		}
		if (len > l)
			pushop(p, 2, len - l);
		break;
	case 2:
		if (len > 0)
			pushop(p, 2, len);
		break;
	}
}
