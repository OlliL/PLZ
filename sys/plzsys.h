/*
 * plzsys.h: the shared declarations of plzsys
 */
#ifndef PLZSYS_H
#define PLZSYS_H

#include <stdlib.h>
#include "../plzio/plzio.h"

/* the target machines */
#define U80      0
#define U8000S   1
#define U8000NS  2

/* the codes of the basic types (basetype) */
#define BBYTE    1
#define BWORD    2
#define BLONG    3
#define BSHORT   4
#define BINT     5
#define BLINT    6
#define BPTR     7
#define BARRAY   8
#define BRECORD  9
#define BPROC    0x0A
#define BCONST   0x0B
#define NOBASE   0xFF

/* the kinds of the objects */
#define OGLOBAL  0
#define OINTERN  1
#define OEXTERN  2
#define OTYPE    3
#define OPARM    4
#define OFIELD   5
#define OLOCAL   6
#define ORESULT  7
#define OCONST   8
#define OLABEL   0x0A
#define ODIM     0x0B
#define OFWDTYP  0x0C

/* the tokens: key words */
#define KIF      0x28
#define KFI      0x29
#define KDO      0x2A
#define KOD      0x2B
#define KOR      0x2C
#define KAND     0x37
#define KABS     0x38
#define KDEC     0x39
#define KEND     0x3A
#define KINC     0x3B
#define KMOD     0x3C
#define KNOT     0x3D
#define KXOR     0x3E
#define KNIL     0x3F
#define KBYTE    0x4B
#define KCASE    0x4C
#define KELSE    0x4D
#define KEXIT    0x4E
#define KFROM    0x4F
#define KTHEN    0x50
#define KTYPE    0x51
#define KWORD    0x52
#define KORIF    0x53
#define KLONG    0x54
#define KARRAY   0x5F
#define KENTRY   0x60
#define KLOCAL   0x61
#define KANDIF   0x62
#define KGLOBAL  0x6E
#define KMODULE  0x6F
#define KRECORD  0x70
#define KREPEAT  0x71
#define KRETURN  0x72
#define KSIZEOF  0x73
#define KINTEGER 0x79
#define KRETURNS 0x7A
#define KCONST   0x82
#define KEXTERN  0x83
#define KINTERN  0x84
#define KPROC    0x8C
#define KLINT    0x8E
#define KSINT    0x91

/* the tokens: identifiers, numbers, strings, operators, delimiters */
#define IDENT    1
#define NUMBER   2
#define STRTOK   3
#define EOFTOK   4
#define PLUS     5
#define MINUS    6
#define STAR     7
#define SLASH    8
#define LPAR     9
#define RPAR     0x0A
#define LBRACK   0x0B
#define RBRACK   0x0C
#define DOT      0x0D
#define NUMSGN   0x0E
#define CARET    0x0F
#define EQ       0x10
#define LT       0x11
#define GT       0x12
#define QUEST    0x13
#define LE       0x1E
#define GE       0x1F
#define NE       0x20
#define ASSIGN   0x21
#define ADDTO    0x22
#define SUBFROM  0x23
#define DOTDOT   0x24
#define DOTS3    0x26
#define NONE     0xFF

/* the Z codes: operator, size (W word, B byte, L long, M structure), kind of variable (E external, G global, L local) */
#define QADD     0x31
#define QSUB     0x32
#define QS2I     0x35
#define QB2W     0x36
#define QLDCL    0x3D
#define QLDIL    0x3F
#define QSTIL    0x40
#define QADDL    0x41
#define QSUBL    0x42
#define QLDMM    0x4B
#define QSTMM    0x4C
#define QMST     0x4E
#define QCALLWG  0x4F
#define QCALLBG  0x50
#define QCALLWE  0x51
#define QCALLBE  0x52
#define QENT     0x53
#define QRET     0x54
#define QMOVM    0x55
#define QDEC     0x68
#define QINC     0x69
#define QIXA     0x6E
#define QLDAWE   0x6F
#define QLDAWG   0x70
#define QLDAWL   0x71
#define QLDC2    0x7E
#define QLDC     0x7F
#define QADDMW   0x94
#define QSUBMW   0x96

