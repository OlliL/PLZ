/*
 * p2main.c: p2main.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the order of pass 2 and the end of the object.
 */
#include "pass2.h"

/* "Assembly complete", then the line of the number of errors (x59f6, x5a08 .. x5a13 of the sources, side by side) */
static BYTE x59f6[] = "Assembly complete\r";
static BYTE x5a08[] = "\r   0 errors\r";

/* Pass 2: the files (inip2f), the listing head, the translation of the intermediate file, the errors of the last
   line; "n errors" with -v or errors (and in the listing), every file closed, the number of errors as exit status. */
void p2main(void)
{
	inip2f();
	listinit();
	pass2();
	listerrors();
	putdec3(ERRCNT, &x5a08[1]);
	if (ERRCNT == 1)
		x5a08[11] = ' ';
	if (verbose != 0 || ERRCNT != 0)
		RET_BYTE = PUTSEQ(2, &x5a08[0], 13, &RCODE);
	if (verbose != 0)
		RET_BYTE = PUTSEQ(2, &x59f6[0], 18, &RCODE);
	if (mlist != 0) {
		RET_BYTE = PUTSEQ(5, &x5a08[0], 13, &RCODE);
		RET_BYTE = PUTSEQ(5, &x59f6[0], 18, &RCODE);
	}
	closeall();
	quit(ERRCNT);
}

/* The end of the object: the rest of objbuffer to unit 6. */
void finishobj(void)
{
	RET_BYTE = put(6, &objbuffer[0], objcount, &RCODE);
}
