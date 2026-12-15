/*
 * flags.c: Flags.p (PLZ/SYS): the options and what depends on the processor
 */
#include "plzcg.h"

BYTE segment; /* 1: code for the Z8001 (segmented), 0: Z8002 */
BYTE adrsize; /* the size of an address: SWORD or SLONG */
BYTE idxsize; /* the size of an index */
BYTE memmask; /* the alignment of the records of pass 3 */
BYTE adrlen; /* the bytes of an address in an instruction: 2 or 4 */
static BYTE wordlen;
WORD parmbase; /* the offset of the first parameter on the stack behind the saved frame pointer */
WORD regfp; /* the frame pointer RR12 or R14, as the register codes of RegMap.p */
WORD regfpo; /* its offset half: R13 or R14 */
WORD regsp; /* the stack pointer RR14 or R15 */
WORD regspo; /* its offset half R15 */
static BYTE numfp;
static BYTE numfpo;
static BYTE numsp;
static BYTE numspo;
WORD hasprocs; /* 0: a module without procedures */
BYTE modbyte;
BYTE *modhead; /* the rest of the head of the module */
BYTE optlist; /* -l: the listing */
BYTE opttree; /* -t: the trees into the listing */
BYTE optshare; /* -s: shared */
BYTE optverb; /* -v: messages */
BYTE optdebug; /* -d: the debug file */
BYTE closing; /* 1: errors of the files are ignored */
BYTE newz; /* 1: Z code of plzsys 4 */
WORD datapos; /* the places of the two RSECT records in the object file */
WORD codepos;
LTAB *linetabs; /* the tables of the statement numbers (record RCASE, types %52 and %62) */
LNK *globprocs; /* the places of the RGLOB records of procedures: their addresses come in pass 3 */
BYTE regsused[256]; /* by procedure: 1: it changes a register of the groups 2 and 3, so these are saved */
BYTE procno;

/* seg: 1 for the Z8001. */
void setproc(BYTE seg)
{
	segment = seg;
	if (segment == 1) {
		adrsize = SLONG;
		idxsize = SWORD;
		adrlen = 4;
		wordlen = 2;
		parmbase = 8;
		regfp = 0x304;
		regfpo = 0x306;
		regsp = 0x30C;
		regspo = 0x30E;
		numfp = 0x0C;
		numfpo = 0x0D;
		numsp = 0x0E;
		numspo = 0x0F;
	} else {
		adrsize = SWORD;
		idxsize = SWORD;
		adrlen = 2;
		wordlen = 2;
		parmbase = 4;
		regfp = 0x30A;
		regfpo = 0x30A;
		regsp = 0x30E;
		regspo = 0x30E;
		numfp = 0x0E;
		numfpo = 0x0E;
		numsp = 0x0F;
		numspo = 0x0F;
	}
	closing = 0;
	switch (2) {
	case 2:
		memmask = 3;
		break;
	case 4:
		memmask = 7;
		break;
	}
}
