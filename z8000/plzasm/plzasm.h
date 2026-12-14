/*
 * plzasm.h: the shared declarations of plzasmz8000, the port of the WEGA /bin/as (plzasm 1.6).
 *
 * The types of PLZ: BYTE (and SHORT_INTEGER) 8 bits, WORD (INTEGER) 16 bits, LONG (LONG_INTEGER) 32 bits, all
 * unsigned here; a signed view is written where the original computes signed.
 *
 * The data space of the original: the symbols of as live in memory addressed by 16-bit words (the permanent
 * symbols of pst.s, the area of symstore.s, the memory of getmem up to %F000), and their indices (word addresses
 * relative to wtab) go to the intermediate file. dmem is that 64 KiB data space with the original addresses: what
 * lives there is reached by a WORD address, everything else is an ordinary C object.
 */
#ifndef PLZASM_H
#define PLZASM_H

#include <stdint.h>

typedef uint8_t BYTE;
typedef uint16_t WORD;
typedef uint32_t LONG;
typedef int16_t INTEGER;
typedef int32_t LONG_INTEGER;

#define TRUE 0xFF
#define FALSE 0
#define CR 0x0D
#define NAMELEN 68

/* a WORD as the INTEGER of the Z8000 (two's complement, without the implementation-defined conversion of C) */
#define S16(x) ((INTEGER)(((WORD)(x) & 0x8000) ? (long)(WORD)(x) - 0x10000 : (long)(WORD)(x)))

/* dspace.c (host): the data space of the original */
#define END_ADDR 0x7106 /* _end of /bin/as: data 0x6d00 + bss 0x406 (its header); getmem starts there */
#define SYMSTORE 0x1ce0 /* symstore.s: 6432 bytes */
extern uint8_t dmem[0x10000];
void dspace_init(void);
#define DM(a) (&dmem[(WORD)(a)])
static inline WORD dget(WORD a) { return (WORD)(dmem[a] << 8 | dmem[(WORD)(a + 1)]); }
static inline void dput(WORD a, WORD v) { dmem[a] = (BYTE)(v >> 8); dmem[(WORD)(a + 1)] = (BYTE)v; }

/* the generated data (tools/plzdata.py) */
#include "pst.h"
#include "tables.h"
#include "version.h"

/* zdriver.c */
void pmain(WORD argc, char **argv);

/* main.c */
void asmain(BYTE *cmd);
void flushobj(void);

/* plzio.c: the PLZ I/O package; the RETURNS pairs as a result and an out parameter */
WORD GETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc);
WORD PUTSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc);
BYTE OPEN(BYTE lu, BYTE *name, BYTE mode);
BYTE SEEK(BYTE lu, WORD hi, WORD lo, BYTE mode);
BYTE DELETE(BYTE lu, BYTE *name);
BYTE CLOSE(BYTE lu);
BYTE TRUNC(BYTE lu);

/* unixio.c */
extern WORD LuTable[16];
WORD BGETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc);
WORD BPUTSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc);
void Exit(BYTE code);

/* sstpage.c */
extern WORD chlen0, chunk0, chlen1, chunk1;
void getmem(void);
void stpage(void);

/* soverlay.c */
extern WORD overror;
void overlay(void);

/* fio.c */
extern BYTE prc;
extern WORD pcnt;
extern BYTE width;
BYTE getrc(void);
void putch(BYTE lu, BYTE c);
void putstr(BYTE lu, BYTE *p, WORD n);
void putf(BYTE lu, BYTE *p, BYTE n);
void putdec(BYTE lu, INTEGER v);
void puthex(BYTE lu, WORD v);

/* cmdline.c */
extern BYTE *scan;
extern BYTE ifname[71];
extern BYTE srcname[71];
void cmdline(void);

