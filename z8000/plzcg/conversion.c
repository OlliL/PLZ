/*
 * conversion.c: Conversion.p (PLZ/SYS): from one type to another
 */
#include "plzcg.h"

static SPEC *cnvspec(BYTE op, SPEC *s)
{
	BYTE size = 0, min = 0, byter = 0;

	switch (op) {
	case ZB2W: case ZB2L: case ZS2I: case ZS2LI:
		size = SBYTE;
		break;
	case ZW2B: case ZW2L: case ZI2S: case ZI2LI:
		size = SWORD;
		break;
	case ZL2B: case ZL2W: case ZLI2S: case ZLI2I:
		size = SLONG;
		break;
	default:
		fatal(65);
		break;
	}
	switch (op) {
	case ZB2W: case ZS2I:
		min = SWORD;
		byter = sbyter(s);
		break;
	case ZB2L: case ZW2L: case ZS2LI: case ZI2LI:
		min = SLONG;
		byter = sbyter(s);
		break;
	case ZL2W: case ZLI2I:
		min = SNONE;
		byter = sbyter(s);
		break;
	case ZW2B: case ZL2B: case ZI2S: case ZLI2S:
		min = SNONE;
		byter = 1;
		break;
	}
	return newspec(WREG, size, larger(smin(s), min), byter, snot0(s));
}

static DESC *cnvreg(BYTE op, DESC *o)
{
	WORD reg;

	reg = dreg(o);
	switch (op) {
	case ZB2W: case ZW2L: case ZS2I: case ZI2LI:
		reg = related(reg, RWHOLE);
		break;
	case ZB2L: case ZS2LI:
		reg = related(reg, RWHOLE);
		reg = related(reg, RWHOLE);
		break;
	case ZW2B: case ZL2W: case ZI2S: case ZLI2I:
		reg = related(reg, RLOHALF);
		break;
	case ZL2B: case ZLI2S:
		reg = related(reg, RLOHALF);
		reg = related(reg, RLOHALF);
		break;
	default:
		fatal(65);
		break;
	}
	setreg(o, reg);
	setsize(o, regsize(reg));
	return o;
}

static void cnvcode(BYTE op, DESC *o)
{
	DESC *o2;
	WORD reg, r;
	BYTE size;

	o2 = newdesc(MREG, SNONE);
	reg = dreg(o);
	if (op == ZB2L) {
		r = related(reg, RLOHALF);
		r = related(r, RHIHALF);
		setreg(o2, r);
		setsize(o2, SBYTE);
		gen2(IXOR, SBYTE, o2, o2);
	}
	switch (op) {
	case ZB2W: case ZB2L: case ZW2L:
		r = related(reg, RHIHALF);
		setreg(o2, r);
		setsize(o2, regsize(r));
		gen2(IXOR, regsize(r), o2, o2);
		break;
	}
	if (op == ZS2LI) {
		r = related(reg, RLOHALF);
		size = SBYTE;
		setreg(o2, r);
		setsize(o2, SWORD);
		gen2(IEXTS, size, o2, NULL);
	}
	switch (op) {
	case ZS2I: case ZS2LI: case ZI2LI:
		setreg(o2, reg);
		setsize(o2, regsize(reg));
		size = regsize(related(reg, RHIHALF));
		gen2(IEXTS, size, o2, NULL);
		break;
	}
	freedesc(o2);
}

DESC *convert(NODE *p, SPEC *s)
{
	DESC *r;
	SPEC *s1;
	BYTE op;

	op = nodesub(p);
	if (op == ZB2S || op == ZS2B) {
		r = eval(son(p, 0), s);
	} else {
		s1 = cnvspec(op, s);
		pushregs();
		r = eval(son(p, 0), s1);
		popregs();
		r = coerce(r, s1);
		r = cnvreg(op, r);
		cnvcode(op, r);
		freespec(s1);
	}
	return r;
}

BYTE findrange(BYTE pre, BYTE b)
{
	BYTE k;

	if (pre == 0x3E)
		k = 0x17;
	else
		k = 0;
	while (ranges[k].hi < b)
		k++;
	if (ranges[k].lo > b)
		k = 0x27;
	return k;
}
