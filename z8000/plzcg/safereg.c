/*
 * safereg.c: SafeReg.p (PLZ/SYS): the registers R8 to R13 in the frame
 */
#include "plzcg.h"

/* load 0: back. */
void saveframe(BYTE load)
{
	DESC *o1, *o2, *o3;

	o1 = &dsaved;
	setreg(o1, 0x202);
	o2 = newdesc(MX, SNONE);
	settag(o2, TFRAME, (WORD)-0x0C);
	setindex(o2, regfpo);
	o3 = &dconst;
	setval(o3, 5);
	if (load == 0)
		gen4raw(ILDM, SNONE, o1, o2, o3, NULL);
	else
		gen4raw(ISTMS, SNONE, o2, o1, o3, NULL);
	freedesc(o2);
}
