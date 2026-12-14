/*
 * cmdline.c: cmdline.p of /bin/as (PLZ/SYS): the command line: the options (-u -z -f -j -v -p -^ -@ -i -l -r
 * -d string -o file, upper or lower case), the source name (.s added when missing; .S, .I, .L, .R for a name whose
 * last part starts with an upper case letter), the names of the listing, the object, the intermediate and the
 * relocation file; opens the source and the intermediate file.
 *
 * The names are counted strings ended by CR (the command line of zdriver.c ends by CR).
 */
#include "plzasm.h"

#define CR71 {CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, \
	      CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, \
	      CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR, CR}

BYTE *scan;
BYTE ifname[71] = CR71;
BYTE srcname[71] = CR71;

static BYTE *start;
static WORD n;
static WORD ext;
static WORD dirlen;
static const BYTE iL[2] = {'.', 'i'}, iU[2] = {'.', 'I'};
static const BYTE *iext = iL;
static const BYTE lL[2] = {'.', 'l'}, lU[2] = {'.', 'L'};
static const BYTE *lext = lL;
static const BYTE rL[2] = {'.', 'r'}, rU[2] = {'.', 'R'};
static const BYTE *rext = rL;
static WORD outflags = 0;
static WORD slen;
static const BYTE sL[2] = {'.', 's'}, sU[2] = {'.', 'S'};
static const BYTE *sext = sL;
static BYTE msg0[] = "\rASSEMBLER ERROR: ";
static BYTE msg1[] = "\rINVALID COMMANDLINE OPTION: ";
static BYTE msg6[] = "\rCOMMAND LINE ERROR: ";
/* cbuf of the original has NAMELEN bytes; the byte behind it is the first of msg2, a CR: a word of more than
   NAMELEN characters is written with it (error) */
static BYTE cbuf[NAMELEN + 1] = {[NAMELEN] = CR};
static BYTE msg2[] = "\rINVALID FILENAME: ";
static BYTE msg4[] = "\rFILENAME TOO LONG: ";
static const BYTE aout[] = "a.out";
static const BYTE tout[] = "t.out";

#define plineb (&version_image[A_plineb - VERSION_BASE])

/* srcname[i] for an index that may be -1 or -2 (a source name of length 0 or 1): in front of srcname lies the
   end of ifname, CR (never written: its names are short) */
static BYTE srcat(int i)
{
	return i >= 0 ? srcname[i] : CR;
}

/* Whether the character at scan separates words (blank, tab, parentheses). */
static BYTE isdelim(void)
{
	switch (*scan) {
	case ' ': case 0x09: case '(': case ')':
		return TRUE;
	}
	return FALSE;
}

/* Whether the character at scan ends the command (CR or ;). */
static BYTE iseol(void)
{
	return *scan == CR || *scan == ';' ? TRUE : FALSE;
}

/* Copies the word at scan to dst (ended by CR); returns its length (more than max: too long, no CR). */
static WORD getword(BYTE *dst, WORD max)
{
	WORD k = 0;

	for (;;) {
		if (iseol() == TRUE || isdelim() == TRUE) {
			*dst = CR;
			break;
		}
		k += 1;
		if (k > max)
			break;
		*dst = *scan;
		dst++;
		scan++;
	}
	return k;
}

/* A command line error: the message of the code (1 invalid option, 2 and 5 invalid file name, 4 too long, 6
   command line error), the word at its start, abort. */
static void error(WORD code)
{
	scan = start;
	switch (code) {
	case 1: as_puts(2, &msg1[0], 29); break;
	case 6: as_puts(2, &msg6[0], 21); break;
	case 2: case 5: as_puts(2, &msg2[0], 19); break;
	case 4: as_puts(2, &msg4[0], 20); break;
	default: as_puts(2, &msg0[0], 18);
	}
	n = getword(&cbuf[0], NAMELEN);
	if (n > NAMELEN) /* a longer word: getword stops at NAMELEN + 1, one byte behind cbuf */
		n = NAMELEN;
	as_puts(2, &cbuf[0], n);
	as_abort();
}