/* the rest */
#define CR       0x0D

typedef struct OBJ OBJ;
/* an object: what a name stands for, also a type (objtab.c) */
struct OBJ {
	BYTE kind; /* O... */
	BYTE base; /* B..., of a type of the language */
	WORD val; /* the size of a type, the address or frame offset of a variable, the value of a constant, ... */
	WORD exits; /* of a label: the chain of the jumps of EXIT FROM */
	OBJ *typ; /* its type */
	BYTE *id; /* its name: the length, the characters */
	OBJ *link; /* the next parameter, field or dimension; the target of a pointer */
};
extern OBJ badobj;
extern BYTE starid[1];
#define BADOBJ (&badobj) /* the type of a wrong expression that has been reported */
#define STARDIM starid /* the name of the dimension of an ARRAY [* ...] */

/* gend1.c */
extern BYTE rcglobal; /* the record codes: of a GLOBAL name (setcodes: other ones for the Z80) */
extern BYTE rcextern; /* of an EXTERNAL name */
extern BYTE rcintern; /* of the module and of the line numbers */
extern BYTE rcdebug; /* of a debugger symbol */
extern WORD lenpos; /* the places filled in at the end (finish): the size of code and data */
extern WORD tabpos; /* the size of the procedure table */
extern WORD datlpos; /* the size of the data */
extern WORD codlpos; /* the size of the code */
void recinit(void);
void putb(BYTE b);
void putw(WORD w);
void putrec(void);
void puthead(void);
void flushrun(void);
void dataaddr(WORD base, WORD off, BYTE kind, WORD n);
void dataspace(WORD n);
void databyte(BYTE b, WORD n);
void dataword(WORD w, WORD n);
void datalong(WORD hi, WORD lo);
void datarep(WORD n);
void datastring(void);

/* gend2.c */
void putword(BYTE lu, WORD w);
extern WORD stmt_num; /* the number of the next statement */
void endmodule(void);
BYTE overflow(WORD a, WORD b);
void finish(void);
void setcodes(void);
void addline(WORD n, WORD pc);
void newstmt(WORD f);
void dbgtype(OBJ *t, BYTE class);
void dbgsym(OBJ *o);
void putz(BYTE b);
void putzw(WORD w);
void putzn(WORD n);

/* genp0.c */
extern BYTE opc1; /* the last code, the one before, the third last */
extern BYTE opc2;
extern BYTE opc3;
extern WORD rand1; /* their operands */
extern WORD rand2;
extern WORD rand3;
extern WORD pc1; /* their positions in the code */
extern WORD pc2;
extern WORD pc3;
extern BYTE *ptr1; /* their places in the buffer */
extern BYTE *ptr2;
extern BYTE *ptr3;
extern WORD stmt0; /* the number of the statement whose first code comes (%FFFF none) */
extern WORD lin0; /* its line */
extern WORD pc;
extern WORD leftpc; /* as pc in lhsbuf */
extern BYTE file; /* 1: code goes into codebuf, 0: into lhsbuf */
extern WORD stmt1; /* the statements that start with the last three codes */
extern WORD stmt2;
extern WORD stmt3;
extern WORD lin1;
extern WORD lin2;
extern WORD lin3;
extern BYTE uflpos; /* the last label has a chain of jumps not yet filled in and is the code 1, 2 or 3 (0: none) */
extern BYTE prev_jp; /* 1 behind a jump: no code is stored */
extern BYTE warned; /* 1: code behind a jump not yet reported */
void store_opc(BYTE opc, WORD rand);

/* genp1.c */
extern BYTE *leftptr; /* the next place in lhsbuf */
extern WORD leftcnt; /* the number of codes in lhsbuf */
void tracegen(BYTE *p);
void storew(WORD w, BYTE *p);
void fillufl(void);
void store_ext(BYTE pre, BYTE opc, BYTE kept, WORD rand);
void backup(void);
void beginleft(void);
void endleft(void);
void initgen(void);
void endgen(void);
void copyleft(void);
void store_pseudo(BYTE kind, WORD n);

