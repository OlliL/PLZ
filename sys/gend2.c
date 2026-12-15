/*
 * gend2.c: P.GEND2.p (PLZ/SYS): the end of the Z code file, the records for the debugger (types, names, line
 * numbers) and the emission of code bytes into codebuf
 */
#include "plzsys.h"

WORD stmt_num = 1; /* the number of the next statement */
/* the debugger codes of the types BBYTE .. BLINT */
static WORD basecode[7] = {
	0, 2, 6, 0x0A, 4, 8, 0x0C
};
static BYTE tyrec; /* the record of a type (puttype): its code */
static BYTE tylen; /* its length */
static WORD tynum; /* the number of the type */
static WORD tyval;
static BYTE tyclass[2];
static WORD tytype;
static BYTE lnrec; /* the record of line numbers (putline) */
static BYTE lnlen = 7;
static WORD lnone;
static WORD lnzero;
static BYTE lntag[2] = { 0x52, 0 };
static WORD lines[10][2]; /* from 1: position and statement */
static BYTE nlines;
static BYTE nmrec; /* the record of a name (putsym): its code */
static BYTE nmlen; /* its length */
static WORD nmsect; /* its section */
static WORD nmval; /* its value */
static BYTE nmclass[2];
static WORD nmtype; /* the code of its type */
static BYTE exrec; /* the record of an EXTERNAL name */
static BYTE exlen;
static WORD extype;
static BYTE underex = '_'; /* the _ before an external name */
static BYTE undersy = '_'; /* the _ before a name of a section */

/* The end record, the code on an even address before it. */
void endmodule(void)
{
	if (machine == U80) {
		flushrun();
		putb(0xFF);
	} else {
		if ((datasize & 1) != 0) {
			dataspace(1);
			datasize++;
		}
		flushrun();
		putb(0x0F);
		putb(1);
	}
	putrec();
}

/* The end of the data: rounds codesize up to an even number. */
static void enddata(void)
{
	flushrun();
	if (machine == U80) {
		putw(0x3BFF);
	} else {
		if ((codesize & 1) != 0) {
			putb(0x20);
			putb(0x39);
			codesize++;
		}
		putb(3);
	}
	putrec();
}

/* Writes a word, the high byte first. */
void putword(BYTE lu, WORD w)
{
	BYTE b[2];

	b[0] = w >> 8;
	b[1] = (BYTE)w;
	put(lu, b, 2);
}

/* Writes w at the position pos of the file. */
static void patch(WORD pos, WORD w)
{
	seekz(pos);
	recinit();
	putw(w);
	putrec();
}

/* Whether a + b exceeds a word. */
BYTE overflow(WORD a, WORD b)
{
	if ((WORD)(a + b) < a)
		return 1;
	else
		return 0;
}

/* The procedure table, the code from the temporary file, then the sizes in the head. */
void finish(void)
{
	putproctab();
	copytmp(luz, lutmp);
	enddata();
	codesize += proctabsize;
	if (machine == U80) {
		seekz(3);
		putw(datasize);
		putw(codesize);
		putw(proctabsize);
		putrec();
	} else {
		if (machine == U8000S) {
			seekz(lenpos - 2);
			if (overflow(datasize, codesize) == 1)
				putw(1);
			else
				putw(0);
		} else {
			seekz(lenpos);
		}
		putw(datasize + codesize);
		putrec();
		patch(tabpos, proctabsize);
		patch(datlpos, datasize);
		patch(codlpos, codesize);
	}
}

/* The head of a line number record. */
static void putlines(void)
{
	put(luz, &lnrec, 1);
	put(luz, &lnlen, 1);
	putword(luz, lnone);
	putword(luz, lnzero);
	put(luz, lntag, 1);
}

/* The record of a type. */
static void puttype(void)
{
	put(luz, &tyrec, 1);
	put(luz, &tylen, 1);
	putword(luz, tynum);
	putword(luz, tyval);
	put(luz, tyclass, 1);
	putword(luz, tytype);
}

