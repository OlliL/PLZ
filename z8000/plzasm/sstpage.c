/*
 * sstpage.c: sstpage.s of /bin/as (PLZ/ASM): the memory of as by brk (getmem; stpage: the block getmem gave becomes
 * the current one); the names are those of u8as.
 *
 * getmem means to give blocks of %2000 up to %F000, but its test is the wrong way round (`cp r5,#%F000; jr c`): as
 * long as curtop + %2000 lies below %F000 it gives all the rest up to %F000 at once (and nothing after), so from _end
 * (0x7106) the first call gives %7EFA bytes, every later one none (measured: brk(%F000), length %7EFA). The memory
 * is the data space of dmem; brk itself has nothing to do here.
 */
#include "plzasm.h"

WORD chlen0 = 0;
WORD chunk0 = 0;
WORD chlen1 = 0;
WORD chunk1 = 0;
static WORD curtop = END_ADDR;

void getmem(void)
{
	WORD r5 = curtop;

	if (r5 == 0)
		return;
	chunk1 = r5;
	if ((LONG)r5 + 0x2000 > 0xFFFF || (WORD)(r5 + 0x2000) < 0xF000) {
		chlen1 = (WORD)(0xF000 - curtop);
		curtop = 0;
	} else {
		r5 = (WORD)(r5 + 0x2000);
		curtop = r5;
		chlen1 = 0x2000;
	}
	/* brk(r5 or %F000): the memory is there in dmem */
}

void stpage(void)
{
	getmem();
	chunk0 = chunk1;
	chunk1 = 0;
	chlen0 = chlen1;
	chlen1 = 0;
}
