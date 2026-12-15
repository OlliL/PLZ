/*
 * binop.c: Binop.p (PLZ/SYS): operators with two operands, ABS, NEG, NOT
 */
#include "plzcg.h"

static BYTE binopinst(BYTE op)
{
	BYTE r = 0;

	switch (op) {
	case ZADD:
		r = IADD;
		break;
	case ZSUB:
		r = ISUB;
		break;
	case ZAND:
		r = IAND;
		break;
	case ZIOR:
		r = IOR;
		break;
	case ZXOR:
		r = IXOR;
		break;
	default:
		fatal(35);
		break;
	}
	return r;
}

/* AND, OR, XOR of LONG: in two halves. */
static BYTE islogl(NODE *p)
{
	BYTE yes;

	yes = 0;
	if (nodesize(p) == SLONG) {
		switch (nodesub(p)) {
		case ZAND: case ZIOR: case ZXOR:
			yes = 1;
			break;
		}
	}
	return yes;
}

static void twice(BYTE op, DESC *o1, DESC *o2)
{
	DESC *p1, *p2;

	p1 = newdesc(MREG, SWORD);
	p2 = newdesc(MREG, SWORD);
	setreg(p1, related(dreg(o1), RLOHALF));
	setreg(p2, related(dreg(o2), RLOHALF));
	gen2(op, SWORD, p1, p2);
	setreg(p1, related(dreg(o1), RHIHALF));
	setreg(p2, related(dreg(o2), RHIHALF));
	gen2(op, SWORD, p1, p2);
	freedesc(p1);
	freedesc(p2);
}

static SPEC *binspecs(NODE *p, SPEC *s, SPEC **s2p)
{
	SPEC *s1, *s2;

	s1 = newspec(WREG, nodesize(p), smin(s), sbyter(s), snot0(s));
	if (islogl(p) == 1)
		s2 = newspec(WREG, nodesize(p), SNONE, 0, 0);
	else
		s2 = newspec(WSRC, nodesize(p), SNONE, 0, 0);
	s1 = orderspec(p, s1, s2, &s2);
	*s2p = s2;
	return s1;
}

DESC *binary(NODE *p, SPEC *s)
{
	DESC *r = NULL, *o2;
	SPEC *s1, *s2;

	s1 = binspecs(p, s, &s2);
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
	if (islogl(p) == 1)
		twice(binopinst(nodesub(p)), r, o2);
	else
		gen2(binopinst(nodesub(p)), nodesize(p), r, o2);
	freespec(s1);
	freespec(s2);
	freedesc(o2);
	return r;
}

/* ZKCUF. */
DESC *uneg(NODE *p, SPEC *s)
{
	DESC *r;
	SPEC *s1;
	WORD reg;

	s1 = newspec(WREG, adrsize, smin(s), 1, snot0(s));
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	r = coerce(r, s1);
	reg = dreg(r);
	reg = related(reg, RHIHALF);
	reg = related(reg, RLOHALF);
	clearreg(reg);
	freespec(s1);
	return r;
}

static BYTE uopinst(BYTE op)
{
	BYTE r = 0;

	switch (op) {
	case ZNEG:
		r = INEG;
		break;
	case ZNOT:
		r = ICOM;
		break;
	default:
		fatal(36);
		break;
	}
	return r;
}

DESC *unary(NODE *p, SPEC *s)
{
	DESC *r = NULL, *o2;
	SPEC *s1;
	BYTE size, op;

	size = nodesize(p);
	s1 = newspec(WREG, size, smin(s), sbyter(s), snot0(s));
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	r = coerce(r, s1);
	if (size == SLONG) {
		o2 = newdesc(MREG, SWORD);
		setreg(o2, related(dreg(r), RHIHALF));
	} else {
		o2 = r;
	}
	op = nodesub(p);
	if (op == ZABS) {
		switch (size) {
		case SBYTE:
			gen2(IBIT, SBYTE, o2, &dimm7);
			break;
		case SWORD: case SLONG:
			gen2(IBIT, SWORD, o2, &dimm15);
			break;
		}
		if (size == SLONG) {
			gen2(IJR, SNONE, &dcceq, &dimm4);
		} else {
			gen2(IJR, SNONE, &dcceq, &dimm1);
			op = ZNEG;
		}
	}
	switch (size) {
	case SBYTE: case SWORD:
		gen2(uopinst(op), size, o2, NULL);
		break;
	case SLONG:
		switch (op) {
		case ZNOT:
			gen2(ICOM, SWORD, o2, NULL);
			setreg(o2, related(dreg(o2), RLOW));
			gen2(ICOM, SWORD, o2, NULL);
			freedesc(o2);
			break;
		case ZNEG:
			pushregs();
			usedesc(r);
			freedesc(o2);
			o2 = regdesc(s1);
			clearreg(dreg(o2));
			gen2(ISUB, SLONG, o2, r);
			popregs();
			freedesc(r);
			r = o2;
			break;
		case ZABS:
			pushregs();
			usedesc(r);
			freedesc(o2);
			o2 = regdesc(s1);
			clearreg(dreg(o2));
			gen2(ISUB, SLONG, o2, r);
			gen2(ILD, SLONG, r, o2);
			popregs();
			freedesc(o2);
			break;
		}
		break;
	}
	freespec(s1);
	return r;
}
