/*
 * p2jpr.c: p2jpr.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the opcode of an open jump (record %27): long (JP %B8 or
 * %B5, CALL %27; the section grows: sectab.i) or short (JR %BB or %BA, CALR %29), as pass 1 decided.
 */
#include "pass2.h"

WORD transjprinst(void)
{
	WORD r = getifileword(), p;
	BYTE c = getifilebyte();

	p = symaddr(r);
	if ((S_ATTR(p) & 0x80) != 0) {
		p = symaddr(S_VHI(p));
		sectab[currentsection].i = (WORD)(sectab[currentsection].i +
						  (WORD)(BYTE)(longtable[S_GRP(p)] - shorttable[S_GRP(p)]));
		if (S_ATTR(p) == 0xDA)
			r = c == 1 ? 0xB8 : 0xB5;
		else
			r = 0x27;
	} else {
		p = symaddr(S_VHI(p));
		if (S_ATTR(p) == 0xDA)
			r = c == 1 ? 0xBB : 0xBA;
		else
			r = 0x29;
	}
	return r;
}