/* genp2.c */
void load(BYTE size);
void store(BYTE size);
void loadstruct(WORD n);
void storestruct(WORD n);
void copystruct(WORD n);
BYTE isstruct(BYTE **startp, BYTE **stopp);
void dropcode(BYTE *start, BYTE *stop);
OBJ *unary(BYTE op, OBJ *t, OBJ *want);
OBJ *binary(BYTE op, OBJ *t1, OBJ *t2, OBJ *want);
void gencall(OBJ *p, BYTE size);
void casepush(WORD w);
void casetable(WORD size, WORD n);

/* genp3.c */
extern WORD *pjqp; /* the chain that the last jump was added to */
extern WORD nochain;
WORD getw(const BYTE *p);
void putwat(BYTE *p, WORD w);
WORD chainnext(WORD ref, WORD *posp);
void fillchain(WORD ref, WORD adr);
WORD codeoff(BYTE *p);
WORD casejump(WORD size, WORD *atp);
void jumpback(BYTE op, BYTE size, WORD adr, WORD n);
WORD joinchain(WORD a, WORD b);
void jumpfwd(BYTE op, BYTE size, WORD *chain, WORD n);
WORD reljump(BYTE rel, BYTE sgn, BYTE size);
WORD structjump(BYTE rel, BYTE dir, WORD n);
void negjump(WORD ref);
void label(WORD chain);

/* genp4.c */
void setlabel(WORD chain);
void assign(BYTE op, OBJ *t);

/* genp5.c */
void writecode(void);
void putparm(BYTE kind, BYTE base, WORD size, WORD off);
void putparmcnt(BYTE nin, BYTE nout);
void endproc(WORD n);

/* genp6.c */
void beginproc(WORD n);
void reserve(WORD n);
void addlong(BYTE *p);
BYTE clearlongs(void);
void fixlongs(OBJ *t);
void putconst(WORD hi, WORD lo, OBJ *t);
void dataadr(WORD a);
void varaddr(OBJ *o);
void addr(BYTE k, WORD a);
void segcmp(void);
void addoffset(WORD n);
void mulindex(WORD n);
void extshort(void);
void convert(OBJ *t1, OBJ *t2);

/* erru.c */
extern BYTE iserrp; /* the line before */
extern BYTE iswarnp;
extern WORD nerrors;
extern WORD nwarnings;
extern BYTE newline; /* the scanner has passed the end of the line before the current token */
void nexterrs(void);
void error(BYTE err);
void errorp(BYTE err);
void puterrs(BYTE lu);

/* firstmod.c */
void settab(void);
int tabspace(BYTE *str, OBJ *end);
WORD objnum(OBJ *o);
WORD objref(OBJ *o);
OBJ *refobj(WORD ref);

/* flags.c */
extern BYTE *target; /* the name of the target machine (-t) for the head of the listing */
extern WORD targetlen;
extern BYTE machine; /* U80, U8000S (segmented), U8000NS */
extern BYTE evenalign; /* the alignment of words: 1 none, 2 even addresses */
extern BYTE bytelow; /* 1: a byte on the stack lies at the lower address of its word */
extern BYTE noext; /* %FF for the U80: no LONG, no structures as values */
extern BYTE debug; /* 0 with -nd: no names, types and line numbers for the debugger */
extern BYTE debugcon; /* 0 with -nc: no constants for the debugger */
extern BYTE tracing; /* 1 with -x: the Z code is traced */
extern BYTE dumping; /* not 0: the object table is printed; never set */

/* hashlook.c */
extern OBJ *objfirst; /* the first object of the table */
extern OBJ *objlast; /* the last one */
extern OBJ *objmod; /* the first one behind the types of the language */
extern OBJ *objproc; /* the first one of the procedure; = objmod outside of procedures */
void copy(const BYTE *p, BYTE *q, WORD n);
void quit(void);
void chktable(void);
OBJ *newobj(BYTE *id, BYTE loc);
OBJ *lookup(void);
OBJ *declare(BYTE *errp);
void hashstat(BYTE lu);

