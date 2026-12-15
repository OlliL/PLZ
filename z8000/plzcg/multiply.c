/*
 * multiply.c: Multiply.p (PLZ/SYS): MULT and DIV
 */
#include "plzcg.h"

static SPEC *mulspecs(NODE *p, SPEC *s, SPEC **s2p)
{
	SPEC *s1, *s2;
	BYTE size, dsize, byter;

	size = nodesize(p);
	if (size == SBYTE) {
		byter = 1;
		dsize = SLONG;
	} else {
		byter = sbyter(s);
		dsize = doubled(size);
	}
	s1 = newspec(WREG, size, larger(dsize, smin(s)), byter, snot0(s));
	if (size == SBYTE)
		s2 = newspec(WREG, size, SWORD, 1, 0);
	else
		s2 = newspec(WSRC, size, SNONE, 0, 0);
	s1 = orderspec(p, s1, s2, &s2);
	*s2p = s2;
	return s1;
}

static DESC *mulopnd(DESC *o, SPEC *s, NODE *p)
{
	DESC *r;
	WORD reg;

	r = coerce(o, s);
	if (dsize(r) == SBYTE) {
		reg = dreg(r);
		reg = related(reg, RWHOLE);
		if (nodesign(p) == 1)
			signext(reg);
		else
			clearreg(related(reg, RHIHALF));
		setreg(r, reg);
		setsize(r, SWORD);
	}
	return r;
}

static void mulres(DESC *o, NODE *p)
{
	WORD reg;

	reg = dreg(o);
	reg = related(reg, RLOHALF);
	if (nodesize(p) == SBYTE)
		reg = related(reg, RLOHALF);
	setreg(o, reg);
	setsize(o, regsize(reg));
}

static void usehigh(DESC *o)
{
	WORD reg;

	if (dmode(o) == MREG) {
		reg = dreg(o);
		if (regsize(reg) == SBYTE)
			reg = related(reg, RWHOLE);
		if (related(reg, RLOW) != 0)
			return;
	}
	usedesc(o);
}

static void whole(DESC *o)
{
	WORD reg;

	reg = dreg(o);
	reg = related(reg, RWHOLE);
	setreg(o, reg);
	setsize(o, regsize(reg));
}

DESC *multiply(NODE *p, SPEC *s)
{
	DESC *r, *o2;
	SPEC *s1, *s2;

	s1 = mulspecs(p, s, &s2);
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(r);
	o2 = eval(son(p, 1), s2);
	popregs();
	r = order4(p, r, s1, o2, s2, &s1, &o2, &s2);
	pushregs();
	usehigh(o2);
	r = mulopnd(r, s1, p);
	popregs();
	usedesc(r);
	o2 = mulopnd(o2, s2, p);
	whole(r);
	gen2(IMULT, dsize(o2), r, o2);
	mulres(r, p);
	freespec(s1);
	freespec(s2);
	freedesc(o2);
	return r;
}

static DESC *divfirst(DESC *o, SPEC *s, NODE *p)
{
	DESC *r;
	WORD reg;

	if (nodefirst(p) == 1 && dmode(o) == MREG) {
		r = coerce(o, s);
		reg = dreg(r);
		reg = related(reg, RWHOLE);
		if (nodesize(p) == SBYTE)
			reg = related(reg, RWHOLE);
		usereg(reg, 0);
	} else {
		r = o;
		usedesc(r);
	}
	return r;
}

static DESC *dividend(DESC *o, SPEC *s, NODE *p)
{
	DESC *r;
	WORD reg;

	r = coerce(o, s);
	reg = dreg(r);
	reg = related(reg, RWHOLE);
	if (nodesign(p) == 1)
		signext(reg);
	else
		clearreg(related(reg, RHIHALF));
	if (nodesize(p) == SBYTE) {
		reg = related(reg, RWHOLE);
		if (nodesign(p) == 1)
			signext(reg);
		else
			clearreg(related(reg, RHIHALF));
	}
	setreg(r, reg);
	setsize(r, regsize(reg));
	return r;
}

static void divisor(DESC *o, BYTE sign)
{
	WORD reg;

	if (dsize(o) == SBYTE) {
		reg = dreg(o);
		reg = related(reg, RWHOLE);
		if (sign == 1)
			signext(reg);
		else
			clearreg(related(reg, RHIHALF));
		setreg(o, reg);
		setsize(o, regsize(reg));
	}
}

