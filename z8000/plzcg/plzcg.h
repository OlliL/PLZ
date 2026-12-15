/*
 * plzcg.h: the shared declarations of plzcgz8000
 */
#ifndef PLZCG_H
#define PLZCG_H

#include <stdlib.h>
#include "../../plzio/plzio.h"

/* the logical units */
#define LUTTY    2
#define LUZ      4
#define LUOBJ    5
#define LUTMP    6
#define LUERR    7
#define LULST    8
#define LUDBG    0x0A

/* the result codes of the files */
#define RCOK     0x80
#define RCNEW    0x82
#define RCNFILE  0xC7
#define RCEOF    0xC9

/* what comes next in the Z code (zcnext) */
#define EINSTR   0
#define EEND     3
#define ESTMT    0x0C
#define EPARMS   0x20

/* the records of the Z code and of the object file */
#define RENTER   3
#define RSECT    4
#define RGLOB    5
#define RMISC    7
#define RLINE    0x0A
#define RCASE    0x0B
#define RMOD     0x0C
#define RSW      0x0F
#define RBYTE    0x20
#define RWORD    0x21
#define RLONG    0x22
#define REXT     0x23
#define RREL     0x25
#define RNREP    0x41
#define RADDR    0x42
#define ROFFS    0x45
#define RSHORT   0x48
#define RSEGOF   0x4A

/* the sizes of a value */
#define SNONE    0
#define SBYTE    1
#define SWORD    3
#define SLONG    7
#define SQUAD    0x0F
#define SMULT    0x10
#define SCONST   0x30
#define SFLEX    0x31
#define SCONV    0x32
#define SLCALL   0x33
#define SVOID    0xFF

/* the modes of an operand */
#define MIMM     1
#define MREG     2
#define MIR      3
#define MDA      4
#define MX       5
#define MBA      6
#define MBX      7
#define MSTK     8
#define MLAB     9
#define MRA      0x0A
#define MIMMS    0x0B
#define MCC      0x0C
#define MSX      0x0D

/* what an address is relative to (tags) */
#define TNONE    0
#define TABS     1
#define TDATA    2
#define TEXT     3
#define TFRAME   4
#define TLAB     5
#define TPROG    6

/* where a value is wanted */
#define WREG     0
#define WSRC     2
#define WDEST    3
#define WADR     5
#define WPUSH    6
#define WSRCI    7

/* a register as a part of a longer one (related) */
#define RHIGH    0
#define RLOW     0x10
#define RWHOLE   0x20
#define RHIHALF  0x30
#define RLOHALF  0x40

/* the instructions */
#define IADD     0
#define IAND     1
#define IBIT     2
#define ICALL    3
#define ICLR     4
#define ICOM     5
#define ICP      6
#define ICPI     7
#define IDEC     8
#define IDIV     9
#define IEXTS    0x0A
#define IINC     0x0B
#define IJP      0x0C
#define IJR      0x0D
#define ILD      0x0E
#define ILDA     0x0F
#define ILDRI    0x10
#define ILDI     0x11
#define ILDK     0x12
#define ILDM     0x13
#define IMULT    0x14
#define INEG     0x15
#define INOP     0x16
#define IOR      0x17
#define IPOP     0x18
#define IPUSH    0x19
#define IPUSHI   0x1A
#define IRET     0x1B
#define ISLA     0x1C
#define ISLL     0x1D
#define ISRA     0x1E
#define ISRL     0x1F
#define IST      0x20
#define ISTI     0x21
#define ISTM     0x22
#define ISUB     0x23
#define ITEST    0x24
#define IXOR     0x25
#define ICPIR    0x26
#define ISJP     0x27
#define ICASE    0x28
#define ILABEL   0x29
#define IDJNZ    0x2A
#define ILDIR    0x2B
#define ICPSIR   0x2C
#define ISTMT    0x2D
#define ISTMS    0x33
#define ILDMS    0x34

