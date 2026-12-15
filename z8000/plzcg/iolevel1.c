/*
 * iolevel1.c: IO.Level1.p (PLZ/SYS): the calls of PLZ.IO with their errors
 */
#include "plzcg.h"

static BYTE iorc;
static WORD iocount;

/* The files read and written in blocks. */
static BYTE isblock(BYTE lu)
{
	switch (lu) {
	case LUZ: case LUTMP: case LUOBJ:
		return 1;
	default:
		return 0;
	}
}

static void ioerr(BYTE lu, BYTE rc)
{
	if (rc != RCOK && closing != 1)
		ioabort(rc, files[lu]);
}

void openin(BYTE lu, BYTE *name)
{
	BYTE rc;

	rc = OPEN(lu, name, 0);
	if (rc != RCOK)
		ioabort(rc, name);
}

void opentmp(BYTE lu)
{
	BYTE rc;

	rc = OPENTMP(lu);
	if (rc != RCOK)
		ioabort(rc, NULL);
}

/* Reading and writing. */
void openupd(BYTE lu, BYTE *name)
{
	BYTE rc;

	rc = OPEN(lu, name, 3);
	if (rc != RCOK)
		ioabort(rc, name);
}

void openout(BYTE lu, BYTE *name)
{
	BYTE rc;

	rc = OPEN(lu, name, 1);
	if (rc != RCOK)
		ioabort(rc, name);
}

void closelu(BYTE lu)
{

	CLOSE(lu);
}

void putbuf(BYTE lu, BYTE *p, WORD n)
{
	if (isblock(lu) == 1)
		iocount = BPUTSEQ(lu, p, n, &iorc);
	else
		iocount = PUTSEQ(lu, p, n, &iorc);
	if (iorc != RCOK)
		ioerr(lu, iorc);
}

void getbuf(BYTE lu, BYTE *p, WORD n)
{
	if (isblock(lu) == 1)
		iocount = BGETSEQ(lu, p, n, &iorc);
	else
		iocount = GETSEQ(lu, p, n, &iorc);
	if (iorc != RCOK)
		ioerr(lu, iorc);
}

/* The end of the file is no error when something was read. */
WORD getsome(BYTE lu, BYTE *p, WORD n)
{
	WORD count;

	if (isblock(lu) == 1)
		count = BGETSEQ(lu, p, n, &iorc);
	else
		count = GETSEQ(lu, p, n, &iorc);
	if (iorc != RCOK && (iorc != RCEOF || count <= 0))
		ioerr(lu, iorc);
	return count;
}

void lurewind(BYTE lu)
{
	iorc = SEEK(lu, 0, 0, 0);
	if (iorc != RCOK)
		ioerr(lu, iorc);
}

void luseek(BYTE lu, WORD hi, WORD lo, SHORT_INTEGER mode)
{
	iorc = SEEK(lu, hi, lo, (BYTE)mode);
	if (iorc != RCOK)
		ioerr(lu, iorc);
}

void lutrunc(BYTE lu)
{
	iorc = TRUNC(lu);
	if (iorc != RCOK)
		ioerr(lu, iorc);
}

WORD getblock(BYTE lu, BYTE *p, WORD n)
{
	return getsome(lu, p, n);
}

void putblock(BYTE lu, BYTE *p, WORD n)
{
	putbuf(lu, p, n);
}
