/*
 * cpu.c: cpu.p of /bin/as (PLZ/SYS) with the global data of as (0x46e8..0x59f4 in the original, the same for pass
 * 1 and pass 2: the loader of the overlay keeps it): the symbol hashtab (2039 words), the flags of the options, the
 * sections, the memory blocks of the symbol space; copy, the output of numbers, put and get (units 6..9 by bytes,
 * the others by PLZ records), closing, abort and the I/O messages, the symbol addresses, the size of a type.
 * The meaning of the data: DATA.md of the reconstructed sources.
 */
#include "plzasm.h"

WORD x46e8;              /* ? (pass 2) */
BYTE jflag;              /* option -j */
WORD ERRCNT;             /* the number of errors (the exit status of pass 2) */
WORD x46ee;              /* ? (pass 2) */
BYTE fflag;              /* option -f */
WORD hashtab[2039];      /* the hash of the symbol table: symbol indices, 0 free, 1 freed */
BYTE ifilebuf[256];      /* the block buffer of the intermediate file */
WORD ifilecount;         /* bytes in ifilebuf */
BYTE ifileflg;           /* TRUE when a block of ifilebuf was written */
BYTE ioerrn;             /* the return code of the last put/get */
BYTE iolun;              /* the unit of the last I/O (for fatal) */
BYTE mlist;              /* option -l */
BYTE longtable[4] = {3, 4, 6, 4};
WORD nextpos = 1;        /* the next free word of the symbol space (symbol index) */
BYTE nextsect = 2;       /* the number of sections */
BYTE obj = TRUE;         /* ? (pass 2) */
WORD ovfflag = 0;        /* option -z */
BYTE inovl;              /* TRUE in pass 2 */
BYTE pcprnt;             /* option -@ */
BYTE print;              /* option -p */
BYTE RCODE;              /* a return code */
WORD RET_BYTE;           /* a count of put */
SECT sectab[15] = {      /* the sections */
	{0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF},
	{0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF},
	{0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF},
	{0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF},
	{0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}, {0, 0, 0, 0, 0, 0, 0, 0, 0xFF}};
BYTE x58c8;              /* ? (pass 2) */
BYTE segmode;            /* TRUE after $SEGMENTED */
BYTE shorttable[4] = {2, 2, 2, 2};
WORD stb0index = 0xFFFF; /* the end of the symbol space in the data */
BLK symchunk[6] = {{0xFFFF, 0, 0}, {0xFFFF, 0, 0}, {0xFFFF, 0, 0},
		   {0xFFFF, 0, 0}, {0xFFFF, 0, 0}, {0xFFFF, 0, 0}};
WORD symptr;             /* the symbol record last looked at (dmem) */
BYTE trace;              /* option -^ */
BYTE x58f7;              /* ? (pass 2) */
WORD x58f8;              /* ? (pass 2) */
BYTE verbose;            /* option -v */
BYTE uoption;            /* option -u */
static BYTE abortmsg[] = "\rAssembler abort\r";
BYTE x590d = 0x10;       /* ? (pass 2) */
static BYTE errbuf[] = "      error on ";
static BYTE m_std[] = "standard output";
static BYTE m_src[] = "source";
static BYTE m_lst[] = "listing";
static BYTE m_obj[] = "object";
static BYTE m_int[] = "intermediate";
static BYTE m_rel[] = "relocation";
static BYTE m_tmp[] = "temporary object";
static BYTE m_file[] = " file\r";
static BYTE m_read[] = "\rRead ";
static BYTE m_write[] = "\rWrite";
static BYTE m_seek[] = "\rSeek ";
static BYTE m_open[] = "\rOpen ";
static WORD bp;          /* the block of symchunk symaddr looks at (an index here) */
WORD base;               /* its first symbol index; also used by other modules */

/* Empty (called before each token and each permanent symbol; guess: a hook left from debugging). */
void dummy1(void)
{
}

/* Empty. */
void dummy2(void)
{
}

/* Exits with code (TRUE when it does not fit a byte). */
void quit(WORD code)
{
	if (code < 256)
		Exit((BYTE)code);
	else
		Exit(TRUE);
}

/* Returns 0. */
WORD zero(void)
{
	return 0;
}

/* Copies n bytes from src to dst. */
void copy(const BYTE *src, BYTE *dst, WORD n)
{
	for (;;) {
		if (n == 0)
			break;
		*dst = *src;
		dst++;
		src++;
		n -= 1;
	}
}

/* Writes v as up to 4 decimal digits right-aligned into p[0..3], blanks in front. */
void putdec3(WORD v, BYTE *p)
{
	BYTE i = 3;

	p += 3;
	for (;;) {
		*p = (BYTE)(v % 10 + '0');
		v = v / 10;
		if (i == 0 || v == 0)
			break;
		i -= 1;
		p--;
	}
	for (;;) {
		if (i == 0)
			break;
		p--;
		*p = ' ';
		i -= 1;
	}
}

/* Writes the low byte of v as two hex digits into p. */
void puthex2(WORD v, BYTE *p)
{
	*p = (BYTE)(((v / 16) & 0xF) + '0');
	if (*p > '9')
		*p += 'A' - '0' - 10;
	p++;
	*p = (BYTE)((v & 0xF) + '0');
	if (*p > '9')
		*p += 'A' - '0' - 10;
}