/* the operators of the trees */
#define ZLDC     0
#define ZLD      1
#define ZLDI     2
#define ZLDFLD   3
#define ZLDX     4
#define ZST      5
#define ZSTI     6
#define ZSTFLD   7
#define ZSTX     8
#define ZLDA     9
#define ZIXA     0x0A
#define ZCLRM    0x0B
#define ZINCM    0x0C
#define ZDECM    0x0D
#define ZIAS     0x0E
#define ZBIN     0x0F
#define ZUOP     0x10
#define ZINC     0x11
#define ZCNV     0x12
#define ZCJP     0x13
#define ZJMP     0x14
#define ZSJP     0x15
#define ZCALL    0x16
#define ZMST     0x17
#define ZENT     0x18
#define ZRET     0x19
#define ZNOP     0x1A
#define ZSHIFT   0x1B
#define ZLABEL   0x1C
#define ZCASE    0x1D
#define ZRTNTYP  0x1E
#define ZJM      0x1F
#define ZJMV     0x20
#define ZMOV     0x21
#define ZLDM     0x22
#define ZSTM     0x23
#define ZEQ      0x24
#define ZNE      0x29
#define ZDISP    0x2E
#define ZISS     0x2F
#define ZADD     0x30
#define ZSUB     0x31
#define ZMUL     0x32
#define ZDIV     0x33
#define ZMOD     0x34
#define ZAND     0x35
#define ZIOR     0x36
#define ZXOR     0x37
#define ZABS     0x38
#define ZNEG     0x39
#define ZNOT     0x3A
#define ZDEC     0x3B
#define ZS2I     0x3C
#define ZB2W     0x3D
#define ZW2B     0x3E
#define ZW2L     0x3F
#define ZL2W     0x40
#define ZB2L     0x41
#define ZL2B     0x42
#define ZI2LI    0x43
#define ZS2LI    0x44
#define ZI2S     0x45
#define ZLI2S    0x46
#define ZLI2I    0x47
#define ZB2S     0x48
#define ZS2B     0x49
#define ZKCUF    0x4E
#define ZSLA     0x4F
#define ZSRA     0x50
#define ZSLL     0x51
#define ZSRL     0x52

/* the rest */
#define CR       0x0D

