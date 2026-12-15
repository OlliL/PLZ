/*
 * clearreg.c: ClearReg.p (PLZ/SYS): a register to 0, the sign into it, its use for a value
 */
#include "plzcg.h"

void clearreg(WORD reg)
{
	DESC *o = NULL;

	if (reg == 0)
		fatal(46);
	switch (regsize(reg)) {
	case SBYTE:
		o = newdesc(MREG, SBYTE);
		setreg(o, reg);
		gen2(IXOR, SBYTE, o, o);
		break;
	case SWORD:
		o = newdesc(MREG, SWORD);
		setreg(o, reg);
		gen2(IXOR, SWORD, o, o);
		break;
	case SLONG:
		o = newdesc(MREG, SLONG);
		setreg(o, related(reg, RHIHALF));
		gen2(IXOR, SWORD, o, o);
		setreg(o, related(reg, RLOHALF));
		gen2(IXOR, SWORD, o, o);
		break;
	}
	freedesc(o);
}

void signext(WORD reg)
{
	DESC *o = NULL;

	if (reg == 0)
		fatal(47);
	switch (regsize(reg)) {
	case SWORD:
		o = newdesc(MREG, SWORD);
		setreg(o, reg);
		gen2(IEXTS, SBYTE, o, NULL);
		break;
	case SLONG:
		o = newdesc(MREG, SLONG);
		setreg(o, reg);
		gen2(IEXTS, SWORD, o, NULL);
		break;
	case SQUAD:
		o = newdesc(MREG, SQUAD);
		setreg(o, related(reg, RHIHALF));
		gen2(IEXTS, SLONG, o, NULL);
		break;
	default:
		fatal(48);
		break;
	}
	freedesc(o);
}

/* R0 .. R7: their halves are registers. */
static BYTE hasbytes(WORD reg)
{
	BYTE yes, grp;

	yes = 0;
	if (reg != 0) {
		grp = (BYTE)(reg / 0x100);
		if (grp < 2)
			yes = 1;
	}
	return yes;
}

/* The register or a larger one that holds it is what s asks for. */
BYTE fits(WORD reg, SPEC *s)
{
	BYTE yes, size, min;

	yes = 0;
	if (reg != 0 && (sbyter(s) != 1 || hasbytes(reg) != 0) && (snot0(s) != 1 || regnum(reg) != 0)) {
		size = regsize(reg);
		min = smin(s);
		while (size < min) {
			reg = related(reg, RHIGH);
			reg = related(reg, RWHOLE);
			size = regsize(reg);
			if (reg == 0)
				return yes;
		}
		yes = 1;
	}
	return yes;
}
