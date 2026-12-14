/*
 * overlays.c (host, temporary): the entries of pass 2 until its modules are ported: pass 2 ends as p2main does.
 */
#include "plzasm.h"

void p2main(void)
{
	closeall();
	quit(ERRCNT);
}

void finishobj(void)
{
}
