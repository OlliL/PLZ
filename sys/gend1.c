/*
 * gend1.c: P.GEND1.p (PLZ/SYS): the data sections and the head of the Z code file: a record is collected in recbuf
 * and written by putrec; runs of equal bytes or words (a list with ...) become one record
 */
#include "plzsys.h"

BYTE rcglobal = 5; /* the record codes: of a GLOBAL name (setcodes: other ones for the Z80) */
BYTE rcextern = 7; /* of an EXTERNAL name */
BYTE rcintern = 0x0A; /* of the module and of the line numbers */
BYTE rcdebug = 0x0B; /* of a debugger symbol */
static BYTE modhead[16] = { 0xFD, 0, 9 }; /* U80: the head of the module; 9: 1 with debugger records */
static BYTE runkind = 5; /* the open run: 1 bytes, 2 words, 3 space, 5 none */
static WORD runval;
static WORD runcnt;
static WORD datapos; /* the offset in the data section */
static WORD zpos; /* the position in the Z code file */
WORD lenpos; /* the places filled in at the end (finish): the size of code and data */
WORD tabpos; /* the size of the procedure table */
WORD datlpos; /* the size of the data */
WORD codlpos; /* the size of the code */
static BYTE recbuf[20];
static BYTE *recptr = recbuf;
static WORD reclen;

/* Empties the record buffer. */
void recinit(void)
{
	reclen = 0;
	recptr = recbuf;
}

/* A byte into the record. */
void putb(BYTE b)
{
	*recptr = b;
	reclen++;
	recptr++;
	zpos++;
}

/* A word into the record, the high byte first. */
void putw(WORD w)
{
	putb((BYTE)(w / 0x100));
	putb((BYTE)w);
}

/* Writes the record to the Z code file and empties it. */
void putrec(void)
{
	put(luz, recbuf, reclen);
	recinit();
}

/* Writes the record and keeps it (for repeated values). */
static void writerec(void)
{
	put(luz, recbuf, reclen);
}

/* Writes the record and the characters of the current identifier. */
static void putname(void)
{
	putrec();
	put(luz, ident + 1, *ident);
	zpos += *ident;
}

/* The name record of a section, the module name with _ and c (D data, P code, in the case of the module name);
   returns the position of its size. */
static WORD putsect(BYTE c)
{
	WORD pos;
	BYTE *p;

	putb(4);
	putb(*ident + 5);
	putb(0);
	pos = zpos;
	putw(0);
	putname();
	putb(0x5F);
	p = ident + 1;
	putb((c & 0xDF) | (*p & 0x20));
	putrec();
	return pos;
}

/* The head of the Z code file: U80 a fixed head; else the module with the two sections. */
void puthead(void)
{
	setcodes();
	if (machine == U80) {
		if (debug == 1)
			modhead[9] = 1;
		put(luz, modhead, sizeof modhead);
	} else {
		datapos = 0;
		if (machine == U8000S) {
			putb(1);
			putb(*ident + 4);
			putw(0);
		} else {
			putb(2);
			putb(*ident + 2);
		}
		lenpos = zpos;
		putw(0);
		putname();
		putb(0x0C);
		putb(7);
		putb(0x8F);
		putb(1);
		tabpos = zpos;
		putw(0);
		if (debug == 1)
			putb(1);
		else
			putb(0);
		putb(0x0A);
		putb(1);
		datlpos = putsect(0x44);
		codlpos = putsect(0x50);
		putb(0x0D);
		putb(0);
		putb(0x0F);
		putb(0);
	}
	putb(rcintern);
	putb(*ident + 7);
	putw(0);
	putw(0);
	putb(0);
	putw(0x2F);
	putname();
}

