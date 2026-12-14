/*
 * noncom.c: noncom.p of /bin/as (PLZ/SYS), the overlay of pass 1: the alignment of the location counter (needalign,
 * alignpc), the signature of the intermediate file (putsig).
 */
#include "pass1.h"

static BYTE s8k2[] = "s8k2,\r";

/* Whether the type x (aliases followed) needs an even address: the kinds %74 %75 %77. */
BYTE needalign(WORD x)
{
	switch (findbasetype(x)) {
	case 0x74: case 0x75: case 0x77:
		return TRUE;
	}
	return FALSE;
}

/* The address a made even when the type b needs it (needalign). */
WORD alignpc(WORD a, WORD b)
{
	WORD r = a;

	if ((a & 1) != 0 && needalign(b) != 0)
		r += 1;
	return r;
}

/* Writes the signature of the intermediate file (s8k2: SIZEOF s8k2 - 2, the first five bytes). */
void putsig(BYTE lu)
{
	BYTE r;

	(void)put(lu, &s8k2[0], 7 - 2, &r);
}