/* Moves scan over the separators. */
static void skipblanks(void)
{
	for (;;) {
		if (isdelim() != TRUE)
			break;
		scan++;
	}
}

/* The length of the last part of the path in s whose end is s[e] (m characters at most), the / not counted. */
static WORD basename(const BYTE *s, WORD e, WORD m)
{
	WORD k = 0;

	for (;;) {
		if (k > m || ((int)e - (int)k >= 0 ? s[e - k] : CR) == '/')
			break;
		k += 1;
	}
	return (WORD)(k - 1);
}

/* Reads the command line: -u -z -f -j -v (the version line) -p -^ -@ -i -l -r -d name (the title of the listing)
   -o name (the object file) and the source name, to which .s is added unless it has it (.S, .I, .L, .R in upper
   case when the name starts with one); error 1 for a second source. */
static void options(void)
{
	for (;;) {
		skipblanks();
		start = scan;
		if (*scan == '-') {
			scan++;
			switch (*scan & 0x5F) {
			case 'U': uoption = TRUE; break;
			case 'Z': ovfflag = TRUE; break;
			case 'F': fflag = TRUE; break;
			case 'J': jflag = TRUE; break;
			case 'V':
				verbose = TRUE;
				as_puts(2, plineb, 48);
				break;
			case 'P': print = TRUE; break;
			case '^': trace = TRUE; break;
			case '@': pcprnt = TRUE; break;
			case 'I': outflags |= 1; break;
			case 'L':
				outflags |= 2;
				mlist = TRUE;
				break;
			case 'R': outflags |= 8; break;
			case 'D':
				scan++;
				skipblanks();
				n = getword(plineb + 18, 19);
				if (n > 19)
					goto bad;
				break;
			case 'O':
				outflags |= 4;
				scan++;
				skipblanks();
				n = getword(&objfnb[0], NAMELEN);
				if (n > NAMELEN || n == 0)
					goto bad;
				if (basename(objfnb, n, n) > 14)
					goto bad;
				break;
			default:
				goto bad;
			}
		} else if (*scan == CR)
			return;
		else {
			if (srcname[0] != CR)
				error(1);
			slen = getword(&srcname[0], NAMELEN);
			ext = basename(srcname, slen, slen);
			dirlen = (WORD)(slen - ext);
			if (srcname[dirlen] >= 'A' && srcname[dirlen] <= 'Z') {
				sext = sU;
				iext = iU;
				lext = lU;
				rext = rU;
			}
			if ((srcat(slen - 1) == 'S' || srcat(slen - 1) == 's') && srcat(slen - 2) == '.')
				slen -= 2;
			else {
				copy(sext, &srcname[slen], 2);
				ext += 2;
			}
			if (NAMELEN - 2 < slen || ext > 14)
				error(4);
		}
		if (*scan != CR)
			scan++;
	}
bad:
	error(1);
}

/* The command line: the names of the object (a.out, t.out with -z), listing (.l), intermediate (.i) and relocation
   (.r) files from the source name; the source opened as unit 4, the intermediate file as unit 7. Error 5 without a
   source. */
void cmdline(void)
{
	options();
	if (srcname[0] != CR) {
		if ((outflags & 4) == 0) {
			if (ovfflag == 0)
				copy(aout, &objfnb[0], 5);
			else
				copy(tout, &objfnb[0], 5);
		}
		if ((outflags & 2) != 0) {
			copy(&srcname[dirlen], &lstfnb[0], (WORD)(ext - 2));
			copy(lext, &lstfnb[(WORD)(ext - 2)], 2);
		}
		if ((outflags & 1) != 0) {
			copy(&srcname[dirlen], &ifname[0], (WORD)(ext - 2));
			copy(iext, &ifname[(WORD)(ext - 2)], 2);
		}
		if ((outflags & 8) != 0) {
			copy(&srcname[dirlen], &relfnb[0], (WORD)(ext - 2));
			copy(rext, &relfnb[(WORD)(ext - 2)], 2);
		}
		as_fopen(4, &srcname[0], 0);
		as_fopen(7, &ifname[0], 1);
	} else
		error(5);
}
