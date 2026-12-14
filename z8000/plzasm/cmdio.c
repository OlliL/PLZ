/*
 * cmdio.c: cmdio.p of /bin/as (PLZ/SYS): the names of the output files; puts (a string to a unit), getc (the
 * source in blocks of 512 bytes; at the end %7F twice, then ERR 199), fopen (OPEN with the messages of as).
 */
#include "plzasm.h"

#define CR71 {CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, \
	      CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, \
	      CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR}

BYTE lstfnb[71] = CR71;
BYTE objfnb[73] = {CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR,
		   CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR,
		   CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR};
BYTE relfnb[71] = CR71;
BYTE name4[71] = CR71;

static WORD n;
static BYTE eofcnt;
static BYTE nfmsg[] = "\rFILE NOT FOUND: ";
static BYTE *p;
static WORD wcount;
static BYTE buf[512];
static WORD bufn;
static BYTE *bufp = &buf[0];
static BYTE errmsg[] = "ERR 199\r";

/* Writes len bytes to the unit lu (fatal error 3 when that fails). */
void as_puts(BYTE lu, BYTE *s, WORD len)
{
	if (len != 0) {
		iolun = lu;
		wcount = put(lu, s, len, &ioerrn);
		if (ioerrn != 0x80)
			fatal(3);
	}
}

/* The next character of the source (unit 4, blocks of 512 bytes); %7F at the end, "ERR 199" and abort when it is
   read past the end three times; fatal error 2 for a read error. */
BYTE as_getc(void)
{
	BYTE c;

	if (bufn == 0) {
		iolun = 4;
		bufp = &buf[0];
		bufn = GETSEQ(4, bufp, 512, &ioerrn);
		if (ioerrn != 0x80) {
			if (ioerrn == 0xC9) {
				if (bufn == 0) {
					eofcnt += 1;
					if (eofcnt < 3)
						return 0x7F;
					as_puts(2, &errmsg[0], 8);
					as_abort();
				}
			} else
				fatal(2);
		}
	}
	c = *bufp;
	bufp++;
	bufn -= 1;
	return c;
}

/* Opens the unit lu with name and mode: "FILE NOT FOUND" and abort when it is not there; fatal error 1 for any
   other error (%82 is accepted for the units 7, 8, 9). */
void as_fopen(BYTE lu, BYTE *name, BYTE mode)
{
	iolun = lu;
	ioerrn = OPEN(lu, name, mode);
	switch (ioerrn) {
	case 0x80:
		break;
	case 0x82:
		if (lu != 7 && lu != 8 && lu != 9)
			fatal(1);
		break;
	case 0xC7:
		as_puts(2, &nfmsg[0], 17);
		n = 0;
		p = name;
		for (;;) {
			if (*p == CR)
				break;
			n += 1;
			p++;
		}
		as_puts(2, name, n);
		as_abort();
		break;
	default:
		fatal(1);
	}
}
