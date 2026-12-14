/*
 * scanner.c: scanner.p of /bin/as (PLZ/SYS), the overlay of pass 1: the scanner. nextch reads a character (and
 * echoes it with -^), cls is the class of a character, gettok reads a token (names, numbers in the radix 10 or %,
 * %(r)..., strings with the escapes of %, the operators of ops1 and ops2, comments); advance moves the token into
 * the variables of the parser.
 *
 * The classes: 0 invalid, 1 the end (%7F), 2 quote, 3 %, 4 blank (and !), 5 an operator, 6 a hex letter, 7 another
 * letter or _, 8 a digit. cls has 128 bytes in the original and is indexed by any byte of the source: a byte of
 * %80 or more takes its class from the data behind cls (kept below).
 */
#include "pass1.h"

BYTE *tokend;
BYTE tokwarn;
static BYTE msgovf[] = "Symbol Table Overflow\r";
BYTE ovfdone;
static const BYTE cls[256] = {
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x04, 0x04, 0x00, 0x05, 0x05, 0x03, 0x00, 0x02, 0x05, 0x05, 0x05, 0x05, 0x04, 0x05, 0x05, 0x05,
	0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x05, 0x04, 0x05, 0x05, 0x05, 0x05,
	0x05, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07,
	0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x05, 0x00, 0x05, 0x05, 0x07,
	0x00, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07,
	0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x07, 0x04, 0x05, 0x04, 0x00, 0x01,
	/* 128..255: the bytes behind cls in the data of the original (0x5d24..0x5da4): ops1, ops2, x5d62, pops1,
	   pops2, symclass, the CASE tables of the module */
	0x85, 0x12, 0x01, 0x2b, 0x01, 0x2d, 0x01, 0x2a, 0x01, 0x2f, 0x01, 0x28, 0x01, 0x29, 0x01, 0x5b,
	0x01, 0x5d, 0x01, 0x2e, 0x01, 0x23, 0x01, 0x40, 0x01, 0x3d, 0x01, 0x3a, 0x01, 0x3c, 0x01, 0x3e,
	0x01, 0x24, 0x01, 0x7c, 0x01, 0x3f, 0x97, 0x07, 0x02, 0x3a, 0x3d, 0x02, 0x3c, 0x3e, 0x02, 0x3c,
	0x3d, 0x02, 0x3e, 0x3d, 0x02, 0x3c, 0x3c, 0x02, 0x3e, 0x3e, 0x02, 0x2f, 0x2f, 0x00, 0x00, 0x00,
	0x5d, 0x24, 0x5d, 0x4a, 0x50, 0x51, 0x51, 0x51, 0x51, 0x51, 0x52, 0x52, 0x52, 0x52, 0x52, 0x52,
	0x52, 0x52, 0x53, 0x53, 0x53, 0x53, 0x53, 0x53, 0x54, 0x55, 0x55, 0x55, 0x56, 0x53, 0x55, 0x55,
	0x55, 0x55, 0x7f, 0x0d, 0x00, 0x00, 0x48, 0x22, 0x48, 0x1a, 0x48, 0x20, 0x02, 0x03, 0x08, 0x07,
	0x06, 0x00, 0x48, 0x7e, 0x48, 0x74, 0x48, 0x74, 0x48, 0x74, 0x48, 0x74, 0x48, 0x74, 0x27, 0x25,
};
static BYTE ops1[38] = {0x85, 18, 1, 0x2B, 1, 0x2D, 1, 0x2A, 1, 0x2F, 1, 0x28, 1, 0x29, 1, 0x5B, 1, 0x5D, 1, 0x2E,
			1, 0x23, 1, 0x40, 1, 0x3D, 1, 0x3A, 1, 0x3C, 1, 0x3E, 1, 0x24, 1, 0x7C, 1, 0x3F};
static BYTE ops2[24] = {0x97, 7, 2, 0x3A, 0x3D, 2, 0x3C, 0x3E, 2, 0x3C, 0x3D, 2, 0x3E, 0x3D, 2, 0x3C, 0x3C,
			2, 0x3E, 0x3E, 2, 0x2F, 0x2F, 0};
