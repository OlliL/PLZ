/*
 * files.c: files.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the I/O of pass 2: errors, get, put, seek, the
 * intermediate file, the listing buffer.
 */
#include "pass2.h"

BYTE lfilebuf[128];
WORD lfilecount;

/* An I/O error of pass 2: fatal with the code (1 open, 2 read, 3 write, 4 seek). */
void diskeror(BYTE lu, BYTE rc, BYTE code)
{
	iolun = lu;
	ioerrn = rc;
	fatal(code);
}

/* Reads n bytes from the unit lu: endofile at the end, fatal error 2 for an error. */
void readfile(BYTE lu, BYTE *p, WORD n)
{
	BYTE rc;

	endofile = 0;
	(void)get(lu, p, n, &rc);
	if (rc == 0xC9)
		endofile = TRUE;
	else if (rc != 0x80)
		diskeror(lu, rc, 2);
}

/* Writes n bytes to the unit lu (fatal error 3). */
void writefile(BYTE lu, BYTE *p, WORD n)
{
	BYTE rc;

	(void)put(lu, p, n, &rc);
	if (rc != 0x80)
		diskeror(lu, rc, 3);
}

/* Moves the unit lu to w (fatal error 4). */
void seekfile(BYTE lu, WORD w)
{
	BYTE rc = SEEK(lu, 0, w, 0);

	if (rc != 0x80 && rc != 0xC9)
		diskeror(lu, rc, 4);
}

/* A byte to the intermediate file (blocks of 256). */
void putifilebyte(BYTE c)
{
	ifilebuf[ifilecount] = c;
	ifilecount += 1;
	if (ifilecount == 0x100) {
		writefile(7, &ifilebuf[0], 0x100);
		ifilecount = 0;
		ifileflg = TRUE;
	}
}

/* A byte to the listing (blocks of 128). */
void putlfilebyte(BYTE c)
{
	lfilebuf[lfilecount] = c;
	lfilecount += 1;
	if (lfilecount == 0x80) {
		writefile(5, &lfilebuf[0], 0x80);
		lfilecount = 0;
	}
}

/* The rest of the listing buffer. */
void flushlfile(void)
{
	writefile(5, &lfilebuf[0], lfilecount);
}

/* The next byte of the intermediate file (blocks of 256 into ifilebuf). */
BYTE getifilebyte(void)
{
	BYTE c;

	if (ifilecount == 0x100) {
		readfile(7, &ifilebuf[0], 0x100);
		ifilecount = 0;
	}
	c = ifilebuf[ifilecount];
	ifilecount += 1;
	return c;
}

/* The next word of the intermediate file, high byte first. */
WORD getifileword(void)
{
	WORD w = (WORD)(getifilebyte() * 256);

	return (WORD)(getifilebyte() + w);
}
