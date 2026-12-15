/*
 * genp5.c: P.GENP5.p (PLZ/SYS): the code of a procedure goes to the temporary file, cut into records; constants of
 * LONG type and the tables of CASE get records of their own
 */
#include "plzsys.h"

/* the records: 0x0C what makes no machine code (its length, a tag, the rest), 0x41 code */
static BYTE tx6[] = "ghost_f6 error\r/";
static BYTE tx2err[] = "ghost_f2 error\r/";
static BYTE txcase[] = "case error\r/";

/* Behind a number of one or two bytes. */
static BYTE *skipnum(BYTE *p)
{
	return (*p & 0x80) != 0 ? p + 2 : p + 1;
}

/* A record of n bytes of code. */
static void putcode(BYTE *p, WORD n)
{
	BYTE rec[3];
	WORD i;

	rec[0] = 0x41;
	rec[1] = (BYTE)n;
	rec[2] = 0x20;
	put(lutmp, rec, 3);
	put(lutmp, p, n);
	if (tracing != 0) {
		for (i = 0; i < n; i++) {
			putdec(lumsg, *p);
			p++;
		}
		putchr(lumsg, 0x0D);
	}
}

/* The table of a CASE. */
static BYTE *putcases(BYTE *p, WORD size)
{
	BYTE *q;
	WORD n;

	q = p;
	n = *q;
	if (n >= 0x80) {
		q++;
		n = (n - 0x80) * 0x100 + *q;
	}
	q++;
	n = (WORD)(q - p) + (LONG)(size + 2) * n;
	q = p + n;
	while (n > 0xFF) {
		putcode(p, 0xFF);
		p = p + 0xFF;
		n -= 0xFF;
	}
	putcode(p, n);
	return q;
}

/* The record of a code without machine code. */
static BYTE *putghost(BYTE *p)
{
	static BYTE rec[5]; /* static: the tag of a record not known (an error) is that of the one before */
	BYTE *q;
	WORD size;

	size = 0;
	rec[0] = 0x0C;
	rec[1] = 1;
	q = p + 1;
	switch (*p) {
	case 0x3C:
		rec[1] = *q;
		if (*q != 0) {
			error(242);
			puttext(lumsg, tx6);
		}
		q++;
		break;
	case 0x37:
		rec[2] = 0;
		break;
	case 0x4A:
		switch (*q) {
		case 1:
			rec[2] = 4;
			break;
		case 2:
			rec[2] = 8;
			break;
		case 4:
			rec[0] = 0x0C;
			rec[1] = 3;
			rec[2] = 0x10;
			q++;
			rec[3] = *q;
			q++;
			rec[4] = *q;
			q++;
			put(lutmp, rec, 5);
			return q;
		default:
			error(242);
			puttext(lumsg, tx2err);
			break;
		}
		q++;
		break;
	default:
		rec[2] = *p - 0x0A;
		switch (rec[2]) {
		case 2:
			size = 1;
			break;
		case 1:
			size = 2;
			break;
		case 3:
			size = 4;
			break;
		default:
			error(242);
			puttext(lumsg, txcase);
			break;
		}
		break;
	}
	put(lutmp, rec, rec[1] + 2);
	if (size != 0)
		q = putcases(q, size);
	return q;
}

/* Behind a code with the prefix %3E. */
static BYTE *skipwide(BYTE *p)
{
	BYTE op, *r;

	r = p;
	op = *p;
	if (op == 0x20 || (op >= 0x80 && 0x80 + 0x10 >= op) || op == 0x94 || op == 0x96) {
		r++;
	} else if ((op >= 0x21 && op <= 0x23) || (op >= 0xA8 && 0xF0 + 8 > op)) {
		r += 2;
	} else if (op >= 0x28 && op <= 0x30) {
		r++;
		r = skipnum(r);
		r++;
	} else if ((op >= 0x98 && op < 0xA8) || (op >= 0x70 && op < 0x80)) {
		r += 2;
		r = skipnum(r);
	} else {
		error(241);
	}
	return r;
}

/* As many codes as fit into a record. */
static BYTE *coderun(BYTE *p, WORD *np, BYTE *ghostp)
{
	BYTE *q, ghost, *stop, op;
	WORD n, back;

	q = p;
	stop = p + 0xFF - 5;
	ghost = 0;
	back = 0;
	for (;;) {
		if (q < codeptr) {
			op = *q;
			if (op == 0x37 || op == 0x3C || op == 0x4A) {
				ghost = 1;
			} else {
				if (op < 0x3A || (op >= 0x3F && op <= 0x42) || (op >= 0x80 && op < 0xA8)) {
					q++;
				} else if (op == 0x3A) {
					q++;
					if (*q == 0x0C || *q == 0x0B || *q == 0x0D) {
						ghost = 1;
						back = 1;
						break;
					}
					q++;
					op = *q;
					q = skipnum(q);
					if (op >= 0x0F && op <= 0x11)
						q++;
				} else if (op == 0x3B) {
					q += 2;
				} else if (op == 0x3D) {
					q += 5;
				} else if (op == 0x3E) {
					q++;
					q = skipwide(q);
				} else if (op < 0x80) {
					q++;
					q = skipnum(q);
				} else {
					q += 2;
				}
				if (q <= stop)
					continue;
			}
		}
		break;
	}
	n = (WORD)(q - p) - back;
	*np = n;
	*ghostp = ghost;
	return q;
}

/* The code of a procedure in records. */
void writecode(void)
{
	BYTE *p, *q, ghost;
	WORD n;

	if (nerrors != 0 && tracing == 0)
		return; /* nothing is written (put), and the code may be wrong */
	if (tracing == 1)
		putchr(lumsg, 0x0D);
	p = &codebuf[1];
	n = (WORD)(codeptr - &codebuf[1]);
	for (;;) {
		q = coderun(p, &n, &ghost);
		if (n > 0)
			putcode(p, n);
		if (q >= codeptr)
			break;
		if (ghost == 1)
			q = putghost(q);
		p = q;
	}
}

/* The record of a parameter or result. */
void putparm(BYTE kind, BYTE base, WORD size, WORD off)
{
	BYTE rec[8];

	rec[0] = 0x0C;
	rec[1] = 6;
	rec[2] = kind;
	rec[3] = base;
	putwat(&rec[4], size);
	putwat(&rec[6], off);
	put(lutmp, rec, 8);
}

/* The record of their numbers. */
void putparmcnt(BYTE nin, BYTE nout)
{
	BYTE rec[4];

	rec[0] = 0x0C;
	rec[1] = 2;
	rec[2] = nin;
	rec[3] = nout;
	put(lutmp, rec, 4);
}

/* The end code of a procedure, n the size of its frame. */
void endproc(WORD n)
{
	if (prev_jp == 1) {
		if (warned == 1 && nerrors == 0)
			errorp(8);
		prev_jp = 0;
	}
	if (n == 0) {
		store_opc(0x34, 0);
	} else {
		store_ext(0, QRET, 0x34, n);
		putzn(n);
	}
}
