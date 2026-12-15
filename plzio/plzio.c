/*
 * plzio.c: the PLZ I/O package of plzsys and plzcg: PLZ.IO.N.p (PLZ/SYS, "PLZ.IO.U 800918") and the blocks of bytes
 * of io.asm.s (PLZ/ASM). A text has CR at the end of its lines in memory and LF in the file (GETSEQ, PUTSEQ);
 * BGETSEQ and BPUTSEQ copy bytes. A file name ends at CR, ;, a blank, a tab or NUL. The logical units 0 to 2 are open:
 * 0 standard input, 1 and 2 standard output.
 *
 * Not as the original: new files get the mode 0666 (the original: 0755), a name is as long as the system allows (the
 * original: 68 characters), a temporary file is made by tmpfile() (OPENTMP), without a name, and TRUNC cuts the file
 * off (the original does nothing).
 */
#include <fcntl.h>
#include <limits.h>
#include <stdio.h>
#include <unistd.h>
#include "plzio.h"

#define CR 0x0D
#define LF 0x0A
#ifndef PATH_MAX
#define PATH_MAX 4096
#endif

static int unit[NLU] = { 0, 1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1 };
static char fname[PATH_MAX + 1];

/* The file name of s into fname. */
static void setname(const BYTE *s)
{
	size_t i = 0;

	while (s != NULL && *s != CR && *s != ';' && *s != ' ' && *s != '\t' && *s != 0 && i < PATH_MAX)
		fname[i++] = (char)*s++;
	fname[i] = 0;
}

/* Reads up to n bytes of a text. */
WORD GETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rcp)
{
	ssize_t count = read(unit[lu], buf, n);
	ssize_t i;

	if (count < 0) {
		*rcp = 0xC6;
		return 0;
	}
	*rcp = count == 0 ? 0xC9 : 0x80;
	for (i = 0; i < count; i++)
		if (buf[i] == LF)
			buf[i] = CR;
	return (WORD)count;
}

/* Writes n bytes of a text. */
WORD PUTSEQ(BYTE lu, const BYTE *buf, WORD n, BYTE *rcp)
{
	BYTE rbuf[128];
	WORD count = 0, len, i;

	*rcp = 0x80;
	while (n != 0) {
		len = n > sizeof rbuf ? sizeof rbuf : n;
		for (i = 0; i < len; i++, buf++)
			rbuf[i] = *buf == CR ? LF : *buf;
		n = (WORD)(n - len);
		if (write(unit[lu], rbuf, len) != (ssize_t)len) {
			*rcp = 0xC6;
			break;
		}
		count = (WORD)(count + len);
	}
	return count;
}

/* Reads n bytes; 0xC9 when there are fewer. */
WORD BGETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rcp)
{
	size_t count = 0;

	while (count < n) {
		ssize_t r = read(unit[lu], buf + count, n - count);

		if (r < 0) {
			*rcp = 0xC6;
			return 0;
		}
		if (r == 0)
			break;
		count += (size_t)r;
	}
	*rcp = count == n ? 0x80 : 0xC9;
	return (WORD)count;
}

/* Writes n bytes; 0xC9 when there was no room for all. */
WORD BPUTSEQ(BYTE lu, const BYTE *buf, WORD n, BYTE *rcp)
{
	ssize_t r = write(unit[lu], buf, n);

	if (r < 0) {
		*rcp = 0xC6;
		return 0;
	}
	*rcp = (size_t)r == n ? 0x80 : 0xC9;
	return (WORD)r;
}

/* Opens the unit lu: mode 0 to read, 1 made new, 2 made new when it exists, 3 as it is, made when it is missing
   (1 and 3: to read and write). */
BYTE OPEN(BYTE lu, const BYTE *name, BYTE mode)
{
	int fd = -1;

	setname(name);
	switch (mode) {
	case 0: fd = open(fname, O_RDONLY); break;
	case 1: fd = open(fname, O_RDWR | O_CREAT | O_TRUNC, 0666); break;
	case 2: fd = open(fname, O_WRONLY | O_TRUNC); break;
	case 3: fd = open(fname, O_RDWR | O_CREAT, 0666); break;
	}
	if (fd < 0)
		return mode == 0 ? 0xC7 : 0xC6;
	unit[lu] = fd;
	return 0x80;
}

/* Opens the unit lu with a new file without a name; it goes when the program ends. */
BYTE OPENTMP(BYTE lu)
{
	FILE *f = tmpfile();

	if (f == NULL)
		return 0xC6;
	unit[lu] = fileno(f);
	return 0x80;
}

/* Moves the unit lu to the position hi:lo. */
BYTE SEEK(BYTE lu, WORD hi, WORD lo, BYTE mode)
{
	LONG pos = (LONG)hi << 16 | lo;

	return lseek(unit[lu], (off_t)(LONG_INTEGER)pos, mode) < 0 ? 0xC6 : 0x80;
}

/* Removes a file. */
BYTE DELETE(BYTE lu, const BYTE *name)
{
	(void)lu;
	setname(name);
	return unlink(fname) == 0 ? 0x80 : 0xC6;
}

BYTE CLOSE(BYTE lu)
{
	BYTE rc = close(unit[lu]) == 0 ? 0x80 : 0xC6;

	unit[lu] = -1;
	return rc;
}

/* Cuts the file off at its position. */
BYTE TRUNC(BYTE lu)
{
	off_t pos = lseek(unit[lu], 0, SEEK_CUR);

	return pos < 0 || ftruncate(unit[lu], pos) != 0 ? 0xC6 : 0x80;
}