/* inoutu.c */
extern BYTE lumsg; /* the logical units: messages, the standard output */
extern BYTE lusrc; /* source */
extern BYTE lulst; /* listing */
extern BYTE luz; /* Z code */
extern BYTE lutmp; /* temporary file */
extern BYTE luerr; /* error file */
extern WORD stmtnext; /* the first statement of the line being read, %FFFF none */
extern WORD stmtline; /* of the line before */
extern BYTE *line; /* the line to be printed; the line number and the statement in the first 12 characters */
extern BYTE *linetarg; /* the target machine */
extern BYTE *linename; /* the place of the version */
extern WORD linelen;
extern BYTE erropt; /* 1 with -e: errors into a file */
extern WORD lineno;
extern WORD nextlen; /* the length of the line being read: the position of the current character */
BYTE *numtext(WORD n, BYTE *p, BYTE base, BYTE wid, BYTE *lenp);
void chkio(BYTE lu);
void opentmp(void);
void put(BYTE lu, BYTE *p, WORD n);
void seekz(WORD pos);
void copytmp(BYTE dest, BYTE src);
void endline(void);
void nextch(void);

/* inoutz.c */
BYTE *stars(BYTE *p, BYTE n);
void addstmt(WORD n, WORD ln);
void delstmt(WORD n, WORD ln);

/* lastmod.c */
extern BYTE *codeptr; /* the next place in codebuf; afterwards (P.PARD5.p, P.PARD6.p) in the list of initial values */
extern BYTE *casestk; /* the stack of the CASE values, from the end of codebuf down */
extern BYTE lhsbuf[101]; /* the code of the left side of an assignment */
extern BYTE codearea[1 + 1000 + 1];
#define CODEADR 0x7221 /* its address in the original (trace) */
#define codebuf (codearea + 1) /* the code of a procedure from 1 */
#define codeend codebuf[1000]

/* mainu.c */
extern BYTE iorc;
extern WORD iocnt;
extern WORD codesize;
void giveup(void);
void compile(BYTE *args);

/* objtab.c */
extern BYTE *strlow; /* the last name, the names grow down */
extern OBJ *tbyte;
extern OBJ *tshort;
extern OBJ *tword;
extern OBJ *tint;
extern OBJ *tlong;
extern OBJ *tlint;
extern OBJ *tpointer;
extern OBJ *tarray;
extern OBJ *trecord;
extern OBJ *tproc;
extern OBJ *tconst; /* a constant, fits every number */
extern OBJ *tlabel;
extern OBJ *taddr; /* the address of a variable (#v); link its type */
extern OBJ *tstring; /* the address of a string */
extern OBJ *tnil;
BYTE *addname(BYTE *id);
BYTE basetype(OBJ *t);
OBJ *roottype(OBJ *t);
BYTE typesize(OBJ *t);
void beginproc1(void);
void beginlocal(void);
void endscope(void);
void noparms(OBJ *o);

/* objtabz.c */
extern BYTE *strsave;
extern OBJ *objsave;
void inittypes(void);
BYTE compatible(OBJ *a, OBJ *b);
void chkfree(void);
BYTE pctfull(void);
void putchr(BYTE lu, BYTE c);
void putstr(BYTE lu, BYTE *p, WORD n);
void puttext(BYTE lu, BYTE *p);

/* otdump.c */
extern BYTE numwid;
extern BYTE textend;
extern WORD textmax;
void putdec(BYTE lu, WORD n);


/* scan.c */
extern BYTE tok; /* the current token */
extern WORD tokval; /* its value: a number, the first two characters of a string */
extern BYTE *ident; /* its characters */
extern BYTE ch; /* the current character */
extern BYTE nskipped; /* skip1 has passed over so many errors */
extern BYTE cached; /* find has searched the token */
extern BYTE prevpos; /* the position of the token before (its column in the line) */
extern BYTE tokpos; /* of the current token */
extern BYTE prevch; /* the character before the token */
extern BYTE cclass[128]; /* the classes of the characters (C..) */
BYTE same(BYTE *p, BYTE *q, BYTE fold);
void next(void);

