/*
 * mainu.c: P.mainu.p (PLZ/SYS): the main program: the options, the files, the end
 */
#include "plzsys.h"

static BYTE listopt; /* -l */
static BYTE verbose; /* -v */
BYTE iorc;
WORD iocnt;
static BYTE errname[64];
WORD codesize;
static BYTE statopt; /* -s */
static BYTE *argptr;
static BYTE *zname = codebuf; /* the name of the Z code file: -o, else the source with .z */
static BYTE *srcname = codebuf;
static BYTE *nameend; /* the p of .p at the end of the name */
static BYTE txend[114] = {
	0x65, 0x6E, 0x64, 0x20, 0x6F, 0x66, 0x20, 0x63, 0x6F, 0x6D, 0x70, 0x69, 0x6C, 0x61, 0x74, 0x69, 0x6F,
	0x6E, 0x3A, 0x20, 0x20, 0x20, 0x30, 0x20, 0x65, 0x72, 0x72, 0x6F, 0x72, 0x28, 0x73, 0x29, 0x20, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x30, 0x20, 0x77, 0x61, 0x72, 0x6E, 0x69, 0x6E, 0x67, 0x28, 0x73, 0x29, 0x0D,
	0x20, 0x20, 0x20, 0x20, 0x30, 0x20, 0x64, 0x61, 0x74, 0x61, 0x20, 0x62, 0x79, 0x74, 0x65, 0x73, 0x20,
	0x20, 0x20, 0x20, 0x20, 0x20, 0x30, 0x20, 0x7A, 0x2D, 0x63, 0x6F, 0x64, 0x65, 0x20, 0x62, 0x79, 0x74,
	0x65, 0x73, 0x20, 0x20, 0x20, 0x20, 0x73, 0x79, 0x6D, 0x62, 0x6F, 0x6C, 0x20, 0x74, 0x61, 0x62, 0x6C,
	0x65, 0x20, 0x20, 0x30, 0x25, 0x20, 0x66, 0x75, 0x6C, 0x6C, 0x0D, 0
};
static BYTE *txdata = &txend[0x33]; /* the places of the numbers in txend */
static BYTE *txcode = &txend[0x45];
static BYTE *txnerr = &txend[0x13];
static BYTE *txnwarn = &txend[0x23];
static BYTE *txfull = &txend[0x67];
static BYTE txoption[] = "plzsys: illegal option: ";
static BYTE txnofile[] = "plzsys: file not found: ";
static BYTE txnoname[] = "plzsys: no file name\r";
static BYTE txabort[] = "plzsys: abort\r";
static BYTE txu8000[] = "U8000";
static BYTE txsm4[] = "-SM-4";
static BYTE txnull[] = "/dev/null ";
static BYTE crbyte = 0x0D;

/* Closes the files; deletes the temporary file and, without errors, the error file; with errors the Z code file
   is emptied. */
static void closeall(void)
{
	iorc = CLOSE(lusrc);
	iorc = CLOSE(lulst);
	if (nerrors != 0 && dumping == 0 && tracing == 0) {
		iorc = SEEK(luz, 0, 0, 0);
		iorc = TRUNC(luz);
	}
	iorc = CLOSE(luz);
	if (tracing == 1)
		iorc = CLOSE(lutrace);
	if (erropt == 1) {
		if ((WORD)(nerrors + nwarnings) > 0) {
			iorc = CLOSE(luerr);
		} else {
			iorc = DELETE(luerr, errname);
			iorc = CLOSE(luerr);
		}
	}
}

/* Ends the compilation with a message. */
void giveup(void)
{
	BYTE rc;

	nerrors++;
	closeall();
	PUTSEQ(lumsg, txabort, 0x0E, &rc);
	quit();
}

static BYTE upper(BYTE c)
{
	if (c >= 0x61 && c <= 0x7A)
		return c + 0xE0;
	else
		return c;
}