typedef struct LNK LNK;
typedef struct PAIR PAIR;
typedef struct LTAB LTAB;
typedef struct DESC DESC;
typedef struct SPEC SPEC;
typedef struct NODE NODE;
typedef struct RNG RNG;
typedef struct FORM FORM;
typedef struct STK STK;
typedef struct SB SB;
typedef struct OPAR OPAR;
typedef struct PREG PREG;
typedef struct RN RN;
typedef struct OPND OPND;
typedef struct REGO REGO;
typedef struct ADRO ADRO;
typedef struct INST INST;
typedef struct CTAB CTAB;
typedef struct TRIP TRIP;
typedef struct BW BW;
typedef struct LABT LABT;
typedef struct FIXT FIXT;
typedef struct IDXO IDXO;
typedef struct RXO RXO;
typedef struct OPCT OPCT;
struct LNK {
	WORD pos;
	LNK *next;
};
struct PAIR {
	WORD val;
	WORD adr;
};
struct LTAB {
	WORD pos;
	LTAB *next;
	BYTE n;
	PAIR tab[64];
};
struct DESC {
	BYTE mem;
	BYTE mode;
	BYTE size;
	BYTE tag;
	WORD off;
	WORD base;
	WORD reg;
	BYTE atag;
	WORD val;
	WORD next;
};
struct SPEC {
	BYTE want;
	BYTE size;
	BYTE min;
	BYTE byter;
	BYTE not0;
	WORD reg;
	WORD off;
	WORD len;
	WORD base;
	WORD next;
};
struct NODE {
	BYTE op;
	BYTE sub;
	BYTE size;
	BYTE tag;
	BYTE sign;
	BYTE first;
	WORD val;
	WORD val2;
	WORD reg;
	WORD off;
	BYTE depth;
	WORD len;
	BYTE flags;
	BYTE nsons;
	WORD adr; /* its address in the original, its name in the listing */
	NODE *parent;
	NODE *sons[21]; /* as many as the stack of mimic.c holds */
};
struct RNG {
	BYTE lo;
	BYTE hi;
	BYTE code;
	BYTE how;
};
struct FORM {
	BYTE num;
	WORD size;
	WORD pos;
	WORD reg;
	WORD off;
};
struct STK {
	NODE *p;
	BYTE kind;
	WORD len;
};
struct SB {
	BYTE nsons;
	BYTE act;
};
struct OPAR {
	WORD size;
	WORD reg;
	WORD off;
};
struct PREG {
	WORD reg;
	WORD bits;
	WORD test;
	WORD size;
};
struct RN {
	WORD reg;
	BYTE tag;
	WORD off;
	RN *next;
};
struct OPND {
	BYTE kind;
};
struct REGO {
	BYTE kind;
	BYTE reg;
};
struct ADRO {
	BYTE kind;
	BYTE tag;
	WORD off;
	BYTE atag;
	WORD val;
};
struct INST {
	BYTE op;
	BYTE size;
	BYTE len;
	INST *next;
	WORD none;
	INST *prev;
	OPND *opnds[4];
};
struct CTAB {
	INST *jump;
	INST *table;
	WORD other;
};
struct TRIP {
	WORD hi;
	WORD lo;
	WORD lab;
};
struct BW {
	BYTE val;
	WORD lab;
};
struct LABT {
	WORD adr;
	WORD lab;
	WORD jumps;
};
struct FIXT {
	WORD adr;
	WORD lab;
	BYTE isshort;
	WORD saved;
	INST *inst;
};
struct IDXO {
	BYTE kind;
	BYTE reg;
	BYTE tag;
	WORD off;
	BYTE atag;
	WORD val;
};
struct RXO {
	BYTE kind;
	BYTE base;
	BYTE index;
};
struct OPCT {
	BYTE form;
	WORD b;
	WORD w;
	WORD l;
};


/* closefiles.c */
extern BYTE *files[11]; /* the file names by the logical unit (end with a blank or 0) */
extern WORD datasize; /* the sizes of the data and of the code from their RSECT records */
extern WORD codesize;
extern BYTE *namebuf; /* the file names made by openall */
void closeall(void);

/* datecode.c */
extern BYTE version[];
const char *message(BYTE code);

/* driver.c */

/* flags.c */
extern BYTE segment; /* 1: code for the Z8001 (segmented), 0: Z8002 */
extern BYTE adrsize; /* the size of an address: SWORD or SLONG */
extern BYTE idxsize; /* the size of an index */
extern BYTE memmask; /* the alignment of the records of pass 3 */
extern BYTE adrlen; /* the bytes of an address in an instruction: 2 or 4 */
extern WORD parmbase; /* the offset of the first parameter on the stack behind the saved frame pointer */
extern WORD regfp; /* the frame pointer RR12 or R14, as the register codes of RegMap.p */
extern WORD regfpo; /* its offset half: R13 or R14 */
extern WORD regsp; /* the stack pointer RR14 or R15 */
extern WORD regspo; /* its offset half R15 */
extern WORD hasprocs; /* 0: a module without procedures */
extern BYTE modbyte;
extern BYTE *modhead; /* the rest of the head of the module */
extern BYTE optlist; /* -l: the listing */
extern BYTE opttree; /* -t: the trees into the listing */
extern BYTE optshare; /* -s: shared */
extern BYTE optverb; /* -v: messages */
extern BYTE optdebug; /* -d: the debug file */
extern BYTE closing; /* 1: errors of the files are ignored */
extern BYTE newz; /* 1: Z code of plzsys 4 */
extern WORD datapos; /* the places of the two RSECT records in the object file */
extern WORD codepos;
extern LTAB *linetabs; /* the tables of the statement numbers (record RCASE, types %52 and %62) */
extern LNK *globprocs; /* the places of the RGLOB records of procedures: their addresses come in pass 3 */
extern BYTE regsused[256]; /* by procedure: 1: it changes a register of the groups 2 and 3, so these are saved */
extern BYTE procno;
void setproc(BYTE seg);

