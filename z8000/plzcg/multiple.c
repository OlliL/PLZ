/*
 * multiple.c: Multiple.p (PLZ/SYS): values of any size: comparison, assignment, pushing
 */
#include "plzcg.h"

static BYTE eqcc(BYTE op)
{
	BYTE cc = 0;

	switch (op) {
	case ZEQ:
		cc = 0x0E;
		break;
	case ZNE:
		cc = 6;
		break;
	default:
		fatal(115);
		break;
	}
	return cc;
}

DESC *cmpstack(NODE *p, SPEC *s)
{
	SPEC *s1;
	DESC *o1, *o2, *a1, *a2, *cnt;
	INTEGER len;

	s = newspec(WPUSH, SMULT, SNONE, 0, 0);
	pushregs();
	o1 = eval(son(p, 0), s);
	popregs();
	pushregs();
	o2 = eval(son(p, 1), s);
	popregs();
	cnt = regdesc(&sword);
	setval(&dconst, nodeval2(p));
	gen2(ILD, SWORD, cnt, &dconst);
	s1 = newspec(WREG, adrsize, SNONE, 0, 1);
	a1 = regdesc(s1);
	a2 = regdesc(s1);
	if ((nodeval2(p) & 1) == 1)
		len = S16(nodeval2(p) + 1);
	else
		len = S16(nodeval2(p));
	setval(&dconst, (WORD)len);
	gen2(ILD, adrsize, a1, &dsp);
	gen2(IADD, idxsize, &dspoff, &dconst);
	gen2(ILD, adrsize, a2, &dsp);
	gen2(IADD, idxsize, &dspoff, &dconst);
	a1 = toind(a1, NULL);
	a2 = toind(a2, NULL);
	gen4(ICPSIR, SBYTE, a1, a2, cnt, &dccne);
	setval(&dcc, eqcc(nodesub(p)));
	setval(&dlabel, nodeval(p));
	gen2(IJP, SNONE, &dcc, &dlabel);
	adddepth(-len * 2);
	freespec(s1);
	freedesc(o1);
	freedesc(o2);
	freedesc(a1);
	freedesc(a2);
	freedesc(cnt);
	return NULL;
}

DESC *cmpblock(NODE *p, SPEC *s)
{
	SPEC *s1, *s2;
	DESC *o1, *o2, *cnt;

	(void)s;
	s1 = newspec(WREG, adrsize, SNONE, 0, 1);
	s2 = newspec(WADR, adrsize, SNONE, 0, 1);
	pushregs();
	o1 = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = eval(son(p, 1), s1);
	popregs();
	pushregs();
	usedesc(o2);
	o1 = coerce(o1, s1);
	o1 = coerce(o1, s2);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = coerce(o2, s1);
	o2 = coerce(o2, s2);
	popregs();
	pushregs();
	usedesc(o1);
	usedesc(o2);
	cnt = regdesc(&sword);
	setval(&dconst, nodeval2(p));
	gen2(ILD, SWORD, cnt, &dconst);
	popregs();
	gen4(ICPSIR, SBYTE, o1, o2, cnt, &dccne);
	setval(&dcc, eqcc(nodesub(p)));
	setval(&dlabel, nodeval(p));
	gen2(IJP, SNONE, &dcc, &dlabel);
	freespec(s1);
	freespec(s2);
	freedesc(o1);
	freedesc(o2);
	freedesc(cnt);
	return NULL;
}

DESC *moveblock(NODE *p, SPEC *s)
{
	SPEC *s1, *s2;
	DESC *o1, *o2, *dst, *src, *cnt;

	(void)s;
	s1 = newspec(WREG, adrsize, SNONE, 0, 1);
	s2 = newspec(WADR, adrsize, SNONE, 0, 1);
	pushregs();
	o1 = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = eval(son(p, 1), s1);
	popregs();
	pushregs();
	usedesc(o2);
	o1 = coerce(o1, s1);
	o1 = coerce(o1, s2);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = coerce(o2, s1);
	o2 = coerce(o2, s2);
	popregs();
	dst = orderdesc(p, o1, o2, &src);
	pushregs();
	usedesc(src);
	usedesc(dst);
	cnt = regdesc(&sword);
	setval(&dconst, nodeval(p));
	gen2(ILD, SWORD, cnt, &dconst);
	popregs();
	gen4(ILDIR, SBYTE, dst, src, cnt, NULL);
	freespec(s1);
	freespec(s2);
	freedesc(dst);
	freedesc(src);
	freedesc(cnt);
	return NULL;
}

