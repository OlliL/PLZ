/*
 * regmap.c: RegMap.p (PLZ/SYS): the registers in use; a register code has the group (0: R0 .. R3) in its upper and
 * the place in the group in its lower byte
 */
#include "plzcg.h"

static BYTE taken[21][4]; /* the registers in use: a byte for each group of four, a stack of 21 levels */
static BYTE level;
static BYTE noted[4]; /* the registers with a note (RegNote.p) */
/* the bits by the register code (the lower byte): 1, 3 ... RLn, RHn, 2 Rn, 4 RRn, 8 RQn */
static BYTE bitsofreg[16] = {
	0, 2, 3, 1, 0x0F, 8, 0x0C, 4, 0xFF, 0x20, 0x30, 0x10, 0xF0, 0x80, 0xC0, 0x40
};
/* other registers of a code: by RHIGH .. RLOHALF */
static BYTE regrel[80] = {
	0, 3, 0, 0, 0, 7, 2, 0, 0, 0x0B, 0, 0, 4, 0x0F, 0x0A, 0, 0, 0, 6, 1, 0x0C, 0, 0, 5, 0, 0, 0x0E, 9, 0,
	0, 0, 0x0D, 0, 2, 4, 2, 8, 6, 4, 6, 0, 0x0A, 0x0C, 0x0A, 8, 0x0E, 0x0C, 0x0E, 0, 0, 3, 0, 2, 0, 7, 0,
	4, 0, 0x0B, 0, 0x0A, 0, 0x0F, 0, 0, 0, 1, 0, 6, 0, 5, 0, 0x0C, 0, 9, 0, 0x0E, 0, 0x0D, 0
};
static BYTE regsizes[16] = { 0, 1, 3, 1, 7, 1, 3, 1, 0x0F, 1, 3, 1, 7, 1, 3, 1 };
static BYTE regnums[16] = { 0, 8, 0, 0, 0, 9, 1, 1, 0, 0x0A, 2, 2, 2, 0x0B, 3, 3 };
static WORD bytetab[16] = { 0, 0x202, 0, 2, 0, 0x206, 0, 6, 0, 0x20A, 0, 0x0A, 0, 0x20E, 0, 0x0E };

void pushregs(void)
{
	if (level >= 0x14)
		fatal(151);
	level++;
	taken[level][0] = taken[(BYTE)(level - 1)][0];
	taken[level][1] = taken[(BYTE)(level - 1)][1];
	taken[level][2] = taken[(BYTE)(level - 1)][2];
	taken[level][3] = taken[(BYTE)(level - 1)][3];
}

void popregs(void)
{
	if (level > 0)
		level--;
	else
		fatal(152);
}

void newregs(void)
{
	if (level >= 0x14)
		fatal(151);
	level++;
	taken[level][0] = taken[0][0];
	taken[level][1] = taken[0][1];
	taken[level][2] = taken[0][2];
	taken[level][3] = taken[0][3];
}

BYTE noregs(void)
{
	if (taken[level][0] == taken[0][0] && taken[level][1] == taken[0][1] && taken[level][2] ==
	    taken[0][2] && taken[level][3] == taken[0][3])
		return 1;
	else
		return 0;
}

void initregs(void)
{
	level = 0;
	taken[0][0] = 0;
	taken[0][1] = 0;
	taken[0][2] = 0;
	if (segment == 1)
		taken[0][3] = (BYTE)(0x0F - 0x10);
	else
		taken[0][3] = 0x30 + 0xC0;
	noted[0] = 0;
	noted[1] = 0;
	noted[2] = 0;
	noted[3] = 0;
}

void clearnote(void)
{
	noted[0] = 0;
	noted[1] = 0;
	noted[2] = 0;
	noted[3] = 0;
}

