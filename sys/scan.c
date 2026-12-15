/*
 * scan.c: P.scan.p (PLZ/SYS): the scanner: next gives the next token
 */
#include "plzsys.h"

static BYTE idbuf[257]; /* the length, the characters */
static BYTE *idptr;
BYTE tok = 0xFF; /* the current token */
WORD tokval = 0xFFFF; /* its value: a number, the first two characters of a string */
BYTE *ident = idbuf; /* its characters */
BYTE ch; /* the current character */
BYTE nskipped; /* skip1 has passed over so many errors */
BYTE cached; /* find has searched the token */
BYTE prevpos; /* the position of the token before (its column in the line) */
BYTE tokpos; /* of the current token */
BYTE prevch; /* the character before the token */
/* the classes of the characters (C..) */
BYTE cclass[128] = {
	1, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 0, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4,
	0, 5, 0, 3, 0, 2, 5, 5, 5, 5, 4, 5, 5, 5, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 4, 4, 5, 5, 5, 5, 0, 6, 6, 6,
	6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 0, 5, 5, 9, 0, 6, 6, 6, 6, 6,
	6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0, 0, 0, 0, 4
};
/* the first token code, the number, the length of the words, then the words with their length */
static BYTE opers1[32] = {
	5, 0x0F, 1, 0x2B, 1, 0x2D, 1, 0x2A, 1, 0x2F, 1, 0x28, 1, 0x29, 1, 0x5B, 1, 0x5D, 1, 0x2E, 1, 0x23, 1,
	0x5E, 1, 0x3D, 1, 0x3C, 1, 0x3E, 1, 0x3F
};
static BYTE opers2[23] = {
	0x1E, 7, 2, 0x3C, 0x3D, 2, 0x3E, 0x3D, 2, 0x3C, 0x3E, 2, 0x3A, 0x3D, 2, 0x2B, 0x3D, 2, 0x2D, 0x3D, 2,
	0x2E, 0x2E
};
static BYTE words2[17] = {
	0x28, 5, 2, 0x49, 0x46, 2, 0x46, 0x49, 2, 0x44, 0x4F, 2, 0x4F, 0x44, 2, 0x4F, 0x52
};
static BYTE words3[38] = {
	0x37, 9, 3, 0x41, 0x4E, 0x44, 3, 0x41, 0x42, 0x53, 3, 0x44, 0x45, 0x43, 3, 0x45, 0x4E, 0x44, 3, 0x49,
	0x4E, 0x43, 3, 0x4D, 0x4F, 0x44, 3, 0x4E, 0x4F, 0x54, 3, 0x58, 0x4F, 0x52, 3, 0x4E, 0x49, 0x4C
};
static BYTE words4[52] = {
	0x4B, 0x0A, 4, 0x42, 0x59, 0x54, 0x45, 4, 0x43, 0x41, 0x53, 0x45, 4, 0x45, 0x4C, 0x53, 0x45, 4, 0x45,
	0x58, 0x49, 0x54, 4, 0x46, 0x52, 0x4F, 0x4D, 4, 0x54, 0x48, 0x45, 0x4E, 4, 0x54, 0x59, 0x50, 0x45, 4,
	0x57, 0x4F, 0x52, 0x44, 4, 0x4F, 0x52, 0x49, 0x46, 4, 0x4C, 0x4F, 0x4E, 0x47
};
static BYTE words5[26] = {
	0x5F, 4, 5, 0x41, 0x52, 0x52, 0x41, 0x59, 5, 0x45, 0x4E, 0x54, 0x52, 0x59, 5, 0x4C, 0x4F, 0x43, 0x41,
	0x4C, 5, 0x41, 0x4E, 0x44, 0x49, 0x46
};
static BYTE words6[44] = {
	0x6E, 6, 6, 0x47, 0x4C, 0x4F, 0x42, 0x41, 0x4C, 6, 0x4D, 0x4F, 0x44, 0x55, 0x4C, 0x45, 6, 0x52, 0x45,
	0x43, 0x4F, 0x52, 0x44, 6, 0x52, 0x45, 0x50, 0x45, 0x41, 0x54, 6, 0x52, 0x45, 0x54, 0x55, 0x52, 0x4E,
	6, 0x53, 0x49, 0x5A, 0x45, 0x4F, 0x46
};
static BYTE words7[18] = {
	0x79, 2, 7, 0x49, 0x4E, 0x54, 0x45, 0x47, 0x45, 0x52, 7, 0x52, 0x45, 0x54, 0x55, 0x52, 0x4E, 0x53
};
static BYTE words8[29] = {
	0x82, 3, 8, 0x43, 0x4F, 0x4E, 0x53, 0x54, 0x41, 0x4E, 0x54, 8, 0x45, 0x58, 0x54, 0x45, 0x52, 0x4E,
	0x41, 0x4C, 8, 0x49, 0x4E, 0x54, 0x45, 0x52, 0x4E, 0x41, 0x4C
};
static BYTE words9[12] = { 0x8C, 1, 9, 0x50, 0x52, 0x4F, 0x43, 0x45, 0x44, 0x55, 0x52, 0x45 };
static BYTE words12[28] = {
	0x8E, 2, 0x0C, 0x4C, 0x4F, 0x4E, 0x47, 0x5F, 0x49, 0x4E, 0x54, 0x45, 0x47, 0x45, 0x52, 0x0C, 0x4C,
	0x4F, 0x4E, 0x47, 0x7F, 0x49, 0x4E, 0x54, 0x45, 0x47, 0x45, 0x52
};
static BYTE words13[31] = {
	0x91, 2, 0x0D, 0x53, 0x48, 0x4F, 0x52, 0x54, 0x5F, 0x49, 0x4E, 0x54, 0x45, 0x47, 0x45, 0x52, 0x0D,
	0x53, 0x48, 0x4F, 0x52, 0x54, 0x7F, 0x49, 0x4E, 0x54, 0x45, 0x47, 0x45, 0x52, 0
};
/* the tables by the length of the word */
static BYTE *words[15] = {
	NULL, NULL, words2, words3, words4, words5, words6, words7, words8, words9, NULL, NULL, words12,
	words13, NULL
};
static BYTE *opers = opers1;
static BYTE *operpair = opers2;