WORD x5d62;
static BYTE *pops1 = &ops1[0];
static BYTE *pops2 = &ops2[0];
static const BYTE symclass[30] = {0x50, 0x51, 0x51, 0x51, 0x51, 0x51, 0x52, 0x52, 0x52, 0x52, 0x52, 0x52, 0x52, 0x52,
				  0x53, 0x53, 0x53, 0x53, 0x53, 0x53, 0x54, 0x55, 0x55, 0x55, 0x56, 0x53, 0x55, 0x55,
				  0x55, 0x55};

/* Reads the next source character into nxt_ch; with -^ (trace) echoes it to unit 2. */
void nextch(void)
{
	nxt_ch = as_getc();
	if (trace == TRUE)
		putch(2, nxt_ch);
}

/* The symbol table is full: says so once (ovfdone) and skips the rest of the source to the end (%7F), counting its
   lines. */
void symovf(void)
{
	BYTE rc;

	if (ovfdone == 0) {
		(void)PUTSEQ(2, &msgovf[0], 22, &rc);
		for (;;) {
			nextch();
			if (nxt_ch == 0x0D)
				nexteols += 1;
			else if (nxt_ch == 0x7F)
				break;
		}
		if (trace == TRUE)
			(void)PUTSEQ(2, &msgovf[0], 22, &rc);
		ovfdone = TRUE;
	}
}

/* A token runs into a letter, digit, % or quote right behind it: error 1. */
void badch(void)
{
	switch (cls[nxt_ch]) {
	case 6: case 7: case 8: case 3: case 2:
		as_error(1);
	}
}

/* The value of nxt_ch as a digit of radix (0..9, A..F in either case); %FF when nxt_ch is no digit of that radix. */
BYTE digit(BYTE radix)
{
	BYTE v;

	if (cls[nxt_ch] == 8)
		v = (BYTE)(nxt_ch - 0x30);
	else if (cls[nxt_ch] == 6)
		v = (BYTE)((nxt_ch & 0x4F) - 0x37);
	else
		return 0xFF;
	if (radix <= v)
		v = 0xFF;
	return v;
}

/* Reads a number of the given radix from nxt_ch on into the long nextsection:nextslocation (through pnval); error
   %0D when it does not start with a digit. */
void number(BYTE radix)
{
	WORD base[2], d[2], t[2];

	d[0] = 0;
	base[0] = 0;
	base[1] = radix;
	nextsection = 0;
	nextslocation = digit(radix);
	if ((BYTE)nextslocation == 0xFF)
		as_error(0x0D);
	else {
		for (;;) {
			nextch();
			lmul(pnval, &base[0], &t[0]);
			d[1] = digit(radix);
			if ((BYTE)d[1] == 0xFF)
				break;
			ladd(&t[0], &d[0], pnval);
		}
	}
}

/* Whether the counted string s (length byte, then the characters, each XORed with x) equals the token in tokstr. */
BYTE match(BYTE *s, BYTE x)
{
	BYTE *q = tokstr;
	BYTE n = *s;

	if (*s != *q)
		return 0;
	for (;;) {
		if (n == 0)
			return TRUE;
		s++;
		q++;
		if ((*s ^ x) != *q)
			return 0;
		n -= 1;
	}
}

/* The escape behind % in a string: %R %L %P %T %Q %% or two hex digits; the character goes to nxt_ch. Returns TRUE
   after an error (%0C). */
BYTE escape(void)
{
	BYTE hi, lo;

	nextch();
	switch (nxt_ch) {
	case 0x52: case 0x72: nxt_ch = 0x0D; break;
	case 0x4C: case 0x6C: nxt_ch = 0x0A; break;
	case 0x50: case 0x70: nxt_ch = 0x0C; break;
	case 0x54: case 0x74: nxt_ch = 0x09; break;
	case 0x51: case 0x71: nxt_ch = 0x27; break;
	case 0x25: nxt_ch = 0x25; break;
	case 0x27:
		as_error(0x0C);
		return TRUE;
	default:
		hi = digit(16);
		if (hi != 0xFF) {
			nextch();
			lo = digit(16);
			if (lo != 0xFF) {
				nxt_ch = (BYTE)(hi * 16 + lo);
				return 0;
			}
		}
		as_error(0x0C);
		return TRUE;
	}
	return 0;
}

