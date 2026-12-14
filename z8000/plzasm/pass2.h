/*
 * pass2.h: the declarations of the overlay of pass 2 of /bin/as: /lib/as2 (a.out) and /lib/asz2 (zobj, -z), the
 * same modules but the output: sout.c or zobj.c, chosen by ovfflag (outdispatch.c).
 *
 * The operand record REC (14 bytes) lives in dmem, as the symbols do: the code of pass 2 reads a symbol through the
 * same pointer type (findsymbol). Its fields: kind +0, b1 +1, f2 +2, f4 +4 (f2:f4 a long; of a symbol vhi, vlo), b6
 * +6 (the section), b7 +7, f8 +8 (an external: its offset), fa +10, bc +12 (%FF, or the part: %4A segment, %49
 * offset, %47 high, %46 low byte), bd +13.
 */
#ifndef PASS2_H
#define PASS2_H

#include "plzasm.h"

#define S_KIND(p) dmem[(WORD)(p)]
#define S_ATTR(p) dmem[(WORD)((p) + 1)]
#define S_VHI(p) dget((WORD)((p) + 2))
#define S_VLO(p) dget((WORD)((p) + 4))
#define S_SETVHI(p, v) dput((WORD)((p) + 2), (v))
#define S_SETVLO(p, v) dput((WORD)((p) + 4), (v))
#define S_GRP(p) dmem[(WORD)((p) + 6)]
#define S_LEN(p) dmem[(WORD)((p) + 7)]

#define R_KIND(q) dmem[(WORD)(q)]
#define R_F2(q) dget((WORD)((q) + 2))
#define R_F4(q) dget((WORD)((q) + 4))
#define R_SETF2(q, v) dput((WORD)((q) + 2), (WORD)(v))
#define R_SETF4(q, v) dput((WORD)((q) + 4), (WORD)(v))
#define R_B6(q) dmem[(WORD)((q) + 6)]
#define R_F8(q) dget((WORD)((q) + 8))
#define R_SETF8(q, v) dput((WORD)((q) + 8), (WORD)(v))
#define R_FA(q) dget((WORD)((q) + 10))
#define R_SETFA(q, v) dput((WORD)((q) + 10), (WORD)(v))
#define R_BC(q) dmem[(WORD)((q) + 12)]

/* the places of the records of pass 2 in dmem (the data region of the overlay; nothing else of dmem lies there) */
#define OFFSETPART 0x5b00 /* offsetpart: ARRAY [10 REC] */
#define OFFP(k) ((WORD)(OFFSETPART + 14 * (WORD)(k)))
#define X5F7E 0x5f7e      /* x5f7e: a REC of getops */

/* the tables (tables.s) */
#define TB(a) tables_image[(WORD)(a) - TABLES_BASE]
#define OPT_A(r) ((WORD)(TB(A_optab + 4 * (WORD)(r)) << 8 | TB(A_optab + 4 * (WORD)(r) + 1)))
#define OPT_FORM(r) TB(A_optab + 4 * (WORD)(r) + 2)
#define OPT_CL(r) TB(A_optab + 4 * (WORD)(r) + 3)
#define OPCLS(i, j) TB(A_opcls + 2 * (WORD)(i) + (j))
#define SIZETABLE(c) TB(A_sizetable + (WORD)(c))

/* the line buffer of the listing: plineb and the head behind it (version.s), 140 bytes */
#define plineb (&version_image[A_plineb - VERSION_BASE])

/* p2vars.c */
extern BYTE objbuffer[128];
extern BYTE currentsection, currentarea;
extern WORD secwarn, objcount;
extern BYTE errorbuffer[20];
extern WORD errpcbuffer[20];
extern BYTE errcount, instrerrflg, errflg, experr, endseg, endofile;
extern WORD locntr;
extern BYTE list[4];
extern BYTE initcount, initlimit;
extern WORD x5ae6;
extern BYTE listcol, x5ae9, newline, x5aeb;
extern WORD stmtnum;
extern BYTE stmtcol, bitcount, sequencecount, ttyflag, listflag, bexflag, onelineflag, onelncount, pageflag;
extern BYTE repflag, lastline, readiline;
extern BYTE operandtype[6];

