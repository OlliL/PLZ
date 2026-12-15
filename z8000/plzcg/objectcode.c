/*
 * objectcode.c: ObjectCode.p (PLZ/SYS): words and addresses into the object file
 */
#include "plzcg.h"

WORD words[21]; /* the words of code not written yet */
WORD nwords;

void initwords(void)
{
	nwords = 0;
}

void putcw(WORD w)
{
	if (0x14 + 1 == nwords)
		flushwords();
	words[nwords] = w;
	nwords++;
}

static void putseg(WORD val, WORD off, BYTE sect, BYTE isshort)
{
	if (segment == 1) {
		if (isshort == 1)
			putob(RSHORT);
		putob(RSEGOF);
		putob(RREL);
		putob(sect);
		putow(0);
		if (isshort == 1) {
			putob(RBYTE);
			putob((BYTE)(val + off));
		} else {
			putob(RWORD);
			putow(val + off);
		}
	} else {
		putob(RWORD);
		putow(val + off);
	}
}

/* An address in a section: 0 code, 1 data, 2 the frame of the procedure (a constant). */
void putadr(WORD val, WORD off, BYTE sect)
{
	flushwords();
	if (sect == 2) {
		putseg(val, off, sect, 0);
	} else {
		if (val != 0) {
			putob(ROFFS);
			putow(val);
		}
		if (segment == 1) {
			putob(RREL);
			putob(sect);
		} else {
			putob(RADDR);
			putob(sect);
			putob(RWORD);
		}
		putow(off);
	}
}

/* A short segmented address. */
void putsadr(WORD val, WORD off, BYTE sect)
{
	flushwords();
	if (sect == 2) {
		putseg(val, off, sect, 1);
	} else {
		if (segment == 1)
			putob(RSHORT);
		putadr(val, off, sect);
	}
}

void putext(WORD val, WORD num)
{
	flushwords();
	if (val != 0) {
		putob(ROFFS);
		putow(val);
	}
	putob(REXT);
	putow(num);
}

BYTE opnds(BYTE op)
{
	if (op == ISTMS || op == ILDMS)
		return 3;
	else
		return opcount[op];
}
