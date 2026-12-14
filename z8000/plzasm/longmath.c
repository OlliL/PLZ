/*
 * longmath.c: longmath.p of /bin/as (PLZ/SYS): the LONG arithmetic of the expressions, operands and result by
 * pointer: - NOT + - * / MOD AND OR XOR, the relations (TRUE %FF, FALSE 0), the shifts.
 *
 * The divisions (ldiv, lmod, lshr) are compiled by plzcg as DIVL of 0:a by b for b >= 0, and for b >= 2^31 as a
 * compare: plzcg jumps there into the middle of `addl rr8,#1` (its last word %0001 is taken as `addb rh1,#..`,
 * which swallows the following `ldl rr10,rr8`), so a / b is 1 for a >= b and a itself for a < b (the right
 * value would be 0). DIVL by 0 and a quotient that does not fit 31 bits leave the registers as they are: the
 * quotient is a, the remainder 0 (the Z8000 emulator of the P8000 project, the oracle). Measured 2026-12-14 with
 * CONSTANT expressions: 7/0 = 7, 7 MOD 0 = 0, 100/%FFFFFFFF = 100, %80000000/%FFFFFFFF = %80000000,
 * %80000000/1 = %80000000, %FFFFFFFF/3 = %55555555.
 */
#include "plzasm.h"

/* a / b and a MOD b as the code of plzcg computes them (above) */
static LONG divq(LONG a, LONG b)
{
	if (b & 0x80000000)
		return a < b ? a : 1;
	if (b == 0)
		return a;
	return a / b; /* the overflow (b = 1, a >= 2^31) leaves a: the same */
}

static LONG divr(LONG a, LONG b)
{
	if (b & 0x80000000)
		return a < b ? a : a - b;
	if (b == 0)
		return 0;
	return a % b;
}

static LONG_INTEGER ret_byte; /* RET_BYTE of the module (INTERNAL) */
static LONG pow2;
static LONG_INTEGER tmp;

void lneg(LONG *a, LONG *r) { *r = (LONG)0 - *a; }
void lnot(LONG *a, LONG *r) { *r = ~*a; }
void ladd(LONG *a, LONG *b, LONG *r) { *r = *a + *b; }
void lsub(LONG *a, LONG *b, LONG *r) { *r = *a - *b; }
void lmul(LONG *a, LONG *b, LONG *r) { *r = *a * *b; }

void as_ldiv(LONG *a, LONG *b, LONG *r) { *r = divq(*a, *b); }
void lmod(LONG *a, LONG *b, LONG *r) { *r = divr(*a, *b); }

void land(LONG *a, LONG *b, LONG *r) { *r = *a & *b; }
void lor(LONG *a, LONG *b, LONG *r) { *r = *a | *b; }
void lxor(LONG *a, LONG *b, LONG *r) { *r = *a ^ *b; }
BYTE leq(LONG *a, LONG *b) { return *a == *b ? TRUE : FALSE; }
BYTE lne(LONG *a, LONG *b) { return *a != *b ? TRUE : FALSE; }
BYTE llt(LONG *a, LONG *b) { return *a < *b ? TRUE : FALSE; }
BYTE lle(LONG *a, LONG *b) { return *a <= *b ? TRUE : FALSE; }
BYTE lgt(LONG *a, LONG *b) { return *a > *b ? TRUE : FALSE; }
BYTE lge(LONG *a, LONG *b) { return *a >= *b ? TRUE : FALSE; }

/* r := a shifted right by n (left for n < 0) through a power of 2. For n = 0 r is not written (the caller then
   has 0: a quirk of the original). The power 2^|n| is counted up: for |n| >= 32 it is 0 (a / 0 is a, a * 0 is 0),
   for |n| = 31 it is 2^31 (a / 2^31 is a for a < 2^31, else 1: divq). */
void lshr(LONG *a, LONG *n, LONG *r)
{
	LONG_INTEGER sn = (LONG_INTEGER)*n;
	LONG absn = sn < 0 ? (LONG)0 - (LONG)sn : (LONG)sn;

	if (sn != 0) {
		/* the loop of the original: pow doubles ret_byte times, ret_byte up to ABS n */
		ret_byte = 0;
		pow2 = 1;
		for (;;) {
			pow2 = pow2 * 2;
			ret_byte = (LONG_INTEGER)((LONG)ret_byte + 1);
			if (absn == (LONG)ret_byte)
				break;
			if (pow2 == 0) { /* from here on pow stays 0: the end of the loop gives the same (for |n| up to 2^31) */
				ret_byte = (LONG_INTEGER)absn;
				break;
			}
		}
		if (sn > 0)
			*r = divq(*a, pow2);
		else
			*r = *a * pow2;
	}
}

/* r := a shifted left by n (lshr by -n). */
void lshl(LONG *a, LONG *n, LONG *r)
{
	tmp = (LONG_INTEGER)((LONG)0 - *n);
	lshr(a, (LONG *)&tmp, r);
}
