/*
 * inoutu.c: P.inoutu.p (PLZ/SYS): the files: source, listing, Z code, temporary file, errors; the lines of the
 * listing
 */
#include "plzsys.h"

BYTE lumsg = 2; /* the logical units: messages, the standard output */
static BYTE lustd = 3; /* standard error; not opened */
BYTE lusrc = 4; /* source */
BYTE lulst = 5; /* listing */
BYTE luz = 6; /* Z code */
BYTE lutmp = 7; /* temporary file */
BYTE luerr = 8; /* error file */
WORD stmtnext = 0xFFFF; /* the first statement of the line being read, %FFFF none */
WORD stmtline = 0xFFFF; /* of the line before */
static BYTE line1[137] = {
	0x70, 0x6C, 0x7A, 0x73, 0x79, 0x73, 0x20, 0x30, 0x2E, 0x30, 0x30, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x0D, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
	0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
	0, 0, 0, 0, 0, 0, 0, 0, 0
};
BYTE *line = line1; /* the line to be printed; the line number and the statement in the first 12 characters */
BYTE *linetarg = &line1[0x0C]; /* the target machine */
BYTE *linename = &line1[7]; /* the place of the version */
static BYTE tostd; /* 1: errors also on lustd; never set */
WORD linelen = 0x2A;
BYTE erropt; /* 1 with -e: errors into a file */
WORD lineno = 1;
WORD nextlen = 0x0C; /* the length of the line being read: the position of the current character */
static BYTE line2[137] = {
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
	0x20
};
static BYTE gotcr; /* the last character was the end of a line */
static BYTE gateof; /* the end of the file was read */
static BYTE *nextline = line2; /* the line being read */
static BYTE txioerr[] = "i/o error ";
static BYTE fnone0[] = "                   \r"; /* the names of the files in the order of the logical units */
static BYTE fnone1[] = "                   \r";
static BYTE fnstdout[] = "standard output    \r";
static BYTE fnstderr[] = "standard error     \r";
static BYTE fnsource[] = "source file        \r";
static BYTE fnlist[] = "listing file       \r";
static BYTE fnz[] = "zcode file         \r";
static BYTE fntmp[] = "temporary file     \r";
static BYTE fnerr[] = "error file         \r";
static BYTE *filenames[9] = {
	fnone0, fnone1, fnstdout, fnstderr, fnsource, fnlist, fnz, fntmp, fnerr
};
static BYTE *nextptr = &line2[0x0C];
static BYTE inbuf[256];
static WORD incnt;
static BYTE inrc = 0x80;
static BYTE *inptr;

/* The number n as text at p, at least wid characters (blanks before it), stars when it is too long; the
   character behind it and the length. */
BYTE *numtext(WORD n, BYTE *p, BYTE base, BYTE wid, BYTE *lenp)
{
	BYTE *q, len, c, *s, *e;
	WORD b;

	len = 0;
	q = p;
	b = base;
	if (b > 1) {
		for (;;) {
			c = (BYTE)(n % b);
			if (c >= 0x0A)
				c += 0x37;
			else
				c += 0x30;
			*q = c;
			len++;
			q++;
			n /= b;
			if (n == 0)
				break;
			if (wid != 0 && len >= wid) {
				q = stars(p, wid);
				*lenp = len;
				return q;
			}
		}
		while (len < wid) {
			*q = 0x20;
			q++;
			len++;
		}
		s = p;
		for (e = q - 1; s < e; e--) {
			c = *s;
			*s = *e;
			*e = c;
			s++;
		}
	}
	*lenp = len;
	return q;
}

/* Prints an input or output error (rc of the last operation) and gives up. */
void chkio(BYTE lu)
{
	BYTE rc;

	if (iorc != 0x80 && iorc != 0x82) {
		iocnt = PUTSEQ(lumsg, txioerr, 0x0A, &rc);
		iocnt = PUTSEQ(lumsg, filenames[lu], 0x14, &rc);
		if ((iorc & 0x40) != 0)
			giveup();
	}
}

/* Opens the temporary file. */
void opentmp(void)
{
	iorc = OPENTMP(lutmp);
	chkio(lutmp);
}