/* iolevel1.c */
void opentmp(BYTE lu);
void openin(BYTE lu, BYTE *name);
void openupd(BYTE lu, BYTE *name);
void openout(BYTE lu, BYTE *name);
void closelu(BYTE lu);
void putbuf(BYTE lu, BYTE *p, WORD n);
void getbuf(BYTE lu, BYTE *p, WORD n);
WORD getsome(BYTE lu, BYTE *p, WORD n);
void lurewind(BYTE lu);
void luseek(BYTE lu, WORD hi, WORD lo, SHORT_INTEGER mode);
void lutrunc(BYTE lu);
WORD getblock(BYTE lu, BYTE *p, WORD n);
void putblock(BYTE lu, BYTE *p, WORD n);

/* iolevel2.c */
void flush(BYTE lu);
BYTE getzb(void);
WORD getzw(void);
BYTE gettb(void);
WORD gettw(void);
void puttb(BYTE b);
void puttw(WORD w);
void putob(BYTE b);
void putow(WORD w);
BYTE copyb(void);
WORD copyw(void);
void copyn(BYTE n);
void getzn(BYTE *p, BYTE n);
void puton(BYTE *p, BYTE n);
WORD where(void);
void initio(void);
void putch(BYTE lu, BYTE c);
void blanks(BYTE lu, BYTE n);

/* iolevel3.c */
void putdec(BYTE lu, WORD n);
void puthex(BYTE lu, WORD n);
void putdecw(BYTE lu, WORD n, BYTE width);
void puthexw(BYTE lu, WORD n, BYTE width);
void putstr(BYTE lu, const BYTE *p);
void puthex4(BYTE lu, WORD n);

/* cgmain.c */
void cgmain(BYTE *line);

/* memmanager.c */
extern PAIR *procs; /* the procedures: number in the Z code (val) and address (adr, pass 3) */
extern BYTE nprocs;
extern WORD lastadr; /* the address of the last record in the original */
void *alloc(size_t size, WORD n, BYTE mask);
void markmem(void);
void resetmem(void);


/* moan.c */
void fatal(BYTE code);
void ioabort(WORD rc, BYTE *name);

/* sysinter.p (by hand) */
void stop(void);
BYTE *getmem(WORD *np);
void freemem(void);

/* openfiles.c */
extern BYTE *cmdptr;
extern BYTE *nameptr; /* the next place in namebuf */
extern BYTE extz[4];
extern BYTE nameout[7];
extern BYTE noext[1];
extern BYTE extl[4];
extern BYTE extd[4];
BYTE *copyname(BYTE *src, BYTE *dst, BYTE **nextp);
void skipblanks(void);
BYTE hasz(BYTE *name);
void setext(BYTE *name, BYTE *ext);
void options(void);

/* procdatsec.c */
void openall(BYTE *line);
void procdata(void);

/* procheader.c */
void prochdr(void);

/* processpet.c */
void procpet(void);

/* apply.c */
void gen2(BYTE op, BYTE size, DESC *o1, DESC *o2);
void gen4(BYTE op, BYTE size, DESC *o1, DESC *o2, DESC *o3, DESC *o4);
void gen2raw(BYTE op, BYTE size, DESC *o1, DESC *o2);
void gen4raw(BYTE op, BYTE size, DESC *o1, DESC *o2, DESC *o3, DESC *o4);

/* augment.c */
void putend(void);
void putstart(void);
void usedesc(DESC *o);
void saveregs(void);
DESC *restregs(SPEC *s, DESC *o);

/* binop.c */
DESC *binary(NODE *p, SPEC *s);
DESC *uneg(NODE *p, SPEC *s);
DESC *unary(NODE *p, SPEC *s);

