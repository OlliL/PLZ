/*
 * main.c: main.p of /bin/as (PLZ/SYS): asmain, called by pmain with the command line: pass 1, then the loader of
 * pass 2; in the overlay (inovl set) pass 2. flushobj: the end of an overlay.
 */
#include "plzasm.h"

/* pass1 with its overlay, then the overlay of pass 2 loaded (overlay) and p2main. */
void asmain(BYTE *cmd)
{
	if (inovl == 0) {
		pass1(cmd);
		inovl = TRUE;
		overlay();
	}
	p2main();
}

/* The end of the overlay of pass 2 (finishobj), when it is loaded. */
void flushobj(void)
{
	if (inovl != 0)
		finishobj();
}
