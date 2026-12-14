/*
 * ifile.c: ifile.p of /bin/as (PLZ/SYS), the overlay of pass 1: the intermediate file (unit 7): bytes, words and
 * longs, the location counter, the instruction buffer, the pending new lines, the errors and warnings, the operator
 * buffer. error of the original: as_error.
 */
#include "pass1.h"

static BYTE errtxt[] = "ERROR ";

/* noerror of pass1.p is a BYTE; this module declares it a WORD, so its test reads noerror and nostars behind it as
   one word (`cp _noerror,#%00FF`): noerror is never written (TRUE), the word is %FFxx, the error %EC of a full
   buffer is never given */
static BYTE noerror_word_is_ff(void)
{
	return (WORD)(noerror << 8 | nostars) == 0xFF;
}

/* Writes a byte to the intermediate file (unit 7) through ifilebuf: a full block of 256 bytes is written (fatal error
   3 when that fails) and ifileflg set. */
void iputbyte(BYTE c)
{
	iolun = 7;
	ifilebuf[ifilecount] = c;
	ifilecount = (WORD)(ifilecount + 1);
	if (ifilecount == 256) {
		(void)put(7, &ifilebuf[0], 256, &ioerrn);
		if (ioerrn != 0x80)
			fatal(3);
		ifilecount = 0;
		ifileflg = TRUE;
	}
}

/* Writes two bytes to the intermediate file. */
void iputbyteval(BYTE a, BYTE b)
{
	iputbyte(a);
	iputbyte(b);
}

/* Writes a word to the intermediate file, high byte first. */
void outw(WORD w)
{
	iputbyte((BYTE)(w / 256));
	iputbyte((BYTE)w);
}

/* Writes a record code and a word. */
void outcw(BYTE c, WORD w)
{
	iputbyte(c);
	outw(w);
}

/* Writes a long (two words, high word first). */
void iputlong(WORD *p)
{
	outw(p[0]);
	outw(p[1]);
}

/* Writes a record code and a long. */
void outcl(BYTE c, WORD *p)
{
	iputbyte(c);
	iputlong(p);
}

/* Moves the location counter lc on by n bytes. When lc changed since the last code (nextloc) or no record was
   written yet (locflag), first the record of the address: %10 (relocatable) or %11 (absolute), %28 or %29 when the
   section has jump labels (jprflag). */
void advpc(WORD n)
{
	if (nextloc != lc)
		locflag = 0;
	if (locflag == 0) {
		if (locmode != 1)
			outcw(jprflag == 0 ? 0x10 : 0x28, lc);
		else
			outcw(jprflag == 0 ? 0x11 : 0x29, lc);
	}
	lc = (WORD)(lc + n);
	nextloc = lc;
	locflag = TRUE;
}

/* Writes the current address: record %1C, %2A when the section has jump labels. */
void outpc(void)
{
	outcw(jprflag == 0 ? 0x1C : 0x2A, lc);
}

/* Writes the instruction buffer opbuffer (up to opbufptr) to the intermediate file. */
void flushb(void)
{
	BYTE *p = &opbuffer[0];

	for (;;) {
		if (p >= opbufptr)
			break;
		iputbyte(*p);
		p++;
	}
}

/* flushb and empties opbuffer. */
void iputopr(void)
{
	flushb();
	opbufptr = &opbuffer[0];
}

/* Writes the pending new lines (eols) as record %15 and a word. */
void iputeols(void)
{
	if (eols > 0) {
		iputbyte(0x15);
		outw(eols);
		eols = 0;
	}
}

/* Writes an error record (%1B, the code) to the intermediate file; with -^ also "ERROR code/line" on unit 2. */
void errout(BYTE code, WORD line)
{
	iputbyte(0x1B);
	iputbyte(code);
	if (trace != 0) {
		putstr(2, &errtxt[0], 6);
		putdec(2, (INTEGER)code);
		putch(2, 0x2F);
		puthex(2, line);
		putch(2, 0x0D);
	}
}

/* An error with the code (line 0: pass 2 knows the line from the %15 records). */
void as_error(BYTE code)
{
	errout(code, zero());
}

/* A warning: the pending lines first (iputeols), then the record as error does. */
void eolerror(BYTE code)
{
	iputeols();
	errout(code, zero());
}

/* Appends a byte to the instruction buffer opbuffer; error %EC when it is full (never: noerror_word_is_ff). */
void putb(BYTE c)
{
	if (opbufptr > endopbuf) {
		if (noerror_word_is_ff())
			as_error(0xEC);
	} else {
		*opbufptr = c;
		opbufptr++;
	}
}

/* Appends a word to opbuffer, high byte first. */
void putw(WORD w)
{
	putb((BYTE)(w / 256));
	putb((BYTE)w);
}

/* Drops the last opcode byte (oprptr) and the expression from opbuffer (back to lastopbufptr). */
void removeop(void)
{
	oprptr--;
	opbufptr = lastopbufptr;
}

/* Deletes the byte at lastopbufptr from opbuffer (the %17 of an expression that needs no record). */
void deloprbyte(void)
{
	BYTE *p = lastopbufptr, *q;

	for (;;) {
		q = p + 1;
		if (q == opbufptr)
			break;
		*p = *q;
		p = q;
	}
	opbufptr--;
}

/* Appends a byte to the opcode buffer oprbuf and keeps it in lastopr; error %EC when it is full (never, as putb). */
void putc2(BYTE c)
{
	lastopr = c;
	if (oprptr > endopr) {
		if (noerror_word_is_ff())
			as_error(0xEC);
	} else {
		*oprptr = c;
		oprptr++;
	}
}

/* An expression from the start of opbuffer: %17, oprexpr, then %18 when it needs a record (oprexprflag), else the
   %17 deleted; endopbufptr is the end. Returns the result of oprexpr. */
BYTE initexpr(void)
{
	BYTE r;

	opbufptr = &opbuffer[0];
	lastopbufptr = opbufptr;
	putb(0x17);
	oprexprflag = 0;
	r = oprexpr();
	if (oprexprflag == 0xFF) {
		putb(0x18);
		oprexprflag = 0;
	} else
		deloprbyte();
	endopbufptr = opbufptr;
	return r;
}