/* cases.c */
DESC *casetab(NODE *p, SPEC *s);
DESC *casejump(NODE *p, SPEC *s);

/* clearreg.c */
void clearreg(WORD reg);
void signext(WORD reg);
BYTE fits(WORD reg, SPEC *s);

/* coerce.c */
DESC *regdesc(SPEC *s);
DESC *toind(DESC *o, SPEC *s);
DESC *load(DESC *o, SPEC *s);
DESC *pop(DESC *o, SPEC *s);
BYTE overlaps(DESC *o1, DESC *o2);
DESC *coerce(DESC *o, SPEC *s);

/* conversion.c */
DESC *convert(NODE *p, SPEC *s);
BYTE findrange(BYTE pre, BYTE b);

/* descconst.c */
extern DESC dframe; /* mode MSTK with the frame pointer as its base */
extern DESC dsaved; /* R8, the first register saved in the frame */
extern DESC dspoff; /* the offset half of the stack pointer */
extern DESC dstack; /* the operand of PUSH and POP */
extern DESC dsp; /* the stack pointer */
extern DESC dresult; /* a result on the stack */
extern DESC dconst; /* a constant; its value is set before use */
extern DESC dzero;
extern DESC dimm1;
extern DESC dimm2;
extern DESC dimm3;
extern DESC dimm4;
extern DESC dimm6;
extern DESC dimm7;
extern DESC dimm8;
extern DESC dimm15;
extern DESC dcceq;
extern DESC dccne;
extern DESC dcctrue;
extern DESC dccult;
extern DESC dccmi;
extern DESC dcc; /* a condition; set before use */
extern DESC dlabel; /* a label; set before use */
void initconst(void);

/* desc.c */
BYTE dmode(DESC *o);
BYTE dsize(DESC *o);
BYTE dmem(DESC *o);
BYTE dtag(DESC *o);
WORD doff(DESC *o);
WORD dbase(DESC *o);
WORD dreg(DESC *o);
WORD dindex(DESC *o);
BYTE datag(DESC *o);
WORD dval(DESC *o);
void setmode(DESC *o, BYTE mode);
void setsize(DESC *o, BYTE size);
void setmem(DESC *o, BYTE mem);
void settag(DESC *o, BYTE tag, WORD off);
void setreg(DESC *o, WORD reg);
void setbase(DESC *o, WORD reg);
void setindex(DESC *o, WORD reg);
void setatag(DESC *o, BYTE tag);
void setval(DESC *o, WORD val);
void addval(DESC *o, WORD val);
void initdesc(void);
DESC *newdesc(BYTE mode, BYTE size);
void freedesc(DESC *o);

/* displace.c */
DESC *displace(NODE *p, SPEC *s);
void fixbx(DESC *o);

/* dumptree.c */
void dumpnode(NODE *p, BYTE n);

/* eval.c */
void dumptree(NODE *p);
DESC *eval(NODE *p, SPEC *s);

/* expand.c */
NODE *expand(NODE *p);
DESC *order4(NODE *p, DESC *o1, SPEC *s1, DESC *o2, SPEC *s2, SPEC **t1p, DESC **r2p, SPEC **t2p);
SPEC *orderspec(NODE *p, SPEC *s1, SPEC *s2, SPEC **t2p);
DESC *orderdesc(NODE *p, DESC *o1, DESC *o2, DESC **r2p);
SPEC *orderspc2(NODE *p, SPEC *s1, SPEC *s2, SPEC **t2p);

/* formtab.c */
void initforms(void);
void addinparm(BYTE num, WORD size, WORD pos);
void addresult(BYTE num, WORD size, WORD pos);
void placeforms(void);
void pushparm(WORD reg, WORD size);
void pushparms(void);
void loadress(void);
WORD varoff(WORD pos, WORD *offp);

/* identify.c */
extern RNG ranges[40]; /* the Z codes with a number in them: first, last, its code in templates, how the number is made */
NODE *readtree(BYTE *parmsp, BYTE *lastp);