/* The number of equal characters (p without regard to case), at most n. */
static BYTE match(BYTE *p, BYTE *q, BYTE n)
{
	BYTE i;

	for (i = 0; i < n && upper(*p) == *q; i++) {
		p++;
		q++;
	}
	return i;
}

/* -o: the name of the Z code file. */
static BYTE outoption(void)
{
	BYTE ok;

	ok = 1;
	zname = argptr;
	for (;;) {
		if (*argptr == 0x20 || *argptr == 9 || *argptr == 0x0D)
			break;
		argptr++;
	}
	argptr--;
	return ok;
}

/* The name of the error file is kept for its deletion. */
static void keepname(BYTE *p)
{
	BYTE *q;

	q = errname;
	for (;;) {
		*q = *p;
		if (*q == 0x20 || *q == 9 || *q == 0x0D)
			break;
		p++;
		q++;
	}
}

/* -t: the target machine: U80, U8000S, U8000NS, or a word that ends in -SM-4 (as U8000NS with the byte at the
   lower address). */
static BYTE targetopt(void)
{
	BYTE ok, n;

	ok = 1;
	target = argptr;
	n = match(target, txu8000, 5);
	if (n == 3) {
		machine = U80;
		evenalign = 1;
		argptr += 2;
		bytelow = 1;
		targetlen = (WORD)(argptr + 1 - target);
		noext = 0xFF;
	} else {
		if (n == 5) {
			argptr += 5;
			switch (*argptr & 0xDF) {
			case 0x53:
				machine = U8000S;
				evenalign = 2;
				bytelow = 0;
				noext = 0;
				targetlen = (WORD)(argptr + 1 - target);
				return ok;
			case 0x4E:
				argptr++;
				if ((*argptr & 0xDF) == 0x53) {
					machine = U8000NS;
					evenalign = 2;
					bytelow = 0;
					noext = 0;
					targetlen = (WORD)(argptr + 1 - target);
					return ok;
				}
				break;
			}
		}
		n = match(target, txsm4, 5);
		if (n == 5) {
			argptr += 4;
			machine = U8000NS;
			evenalign = 2;
			bytelow = 1;
			noext = 0;
			targetlen = (WORD)(argptr + 1 - target);
		} else {
			ok = 0;
		}
	}
	return ok;
}

/* The name of the source (.p or .P is added) and its opening. */
static void source(void)
{
	BYTE *p, c, addp;
	WORD n;

	for (;;) {
		if (*argptr == 0x0D || *argptr == 0x3B) {
			put(lumsg, txnoname, 0x15);
			giveup();
		} else if (*argptr == 0x20 || *argptr == 9) {
			argptr++;
		} else {
			break;
		}
	}
	p = codebuf;
	n = 0;
	c = *argptr;
	for (;;) {
		if (*argptr == 0x20 || *argptr == 0x0D || *argptr == 9 || *argptr == 0x3B)
			break;
		*p = *argptr;
		p++;
		argptr++;
		n++;
	}
	argptr--;
	*p = 0x0D;
	n++;
	p--;
	addp = 1;
	if (*p == 0x50 || *p == 0x70) {
		p--;
		if (*p == 0x2E)
			addp = 0;
		p++;
	}
	if (addp == 1) {
		p++;
		*p = 0x2E;
		p++;
		*p = (c & 0x20) | 0x50;
		p++;
		*p = 0x0D;
		p--;
		n += 2;
	}
	nameend = p;
	iorc = OPEN(lusrc, codebuf, 0);
	if (iorc == 0xC7) {
		put(lumsg, txnofile, 0x18);
		put(lumsg, codebuf, n);
		giveup();
	}
	chkio(lusrc);
}

/* Opens the listing, the Z code file, the error file, the temporary file: the name of the source with l, z, e in
   place of p. */
