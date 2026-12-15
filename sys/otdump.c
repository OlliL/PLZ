/*
 * otdump.c: P.OTDUMP.p (PLZ/SYS): numbers as text
 */
#include "plzsys.h"

BYTE numwid = 4;
BYTE textend = '/';
WORD textmax = 0x64;
static BYTE numbuf[18];

void putdec(BYTE lu, WORD n)
{
	BYTE len;

	numtext(n, numbuf, 0x0A, numwid, &len);
	put(lu, numbuf, len);
}