/* Writes the open run as a record: one or runcnt bytes, words, or space. */
void flushrun(void)
{
	if (runcnt != 0) {
		switch (runkind) {
		case 1:
			if (machine == U80) {
				if (runcnt > 1) {
					putb(2);
					putb((BYTE)runcnt);
				} else {
					putb(0);
				}
			} else {
				if (runcnt > 1) {
					putb(0x40);
					putb((BYTE)runcnt);
				}
				putb(0x20);
			}
			putb((BYTE)runval);
			break;
		case 2:
			if (machine == U80) {
				if (runcnt > 1) {
					putb(4);
					putb((BYTE)runcnt);
				} else {
					putb(3);
				}
			} else {
				if (runcnt > 1) {
					putb(0x40);
					putb((BYTE)runcnt);
				}
				putb(0x21);
			}
			putw(runval);
			break;
		case 4:
			break;
		case 3:
			if (machine == U80) {
				putb(5);
				putw(runcnt);
			} else {
				putb(0x10);
				putw(datapos);
			}
			break;
		case 5:
			return;
		default:
			errorp(249);
			break;
		}
		putrec();
		runkind = 5;
	}
}

/* Writes a run of %FF or more in pieces of %FF. */
static void splitrun(void)
{
	WORD n;
	BYTE kind;

	if (runcnt >= 0xFF) {
		n = runcnt;
		kind = runkind;
		runcnt = 0xFF;
		while (n >= 0xFF) {
			flushrun();
			runkind = kind;
			n -= 0xFF;
		}
		runcnt = n;
		if (runcnt == 0)
			runkind = 5;
	}
}

/* n times an address as initial value: kind 0 1 data of this module, 2 external (base the number of the
   external). */
void dataaddr(WORD base, WORD off, BYTE kind, WORD n)
{
	WORD adr;

	flushrun();
	adr = base + off;
	if (machine != U80) {
		switch (kind) {
		case 0: case 1:
			if (machine == U8000S) {
				putb(0x25);
				putb(0);
			} else {
				putb(0x43);
				putb(0x21);
			}
			putw(adr);
			break;
		case 2:
			if (off != 0) {
				putb(0x45);
				putw(off);
			}
			putb(0x23);
			putw(base);
			break;
		default:
			errorp(248);
			break;
		}
	} else {
		switch (kind) {
		case 0: case 1:
			putb(6);
			putw(adr);
			break;
		case 2:
			putb(7);
			putw(base);
			putw(off);
			break;
		default:
			errorp(248);
			break;
		}
	}
	datapos += (LONG)tpointer->val * n;
	while (n != 0) {
		n--;
		writerec();
	}
	recinit();
}

/* n bytes of data without a value. */
void dataspace(WORD n)
{
	if (n != 0) {
		if (runkind == 3) {
			runcnt += n;
		} else {
			flushrun();
			runkind = 3;
			runcnt = n;
		}
		datapos += n;
	}
}

/* n bytes of the value b. */
void databyte(BYTE b, WORD n)
{
	if (n != 0) {
		if (runkind == 1 && b == runval) {
			runcnt += n;
		} else {
			flushrun();
			runkind = 1;
			runval = b;
			runcnt = n;
		}
		splitrun();
		datapos += n;
	}
}

/* n words of the value w. */
void dataword(WORD w, WORD n)
{
	if (n != 0) {
		if (runkind == 2 && runval == w) {
			runcnt += n;
		} else {
			flushrun();
			runkind = 2;
			runval = w;
			runcnt = n;
		}
		splitrun();
		datapos += n * 2;
	}
}

/* A long, the words in the order of the machine. */
void datalong(WORD hi, WORD lo)
{
	if (machine == U80) {
		dataword(lo, 1);
		dataword(hi, 1);
	} else {
		dataword(hi, 1);
		dataword(lo, 1);
	}
}

/* The last value once more for n bytes (... in a list). */
void datarep(WORD n)
{
	switch (runkind) {
	case 2:
		runcnt += n / 2;
		break;
	case 1: case 3:
		runcnt += n;
		break;
	default:
		errorp(245);
		break;
	}
	if (runkind != 3)
		splitrun();
	datapos += n;
}

/* The current string as data. */
void datastring(void)
{
	flushrun();
	if (machine == U80) {
		putb(1);
		putb(*ident);
	} else {
		putb(0x41);
		putb(*ident);
		putb(0x20);
	}
	putname();
	datapos += *ident;
}