/* inparm.c */
void setshort(void);
void movesp(WORD n);
WORD resreg(WORD size, WORD *lenp);
BYTE height(NODE *p);
WORD placeparms(NODE *p);

/* jumps.c */
BYTE ccof(BYTE op);

/* loadstore.c */
DESC *condjump(NODE *p, SPEC *s);
DESC *jump(NODE *p, SPEC *s);
DESC *label(NODE *p, SPEC *s);
DESC *literal(NODE *p, SPEC *s);
DESC *variable(NODE *p, SPEC *s);
DESC *indirect(NODE *p, SPEC *s);
DESC *address(NODE *p, SPEC *s);
void setorder(NODE *p);
DESC *assign(NODE *p, SPEC *s);

/* memoryops.c */
BYTE isstep(DESC *o);
BYTE addmem(BYTE op, DESC *o1, DESC *o2);

/* mimic.c */
DESC *addassign(NODE *p, SPEC *s);
BYTE isempty(void);
void clearops(void);
void pushval(NODE *p);
void linksons(NODE *p);

/* multiple.c */
DESC *cmpstack(NODE *p, SPEC *s);
DESC *cmpblock(NODE *p, SPEC *s);
DESC *moveblock(NODE *p, SPEC *s);
DESC *pushblock(NODE *p, SPEC *s);
DESC *popblock(NODE *p, SPEC *s);

/* multiply.c */
DESC *multiply(NODE *p, SPEC *s);
DESC *divide(NODE *p, SPEC *s);

/* operandsor.c */
BYTE isconst(NODE *p);
BYTE iszero(NODE *p);
BYTE isone(NODE *p);

/* optim.c */
extern BYTE revcmp1[11];
NODE *optimize(NODE *p);
void revcomp(NODE *p);
void swapsons(NODE *p);

/* order.c */
extern BYTE revcmp2[11]; /* the comparison with its sides exchanged */
BYTE order(NODE *p);

/* outparm.c */
INTEGER callparms(NODE *p, WORD reslen);
void initstkoff(void);
void evenstkoff(void);
WORD takeparm(WORD size, BYTE out, WORD *offp);
void initparms(void);
WORD outparams(NODE *p, WORD *np);
DESC *callresult(NODE *p, DESC *o);
DESC *nextout(DESC *o, WORD *sizep, WORD *offp);
WORD nextsize(void);
DESC *resdesc(NODE *p, DESC *o);

/* parse.c */
extern BYTE templates[169][7]; /* by the Z code: code, how the operands follow, size, tag, sign, operator, suboperator */
NODE *newcode(BYTE how, BYTE pre, BYTE b, WORD val, WORD val2);
NODE *stmtcode(BYTE b, NODE *p);
NODE *readforms(BYTE nin, BYTE nres);

/* processcod.c */
extern WORD outlen;
extern WORD nout;
extern BYTE newcall;
void pass2(void);

/* procs.c */
extern WORD loclen;
DESC *enter(NODE *p, SPEC *s);
DESC *leave(NODE *p, SPEC *s);
DESC *call(NODE *p, SPEC *s);
DESC *marker(NODE *p, SPEC *s);

/* regmap.c */
void pushregs(void);
void popregs(void);
void newregs(void);
BYTE noregs(void);
void initregs(void);
void clearnote(void);
WORD findreg(BYTE size, BYTE byter, BYTE not0);
BYTE isfreereg(WORD reg);
void usereg(WORD reg, BYTE outer);
void markproc(WORD reg);
void freereg(WORD reg);
void notereg(WORD reg);
void unnote(WORD reg);
WORD related(WORD reg, BYTE rel);
BYTE regsize(WORD reg);
BYTE regnum(WORD reg);
BYTE sharebits(WORD r1, WORD r2);
WORD bytereg(WORD n);
BYTE ishigh(WORD reg);

/* regnote.c */
extern RN notes;
void initnotes(void);
BYTE isvar(DESC *o);
void forgetall(void);
void remember(WORD reg, DESC *o);
void forgetreg(WORD reg);
void forgetvar(DESC *o);