/* Whether two names are equal; fold %20: q is upper case, p lower case. */
BYTE same(BYTE *p, BYTE *q, BYTE fold)
{
	BYTE r, n;

	if (p == NULL || q == NULL) /* an object without a name */
		return 0;
	n = *q;
	if (*q != *p) {
		r = 0;
	} else {
		for (;;) {
			if (n == 0) {
				r = 1;
				break;
			}
			q++;
			p++;
			if ((*q ^ fold) != *p) {
				r = 0;
				break;
			}
			n--;
		}
	}
	return r;
}

/* The character behind a % in a string; 1: the string ends (%'). */
static BYTE escape(void)
{
	BYTE ended, d, bad;

	ended = 0;
	nextch();
	switch (ch) {
	case 'R': case 'r':
		ch = 0x0D;
		break;
	case 'L': case 'l':
		ch = 0x0A;
		break;
	case 'P': case 'p':
		ch = 0x0C;
		break;
	case 'T': case 't':
		ch = 9;
		break;
	case 'Q': case 'q':
		ch = 0x27;
		break;
	case 0x25:
		ch = 0x25;
		break;
	case 0x27:
		error(12);
		ch = 0x25;
		ended = 1;
		break;
	default:
		d = digit(&bad);
		if (bad == 0) {
			nextch();
			ch = digit(&bad);
			if (bad == 0) {
				ch += d * 0x10;
				return ended;
			}
		}
		scanerr(12);
		break;
	}
	return ended;
}

/* Adds ch to the token (error 230 at 255 characters). */
static void addch(void)
{
	if (*ident == (BYTE)(0 - 1)) {
		scanerr(230);
		*ident = 0;
		idptr = ident + 1;
	} else {
		*idptr = ch;
		(*ident)++;
		idptr++;
	}
}

/* The token code of the current word in a table, %FF none. */
static BYTE keyword(BYTE *p, BYTE fold)
{
	BYTE t, size, stop, i;

	if (p == NULL) {
		t = NONE;
	} else {
		t = p[0];
		stop = p[1] + t;
		size = p[2] + 1;
		i = 2;
		for (;;) {
			if (t >= stop) {
				t = NONE;
				break;
			}
			if (same(ident, &p[i], fold) == 1)
				break;
			t++;
			i += size;
		}
	}
	return t;
}

/* The next token: blanks and comments are passed over; a word is an identifier or a word of the language
   (LONG\x7FINTEGER is the old form of LONG_INTEGER); numbers, strings, operators. */
void next(void)
{
	BYTE fold, *p, e;

	prevch = ch;
	nskipped = 0;
	cached = 0;
	*ident = 0;
	idptr = ident + 1;
	newline = 0;
	for (;;) {
		switch (cclass[ch]) {
		case 4:
			if (ch == '!') {
				do {
					nextch();
				} while (ch != '!');
				nextch();
			} else {
				if (ch == ':') {
					nextch();
					if (ch != '=')
						continue;
					nextch();
					tok = ASSIGN;
					goto out;
				}
				nextch();
			}
			break;
		case 7: case 6:
			do {
				addch();
				nextch();
			} while (cclass[ch] >= 6);
			chkdelim();
			if (*ident > 0x0D) {
				tok = IDENT;
				if (*ident <= 0x7F)
					goto out;
				*ident = 0x7F;
				goto out;
			}
			p = ident + 1;
			if (*p > 0x5A)
				fold = 0x20;
			else
				fold = 0;
			tok = keyword(words[*ident], fold);
			if (tok == NONE)
				tok = IDENT;
			if (tok == 0x92)
				tok = KSINT;
			if (tok == 0x8F)
				tok = KLINT;
			if (noext == 0 || (tok != KLINT && tok != KLONG))
				goto out;
			tok = IDENT;
			goto out;
		case 5:
			addch();
			nextch();
			if (cclass[ch] == 5) {
				addch();
				tok = keyword(operpair, 0);
				if (tok == DOTDOT) {
					nextch();
					addch();
					if (ch != '.')
						scanerr(11);
					tok = DOTS3;
					nextch();
					goto out;
				}
				if (tok != NONE) {
					nextch();
					goto out;
				}
				idptr--;
				(*ident)--;
			}
			tok = keyword(opers, 0);
			if (tok != NONE)
				goto out;
			scanerr(11);
			nextch();
			break;
		case 8:
			decimal();
			goto out;
		case 3:
			hexnum();
			goto out;
		case 2:
			for (;;) {
				nextch();
				if (ch == 0x25) {
					e = escape();
					if (e == 1) {
						addch();
						break;
					}
				} else if (ch == 0x27) {
					break;
				}
				addch();
			}
			tok = STRTOK;
			nextch();
			chkdelim();
			p = ident + 1;
			tokval = *p;
			if (*ident == 0) {
				scanerr(14);
				goto out;
			} else if (*ident == 1) {
				goto out;
			}
			p++;
			tokval += *p * 0x100;
			goto out;
		case 1:
			tok = EOFTOK;
			ch = ' ';
			goto out;
		default:
			scanerr(15);
			nextch();
			break;
		}
	}
out:
	prevpos = tokpos;
	tokpos = nextlen - 2;
}