static void openfiles(void)
{
	BYTE *p;

	p = nameend;
	if (p == NULL) {
		put(lumsg, txnoname, 0x15);
		giveup();
	}
	*p -= 0x50 - 0x4C;
	if (listopt == 1)
		iorc = OPEN(lulst, srcname, 1);
	else
		iorc = OPEN(lulst, txnull, 1);
	chkio(lulst);
	*p += 0x5A - 0x4C;
	iorc = OPEN(luz, zname, 1);
	chkio(luz);
	if (erropt == 1) {
		*p += 0x45 - 0x5A;
		iorc = OPEN(luerr, srcname, 1);
		keepname(srcname);
		chkio(luerr);
	}
	if (tracing == 1) {
		*p = 0x58;
		lutrace = 9;
		iorc = OPEN(lutrace, srcname, 1);
		chkio(lutrace);
	}
	*srcname = 0x3B;
	opentmp();
}

/* The command line up to the name of the source. */
static void options(void)
{
	BYTE skip, c, *ok;
	WORD p;

	verbose = 0;
	statopt = 0;
	tracing = 0;
	erropt = 0;
	verbose = 0;
	listopt = 0;
	c = 1;
	for (;;) {
		if (*argptr == 0x0D || *argptr == 0x3B) {
			openfiles();
			return;
		} else if (*argptr == 0x20 || *argptr == 9) {
		} else {
			ok = argptr;
			if (*argptr != 0x2D) {
				source();
			} else {
				argptr++;
				skip = *argptr & 0xDF;
				switch (skip) {
				case 0x4F: case 0x54:
					argptr++;
					if (*argptr == 0x20 || *argptr == 9)
						argptr++;
					else
						goto out;
					for (;;) {
						if (*argptr == 0x20 || *argptr == 9)
							argptr++;
						else
							break;
					}
					switch (skip) {
					case 0x54:
						c = targetopt();
						break;
					case 0x4F:
						c = outoption();
						break;
					}
					if (c == 0)
						goto out;
					break;
				case 0x4C:
					listopt = 1;
					break;
				case 0x45:
					erropt = 1;
					break;
				case 0x56:
					verbose = 1;
					break;
				case 0x58:
					tracing = 1;
					break;
				case 0x53:
					statopt = 1;
					break;
				case 0x4E:
					argptr++;
					if ((*argptr & 0xDF) == 0x43) {
						debugcon = 0;
					} else if ((*argptr & 0xDF) == 0x44) {
						debugcon = 0;
						debug = 0;
					} else {
						argptr--;
						goto out;
					}
					break;
				default:
					goto out;
				}
			}
		}
		argptr++;
	}
out:
	put(lumsg, txoption, 0x18);
	p = (WORD)(argptr + 1 - ok);
	put(lumsg, ok, p);
	put(lumsg, &crbyte, 1);
	giveup();
}

/* The whole compilation, the last line with the numbers, the status. */
void compile(BYTE *args)
{
	BYTE n;

	argptr = args;
	options();
	if (verbose == 1) {
		copy(versionp, linename, 4);
		copy(target, linetarg, targetlen);
		put(lumsg, line, linelen);
	}
	if (erropt == 1)
		put(luerr, line, linelen);
	nextch();
	inittypes();
	compmod();
	if (nerrors == 0 || dumping == 1 || tracing == 1) {
		finish();
		numtext(datasize, txdata, 0x0A, 5, &n);
		numtext(codesize, txcode, 0x0A, 5, &n);
	}
	numtext(nerrors, txnerr, 0x0A, 4, &n);
	numtext(nwarnings, txnwarn, 0x0A, 4, &n);
	numtext(pctfull(), txfull, 0x0A, 3, &n);
	if (verbose == 1) {
		put(lumsg, txend, 0x71);
		put(lulst, txend, 0x71);
	}
	if (erropt == 1 && (WORD)(nerrors + nwarnings) > 0)
		put(luerr, txend, 0x71);
	if (statopt == 1) {
		hashstat(lulst);
		hashstat(lumsg);
	}
	closeall();
	if (nerrors != 0)
		exit(1);
	else
		exit(0);
}
