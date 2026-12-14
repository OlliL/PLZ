/*
 * smain.c: smain.s and extlib.s of /bin/as (PLZ/ASM). _main, called by the start-up: pmain with the arguments, then
 * exit. In the original the overlay of pass 2 starts here again with the arguments cleared (smain.s: _inovl set);
 * here pass 2 follows pass 1 in one process (soverlay.c). extlib.s only makes ld take creat, getpid and unlink from
 * libc early: nothing to port.
 */
#include <stdlib.h>
#include "plzasm.h"

int main(int argc, char **argv)
{
	dspace_init();
	pmain((WORD)argc, argv);
	/* not reached: pass 2 ends by quit (p2main), an error by abort */
	exit(0);
}
