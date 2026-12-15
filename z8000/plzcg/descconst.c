/*
 * descconst.c: Desc.Const.p (PLZ/SYS): descriptors used everywhere
 */
#include "plzcg.h"

static DESC dtos = { 1, 3, 0, 0, 0, 0, 0, 0, 0, 0 }; /* the value on top of the stack: @SP */
DESC dframe = { 1, 8, 0, 0, 0, 0, 0, 0, 0, 0 }; /* mode MSTK with the frame pointer as its base */
DESC dsaved = { 0, 2, 0, 0, 0, 0, 0, 0, 0, 0 }; /* R8, the first register saved in the frame */
DESC dspoff = { 0, 2, 3, 0, 0, 0, 0, 0, 0, 0 }; /* the offset half of the stack pointer */
DESC dstack = { 1, 8, 0, 0, 0, 0, 0, 0, 0, 0 }; /* the operand of PUSH and POP */
DESC dsp = { 0, 2, 0, 0, 0, 0, 0, 0, 0, 0 }; /* the stack pointer */
DESC dresult = { 1, 8, 0, 0, 0, 0, 0, 0, 0, 0 }; /* a result on the stack */
DESC dconst = { 0, 1, 0, 0, 0, 0, 0, 1, 0, 0 }; /* a constant; its value is set before use */
DESC dzero = { 0, 1, 0, 0, 0, 0, 0, 1, 0, 0 };
DESC dimm1 = { 0, 1, 0, 0, 0, 0, 0, 1, 1, 0 };
DESC dimm2 = { 0, 1, 0, 0, 0, 0, 0, 1, 2, 0 };
DESC dimm3 = { 0, 1, 0, 0, 0, 0, 0, 1, 3, 0 };
DESC dimm4 = { 0, 1, 0, 0, 0, 0, 0, 1, 4, 0 };
DESC dimm6 = { 0, 1, 0, 0, 0, 0, 0, 1, 6, 0 };
DESC dimm7 = { 0, 1, 0, 0, 0, 0, 0, 1, 7, 0 };
DESC dimm8 = { 0, 1, 0, 0, 0, 0, 0, 1, 8, 0 };
DESC dimm15 = { 0, 1, 0, 0, 0, 0, 0, 1, 0x0F, 0 };
DESC dcceq = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 6, 0 };
DESC dccne = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 0x0E, 0 };
DESC dcctrue = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 8, 0 };
DESC dccult = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 7, 0 };
DESC dccmi = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 5, 0 };
DESC dcc = { 0, 0x0C, 0, 0, 0, 0, 0, 1, 0, 0 }; /* a condition; set before use */
DESC dlabel = { 0, 9, 0, 0, 0, 0, 0, 5, 0, 0 }; /* a label; set before use */

void initconst(void)
{
	if (segment == 1) {
		dtos.base = regsp;
		dtos.size = regsize(regsp);
		dframe.base = regfp;
		dframe.size = regsize(regfp);
		dstack.base = regsp;
		dstack.size = regsize(regsp);
		dsp.reg = regsp;
		dsp.size = regsize(regsp);
		dspoff.reg = regspo;
		dresult.base = regsp;
	} else {
		dtos.base = regsp;
		dtos.size = regsize(regsp);
		dframe.base = regfp;
		dframe.size = regsize(regfp);
		dstack.base = regsp;
		dstack.size = regsize(regsp);
		dsp.reg = regsp;
		dsp.size = regsize(regsp);
		dspoff.reg = regsp;
		dresult.base = dspoff.reg;
	}
}