/* The lines of a line number record. */
static void putlntab(void)
{
	BYTE i;

	for (i = 1; i <= nlines; i++) {
		putword(luz, lines[i][0]);
		putword(luz, lines[i][1]);
	}
}

/* The record of a name. */
static void putsym(void)
{
	put(luz, &nmrec, 1);
	put(luz, &nmlen, 1);
	putword(luz, nmsect);
	putword(luz, nmval);
	put(luz, nmclass, 1);
	putword(luz, nmtype);
}

/* The record of an external name. */
static void putext(void)
{
	put(luz, &exrec, 1);
	put(luz, &exlen, 1);
	putword(luz, extype);
}

/* The record codes of the U80 and those of the records. */
void setcodes(void)
{
	if (machine == U80) {
		rcdebug = 0x0D;
		rcintern = 0x0E;
		rcglobal = 0x0F;
		rcextern = 0x10;
	}
	tyrec = rcdebug;
	lnrec = rcintern;
	exrec = rcextern;
}

/* Statement n starts at pc; a full table or the last statement (%8000) writes the record. */
void addline(WORD n, WORD pc)
{
	nlines++;
	lines[nlines][0] = pc + codesize;
	if (nlines >= 9 || (n & 0x8000) != 0) {
		lnone = 1;
		lnlen = 7 - 2 + 4 * nlines;
		lntag[0] = (BYTE)((n & 0x8000) / 0x800) + 0x52;
		putlines();
		putlntab();
		nlines = 0;
	}
}

/* A new statement gets its number; f %8000: the last one of a procedure. */
void newstmt(WORD f)
{
	if (debug == 1) {
		if (stmt0 == 0xFFFF) {
			stmt0 = stmt_num;
			stmt_num++;
		} else {
			delstmt(stmt0, lin0);
		}
		lin0 = lineno;
		addstmt(stmt0, lin0);
		stmt0 |= f;
	}
}

/* The number of a type: its place in objtab + 100. */
static WORD typenum(OBJ *t)
{
	return objnum(t) + 100;
}

/* The code of a type for the debugger: a basic type (pointers to them one more) or typenum. */
static WORD typecode(OBJ *t)
{
	WORD r;
	BYTE b;
	OBJ *o;

	if (t == NULL || t->kind == OCONST) {
		r = 0;
	} else {
		o = roottype(t);
		r = typenum(o);
		b = basetype(o);
		switch (b) {
		case BPTR:
			b = basetype(o->link);
			if (b >= BBYTE && b <= BINT)
				r = basecode[b] + 1;
			break;
		case BPROC:
			r = 0x2C;
			break;
		default:
			if (b < BPTR)
				r = basecode[b];
			break;
		}
	}
	return r;
}

/* The type of a procedure name: the sizes of its parameters and results. */
static WORD proctype(OBJ *p)
{
	WORD r, nin, nout;
	OBJ *o;

	if (basetype(p) == BPROC) {
		o = p->link;
		nin = 0;
		nout = 0;
		while (o != NULL) {
			if (o->kind == OPARM)
				nin += o->typ->val;
			else if (o->kind == ORESULT)
				nout += o->typ->val;
			o = o->link;
		}
		if (nin > 0x7F)
			nin = 0x7F;
		if (nout > 0x7F)
			nout = 0x7F;
		r = nin * 0x80 + 0xC000 + nout;
	} else {
		r = typecode(p);
		if (r > 0x37) {
			r = p->typ->val;
			if (r > 0x3FFF)
				r = 0x3FFF;
			r += 0x4000;
		}
	}
	return r;
}

