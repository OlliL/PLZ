/*
 * iolevel3.c: IO.Level3.p (PLZ/SYS): numbers and texts
 */
#include "plzcg.h"

void putdec(BYTE lu, WORD n)
{
	if (n > 9)
		putdec(lu, n / 0x0A);
	putch(lu, (BYTE)(n % 0x0A) + 0x30);
}

void puthex(BYTE lu, WORD n)
{
	if (n > 0x0F)
		puthex(lu, n / 0x10);
	n &= 0x0F;
	if (n < 0x0A)
		putch(lu, (BYTE)n + 0x30);
	else
		putch(lu, (BYTE)(n - 0x0A) + 0x41);
}

void putdecw(BYTE lu, WORD n, BYTE width)
{
	if (width != 0) {
		if (n > 9)
			putdecw(lu, n / 0x0A, width - 1);
		else
			blanks(lu, width - 1);
		putch(lu, (BYTE)(n % 0x0A) + 0x30);
	}
}

void puthexw(BYTE lu, WORD n, BYTE width)
{
	if (width != 0) {
		if (n > 0x0F)
			puthexw(lu, n / 0x10, width - 1);
		else
			blanks(lu, width - 1);
		n &= 0x0F;
		if (n < 0x0A)
			putch(lu, (BYTE)n + 0x30);
		else
			putch(lu, (BYTE)(n - 0x0A) + 0x41);
	}
}

void putstr(BYTE lu, const BYTE *p)
{
	while (*p != 0) {
		putch(lu, *p);
		p++;
	}
}

static void hexbytes(BYTE lu, WORD n, BYTE k)
{
	if (k > 1)
		hexbytes(lu, n / 0x100, k - 1);
	puthex(lu, (BYTE)n / 0x10);
	puthex(lu, (BYTE)n & 0x0F);
}

void puthex4(BYTE lu, WORD n)
{
	hexbytes(lu, n, 2);
}
