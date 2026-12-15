/*
 * scanz.c: P.SCANZ.p (PLZ/SYS): the parts of the scanner: numbers, the check behind a word
 */
#include "plzsys.h"

/* An error at the current character. */
void scanerr(BYTE err)
{
	tokpos = nextlen - 1;
	error(err);
}

/* Warning 1 when no delimiter stands behind a word or number. */
void chkdelim(void)
{
	switch (cclass[ch]) {
	case 6: case 7: case 8: case 3: case 2:
		scanerr(1);
		break;
	}
}

void decimal(void)
{
	WORD d, v;

	tok = NUMBER;
	tokval = (BYTE)(ch - '0');
	for (;;) {
		nextch();
		if (cclass[ch] != 8)
			break;
		if (tokval > 0x1999) {
			if (noext == 0)
				scanerr(240);
			else
				scanerr(10);
			tokval = 0;
		}
		v = tokval * 0x0A;
		d = (BYTE)(ch - '0');
		if ((WORD)(0xFFFF - d) < v) {
			if (noext == 0)
				scanerr(240);
			else
				scanerr(10);
		}
		tokval = v + d;
	}
	chkdelim();
}

/* The value of a hexadecimal digit. */
BYTE digit(BYTE *badp)
{
	BYTE v = 0, bad;

	bad = 0;
	if (cclass[ch] == 8)
		v = ch - '0';
	else if (cclass[ch] == 6)
		v = (ch & 0x4F) - 0x37;
	else
		bad = 1;
	*badp = bad;
	return v;
}

void hexnum(void)
{
	BYTE d, bad;

	tok = NUMBER;
	nextch();
	d = digit(&bad);
	if (bad == 1) {
		scanerr(13);
	} else {
		tokval = d;
		for (;;) {
			nextch();
			d = digit(&bad);
			if (bad == 1)
				break;
			if (tokval > 0xFFF) {
				if (noext == 0)
					scanerr(240);
				else
					scanerr(16);
				tokval = 0;
			}
			tokval = tokval * 0x10 + d;
		}
	}
	chkdelim();
}

/* Whether a + or - has a blank before and none behind it. */
BYTE signalone(void)
{
	if (cclass[prevch] == 4 && cclass[ch] != 4)
		return 1;
	else
		return 0;
}