/* scanz.c */
void scanerr(BYTE err);
void chkdelim(void);
void decimal(void);
BYTE digit(BYTE *badp);
void hexnum(void);
BYTE signalone(void);

/* traceu.c */
extern BYTE lutrace;

/* versionu.c */
extern BYTE *versionp;


/* driver.c */

/* pard1.c */
void skipdecl(void);
void skipto(BYTE t);
void skipstmt(void);
BYTE addop(void);
BYTE mulop(void);
BYTE relop(void);
BYTE unaryop(void);
BYTE constexpr(WORD *vp);

/* pard2.c */
extern BYTE declclass; /* the class: OGLOBAL, OINTERN, OEXTERN, OTYPE, OCONST */
BYTE constprim(WORD *vp);
BYTE constterm(WORD *vp);
void compmod(void);
WORD padding(WORD pos, BYTE align);

/* pard3.c */
extern WORD datasize;
WORD typepad(OBJ *t, WORD pos);
void fillrest(OBJ *t, WORD n);
void adddata(WORD n);
void useextern(OBJ *o);
BYTE allocate(OBJ *t, BYTE kind);
OBJ *simpletype(void);
OBJ *gettype(BYTE kind);
void putstring(void);
OBJ *addrconst(BYTE size, WORD *valp, WORD *offp, BYTE *kindp);
void vardecls(void);
void addid(OBJ *o);

/* pard4.c */
extern OBJ *idlast;
extern OBJ *idfirst; /* the list of the names being declared */
extern BYTE idcount;
OBJ *takeid(void);
OBJ *firstid(void);
OBJ *nextid(OBJ *o);
void clearids(void);
void typedecls(void);
OBJ *pointertype(BYTE kind);
OBJ *recordtype(BYTE kind);
OBJ *arraytype(BYTE kind);

/* pard5.c */
BYTE initvalue(OBJ *t);
BYTE initlist(BYTE base, OBJ *t);
void initvars(OBJ *t, BYTE kind);
BYTE rdbyte(void);
WORD rdword(void);

/* pard6.c */
extern BYTE itok; /* the current token of the list */
void rdtok(void);
OBJ *rdaddr(WORD *ap, WORD *offp, BYTE *kindp);
WORD rdnum(void);
BYTE *markinit(WORD *widep, BYTE *tp, WORD *leftp);
void resetinit(BYTE *p, WORD wide, BYTE t, WORD left);
BYTE wrword(WORD w);
BYTE initprim(OBJ **tp, WORD *vp, WORD *offp, BYTE *kindp, BYTE *badp);
BYTE readinit(void);
BYTE inittype(OBJ *t);

/* pard7.c */
BYTE initconv(OBJ **tp, WORD *vp, WORD *offp, BYTE *kindp, BYTE *badp);

/* parp1.c */
extern WORD localsize; /* the frame: the offsets of the locals; the parameters are below them */
extern WORD proctabsize;
void putproctab(void);
void idlist(BYTE loc);
void procdecl(void);

/* parp2.c */
extern WORD retjumps; /* the jumps of the RETURN */
extern WORD loopstart; /* the start of the innermost loop, %FFFF none */
void exitstmt(void);
void returnstmt(void);
void repeatstmt(void);
void dostmt(void);
void idstmt(void);
void ifstmt(void);

/* parp3.c */
void statement(void);
OBJ *findfield(OBJ *o);
OBJ *expr(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp);
OBJ *orcond(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp);

/* parp4.c */
OBJ *call(OBJ *p, BYTE use);
void assignment(OBJ *o);

/* parp5.c */
WORD selectors(OBJ *t, BYTE mode, OBJ **t2p);
OBJ *leftside(OBJ *o);
OBJ *factor(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp);
OBJ *relation(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp);

#endif