/* retype.c */
void retype(NODE *p, BYTE size);

/* safereg.c */
void saveframe(BYTE load);

/* shift.c */
DESC *notedreg(DESC *o);
DESC *shift(NODE *p, SPEC *s);

/* size.c */
BYTE larger(BYTE a, BYTE b);
BYTE doubled(BYTE size);

/* specconst.c */
extern SPEC sindex; /* an index: a word register, not R0 */
extern SPEC spush;
extern SPEC slong;
extern SPEC sword;
extern SPEC sbyte;
extern SPEC sregparm;
extern SPEC sstkparm;

/* spec.c */
void initspec(void);
SPEC *newspec(BYTE want, BYTE size, BYTE min, BYTE byter, BYTE not0);
void freespec(SPEC *s);
BYTE swant(SPEC *s);
BYTE ssize(SPEC *s);
BYTE smin(SPEC *s);
BYTE sbyter(SPEC *s);
BYTE snot0(SPEC *s);
void setsreg(SPEC *s, WORD reg);
void setsoff(SPEC *s, WORD off);
void setslen(SPEC *s, WORD len);
void setsbase(SPEC *s, WORD base);
WORD sreg(SPEC *s);
WORD soff(SPEC *s);
WORD slen(SPEC *s);
void initdepth(void);
WORD depth(void);
void adddepth(INTEGER n);
void addouter(WORD n);
void pushdepth(void);
void popdepth(void);

/* stackdepth.c */
extern WORD depths[20]; /* the bytes on the stack behind the frame, by the nesting of the calls */
extern BYTE ndepth;
void putstmt(WORD pos);
void initstmt(void);

/* stmtmatch.c */
extern LTAB *stmttab;
extern BYTE stmtno;

/* zcodefilte.c */
extern BYTE zleft; /* the bytes left in the record RNREP */
extern WORD zcount; /* the place in the Z code */
BYTE zcbyte(void);
BYTE zcnext(BYTE *bp, BYTE *np);

/* zcodestora.c */
void initzc(void);
WORD zcpos(void);
NODE *newnode(BYTE k, WORD val, WORD val2);
void addson(NODE *p, NODE *son);
BYTE nodeop(NODE *p);
BYTE nodesub(NODE *p);
BYTE nodesize(NODE *p);
BYTE nodetag(NODE *p);
BYTE nodesign(NODE *p);
BYTE nodefirst(NODE *p);
WORD nodeval(NODE *p);
WORD nodeval2(NODE *p);
NODE *son(NODE *p, BYTE k);
WORD nodereg(NODE *p);
WORD nodeoff(NODE *p);
BYTE nodedepth(NODE *p);
WORD nodelen(NODE *p);
BYTE nodesons(NODE *p);
BYTE nodeflags(NODE *p);
NODE *parent(NODE *p);
void setsub(NODE *p, BYTE op);
void setnsize(NODE *p, BYTE size);
void setfirst(NODE *p, BYTE first);
void setnval(NODE *p, WORD val);
void setnval2(NODE *p, WORD val);
void setson(NODE *p, BYTE k, NODE *q);
void setnreg(NODE *p, WORD reg);
void setnoff(NODE *p, WORD off);
void setndepth(NODE *p, BYTE depth);
void setnlen(NODE *p, WORD len);
void addflag(NODE *p, BYTE flag);

/* casetables.c */
void initcases(void);
void addjump(INST *i);
void addtable(INST *i, WORD lab);
WORD gencases(WORD data);
void puttables(void);

/* createinst.c */
INST *instri(BYTE op, BYTE size, BYTE reg, WORD val);
INST *instrir(BYTE op, BYTE size, BYTE reg, BYTE reg2);
INST *instrra(BYTE op, BYTE size, BYTE reg, WORD dist);
INST *instrda(BYTE op, BYTE size, BYTE reg, WORD adr);
INST *instcpir(BYTE op, BYTE size, BYTE reg, BYTE radr, BYTE rcnt, WORD cc);
INST *instrdx(BYTE op, BYTE size, BYTE reg, WORD adr, BYTE ireg);
INST *instjp(BYTE op, BYTE size, WORD cc, BYTE reg);
INST *instjr(BYTE op, BYTE size, WORD cc, WORD dist);