/* Appends nxt_ch to the token in tokstr (length byte, then the characters); error %E6 when it is longer than 127. */
void addch(void)
{
	if (*tokstr == 128 - 1) {
		as_error(0xE6);
		*tokstr = 0;
		tokend = tokstr + 1;
	} else {
		*tokend = nxt_ch;
		*tokstr += 1;
		tokend++;
	}
}

/* Searches the token in an operator table (start code, count, length per entry, then the entries): the code of the
   entry found, %FF when none. */
BYTE oplookup(BYTE *t, BYTE x)
{
	BYTE k = *t, n;
	WORD step;

	t++;
	n = *t;
	t++;
	step = (WORD)(*t + 1);
	for (;;) {
		if (n == 0)
			return TRUE;
		if (match(t, x) != 0)
			return k;
		k += 1;
		t += step;
		n -= 1;
	}
}

/* Whether a name behind $ is taken as a declaration here (inside a procedure, not during LOCAL unless the current
   token is %B6). */
BYTE isxx(void)
{
	if (curprocid != 0 && (localdecl == 0 || tok == 0xB6))
		return TRUE;
	return 0;
}

/* Loads the next token from its symbol nextid: nexttok, its class nexttyp (symclass for the kinds %66..%82, else
   %50), nextsflags and the value nextsection:nextslocation. */
void tokinfo(void)
{
	symptr = symaddr(nextid);
	nexttok = S_KIND(symptr);
	if (nexttok > 0x65 && nexttok <= 0x82)
		nexttyp = symclass[nexttok - 0x65];
	else
		nexttyp = 0x50;
	nextsflags = S_ATTR(symptr);
	nextsection = S_VHI(symptr);
	nextslocation = S_VLO(symptr);
}

/* The name in tokstr as the next token: looked up (entered when new), tokinfo; a keyword (kind %50) takes its code
   as nexttok; an alias (kinds %6C %70 %72 %6A) is followed to the symbol it names. */
void ident(void)
{
	badch();
	nextid = addsymbol(tokstr);
	tokinfo();
	switch (nexttok) {
	case 0x50:
		nexttok = (BYTE)nextslocation;
		break;
	case 0x6C: case 0x70: case 0x72: case 0x6A:
		symptr = symaddr(nextid);
		nextid = S_VLO(symptr);
		symptr = symaddr(nextid);
		break;
	}
}

/* Reads letters, digits and _ into tokstr; returns the number of non-digits. */
BYTE alnum(void)
{
	BYTE n = 0;

	for (;;) {
		switch (cls[nxt_ch]) {
		case 6: case 7: case 9:
			n += 1;
			break;
		case 8:
			break;
		default:
			return n;
		}
		addch();
		nextch();
	}
}

/* Skips the source up to the character c (counting lines); warning %C7 at the end of the source. */
void skipto(BYTE c)
{
	for (;;) {
		nextch();
		if (nxt_ch == 0x0D)
			nexteols += 1;
		if (nxt_ch == 0x7F) {
			eolerror(0xC7);
			break;
		}
		if (nxt_ch == c)
			break;
	}
}

/* Reads the next token: blanks and comments (between two exclamation marks, // to the end of the line) skipped,
   names, $names, numbers (radix 10, %hex, %(r)digits), strings (up to 4 characters as the value), operators of one
   or two characters (ops1, ops2), the end of the source (%7D); sets nexttok and nexttyp. */
