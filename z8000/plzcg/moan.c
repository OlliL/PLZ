/*
 * moan.c: moan.unix.p (PLZ/SYS): the messages; the texts of the numbers come from the file plzcg.errs: numbers,
 * then the text in quotes
 */
#include "plzcg.h"

static BYTE tabort[] = "error abort \000";
static BYTE tprog1[] = "plzcg: \000";
static BYTE tblank[2] = { 0x20, 0 };
static BYTE tprog2[] = "plzcg: \000";
static BYTE topen[] = "can't open \000";
static BYTE teof[] = "eof encountered on \000";
static BYTE tioerr[] = "io error (rio # %\000";
static BYTE ton[] = ") on \000";
static BYTE ttemp[] = "temp file\000\000";

static void abortmsg(BYTE code)
{
	putstr(LUTTY, tabort);
	putdec(LUTTY, code);
}

/* The message of the error, the object file cut to nothing, the end. */
void fatal(BYTE code)
{
	closing = 1;
	lurewind(LUOBJ);
	lutrunc(LUOBJ);
	closeall();
	putstr(LUTTY, tprog1);
	abortmsg(code);
	putstr(LUTTY, tblank);
	putstr(LUTTY, (const BYTE *)message(code));
	putch(LUTTY, 0x0D);
	exit(1);
}

void ioabort(WORD rc, BYTE *name)
{
	closing = 1;
	putstr(LUTTY, tprog2);
	switch (rc) {
	case RCNFILE:
		putstr(LUTTY, topen);
		break;
	case RCEOF:
		putstr(LUTTY, teof);
		break;
	default:
		putstr(LUTTY, tioerr);
		puthex(LUTTY, rc);
		putstr(LUTTY, ton);
		break;
	}
	if (name == NULL) {
		putstr(LUTTY, ttemp);
	} else {
		while (*name != 0 && *name != 0x20) {
			putch(LUTTY, *name);
			name++;
		}
	}
	putch(LUTTY, 0x0D);
	closeall();
	exit(1);
}
