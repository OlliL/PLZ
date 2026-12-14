/*
 * p1main.c: p1main.p of /bin/as (PLZ/SYS; PLZ/ASM in u8as), the overlay of pass 1: the order of pass 1 (pass1).
 * end.one.p (the empty p2main and finishobj of the overlay of pass 1 and the rest of its data) has nothing to port:
 * here pass 2 is linked in.
 */
#include "pass1.h"

WORD ovbase = 0x8E38; /* the address the loader of pass 2 reads its data to (the original: #ovbase) */
static BYTE p1msg[] = "Pass 1 complete\r";

/* The order of pass 1: the command line, the memory, the body of the source (pbody), jumpall, record 3 (the end) and
   the rest of ifilebuf to the intermediate file, "Pass 1 complete" with -v. */
void pass1(BYTE *cmd)
{
	scan = cmd;
	cmdline();
	stpage();
	pbody();
	jumpall();
	iputbyte(3);
	RET_BYTE = put(7, &ifilebuf[0], ifilecount, &RCODE);
	if (verbose == TRUE)
		RET_BYTE = PUTSEQ(2, &p1msg[0], 16, &RCODE);
}
