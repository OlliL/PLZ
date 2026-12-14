/*
 * sstpage.c: sstpage.s of /bin/as (PLZ/ASM): the memory of as by brk (getmem; stpage: the block getmem gave becomes
 * the current one); the names are those of u8as.
 *
 * getmem gives blocks of %2000 while they end below %F000, then the rest up to %F000, then none. The original's
 * test is the wrong way round (`cp r5,#%F000; jr c`): it gave all the rest from _end (0x7106, %7EFA bytes) at the
 * first call, so its stack kept only the 4 KiB above %F000. The memory is the data space of dmem; brk itself has
 * nothing to do here.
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
	if ((LONG)r5 + 0x2000 > 0xFFFF || (WORD)(r5 + 0x2000) >= 0xF000) {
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
