/*
 * pass1.h: the declarations of the overlay of pass 1 of /bin/as (p1main .. end.one).
 *
 * The SYM record in dmem (a WORD address): kind +0, attr +1, vhi +2, vlo +4, grp +6, len +7, the name from +8.
 */
#ifndef PASS1_H
#define PASS1_H

#include "plzasm.h"

#define S_KIND(p) dmem[(WORD)(p)]
#define S_ATTR(p) dmem[(WORD)((p) + 1)]
#define S_VHI(p) dget((WORD)((p) + 2))
#define S_VLO(p) dget((WORD)((p) + 4))
#define S_SETVHI(p, v) dput((WORD)((p) + 2), (v))
#define S_SETVLO(p, v) dput((WORD)((p) + 4), (v))
#define S_GRP(p) dmem[(WORD)((p) + 6)]
#define S_LEN(p) dmem[(WORD)((p) + 7)]
#define S_LENP(p) DM((p) + 7) /* the counted name */

/* a long of two WORD variables side by side (LW), high word first */
static inline LONG lwget(const WORD *p) { return (LONG)p[0] << 16 | p[1]; }
static inline void lwset(WORD *p, LONG v) { p[0] = (WORD)(v >> 16); p[1] = (WORD)v; }

/* pass1.c: the global data of pass 1 */
extern BYTE x5a06, typ, tok, sflags, lflags;
extern WORD tval[2]; /* tvalhi, slocation: the value of the current token */
#define tvalhi tval[0]
#define slocation tval[1]
extern BYTE nexttyp, nexttok, nextsflags;
extern WORD nval[2]; /* nextsection, nextslocation: the value of the next token */
#define nextsection nval[0]
#define nextslocation nval[1]
extern BYTE condcode;
extern WORD cndlevel, cpbid, cplid, cpwid, curid, curprocid;
extern WORD cursym; /* dmem */
extern WORD datasectid;
extern BYTE deflabfound;
extern WORD dolabelid;
extern BYTE emptybrks;
extern WORD x5a30, eols;
extern BYTE *endopbufptr;
extern BYTE x5a36;
extern WORD x5a38, x5a3a, x5a3c, x5a3e, x5a40, lastlabelid, lastlocal;
extern BYTE *lastopbufptr;
extern BYTE lastopr;
extern WORD lastpsym, lc;
extern BYTE listoff, localdecl, x5a50, locflag, locmode;
extern WORD longval[2];
extern BYTE initmode;
extern WORD modid, nexteols, nextid, nextloc;
extern WORD *pnval;
extern BYTE noerror, nostars, nxt_ch;
extern WORD x5a68;
extern BYTE oprexprflag;
extern WORD progsectid, x5a6e, regsectid;
extern BYTE sameflag, savesc, sc, x5a75;
extern WORD *ptval;
extern BYTE sectdefault, seencode, sflag, stararray;
extern WORD x5a7c, symtab_top, x5a80, x5a82;
extern WORD pwtab; /* dmem */
extern BYTE errmsg[];
extern BYTE opbuffer[128];
extern BYTE oprbuf[6];
extern BYTE tokbuf[128]; /* tokbuf (the length) and toktext[127] */
#define toktext (&tokbuf[1])
extern BYTE *endopbuf, *endopr, *opbufptr, *oprptr, *tokstr;

/* init.c */
WORD symidx(WORD p);
void init(void);
void sections(void);

/* noncom.c */
BYTE needalign(WORD x);
WORD alignpc(WORD a, WORD b);
void putsig(BYTE lu);

/* symtab.c */
BYTE newblk(void);
BYTE grow(void);
WORD borrowsym(WORD size, WORD *len);
WORD hashname(BYTE *s);
WORD rehash(WORD a, WORD b);
WORD nohash(WORD x);
WORD insert(BYTE *s, WORD h);
WORD same(BYTE *s, WORD n);
WORD find(BYTE *s, WORD *h);
WORD addsymbol(BYTE *s);
WORD newsymbol(void);

/* scanner.c */
extern BYTE *tokend;
extern BYTE tokwarn, ovfdone;
void nextch(void);
void symovf(void);
void badch(void);
BYTE digit(BYTE radix);
void number(BYTE radix);
BYTE match(BYTE *s, BYTE x);
BYTE escape(void);
void addch(void);
BYTE oplookup(BYTE *t, BYTE x);
BYTE isxx(void);
void tokinfo(void);
void ident(void);
BYTE alnum(void);
void skipto(BYTE c);
void gettok(void);
void advance(void);
void labelscan(void);

/* ifile.c (error: as_error) */
void iputbyte(BYTE c);
void iputbyteval(BYTE a, BYTE b);
void outw(WORD w);
void outcw(BYTE c, WORD w);
void iputlong(WORD *p);
void outcl(BYTE c, WORD *p);
void advpc(WORD n);
void outpc(void);
void flushb(void);
void iputopr(void);
void iputeols(void);
void errout(BYTE code, WORD line);
void as_error(BYTE code);
void eolerror(BYTE code);
void putb(BYTE c);
void putw(WORD w);
void removeop(void);
void deloprbyte(void);
void putc2(BYTE c);
BYTE initexpr(void);

/* parser.c */
void skip1(void);
void skip2(void);
void stmt(void);
void pbody(void);
void pname(BYTE f);

/* types.c */
BYTE findtype(WORD t);
BYTE findbasetype(WORD t);
WORD typespec(void);
void typedecls(void);

/* xopcode.c */
void datastmt(void);

/* instruct.c */
extern BYTE opdirect, shortseg, xbyte, xbflag, opkind;
BYTE oper(void);
void emitop(WORD t);
void deflabel(void);
void line(void);

/* expr.c */
extern BYTE etop, extype, sp2;
BYTE relation(void);
BYTE oprexpr(void);
BYTE constexpr(WORD *res);
BYTE speconstexpr(WORD *res);
BYTE operand3(WORD *sym, WORD *hi, WORD *lo);
WORD offset(WORD t);

/* recur.c */
void localdelete(void);
void locals(void);
void dob3f8(void);
WORD field(void);
BYTE primary(void);

/* declare.c */
extern BYTE newnames, nrecs;
extern WORD freesyms;
WORD mchecksame(WORD n, BYTE m);
void constdec(void);
void arraytype(WORD t);
void recordec(WORD t);
void initvar(WORD t);
void setlab(void);
void labeldec(WORD list);
void decls(void);

/* initial.c */
void resetopbuffer(void);
void addtolc(WORD n);
void updatemode(void);
void intupdatelc(BYTE s);
void updatelc(BYTE s);
void datasect(BYTE f);
void initb(void);
void allocword(void);
void alloclong(void);
void recordinit(WORD t);
void initarr(WORD t);

/* direct.c */
extern BYTE indatablk;
BYTE iscond(void);
void directive(void);

/* ifdo.c */
WORD makelabel(void);
void locate(WORD n);
void exitstmt(void);
void repeatstmt(void);
void ifstart(void);
void dostmt(void);

/* jpr.c */
extern WORD jmemlen, jtab, growtab, qmiss, qtab, qn, jmem, jtabsz;
extern BYTE jprflag, jchanged, njumps;
extern WORD lastjlab[15];
void haslabels(void);
void jumpopt(BYTE s);
void jumpall(void);
void jmpdir(WORD t, BYTE c);
void jmpop(BYTE op);

#endif
