/*
 * overlays.c (host, temporary): the entries of pass 1 and pass 2 until their modules are ported. pass1 does what
 * p1main.p does up to the body of the source (the command line, the memory); pass 2 ends as p2main does.
 */
#include "plzasm.h"

void pass1(BYTE *cmd)
{
	scan = cmd;
	cmdline();
	stpage();
}

void p2main(void)
{
	closeall();
	quit(ERRCNT);
}

void finishobj(void)
{
}