/* fixups.c */
void initfix(void);
WORD labadr(WORD lab);
WORD fixjumps(void);
WORD collect(INST *i, WORD start);
void badform(BYTE *text);

/* format.c */
void putcode(INST *i);
INST *newinst(BYTE op, BYTE size);

/* inst.c */
BYTE instop(INST *i);
BYTE instsize(INST *i);
BYTE instlen(INST *i);
INST *nextinst(INST *i);
OPND *operand(INST *i, BYTE k);
void setlen(INST *i, BYTE len);
void setopnd(INST *i, BYTE k, OPND *o);
REGO *regopnd(BYTE reg);
REGO *newopnd(BYTE kind);
BYTE opkind(ADRO *o);
BYTE opreg(REGO *o);
BYTE opbase(RXO *o);
BYTE oprel(ADRO *o, WORD *offp);
WORD oprelof(ADRO *o);
BYTE opabs(ADRO *o, WORD *valp);
WORD opabsval(ADRO *o);
void setkind(REGO *o, BYTE kind);
void setopreg(REGO *o, BYTE reg);
void setopbas(RXO *o, BYTE reg);
void setoprel(ADRO *o, BYTE tag, WORD off);
void setopabs(ADRO *o, BYTE tag, WORD val);
REGO *newtable(BYTE size, WORD n);
BW *tableof(BW *o);
void replace(INST *i, INST *list);
INST *remove(INST *i);
void linkinst(INST *i, INST *next);

/* list.c */
void lstproc(INST *i, WORD adr);
void lsthead(void);
void lstpname(BYTE k);
void lstend(void);
void checkmax(WORD n, WORD max, BYTE *text);

/* machcode1.c */
void forms1(BYTE op, BYTE form, BYTE size, WORD code, REGO *o1, ADRO *o2, OPND *o3, OPND *o4);
void forms2(BYTE op, BYTE form, BYTE size, WORD code, ADRO *o1, REGO *o2, ADRO *o3, OPND *o4);
void forms3(BYTE op, BYTE form, BYTE size, WORD code, REGO *o1, REGO *o2, REGO *o3, OPND *o4);

/* machcode2.c */
WORD regbits(REGO *o);
void addrfin(BYTE size, REGO *o);

/* machcode3.c */
BYTE getbin(BYTE size, BYTE op, WORD *codep);
WORD modeof(REGO *o, BYTE *text);
void flushwords(void);

/* objectcode.c */
extern WORD words[21]; /* the words of code not written yet */
extern WORD nwords;
void initwords(void);
void putcw(WORD w);
void putadr(WORD val, WORD off, BYTE sect);
void putsadr(WORD val, WORD off, BYTE sect);
void putext(WORD val, WORD num);
BYTE opnds(BYTE op);

/* opndcount.c */
extern BYTE opcount[46]; /* the number of operands by the instruction */
void setlens(INST *i);

/* peepoptim.c */
void peephole(INST *i);

/* phasetwo.c */
extern BYTE curproc;
WORD pass3(WORD *datap);

/* pred.c */
BYTE samereg(OPND *o1, OPND *o2);
BYTE opiszero(OPND *o);
BYTE isnibble(OPND *o);
BYTE is1to16(OPND *o);
BYTE isneg16(OPND *o, BYTE size);
BYTE valis16(OPND *o);

/* readsymcod.c */
INST *readproc(void);

/* stmtfixups.c */
extern LTAB *curtab;
extern BYTE curline;
void stmtadrs(INST *i, WORD adr);

/* update.c */
void initstmts(void);
void putglobs(void);
void putlines(void);
WORD putsizes(WORD code, WORD data);

#endif
