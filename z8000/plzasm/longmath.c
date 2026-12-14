/*
 * longmath.c: longmath.p of /bin/as (PLZ/SYS): the LONG arithmetic of the expressions, operands and result by
 * pointer: - NOT + - * / MOD AND OR XOR, the relations (TRUE %FF, FALSE 0), the shifts. A long is two words,
 * the high one first (LW of the sources: the operands are often two WORD variables side by side).
 *
 * The divisions: plzcg compiled the original's ldiv and lmod for a divisor of 2^31 or more wrong (a / b was a for
 * a < b); here the quotient is 1 or 0 there and the rest a - b or a. A divisor of 0 keeps the values of the
 * original: a / 0 is a, a MOD 0 is 0 (DIVL by 0 leaves the registers as they are). The shifts are logical over 32
 * bits: x for a count of 0, 0 for a count of 32 or more (the original: 0 in pass 1 for a count of 0, a loop as long
 * as the count, x unchanged or 0 from 32 on).
 */
#include "plzasm.h"

static LONG lw(const WORD *p) { return (LONG)p[0] << 16 | p[1]; }
static void slw(WORD *p, LONG v) { p[0] = (WORD)(v >> 16); p[1] = (WORD)v; }

/* a / b and a MOD b (above) */
static LONG divq(LONG a, LONG b)
{
	if (b & 0x80000000)
		return a >= b ? 1 : 0;
	if (b == 0)
		return a;
	return a / b;
}

static LONG divr(LONG a, LONG b)
{
	if (b & 0x80000000)
		return a >= b ? a - b : a;
	if (b == 0)
		return 0;
	return a % b;
}

static LONG_INTEGER tmp;

void lneg(WORD *a, WORD *r) { slw(r, (LONG)0 - lw(a)); }
void lnot(WORD *a, WORD *r) { slw(r, ~lw(a)); }
void ladd(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) + lw(b)); }
void lsub(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) - lw(b)); }
void lmul(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) * lw(b)); }
void as_ldiv(WORD *a, WORD *b, WORD *r) { slw(r, divq(lw(a), lw(b))); }
void lmod(WORD *a, WORD *b, WORD *r) { slw(r, divr(lw(a), lw(b))); }
void land(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) & lw(b)); }
void lor(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) | lw(b)); }
void lxor(WORD *a, WORD *b, WORD *r) { slw(r, lw(a) ^ lw(b)); }
BYTE leq(WORD *a, WORD *b) { return lw(a) == lw(b) ? TRUE : FALSE; }
BYTE lne(WORD *a, WORD *b) { return lw(a) != lw(b) ? TRUE : FALSE; }
BYTE llt(WORD *a, WORD *b) { return lw(a) < lw(b) ? TRUE : FALSE; }
BYTE lle(WORD *a, WORD *b) { return lw(a) <= lw(b) ? TRUE : FALSE; }
BYTE lgt(WORD *a, WORD *b) { return lw(a) > lw(b) ? TRUE : FALSE; }
BYTE lge(WORD *a, WORD *b) { return lw(a) >= lw(b) ? TRUE : FALSE; }

/* r := a shifted right by n (left for n < 0), logical over 32 bits: a for n = 0, 0 for |n| >= 32. */
void lshr(WORD *a, WORD *n, WORD *r)
{
	LONG_INTEGER sn = (LONG_INTEGER)lw(n);
	LONG absn = sn < 0 ? (LONG)0 - (LONG)sn : (LONG)sn;

	if (absn >= 32)
		slw(r, 0);
	else if (sn > 0)
		slw(r, lw(a) >> absn);
	else
		slw(r, lw(a) << absn);
}

/* r := a shifted left by n (lshr by -n). */
void lshl(WORD *a, WORD *n, WORD *r)
{
	WORD t[2];

	slw(t, (LONG)0 - lw(n));
	tmp = (LONG_INTEGER)lw(t);
	lshr(a, t, r);
}
