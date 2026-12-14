/*
 * pass2.c: pass2.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the location counter, the errors of a line, the main loop
 * over the records of the intermediate file (translate), pass2, the error lines.
 */
#include "pass2.h"

static WORD x5eb8;       /* the symbol of the current section (dmem) */
/* x5eba (a WORD) is never used */
static WORD x5ebc;       /* the lines of record %15 */
static BYTE x5ebe;       /* code was listed on this line */
static BYTE x5ebf;       /* bexflag saved by %13 */
static WORD x5ec0;       /* a REC (dmem) */
static BYTE x5ec2;       /* the location counter must be written */
static BYTE x5ec3;       /* the record code */
static BYTE x5ec4;
static BYTE x5ec5[] = "LOC    OBJ CODE    STMT SOURCE STATEMENT\r\r";
static BYTE x5eef;       /* the area of a forced location counter */
BYTE bvalflg;            /* BVAL: a byte value */
BYTE forceflg;           /* the location counter is to be listed */
BYTE addrmode;           /* 'A' absolute, 'R' relocatable */
WORD savlocntr;
BYTE savflg;
static BYTE x5ef7[] = "             **** ERROR ";

/* The location counter (k 'A' or 'R', w) to the object when it changed. */
static void outputlocntr(BYTE k, WORD w)
{
	if (x5ec2 != 0 || k != addrmode || w != locntr) {
		x5ec2 = 0;
		locntr = w;
		addrmode = k;
		if (savflg == 0) {
			savflg = TRUE;
			savlocntr = w;
		}
		oputlocnt(addrmode == 'A' ? 0x11 : 0x10, locntr);
	}
}

/* The location counter forced into the listing (record %1C). */
static void forcelocntr(void)
{
	BYTE save;

	if (forceflg == TRUE) {
		save = currentarea;
		currentarea = x5eef;
		listlocntr();
		currentarea = save;
	}
}

/* An error of the current line (20 at most, each code once unless -@; TRUE always). */
void saverror(BYTE c)
{
	BYTE i = 0;

	errflg = TRUE;
	if (c != TRUE && pcprnt == 0) {
		for (;;) {
			if (errorbuffer[i] == c || i == errcount)
				break;
			i += 1;
		}
	} else
		i = errcount;
	if (errcount < 20 && i == errcount) {
		errorbuffer[errcount] = c;
		errpcbuffer[errcount] = zero();
		errcount += 1;
	}
}

/* An instruction (optab index w): its code, then the line. */
static void instructiontag(WORD w)
{
	translateinstr(w);
	if (newline == 0) {
		if (bexflag == 0)
			listcr(1);
	} else {
		nextline();
		x5ebe = 0;
	}
}

/* Record %1B: an error of pass 1. */
static void errortag(void)
{
	saverror(getifilebyte());
}

/* Any other record: a value (the location counter %30 %31, a byte, word, long of an initialisation). */
static void getinitag(void)
{
	x5ec0 = OFFP(0);
	initop(x5ec0);
	(void)gettag(x5ec3, x5ec0);
	switch (R_KIND(x5ec0)) {
	case 0x31:
		outputlocntr('R', R_F4(x5ec0));
		break;
	case 0x30:
		outputlocntr('A', R_F4(x5ec0));
		break;
	case 0x32:
		x5ebe = TRUE;
		forceflg = 0;
		sectioncheck();
		putlistbyte(0x32, (BYTE)R_F4(x5ec0));
		oputldbyte(0x32, R_B6(x5ec0), (BYTE)R_F4(x5ec0));
		break;
	case 0x34:
		x5ebe = TRUE;
		forceflg = 0;
		sectioncheck();
		putlistword(0x34, R_F4(x5ec0));
		oputldword(0x34, R_B6(x5ec0), R_F4(x5ec0));
		break;
	case 0x36:
		x5ebe = TRUE;
		forceflg = 0;
		sectioncheck();
		putlistlong(0x36, R_F2(x5ec0), R_F4(x5ec0));
		oputldlong(0x36, 0, R_F2(x5ec0), R_F4(x5ec0));
		break;
	default:
		forcelocntr();
		saverror(0xFE);
	}
}

