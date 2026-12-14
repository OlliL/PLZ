/*
 * listio.c: listio.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the listing (unit 5 with -l, unit 3 with -p): characters,
 * hex bytes and words, the statement numbers, the source lines (read again from unit 4), the errors behind them,
 * the location counter, the object code (putlist).
 */
#include "pass2.h"

static BYTE x65ea[4] = {' ', ' ', ' ', ' '};
static WORD x65ee; /* source lines not read yet */

/* A character to the listing (and to the terminal with -p) while the listing is on; the column counted. */
void listch(BYTE c)
{
	if (listflag == TRUE) {
		if (mlist == TRUE)
			putlfilebyte(c);
		if (print == TRUE)
			putch(3, c);
	}
	listcol += 1;
}

/* A byte as two hex digits. */
void listbyte(BYTE b)
{
	listch((BYTE)(b / 16 >= 10 ? b / 16 + 0x37 : b / 16 + 0x30));
	listch((BYTE)((b & 0x0F) >= 10 ? (b & 0x0F) + 0x37 : (b & 0x0F) + 0x30));
}

/* A word as four hex digits. */
void listword(WORD w)
{
	listbyte((BYTE)(w / 256));
	listbyte((BYTE)(w & 0xFF));
}

/* v in decimal in four columns (blanks in front); f 0: also into plineb[0..3]. The digits go into x65ea from the
   right; a fifth digit is written in front of it (x65ea[255] of the original: a byte of the padding of end.two,
   unused) and not listed: 10000 is listed as "0000". */
void listdecword(WORD v, BYTE f)
{
	BYTE i = 3;

	for (;;) {
		if (i < 4)
			x65ea[i] = (BYTE)(v % 10 + 0x30);
		v = v / 10;
		i -= 1;
		if (v == 0)
			break;
	}
	i = 0;
	for (;;) {
		listch(x65ea[i]);
		if (f == 0)
			plineb[i] = x65ea[i];
		x65ea[i] = ' ';
		i += 1;
		if (i == 4)
			break;
	}
}

/* n new lines (one only when the line is not empty). */
void listcr(WORD n)
{
	if (n != 0 && (n != 1 || listcol != 0)) {
		for (;;) {
			listch(CR);
			listcol = 0;
			n -= 1;
			if (n == 0)
				break;
		}
		initcount = 0;
	}
}

/* An error behind the line (the second value 0). */
void outputerror(BYTE c)
{
	outputerrpc(c, zero());
}

/* The next character of the source (unit 4); CR at the end. */
static BYTE getsourcechar(void)
{
	BYTE c, rc;

	(void)get(4, &c, 1, &rc);
	if (rc == 0xC9)
		c = CR;
	else if (rc != 0x80)
		diskeror(4, rc, 0); /* the original passes no code: fatal gets a byte of its frame */
	return c;
}

/* The errors of the line (errorbuffer) behind it. */
void listerrors(void)
{
	BYTE i = 0;

	for (;;) {
		if (i >= errcount)
			break;
		outputerrpc(errorbuffer[i], errpcbuffer[i]);
		i += 1;
	}
	errcount = 0;
}

/* n source lines to the listing (%FFFF: the line of an error when the listing is not read): the statement number,
   the line (kept in plineb[5..] for the errors), its errors. Without -l and -p only the lines with errors are read
   (x65ee counts the lines to skip). */