void gettok(void)
{
	BYTE c, n;
	BYTE *q;
	WORD len;
	LONG v;

	dummy1();
	*tokstr = 0;
	tokend = tokstr + 1;
	for (;;) {
		switch (cls[nxt_ch]) {
		case 4:
			if (nxt_ch == 0x21)
				skipto(0x21);
			else if (nxt_ch == 0x0D)
				nexteols += 1;
			nextch();
			continue;
		case 7: case 6:
			n = alnum();
			ident();
			break;
		case 5:
			c = nxt_ch;
			addch();
			nextch();
			if (c == 0x24 && cls[nxt_ch] >= 6) {
				c = nxt_ch;
				n = alnum();
				switch (cls[c]) {
				case 6: case 7: case 9:
					ident();
					if (nexttyp != 0x50 || nexttok != 0x53)
						tokwarn = 0x64;
					goto done;
				case 8:
					if (n != 0 || isxx() == 0)
						tokwarn = 0x64;
					ident();
					if (nexttyp != 0x54)
						goto done;
					symptr = symaddr(nextid);
					S_SETVLO(symptr, 0);
					localdecl = TRUE;
					labeldec(nextid);
					localdecl = 0;
					symptr = symaddr(nextid);
					nextid = S_VLO(symptr);
					tokinfo();
					goto done;
				}
			}
			if (cls[nxt_ch] == 5) {
				addch();
				nexttok = oplookup(pops2, 0);
				if (nexttok != 0xFF) {
					if (nexttok == 0x9D) {
						*tokstr = 0;
						tokend = tokstr + 1;
						skipto(0x0D);
						nextch();
						continue;
					}
					nextch();
					goto done;
				}
				tokend--;
				*tokstr -= 1;
			}
			nexttok = oplookup(pops1, 0);
			nextslocation = nexttok;
			if (nexttok != 0xFF)
				goto done;
			as_error(0x0B);
			nextch();
			continue;
		case 8:
			nexttok = 0x67;
			number(10);
			break;
		case 3:
			nexttok = 0x67;
			nextch();
			if (nxt_ch != 0x28) {
				number(16);
				break;
			}
			nextch();
			number(16);
			if (nxt_ch != 0x29)
				as_error(0x28);
			if (nextslocation > 16)
				as_error(0x0A);
			nextch();
			number((BYTE)nextslocation);
			break;
		case 2:
			n = 0;
			for (;;) {
				if (n == 0)
					nextch();
				if (nxt_ch == 0x27)
					break;
				if (nxt_ch == 0x25)
					n = escape();
				else if (nxt_ch == 0x0D)
					nexteols += 1;
				else if (nxt_ch == 0x7F) {
					eolerror(0xC7);
					break;
				} else
					n = 0;
				addch();
			}
			nexttok = 0x68;
			nextch();
			badch();
			nextsection = 0;
			nextslocation = 0;
			len = *tokstr;
			if (len == 0) {
				as_error(0x0E);
				break;
			}
			if (len > 4)
				len = 4;
			/* the first len characters into the last len bytes of nextsection:nextslocation (big-endian) */
			v = 0;
			q = tokstr;
			for (;;) {
				q++;
				v = v << 8 | *q;
				len -= 1;
				if (len == 0)
					break;
			}
			lwset(nval, v);
			break;
		case 1:
			nexttok = 0x7D;
			break;
		default:
			eolerror(0x0F);
			nextch();
			continue;
		}
		break;
	}
done:
	if (nexttok > 0x65 && nexttok <= 0x82)
		nexttyp = symclass[nexttok - 0x65];
	else
		nexttyp = 0x50;
}

/* Makes the next token the current one (curid, typ, tok, sflags, tvalhi, slocation; lflags bit 0: a new line before
   it), counts its lines into eols, gives a pending warning (tokwarn) and reads the next token. */
void advance(void)
{
	curid = nextid;
	typ = nexttyp;
	tok = nexttok;
	sflags = nextsflags;
	if ((lflags & 2) != 0)
		lflags = 1;
	else
		lflags = 0;
	tvalhi = nextsection;
	slocation = nextslocation;
	eols = (WORD)(eols + nexteols);
	nexteols = 0;
	nextid = 0;
	if (tokwarn != 0) {
		eolerror(tokwarn);
		tokwarn = 0;
	}
	gettok();
	if (nexteols != 0)
		lflags |= 2;
}

/* advance twice, keeping the new-line flag of the first token. */
void labelscan(void)
{
	BYTE f = lflags & 1;

	advance();
	advance();
	lflags |= f;
}