/* format.c */
extern const BYTE x5b8c[812];

/* p2main.c */
void p2main(void);
void finishobj(void);

/* pass2.c */
extern BYTE bvalflg, forceflg, addrmode, savflg;
extern WORD savlocntr;
void saverror(BYTE c);
void pass2(void);
void outputerrpc(BYTE code, WORD line);

/* p2jpr.c */
WORD transjprinst(void);

/* getops.c */
void expressionerror(void);
WORD findsymbol(WORD n);
WORD findsym2(WORD n);
void initop(WORD q);
BYTE gettag(BYTE code, WORD q);
void getoperand(BYTE k);

/* ofile.c */
void ofilerr(BYTE c);
void p518c(BYTE k);
void getwordfield(BYTE k);
void p5398(BYTE k);
void translateinstr(WORD ix);

/* listio.c */
void listch(BYTE c);
void listbyte(BYTE b);
void listword(WORD w);
void listdecword(WORD v, BYTE f);
void listcr(WORD n);
void outputerror(BYTE c);
void listerrors(void);
void listline(WORD n);
void listlocntr(void);
void nextline(void);
void putlistbyte(BYTE c, BYTE b);
void putlistword(BYTE c, WORD w);
void putlistlong(BYTE c, WORD hi, WORD lo);
void dumpinit(void);

/* files.c */
extern BYTE lfilebuf[128];
extern WORD lfilecount;
void diskeror(BYTE lu, BYTE rc, BYTE code);
void readfile(BYTE lu, BYTE *p, WORD n);
void writefile(BYTE lu, BYTE *p, WORD n);
void seekfile(BYTE lu, WORD w);
void putifilebyte(BYTE c);
void putlfilebyte(BYTE c);
void flushlfile(void);
BYTE getifilebyte(void);
WORD getifileword(void);

/* cpuasm.c */
void sectioncheck(void);
void secwarntest(void);
void p805c(BYTE a, BYTE b);
void collectopcode(WORD v, BYTE k);
void getnonabsolutebyte(WORD q);
WORD outputcheck(WORD v);
void outputsec(void);
void listinit(void);

/* the output, a.out (sout.c) or zobj (zobj.c), by ovfflag (outdispatch.c) */
void oputldbyte(BYTE op, BYTE s, BYTE c);
void oputldword(BYTE op, BYTE s, WORD w);
void oputexref(BYTE op, WORD hi, WORD lo);
void oputldlong(BYTE op, BYTE s, WORD a, WORD b);
void oputsaddr(BYTE k, BYTE s, WORD v);
void oputrep(BYTE n);
void oputbegsec(BYTE s);
void oputlocnt(BYTE k, WORD v);
void oputmess(void);
void oputsyms(void);
void oputmod(void);
void oputendmod(void);
void inip2f(void);
void sout_oputldbyte(BYTE op, BYTE s, BYTE c);
void sout_oputldword(BYTE op, BYTE s, WORD w);
void sout_oputexref(BYTE op, WORD hi, WORD lo);
void sout_oputldlong(BYTE op, BYTE s, WORD a, WORD b);
void sout_oputsaddr(BYTE k, BYTE s, WORD v);
void sout_oputrep(BYTE n);
void sout_oputbegsec(BYTE s);
void sout_oputlocnt(BYTE k, WORD v);
void sout_oputmess(void);
void sout_oputsyms(void);
void sout_oputmod(void);
void sout_oputendmod(void);
void sout_inip2f(void);
void zobj_oputldbyte(BYTE op, BYTE s, BYTE c);
void zobj_oputldword(BYTE op, BYTE s, WORD w);
void zobj_oputexref(BYTE op, WORD hi, WORD lo);
void zobj_oputldlong(BYTE op, BYTE s, WORD a, WORD b);
void zobj_oputsaddr(BYTE k, BYTE s, WORD v);
void zobj_oputrep(BYTE n);
void zobj_oputbegsec(BYTE s);
void zobj_oputlocnt(BYTE k, WORD v);
void zobj_oputmess(void);
void zobj_oputsyms(void);
void zobj_oputmod(void);
void zobj_oputendmod(void);
void zobj_inip2f(void);

#endif
