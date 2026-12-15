/*
 * cgmain.c: Main.s8k.p (PLZ/SYS): the three passes: each overlay does its own and calls the next one
 */
#include "plzcg.h"

static BYTE tdata[] = "Copying Data Section\r\000";
static BYTE tprog[] = "Reading Program Section\r\000";
static BYTE tcode[] = " code bytes produced\t\000";
static BYTE tdatab[] = " data bytes produced\r\000\000";

void cgmain(BYTE *line)
{
	WORD code, data;

	openall(line);
	if (optverb == 1)
		putstr(LUTTY, version);
	initio();
	prochdr();
	if (optverb == 1)
		putstr(LUTTY, tdata);
	procdata();
	procpet();
	markmem();
	if (optverb == 1)
		putstr(LUTTY, tprog);
	pass2();
	code = pass3(&data);
	if (optverb == 1) {
		putdec(LUTTY, code);
		putstr(LUTTY, tcode);
		putdec(LUTTY, data);
		putstr(LUTTY, tdatab);
	}
	closeall();
}
