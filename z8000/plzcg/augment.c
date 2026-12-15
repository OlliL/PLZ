/*
 * augment.c: Augment.p (PLZ/SYS): the registers of an operand; the registers saved around a call
 */
#include "plzcg.h"

static BYTE tsave1[] = "SavePair calls DescC\r\000";
static BYTE tsave2[] = "SavePair calls DescC\r\000";
static BYTE tsave3[] = "SavePair calls DescC\r\000";
static BYTE trest1[] = "RestorePair calls DescC\r\000";
static BYTE trest2[] = "RestorePair calls DescC\r\000";
static BYTE trest3[] = "RestorePair calls DescC\r\000\000";

void putend(void)
{
	puttb(0xFD);
}

void putstart(void)
{
	puttb(segment);
}

/* The registers of o are taken. */
void usedesc(DESC *o)
{
	if (o != NULL) {
		if (dmode(o) == MREG)
			usereg(dreg(o), 0);
		if (dmode(o) == MX || dmode(o) == MBX)
			usereg(dindex(o), 0);
		switch (dmode(o)) {
		case MIR: case MBA: case MBX:
			usereg(dbase(o), 0);
			break;
		}
	}
}

/* PUSH of those in use. */
static void savepair(WORD r)
{
	WORD hi, lo;
	DESC *o = NULL;

	hi = related(r, RHIHALF);
	lo = related(r, RLOHALF);
	switch ((BYTE)(isfreereg(hi) + isfreereg(lo) * 2)) {
	case 0:
		if (optdebug == 1)
			putstr(LUTTY, tsave1);
		o = newdesc(MREG, SLONG);
		setreg(o, r);
		gen2(IPUSH, SLONG, &dstack, o);
		adddepth(4);
		break;
	case 1:
		if (optdebug == 1)
			putstr(LUTTY, tsave2);
		o = newdesc(MREG, SWORD);
		setreg(o, lo);
		gen2(IPUSH, SWORD, &dstack, o);
		adddepth(2);
		break;
	case 2:
		if (optdebug == 1)
			putstr(LUTTY, tsave3);
		o = newdesc(MREG, SWORD);
		setreg(o, hi);
		gen2(IPUSH, SWORD, &dstack, o);
		adddepth(2);
		break;
	case 3:
		o = NULL;
		break;
	}
	freedesc(o);
}

static void restpair(WORD r)
{
	WORD hi, lo;
	DESC *o = NULL;

	hi = related(r, RHIHALF);
	lo = related(r, RLOHALF);
	switch ((BYTE)(isfreereg(hi) + isfreereg(lo) * 2)) {
	case 0:
		if (optdebug == 1)
			putstr(LUTTY, trest1);
		o = newdesc(MREG, SLONG);
		setreg(o, r);
		gen2(IPOP, SLONG, o, &dstack);
		adddepth(-4);
		break;
	case 1:
		if (optdebug == 1)
			putstr(LUTTY, trest2);
		o = newdesc(MREG, SWORD);
		setreg(o, lo);
		gen2(IPOP, SWORD, o, &dstack);
		adddepth(-2);
		break;
	case 2:
		if (optdebug == 1)
			putstr(LUTTY, trest3);
		o = newdesc(MREG, SWORD);
		setreg(o, hi);
		gen2(IPOP, SWORD, o, &dstack);
		adddepth(-2);
		break;
	case 3:
		o = NULL;
		break;
	}
	freedesc(o);
}

/* R0 .. R11 in use onto the stack. */
void saveregs(void)
{
	WORD r;

	r = 8;
	for (;;) {
		if (isfreereg(r) == 0) {
			savepair(related(r, RHIHALF));
			savepair(related(r, RLOHALF));
		}
		if (r == 0x208)
			break;
		r += 0x100;
	}
	if (segment == 0)
		savepair(related(0x308, RHIHALF));
	newregs();
}

/* The result o of the call out of the way, the registers back. */
DESC *restregs(SPEC *s, DESC *o)
{
	DESC *r;
	WORD g;
	SPEC *s2;

	popregs();
	if (noregs() == 1) {
		r = o;
	} else {
		s2 = newspec(WREG, ssize(s), smin(s), sbyter(s), snot0(s));
		if (dmode(o) != MREG) {
			pushregs();
			r = coerce(o, s2);
			popregs();
		} else {
			r = o;
		}
		if (segment == 0)
			restpair(related(0x308, RHIHALF));
		g = 0x208;
		for (;;) {
			if (isfreereg(g) == 0) {
				restpair(related(g, RLOHALF));
				restpair(related(g, RHIHALF));
			}
			if (g == 8)
				break;
			g -= 0x100;
		}
		freespec(s2);
	}
	return r;
}
