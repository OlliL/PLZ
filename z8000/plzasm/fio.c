/*
 * fio.c: fio.p of /bin/as (PLZ/SYS): put a byte, a string, a field of width characters (stars when it does not
 * fit), a number in decimal or hex; the result code of the last output.
 */
#include "plzasm.h"

BYTE prc = 0x80;
WORD pcnt = 0;
BYTE width = 7;
static BYTE stars[] = "******************";
static BYTE blank = ' ';
static BYTE numbuf[19];

/* The return code of the last output of this module. */
BYTE getrc(void)
{
	return prc;
}

/* Writes the character c to the unit lu. */
void putch(BYTE lu, BYTE c)
{
	pcnt = put(lu, &c, 1, &prc);
}

/* Writes n bytes to the unit lu. */
void putstr(BYTE lu, BYTE *p, WORD n)
{
	pcnt = put(lu, p, n, &prc);
}

/* Writes the n characters at p right-aligned in width (stars when they do not fit; no padding for width 0). */
void putf(BYTE lu, BYTE *p, BYTE n)
{
	BYTE i;

	if (width == 0)
		pcnt = put(lu, p, n, &prc);
	else if (n > width)
		pcnt = put(lu, &stars[0], width, &prc);
	else {
		i = width;
		for (;;) {
			if (i <= n)
				break;
			pcnt = put(lu, &blank, 1, &prc);
			i -= 1;
		}
		pcnt = put(lu, p, n, &prc);
	}
}

/* The digits of n in the radix base (unsigned): returns their start in numbuf, their number in *len. */
static BYTE *convert(WORD n, BYTE base, BYTE *len)
{
	BYTE d;
	WORD b = base;
	BYTE *p = &numbuf[18];

	*len = 0;
	if (b > 1) {
		for (;;) {
			d = (BYTE)(n % b);
			if (d >= 10)
				d += 0x37;
			else
				d += 0x30;
			*p = d;
			*len += 1;
			n = n / b;
			if (n == 0)
				break;
			p--;
		}
	}
	return p;
}

/* Writes v in decimal, with - when negative. */
void putdec(BYTE lu, INTEGER v)
{
	BYTE *p, len;
	WORD a = v < 0 ? (WORD)-(WORD)v : (WORD)v; /* WORD ABS v: -32768 stays 32768 */

	p = convert(a, 10, &len);
	if (v < 0) {
		p--;
		*p = '-';
		len += 1;
	}
	putf(lu, p, len);
}

/* Writes v in hexadecimal. */
void puthex(BYTE lu, WORD v)
{
	BYTE *p, len;

	p = convert(v, 16, &len);
	putf(lu, p, len);
}