DESC *pushblock(NODE *p, SPEC *s)
{
	SPEC *s1, *s2;
	DESC *src, *dst, *cnt;
	WORD len;
	BYTE isparm;

	(void)s;
	isparm = 0;
	if (nodeoff(p) != 0xFFFF)
		isparm = 1;
	s1 = newspec(WREG, adrsize, SNONE, 0, 1);
	s2 = newspec(WADR, adrsize, SNONE, 0, 1);
	pushregs();
	src = eval(son(p, 0), s1);
	popregs();
	pushregs();
	src = coerce(src, s1);
	src = coerce(src, s2);
	popregs();
	pushregs();
	usedesc(src);
	cnt = regdesc(&sword);
	setval(&dconst, nodeval(p));
	gen2(ILD, SWORD, cnt, &dconst);
	if ((nodeval(p) & 1) == 1)
		len = nodeval(p) + 1;
	else
		len = nodeval(p);
	if (isparm == 0) {
		setval(&dconst, len);
		gen2(ISUB, SWORD, &dspoff, &dconst);
	}
	dst = regdesc(s1);
	gen2(ILD, adrsize, dst, &dsp);
	if (isparm == 1) {
		setval(&dconst, nodeoff(p));
		if (segment == 1)
			setreg(dst, dreg(dst) + 2);
		gen2(IADD, SWORD, dst, &dconst);
		if (segment == 1)
			setreg(dst, dreg(dst) - 2);
	}
	dst = toind(dst, NULL);
	popregs();
	gen4(ILDIR, SBYTE, dst, src, cnt, NULL);
	if (isparm == 0)
		adddepth(S16(len));
	freespec(s1);
	freespec(s2);
	freedesc(src);
	freedesc(dst);
	freedesc(cnt);
	if (isparm == 1)
		return NULL;
	else
		return &dresult;
}

DESC *popblock(NODE *p, SPEC *s)
{
	SPEC *s1, *s2, *s3, *s4, *s5;
	DESC *o1, *o2, *src, *dst, *cnt;
	WORD len, size, off, n, next;
	BYTE iscall;

	(void)s;
	iscall = 0;
	s3 = newspec(WREG, adrsize, SNONE, 0, 1);
	s4 = newspec(WADR, adrsize, SNONE, 0, 1);
	s5 = newspec(WPUSH, SMULT, SNONE, 0, 0);
	s1 = orderspc2(p, s3, s5, &s2);
	pushregs();
	o1 = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = eval(son(p, 1), s2);
	popregs();
	dst = orderdesc(p, o1, o2, &src);
	if (src == NULL) {
		src = nextout(src, &size, &off);
		iscall = 1;
	}
	pushregs();
	dst = coerce(dst, s3);
	dst = coerce(dst, s4);
	popregs();
	pushregs();
	usedesc(dst);
	cnt = regdesc(&sword);
	setval(&dconst, nodeval(p));
	gen2(ILD, SWORD, cnt, &dconst);
	src = regdesc(s3);
	gen2(ILD, adrsize, src, &dsp);
	src = toind(src, NULL);
	popregs();
	if ((nodeval(p) & 1) == 1)
		len = nodeval(p) + 1;
	else
		len = nodeval(p);
	next = nextsize();
	if (iscall == 1 && (size & 1) == 1 && next == 1) {
		n = len - 2;
		setval(&dconst, n);
	} else {
		n = len;
		setval(&dconst, len);
	}
	gen2(IADD, SWORD, &dspoff, &dconst);
	gen4(ILDIR, SBYTE, dst, src, cnt, NULL);
	adddepth(S16(-n));
	freespec(s3);
	freespec(s4);
	freespec(s5);
	freedesc(src);
	freedesc(dst);
	freedesc(cnt);
	return NULL;
}
