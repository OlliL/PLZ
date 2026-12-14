/*
 * xopcode.c: xopcode.p of /bin/as (PLZ/SYS), the overlay of pass 1: the data lines.
 */
#include "pass1.h"

/* A data line: BVAL, WVAL, LVAL (%CC %D6 %D7) and an expression, at the even address for words and longs. */
void datastmt(void)
{
	iputeols();
	switch (slocation) {
	case 0xCC:
		outpc();
		advpc(1);
		iputbyte(0x1D);
		break;
	case 0xD6:
		lc = alignpc(lc, 0x74);
		setlab();
		outpc();
		advpc(2);
		iputbyte(0x1E);
		break;
	case 0xD7:
		lc = alignpc(lc, 0x75);
		setlab();
		outpc();
		advpc(4);
		iputbyte(0x1F);
		break;
	default:
		eolerror(0xE5);
		return;
	}
	advance();
	if (initexpr() != 1)
		as_error(0x70);
	else
		iputopr();
}