/* v shifted left by n (right for n < 0, unsigned). */
WORD shift(WORD v, INTEGER n)
{
	WORD r = v;

	if (n < 0) {
		for (;;) {
			r = r / 2;
			n += 1;
			if (n == 0)
				return r;
		}
	}
	for (;;) {
		if (n == 0)
			break;
		r = (WORD)(r + r);
		n -= 1;
	}
	return r;
}

/* v shifted right by n. */
WORD shiftr(WORD v, INTEGER n)
{
	return shift(v, (INTEGER)(0 - n));
}

/* Writes n bytes to the unit lu: the binary units 6..9 by BPUTSEQ, the others by PUTSEQ. */
WORD put(BYTE lu, BYTE *p, WORD n, BYTE *rc)
{
	switch (lu) {
	case 6: case 7: case 8: case 9:
		return BPUTSEQ(lu, p, n, rc);
	}
	return PUTSEQ(lu, p, n, rc);
}

/* Reads n bytes from the unit lu (BGETSEQ for 6..9, GETSEQ for the others). */
WORD get(BYTE lu, BYTE *p, WORD n, BYTE *rc)
{
	switch (lu) {
	case 6: case 7: case 8: case 9:
		return BGETSEQ(lu, p, n, rc);
	}
	return GETSEQ(lu, p, n, rc);
}

/* The end of the overlay (flushobj) and every file closed (units 4..9). */
void closeall(void)
{
	flushobj();
	RCODE = CLOSE(4);
	RCODE = CLOSE(6);
	RCODE = CLOSE(5);
	RCODE = CLOSE(7);
	RCODE = CLOSE(8);
	RCODE = CLOSE(9);
}

/* "Assembler abort", every file closed, exit 1. */
void as_abort(void)
{
	closeall();
	RET_BYTE = put(2, &abortmsg[0], 17, &RCODE);
	quit(1);
}

/* An I/O error: "Open/Read/Write/Seek error on" and the file of the unit iolun (2, 3 standard output, 4 source,
   5 listing, 6 object, 7 intermediate, 8 relocation, 9 temporary object), then abort. The callers give the codes
   1..4 and the units 2..9 (another one would leave op, msg, len of the original undefined). */
void fatal(BYTE code)
{
	BYTE *op = 0, *msg = 0;
	WORD len = 0;

	switch (code) {
	case 1: op = &m_open[0]; break;
	case 2: op = &m_read[0]; break;
	case 3: op = &m_write[0]; break;
	case 4: op = &m_seek[0]; break;
	}
	if (op)
		copy(op, &errbuf[0], 6);
	RET_BYTE = put(2, &errbuf[0], 15, &RCODE);
	switch (iolun) {
	case 2: case 3: msg = &m_std[0]; len = 15; break;
	case 4: msg = &m_src[0]; len = 6; break;
	case 5: msg = &m_lst[0]; len = 7; break;
	case 6: msg = &m_obj[0]; len = 6; break;
	case 7: msg = &m_int[0]; len = 12; break;
	case 8: msg = &m_rel[0]; len = 10; break;
	case 9: msg = &m_tmp[0]; len = 16; break;
	}
	if (msg)
		RET_BYTE = put(2, msg, len, &RCODE);
	RET_BYTE = put(2, &m_file[0], 6, &RCODE);
	as_abort();
}

/* The address (dmem) of the symbol index n: in the data (wtab) below stb0index, else in the block of symchunk that
   holds it; 0 (NIL) for 0. */
WORD symaddr(WORD n)
{
	if (n == 0)
		return 0;
	if (n < stb0index)
		return (WORD)(A_wtab + 2 * n);
	base = stb0index;
	for (bp = 0; bp < 6; bp++) {
		if (symchunk[bp].lim > n)
			return (WORD)(symchunk[bp].tab + 2 * (WORD)(n - base));
		base = symchunk[bp].lim;
	}
	return 0; /* not reached: the last block in use has lim %7FFF, the unused ones %FFFF */
}

/* A block of memory for the symbol space: the rest of the data space (chlen0) first, then what getmem gives; 0
   when there is none. Its length in *len. */
WORD achunk(WORD *len)
{
	WORD b;

	if (chlen0 != 0) {
		b = chunk0;
		*len = chlen0;
		chlen0 = 0;
	} else {
		if (chlen1 == 0)
			getmem();
		if (chlen1 != 0) {
			b = chunk1;
			*len = chlen1;
			chlen1 = 0;
		} else {
			b = 0;
			*len = 0;
		}
	}
	return b;
}

/* The size of the type t: BYTE 1, WORD 2, LONG 4, an array its element size times its length (only the element
   size when f), a record its size, a type name that of its type. */
WORD getsize(WORD t, BYTE f)
{
	WORD v = 0, p;

	switch (t) {
	case 0x73: return 1;
	case 0x74: return 2;
	case 0x75: return 4;
	}
	p = symaddr(t);
	switch (dmem[p]) {
	case 0x76:
		t = dget((WORD)(p + 4));
		v = getsize(dget((WORD)(p + 2)), FALSE);
		if (f != TRUE) {
			p = symaddr(t);
			v = (WORD)(dget((WORD)(p + 2)) * v);
		}
		break;
	case 0x77: case 0x7E:
		v = dget((WORD)(p + 2));
		break;
	case 0x78:
		v = getsize(dget((WORD)(p + 4)), f);
		break;
	}
	return v;
}

/* n made even (ALIGN). */
WORD fixsecsize(WORD n)
{
	return (WORD)((n + 1) & 0xFFFE);
}