/* cmdio.c (puts, getc, fopen of the original: as_ in front, they are names of the C library) */
extern BYTE lstfnb[71], objfnb[73], relfnb[71], name4[71];
void as_puts(BYTE lu, BYTE *s, WORD len);
BYTE as_getc(void);
void as_fopen(BYTE lu, BYTE *name, BYTE mode);

/* longmath.c (ldiv of the original: as_ldiv); a long is WORD[2], the high word first */
void lneg(WORD *a, WORD *r);
void lnot(WORD *a, WORD *r);
void ladd(WORD *a, WORD *b, WORD *r);
void lsub(WORD *a, WORD *b, WORD *r);
void lmul(WORD *a, WORD *b, WORD *r);
void as_ldiv(WORD *a, WORD *b, WORD *r);
void lmod(WORD *a, WORD *b, WORD *r);
void land(WORD *a, WORD *b, WORD *r);
void lor(WORD *a, WORD *b, WORD *r);
void lxor(WORD *a, WORD *b, WORD *r);
BYTE leq(WORD *a, WORD *b);
BYTE lne(WORD *a, WORD *b);
BYTE llt(WORD *a, WORD *b);
BYTE lle(WORD *a, WORD *b);
BYTE lgt(WORD *a, WORD *b);
BYTE lge(WORD *a, WORD *b);
void lshr(WORD *a, WORD *n, WORD *r);
void lshl(WORD *a, WORD *n, WORD *r);

/* cpu.c: the global data of as (shared by pass 1 and pass 2) and its small procedures (abort: as_abort) */
typedef struct {
	WORD a, b, c; /* the name symbol, the absolute and the relocatable location counter */
	BYTE d, e;    /* the mode when it was left, the kind */
	WORD f;       /* the size */
	BYTE g, h;    /* the number of jump labels, ? */
	WORD i;       /* the first jump label */
} SECT;
typedef struct {
	WORD lim; /* the first symbol index behind the block */
	WORD tab; /* its address (dmem) */
	WORD x;   /* its length in bytes */
} BLK;
extern WORD x46e8;
extern BYTE jflag;
extern WORD ERRCNT;
extern WORD x46ee;
extern BYTE fflag;
extern WORD hashtab[2039];
extern BYTE ifilebuf[256];
extern WORD ifilecount;
extern BYTE ifileflg;
extern BYTE ioerrn;
extern BYTE iolun;
extern BYTE mlist;
extern BYTE longtable[4];
extern WORD nextpos;
extern BYTE nextsect;
extern BYTE obj;
extern WORD ovfflag;
extern BYTE inovl;
extern BYTE pcprnt;
extern BYTE print;
extern BYTE RCODE;
extern WORD RET_BYTE;
extern SECT sectab[15];
extern BYTE x58c8;
extern BYTE segmode;
extern BYTE shorttable[4];
extern WORD stb0index;
extern BLK symchunk[6];
extern WORD symptr;
extern BYTE trace;
extern BYTE x58f7;
extern WORD x58f8;
extern BYTE verbose;
extern BYTE uoption;
extern BYTE x590d;
extern WORD base;
void dummy1(void);
void dummy2(void);
void quit(WORD code);
WORD zero(void);
void copy(const BYTE *src, BYTE *dst, WORD n);
void putdec3(WORD v, BYTE *p);
void puthex2(WORD v, BYTE *p);
WORD shift(WORD v, INTEGER n);
WORD shiftr(WORD v, INTEGER n);
WORD put(BYTE lu, BYTE *p, WORD n, BYTE *rc);
WORD get(BYTE lu, BYTE *p, WORD n, BYTE *rc);
void closeall(void);
void as_abort(void);
void fatal(BYTE code);
WORD symaddr(WORD n);
WORD achunk(WORD *len);
WORD getsize(WORD t, BYTE f);
WORD fixsecsize(WORD n);

/* the overlays (pass 1, pass 2) */
void pass1(BYTE *cmd);
void p2main(void);
void finishobj(void);

#endif