/* The records of the intermediate file up to its end (record 3) or the end of a module. */
static void translate(void)
{
	BYTE n;
	WORD w;

	instrerrflg = 0;
	for (;;) {
		x5ec3 = getifilebyte();
		switch (x5ec3) {
		case 0x1B:
			errortag();
			break;
		case 0x15: case 0x1A:
			forcelocntr();
			if (x5ec3 == 0x15)
				x5ebc = getifileword();
			if (newline == 0) {
				if (x5ebe == TRUE && bexflag == 0)
					listcr(1);
				x5ebc -= 1;
				if (errflg == TRUE) {
					listerrors();
					errflg = 0;
				}
			}
			newline = TRUE;
			x5ebe = 0;
			if (x5ec3 == 0x15 && onelineflag == TRUE) {
				if ((WORD)onelncount > x5ebc)
					onelncount = (BYTE)(onelncount - (BYTE)x5ebc);
				else {
					listline((WORD)(x5ebc - onelncount));
					onelineflag = 0;
					onelncount = 0;
				}
			} else if (x5ec3 == 0x15)
				listline(x5ebc);
			else {
				listline(1);
				onelineflag = TRUE;
				onelncount += 1;
			}
			break;
		case 0x1C: case 0x2A:
			forceflg = TRUE;
			w = getifileword();
			if (x5ec3 == 0x2A)
				w = (WORD)(w + sectab[currentsection].i);
			x5eef = currentarea;
			savflg = TRUE;
			savlocntr = w;
			break;
		case 0x16:
			sectioncheck();
			forcelocntr();
			w = getifileword();
			instructiontag(w);
			if (endseg == TRUE) {
				endseg = 0;
				oputendmod();
				return;
			}
			break;
		case 0x27:
			w = transjprinst();
			sectioncheck();
			forcelocntr();
			instructiontag(w);
			if (endseg == TRUE) {
				endseg = 0;
				oputendmod();
				return;
			}
			break;
		case 0x2B:
			sectab[getifilebyte()].i = 0;
			break;
		case 0x03:
			forcelocntr();
			dumpinit();
			oputendmod();
			return;
		case 0x0F:
			x5ec2 = TRUE;
			currentsection = getifilebyte();
			x5eb8 = findsymbol(sectab[currentsection].a);
			currentarea = (BYTE)R_F4(x5eb8);
			oputbegsec(currentsection);
			break;
		case 0x19:
			x5ec3 = getifilebyte();
			switch (x5ec3) {
			case 0: listflag = 0; break;
			case 0x40: listflag = TRUE; break;
			case 1:
				ttyflag = 0;
				stmtcol = 0x13;
				initlimit = 0x0F;
				break;
			case 0x41:
				ttyflag = TRUE;
				stmtcol = 0x0F;
				initlimit = 0x0A;
				break;
			case 2: bexflag = 0; break;
			case 0x42: bexflag = TRUE; break;
			case 0x80: pageflag = TRUE; break;
			}
			break;
		case 0x0C:
			oputmess();
			break;
		case 0x1D:
			x5ebe = TRUE;
			sectioncheck();
			getoperand(0);
			bvalflg = TRUE;
			p518c(0);
			bvalflg = 0;
			break;
		case 0x1E:
			x5ebe = TRUE;
			sectioncheck();
			getoperand(0);
			getwordfield(0);
			break;
		case 0x1F:
			x5ebe = TRUE;
			sectioncheck();
			getoperand(0);
			p5398(0);
			break;
		case 0x41:
			x5ebe = TRUE;
			sectioncheck();
			x5ec3 = getifilebyte();
			n = getifilebyte();
			for (;;) {
				n = getifilebyte();
				oputldbyte(0x32, 0, n);
				putlistbyte(0x32, n);
				x5ec3 -= 1;
				if (x5ec3 == 0)
					break;
			}
			break;
		case 0x13:
			x5ebf = bexflag;
			bexflag = TRUE;
			break;
		case 0x12:
			bexflag = x5ebf;
			x5ebe = 0;
			break;
		case 0x40:
			n = getifilebyte();
			oputrep(n);
			repflag = TRUE;
			break;
		default:
			getinitag();
		}
	}
}

/* Pass 2: the head of the listing (the version line of plineb, the column heads), the module head and the symbols
   of the object, the translation, the rest of the listing. */
void pass2(void)
{
	ifilecount = 0;
	objcount = 0;
	readiline = mlist != 0 || print != 0 ? TRUE : 0;
	listcr(2);
	x5ec4 = 0;
	for (;;) {
		listch(plineb[x5ec4]);
		if (plineb[x5ec4] == CR)
			break;
		x5ec4 += 1;
	}
	x5ec4 = 0;
	for (;;) {
		listch(x5ec5[x5ec4]);
		x5ec4 += 1;
		if (x5ec4 == 42)
			break;
	}
	listcol = 0;
	oputmod();
	oputsyms();
	locntr = 0;
	savlocntr = 0;
	addrmode = 'R';
	x5ec2 = TRUE;
	translate();
	flushlfile();
}

/* An error line: "**** ERROR code" in the listing and on unit 2 (the source line before it unless -p), "/value" for
   error %FF and with -@; with the listing off it is turned on for the line. */
void outputerrpc(BYTE code, WORD line)
{
	BYTE i, f;

	if (listflag == 0) {
		listflag = TRUE;
		f = TRUE;
	} else
		f = 0;
	ERRCNT += 1;
	if (readiline == 0)
		listline(0xFFFF);
	if (print == 0 || f == TRUE) {
		i = 0;
		for (;;) {
			if (i >= lastline)
				break;
			putch(2, plineb[i]);
			if (f == TRUE)
				listch(plineb[i]);
			i += 1;
		}
	}
	i = 0;
	for (;;) {
		listch(x5ef7[i]);
		if (print == 0)
			putch(2, x5ef7[i]);
		i += 1;
		if (i == 24)
			break;
	}
	listdecword(code, TRUE);
	if (code == TRUE || pcprnt != 0) {
		listch('/');
		listword(line);
	}
	if (print == 0) {
		putdec(2, (INTEGER)code);
		if (code == TRUE || pcprnt != 0) {
			putch(2, '/');
			puthex(2, line);
		}
		putch(2, CR);
	}
	listcr(1);
	if (f == TRUE)
		listflag = 0;
	errflg = 0;
}