/* The records of a type: pointer, record with its fields, array with its dimensions. */
void dbgtype(OBJ *t, BYTE class)
{
	OBJ *dim;
	WORD w;

	if (debug != 0) {
		tynum = typenum(t);
		tyclass[0] = class;
		switch (basetype(t)) {
		case BPTR:
			tytype = typecode(t->link);
			if (tytype > 0x0C || (tytype & 1) != 0) {
				tylen = 7;
				tyclass[0] += 0x41;
				puttype();
			}
			break;
		case BRECORD:
			tyclass[0] += 0x21;
			for (;;) {
				t = t->link;
				if (t == NULL)
					break;
				tylen = *t->id + 7;
				tyval = t->val;
				tytype = typecode(t->typ);
				puttype();
				put(luz, t->id + 1, *t->id);
			}
			break;
		case BARRAY:
			t = t->link;
			dim = t;
			tyclass[0] += 0x31;
			tyval = dim->typ->val;
			tytype = typecode(dim->typ);
			tylen = 7;
			while (dim != NULL) {
				tylen += 2;
				dim = dim->link;
			}
			puttype();
			dim = t;
			while (dim != NULL) {
				w = dim->val;
				putword(luz, w);
				dim = dim->link;
			}
			break;
		}
	}
}

static BYTE noid[1]; /* the name of an object without one */

/* The record of a name, also the EXTERNAL and GLOBAL names the loader needs. */
void dbgsym(OBJ *o)
{
	BYTE *id, under;

	under = 0;
	id = o->id == NULL ? noid : o->id;
	nmsect = 0;
	nmval = o->val;
	nmtype = typecode(o);
	nmlen = *id + 7;
	switch (o->kind) {
	case OGLOBAL:
		nmrec = rcglobal;
		nmclass[0] = 0;
		if (nmtype == 0x2C)
			nmsect = 1;
		if (machine != U80)
			nmtype = proctype(o);
		if (machine != U80) {
			under = 1;
			nmlen++;
		}
		break;
	case OEXTERN:
		if (machine != U80)
			nmtype = proctype(o);
		extype = nmtype;
		exlen = *id + 2 + 1;
		putext();
		put(luz, &underex, 1);
		put(luz, id + 1, *id);
		return;
	case OCONST:
		if (debugcon == 0)
			return;
		nmrec = rcdebug;
		nmclass[0] = 1;
		break;
	default:
		if (debug == 0 && nmtype != 0x2C)
			return;
		nmrec = rcdebug;
		nmclass[0] = 2;
		switch (o->kind) {
		case OINTERN:
			nmrec = rcintern;
			nmclass[0] = 1;
			if (nmtype == 0x2C)
				nmsect = 1;
			break;
		case OLOCAL:
			nmsect = 0x0200;
			break;
		case ORESULT:
			nmsect = 0x0100;
			break;
		case OPARM:
			break;
		default:
			errorp(249);
			break;
		}
		break;
	}
	putsym();
	if (under == 1)
		put(luz, &undersy, 1);
	put(luz, id + 1, *id);
}

/* A byte of Z code: into codebuf, or into lhsbuf while the left side of an assignment is read (file 0); code
   behind a jump is dropped (warning 8 once). */
void putz(BYTE b)
{
	if (tracing == 1)
		putdec(lumsg, b);
	if (prev_jp != 1) {
		warned = 1;
		if (file == 0) {
			*leftptr = b;
			leftptr++;
			if (&lhsbuf[0x64] == leftptr) {
				errorp(233);
				leftptr = lhsbuf;
			}
			leftpc++;
		} else {
			*codeptr = b;
			codeptr++;
			if (codeptr >= casestk) {
				errorp(232);
				codeptr = &codebuf[1];
			}
			pc++;
		}
	} else if (warned == 1) {
		if (nerrors == 0)
			errorp(8);
		warned = 0;
	}
}

/* A word of Z code. */
void putzw(WORD w)
{
	BYTE hi, lo;

	hi = (BYTE)(w / 0x100);
	lo = (BYTE)w;
	putz(hi);
	putz(lo);
}

/* A number: below %80 one byte, else two with bit 15. */
void putzn(WORD n)
{
	if (n < 0x80)
		putz((BYTE)n);
	else
		putzw(n | 0x8000);
}