/* Writes n bytes; with an error the program ends. */
void put(BYTE lu, BYTE *p, WORD n)
{
	if (nerrors == 0 || (lu != lutmp && lu != luz) || tracing == 1 || dumping == 1) {
		if (lu == lutmp || lu == luz)
			iocnt = BPUTSEQ(lu, p, n, &iorc);
		else
			iocnt = PUTSEQ(lu, p, n, &iorc);
		chkio(lu);
	}
}

/* Sets the position of the Z code file. */
void seekz(WORD pos)
{
	iorc = SEEK(luz, 0, pos, 0);
	chkio(luz);
}

/* Appends the temporary file. */
void copytmp(BYTE dest, BYTE src)
{
	iorc = SEEK(lutmp, 0, 0, 0);
	chkio(lutmp);
	for (;;) {
		iocnt = BGETSEQ(src, codebuf, 0x3E8, &iorc);
		if (iorc == 0xC9) {
			put(dest, codebuf, iocnt);
			break;
		}
		chkio(src);
		put(dest, codebuf, iocnt);
	}
}

static void blanks(BYTE *p, BYTE n)
{
	while (n > 0) {
		*p = 0x20;
		n--;
		p++;
	}
}

/* The end of a line: line number and statement, the line into the listing, its errors (also on lumsg and into
   the error file); the line being read becomes the current one. */
void endline(void)
{
	BYTE *p, *q, n;

	if (lineno > 1) {
		q = numtext(lineno - 1, line, 0x0A, 4, &n);
		if (stmtline == 0xFFFF)
			blanks(q, 4);
		else
			q = numtext(stmtline, q, 0x0A, 4, &n);
	}
	put(lulst, line, linelen);
	if (tostd == 1)
		put(lustd, line, linelen);
	if (iserrp == 1 || iswarnp == 1) {
		puterrs(lulst);
		if (tostd == 1) {
			puterrs(lustd);
		} else {
			put(lumsg, line, linelen);
			puterrs(lumsg);
		}
		if (erropt == 1) {
			put(luerr, line, linelen);
			puterrs(luerr);
		}
	}
	if (lineno == 1)
		blanks(&line[8], 4);
	lineno++;
	p = line;
	line = nextline;
	nextline = p;
	nexterrs();
	linelen = nextlen;
	nextlen = 0x0C;
	nextptr = &nextline[0x0C];
	*nextptr = 0x0D;
	stmtline = stmtnext;
	stmtnext = 0xFFFF;
}

/* The current character into the line being read (at most 120). */
static void linechar(void)
{
	if (ch == 0x0D)
		gotcr = 1;
	if (nextlen >= 0x85) {
		nextlen--;
		nextptr--;
	}
	*nextptr = ch;
	nextlen++;
	nextptr++;
}

/* The next character of the source. */
static WORD getch(BYTE *rcp, BYTE *cp)
{
	WORD n;
	BYTE rc, c = 0;

	if (incnt == 0) {
		for (;;) {
			if (inrc == 0x80) {
				incnt = GETSEQ(lusrc, inbuf, 0x100, &inrc);
				if (incnt > 0)
					break;
			}
			n = 0;
			rc = inrc;
			*rcp = rc;
			*cp = c;
			return n;
		}
		inptr = inbuf;
	}
	c = *inptr;
	inptr++;
	incnt--;
	rc = 0x80;
	n = 1;
	*rcp = rc;
	*cp = c;
	return n;
}

/* The next character into ch; %0D at the end of the file, then 0. */
void nextch(void)
{
	if (gateof == 1) {
		errorp(199);
		ch = 0x0D;
		linechar();
		endline();
		endline();
		giveup();
	}
	iocnt = getch(&iorc, &ch);
	if (iorc == 0xC9) {
		if (gotcr != 1) {
			ch = 0x0D;
		} else {
			ch = 0;
			gateof = 1;
		}
	} else {
		chkio(lusrc);
	}
	if (gotcr == 1) {
		gotcr = 0;
		newline = 1;
		endline();
	}
	ch &= 0x7F;
	linechar();
}