void listline(WORD n)
{
	BYTE s;

	dummy2();
	if (n == 0)
		return;
	if (readiline == 0) {
		if (n != 0xFFFF) {
			if (errflg == 0) {
				x65ee = (WORD)(x65ee + n);
				return;
			}
			x65ee += 1;
		} else
			n = 1;
		for (;;) {
			if (x65ee <= 1)
				break;
			for (;;) {
				if (getsourcechar() == CR)
					break;
			}
			x65ee -= 1;
			stmtnum += 1;
		}
		if (x65ee == 0)
			return;
		x65ee = 0;
	}
	for (;;) {
		if (listcol > stmtcol) {
			listch(CR);
			listcol = 0;
		}
		if (pageflag == TRUE && listflag == TRUE) {
			listch(0x0C);
			listcol -= 1;
			listflag = 0;
		} else
			pageflag = 0;
		for (;;) {
			if (listcol == stmtcol)
				break;
			listch(' ');
		}
		if (ttyflag == 0) {
			listdecword(stmtnum, 0);
			listch(' ');
		} else {
			s = listflag;
			listflag = 0;
			listdecword(stmtnum, 0);
			listflag = s;
			listch(' ');
		}
		stmtnum += 1;
		plineb[4] = ' ';
		lastline = 5;
		for (;;) {
			s = getsourcechar();
			listch(s);
			if (lastline < 0x85) {
				plineb[lastline] = s;
				lastline += 1;
			}
			if (s == CR)
				break;
		}
		if (errflg == TRUE) {
			errflg = 0;
			listerrors();
		}
		listcol = 0;
		secwarntest();
		n -= 1;
		if (n == 0)
			break;
	}
	if (pageflag == TRUE) {
		pageflag = 0;
		listflag = TRUE;
	}
	initcount = 0;
}

/* The location counter at the start of a line of code. */
void listlocntr(void)
{
	if ((newline == TRUE || bexflag == 0) && listcol == 0) {
		outputsec();
		listword(savflg == TRUE ? savlocntr : locntr);
		listch(' ');
	}
	forceflg = 0;
	savflg = 0;
}

/* The next line: the source line when one is due, else a new line. */
void nextline(void)
{
	initcount = 0;
	if (newline == TRUE) {
		listline(1);
		newline = 0;
	} else
		listcr(1);
}

/* A value of the object code (n: 4 a byte, 6 a word, %0A a long) with its mark: ' relocatable, * external; a new
   line when the line is full; ... for a repeat (%40). */
static void putlist(BYTE op, WORD hi, WORD lo, BYTE n)
{
	if ((BYTE)(initlimit - n) < initcount || savflg == TRUE) {
		nextline();
		listlocntr();
	}
	if (newline != 0 || bexflag != TRUE) {
		if (op == 0x40) {
			listch('.');
			listch('.');
			listch('.');
			initcount = initlimit;
		} else if (n == 4)
			listbyte((BYTE)lo);
		else {
			if (n == 0x0A)
				listword(hi);
			listword(lo);
		}
		switch (op) {
		case 0x32: case 0x34: case 0x36: case 0x40: listch(' '); break;
		case 0x33: case 0x35: case 0x37: case 0x24: listch(0x27); break;
		case 0x23: listch('*'); break;
		}
		listch(' ');
		initcount = (BYTE)(initcount + n);
	}
}

void putlistbyte(BYTE c, BYTE b)
{
	if (initcount == 0)
		listlocntr();
	putlist(c, 0, b, 4);
	locntr += 1;
	if (repflag == TRUE) {
		repflag = 0;
		putlist(0x40, 0, 0, 6);
	}
}

void putlistword(BYTE c, WORD w)
{
	if (initcount == 0)
		listlocntr();
	putlist(c, 0, w, 6);
	locntr += 2;
	if (repflag == TRUE) {
		repflag = 0;
		putlist(0x40, 0, 0, 6);
	}
}

void putlistlong(BYTE c, WORD hi, WORD lo)
{
	if (initcount == 0)
		listlocntr();
	putlist(0x34, 0, hi, 6);
	locntr += 2;
	if (initcount == 0)
		listlocntr();
	putlist(c, 0, lo, 6);
	locntr += 2;
	if (repflag == TRUE) {
		repflag = 0;
		putlist(0x40, 0, 0, 6);
	}
}

/* The end of an initialisation: a new line when bytes are on the current one. */
void dumpinit(void)
{
	if (initcount > 0)
		nextline();
	newline = TRUE;
}