static WORD regloop(BYTE size, BYTE byter, BYTE not0, WORD *stepp, WORD *grpp, BYTE *maskp)
{
	WORD first = 0, step = 0, grp;
	BYTE mask;

	switch (size) {
	case SBYTE:
		first = 0x0F;
		step = 2;
		break;
	case SWORD:
		first = 0x0E;
		step = 4;
		break;
	case SLONG:
		first = 0x0C;
		step = 8;
		break;
	case SQUAD:
		first = 8;
		step = 8;
		break;
	}
	if (byter == 1)
		grp = 1;
	else
		grp = 3;
	if (not0 == 1)
		mask = 3;
	else
		mask = 0;
	*stepp = step;
	*grpp = grp;
	*maskp = mask;
	return first;
}

/* A free register; the first time one without a note. */
WORD findreg(BYTE size, BYTE byter, BYTE not0)
{
	WORD reg, first = 0, step, grp;
	BYTE mask, m, pass;

	pass = 1;
	for (;;) {
		first = regloop(size, byter, not0, &step, &grp, &mask);
		for (;;) {
			reg = first;
			m = taken[level][grp];
			if (grp == 0)
				m |= mask;
			if (pass == 1)
				m = noted[grp] | m;
			while (S16(reg) > 0) {
				if ((bitsofreg[reg] & m) == 0) {
					reg += grp * 0x100;
					return reg;
				}
				reg -= step;
			}
			if (grp <= 0)
				break;
			grp--;
		}
		if (pass != 1)
			break;
		pass = 0;
	}
	reg = 0;
	return reg;
}

BYTE isfreereg(WORD reg)
{
	BYTE grp, k;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	if ((taken[level][grp] & bitsofreg[k]) == 0)
		return 1;
	else
		return 0;
}

void usereg(WORD reg, BYTE outer)
{
	BYTE grp, k, n;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	n = level;
	if (outer == 1)
		n--;
	taken[n][grp] |= bitsofreg[k];
}

void markproc(WORD reg)
{
	BYTE grp;

	grp = (BYTE)(reg / 0x100);
	if (grp == 2 || grp == 3)
		regsused[procno] = 1;
}

void freereg(WORD reg)
{
	BYTE grp, k;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	taken[level][grp] &= ~bitsofreg[k];
}

void notereg(WORD reg)
{
	BYTE grp, k;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	noted[grp] |= bitsofreg[k];
}

void unnote(WORD reg)
{
	BYTE grp, k;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	noted[grp] &= ~bitsofreg[k];
}

WORD related(WORD reg, BYTE rel)
{
	WORD r, grp;
	BYTE k;

	grp = reg & 0xFF00;
	k = (BYTE)reg;
	r = regrel[(BYTE)(k + rel)];
	if (r != 0)
		r += grp;
	return r;
}

BYTE regsize(WORD reg)
{
	BYTE k;

	k = (BYTE)reg;
	return regsizes[k];
}

BYTE regnum(WORD reg)
{
	BYTE grp, k;

	grp = (BYTE)(reg / 0x100);
	k = (BYTE)reg;
	return regnums[k] + 4 * grp;
}

BYTE sharebits(WORD r1, WORD r2)
{
	BYTE yes, g1, g2, k1, k2;

	yes = 0;
	g1 = (BYTE)(r1 / 0x100);
	g2 = (BYTE)(r2 / 0x100);
	if (g1 == g2) {
		k1 = (BYTE)r1;
		k2 = (BYTE)r2;
		if ((bitsofreg[k1] & bitsofreg[k2]) != 0)
			yes = 1;
	}
	return yes;
}

WORD bytereg(WORD n)
{
	WORD reg;
	BYTE k, grp;

	k = (BYTE)n;
	grp = (BYTE)(n / 0x100);
	reg = bytetab[k];
	reg += grp * 0x100;
	return reg;
}

BYTE ishigh(WORD reg)
{
	BYTE yes, k;

	yes = 0;
	k = (BYTE)reg;
	k -= k / 4 * 4;
	if (k == 3)
		yes = 1;
	return yes;
}