/* The quotient in the low, the remainder in the high half. */
static void divres(DESC *o, NODE *p)
{
	WORD reg;

	reg = dreg(o);
	if (nodesub(p) == ZMOD)
		reg = related(reg, RHIHALF);
	else
		reg = related(reg, RLOHALF);
	if (nodesize(p) == SBYTE)
		reg = related(reg, RLOHALF);
	setreg(o, reg);
	setsize(o, regsize(reg));
}

/* An unsigned division by a number with its sign bit set. */
static void udivide(DESC *o1, DESC *o2, NODE *p)
{
	DESC *lo, *hi;
	BYTE size;

	size = dsize(o2);
	lo = newdesc(MREG, size);
	setreg(lo, related(dreg(o1), RLOHALF));
	hi = newdesc(MREG, size);
	setreg(hi, related(dreg(o1), RHIHALF));
	gen2(ITEST, size, o2, NULL);
	gen2(IJR, SNONE, &dccmi, &dimm2);
	gen2(IDIV, size, o1, o2);
	if (nodesub(p) == ZDIV) {
		if (size == SLONG)
			gen2(IJR, SNONE, &dcctrue, &dimm6);
		else
			gen2(IJR, SNONE, &dcctrue, &dimm4);
		gen2(ICP, size, lo, o2);
		if (size == SLONG)
			gen2(IJR, SNONE, &dccult, &dimm2);
		else
			gen2(IJR, SNONE, &dccult, &dimm1);
		gen2(IADD, size, hi, &dimm1);
		gen2(ILD, size, lo, hi);
	} else {
		gen2(IJR, SNONE, &dcctrue, &dimm4);
		gen2(ICP, size, lo, o2);
		gen2(IJR, SNONE, &dccult, &dimm1);
		gen2(ISUB, size, lo, o2);
		gen2(ILD, size, hi, lo);
	}
	freedesc(lo);
	freedesc(hi);
}

static SPEC *divspecs(NODE *p, SPEC *s, SPEC **s2p)
{
	SPEC *s1, *s2;
	BYTE size, dsize, byter;

	size = nodesize(p);
	if (size == SBYTE) {
		byter = 1;
		dsize = SLONG;
	} else {
		byter = sbyter(s);
		dsize = doubled(size);
	}
	s1 = newspec(WREG, size, larger(size, dsize), byter, snot0(s));
	if (size == SBYTE)
		s2 = newspec(WREG, SBYTE, SWORD, 1, 0);
	else if (nodesign(p) == 0)
		s2 = newspec(WREG, size, SNONE, 0, 0);
	else
		s2 = newspec(WSRC, size, SNONE, 0, 0);
	s1 = orderspec(p, s1, s2, &s2);
	*s2p = s2;
	return s1;
}

static NODE *divnum(NODE *p)
{
	if (nodefirst(p) == 1)
		return son(p, 1);
	else
		return son(p, 0);
}

DESC *divide(NODE *p, SPEC *s)
{
	DESC *r, *o2;
	SPEC *s1, *s2;
	BYTE size;
	INTEGER v = 0;
	NODE *q;

	s1 = divspecs(p, s, &s2);
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	pushregs();
	r = divfirst(r, s1, p);
	o2 = eval(son(p, 1), s2);
	popregs();
	r = order4(p, r, s1, o2, s2, &s1, &o2, &s2);
	pushregs();
	usedesc(o2);
	r = dividend(r, s1, p);
	popregs();
	usedesc(r);
	o2 = coerce(o2, s2);
	divisor(o2, nodesign(p));
	size = nodesize(p);
	if (nodesign(p) == 1) {
		if (size == SBYTE)
			size = SWORD;
		gen2(IDIV, size, r, o2);
	} else {
		q = divnum(p);
		if (nodeop(q) == ZLDC) {
			switch (nodesize(p)) {
			case SBYTE:
				v = 1;
				break;
			case SWORD:
				v = S16(nodeval(q));
				break;
			case SLONG:
				v = 1;
				break;
			}
			if (v >= 0) {
				if (size == SBYTE)
					size = SWORD;
				gen2(IDIV, size, r, o2);
			} else {
				udivide(r, o2, p);
			}
		} else {
			udivide(r, o2, p);
		}
	}
	divres(r, p);
	freespec(s1);
	freespec(s2);
	freedesc(o2);
	return r;
}
