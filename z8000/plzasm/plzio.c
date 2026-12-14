/*
 * plzio.c: plzio.p of /bin/as (PLZ/SYS), the PLZ I/O package of as ("plzio 810325"): GETSEQ with a 5-argument
 * translate, PUTSEQ through a buffer of 256 bytes on the stack, OPEN with mode 0666 and its errors by mode, a
 * temporary file /tmp/T<pid><unit> unlinked at once. Its string "plzio 810325" (INTERNAL, never read) is left out. The result codes (RCODE): %80 done, %82 a temporary file,
 * %C1 a bad mode, %C6 an error, %C7 not found, %C9 the end, %D0 exists.
 *
 * Quirk of the original kept: PUTSEQ does not advance in its source, a record longer than 256 bytes repeats its
 * first 256 bytes.
 */
#include <fcntl.h>
#include <unistd.h>
#include "plzasm.h"

#define LF 0x0A

static BYTE fname[69];
static BYTE istemp[20];
static BYTE tmpname[] = "/tmp/Txxxxx";

static int fd_of(BYTE lu) { return (INTEGER)LuTable[lu]; }
static WORD wres(long r) { return (WORD)r; } /* a result of the system as the WORD of the original */

/* The name of the temporary file of the unit lu: /tmp/T and five digits of the process id, the letter of the unit. */
static void tmpfile_(BYTE lu)
{
	BYTE *p;
	WORD pid;
	BYTE i = 11 - 1;

	if (tmpname[i] == 'x') {
		p = &tmpname[i];
		i = 5;
		pid = (WORD)getpid();
		for (;;) {
			*p = (BYTE)(pid % 10 + '0');
			pid = pid / 10;
			p--;
			i -= 1;
			if (i == 0)
				break;
		}
	}
	i = 0;
	p = &tmpname[0];
	for (;;) {
		if (i == 11)
			break;
		fname[i] = *p;
		p++;
		i += 1;
	}
	fname[i] = (BYTE)(lu + 'A');
	fname[i + 1] = 0;
}

/* The file name from s (up to CR, ;, blank, tab, NUL) into fname. */
static void setname(BYTE *s)
{
	WORD i = 0;

	for (;;) {
		if (s == 0 || *s == CR || *s == ';' || *s == ' ' || *s == 0x09 || *s == 0 || i == NAMELEN)
			break;
		fname[i] = *s;
		s++;
		i += 1;
	}
	fname[i] = 0;
}

/* Copies n bytes from src to dst, c1 replaced by c2. */
static void translate(BYTE c1, BYTE c2, BYTE *src, BYTE *dst, WORD n)
{
	for (;;) {
		if (n == 0)
			break;
		if (*src == c1)
			*dst = c2;
		else
			*dst = *src;
		src++;
		dst++;
		n -= 1;
	}
}

/* Reads n bytes from the unit lu (LF becomes CR): RCODE %80, %C9 at the end, %C6 an error. */
WORD GETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc)
{
	WORD count = wres(read(fd_of(lu), buf, n));

	if (count == 0xFFFF) {
		*rc = 0xC6;
		count = 0;
	} else if (count == 0 && n != 0)
		*rc = 0xC9;
	else {
		*rc = 0x80;
		translate(LF, CR, buf, buf, count);
	}
	return count;
}

/* Writes n bytes to the unit lu in pieces of 256 (CR becomes LF); RCODE %80 or %C6. */
WORD PUTSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc)
{
	WORD len, w, count = 0;
	BYTE tmp[256];

	*rc = 0x80;
	for (;;) {
		if (n == 0)
			break;
		len = n > 256 ? 256 : n;
		n = (WORD)(n - len);
		translate(CR, LF, buf, tmp, len);
		w = wres(write(fd_of(lu), tmp, len));
		if (w == 0xFFFF) {
			*rc = 0xC6;
			count = 0;
			break;
		}
		count = (WORD)(count + w);
		buf += len; /* on to the next block (the original writes the first 256 bytes again) */
	}
	return count;
}

/* Opens the unit lu: mode 0 read, 1 create and read/write, 2 create when it exists, 3 read/write, created when
   missing; no name: a temporary file, unlinked at once (RCODE %82). */
BYTE OPEN(BYTE lu, BYTE *name, BYTE mode)
{
	WORD r, fd;
	BYTE rc;
	const char *f = (const char *)fname;

	setname(name);
	if (fname[0] == 0) {
		tmpfile_(lu);
		istemp[lu] = 1;
	}
	switch (mode) {
	case 0:
		fd = wres(open(f, O_RDONLY));
		break;
	case 1:
		fd = wres(creat(f, 0666));
		if (fd != 0xFFFF) {
			fd = wres(close((INTEGER)fd));
			fd = wres(open(f, O_RDWR));
		}
		break;
	case 2:
		fd = wres(open(f, O_RDONLY));
		if (fd != 0xFFFF)
			fd = wres(creat(f, 0666));
		break;
	case 3:
		fd = wres(open(f, O_RDWR));
		if (fd == 0xFFFF) {
			fd = wres(creat(f, 0666));
			fd = wres(close((INTEGER)fd));
			fd = wres(open(f, O_RDWR));
		}
		break;
	default:
		fd = 0xFFFF;
	}
	if (fd == 0xFFFF) {
		switch (mode) {
		case 0: rc = 0xC7; break;
		case 1: rc = 0xC6; break;
		case 2: rc = 0xD0; break;
		case 3: rc = 0xC6; break;
		default: rc = 0xC1;
		}
		istemp[lu] = 0;
	} else {
		LuTable[lu] = fd;
		if (istemp[lu] == 0)
			rc = 0x80;
		else {
			r = wres(unlink(f));
			rc = r == 0 ? 0x82 : 0xC6;
		}
	}
	return rc;
}

/* Moves the unit lu to the long hi:lo (lseek mode); RCODE %80 or %C6. */
BYTE SEEK(BYTE lu, WORD hi, WORD lo, BYTE mode)
{
	LONG pos = (LONG)hi * 256 * 256 + (LONG)lo;

	pos = (LONG)lseek(fd_of(lu), (off_t)(LONG_INTEGER)pos, mode);
	return pos == 0xFFFFFFFF ? 0xC6 : 0x80;
}

/* Removes the file name; RCODE %80 or %C6. */
BYTE DELETE(BYTE lu, BYTE *name)
{
	(void)lu;
	if (name == 0)
		return 0xC6;
	setname(name);
	return unlink((const char *)fname) == 0 ? 0x80 : 0xC6;
}

/* Closes the unit lu (a temporary file is removed); RCODE %80 or %C6. */
BYTE CLOSE(BYTE lu)
{
	BYTE rc = (BYTE)close(fd_of(lu));

	rc = rc == 0 ? 0x80 : 0xC6;
	if (istemp[lu] != 0) {
		tmpfile_(lu);
		rc = DELETE(lu, &fname[0]);
		istemp[lu] = 0;
	}
	return rc;
}

/* Does nothing (RCODE %80). */
BYTE TRUNC(BYTE lu)
{
	(void)lu;
	return 0x80;
}
