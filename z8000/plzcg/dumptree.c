/*
 * dumptree.c: DumpTree.p (PLZ/SYS): the trees in the listing (-t)
 */
#include "plzcg.h"

/* by the operator (Z...): the names of the original; sll and srl, which its table does not have */
static const char *const opnames[83] = {
	"zldc     ", "zld      ", "zldi     ", "zldfld   ", "zldx     ", "zst      ", "zsti     ",
	"zstfld   ", "zstx     ", "zlda     ", "zixa     ", "zclrm    ", "zincm    ", "zdecm    ",
	"zias     ", "zbin     ", "zuop     ", "zinc     ", "zcnv     ", "zcjp     ", "zjmp     ",
	"zsjp     ", "zcall    ", "zmst     ", "zent     ", "zret     ", "znop     ", "zshift   ",
	"zlabel   ", "zcase    ", "zrtntyp  ", "zjm      ", "zjmv     ", "zmov     ", "zldm     ",
	"zstm     ", "zeq      ", "zle      ", "zge      ", "zlt      ", "zgt      ", "zne      ",
	"zule     ", "zuge     ", "zult     ", "zugt     ", "disp     ", "ziss     ", "zadd     ",
	"zsub     ", "zmul     ", "zdiv     ", "zmod     ", "zand     ", "zior     ", "zxor     ",
	"zabs     ", "zneg     ", "znot     ", "zdec     ", "zs2i     ", "zb2w     ", "zw2b     ",
	"zw2l     ", "zl2w     ", "zb2l     ", "zl2b     ", "zi2li    ", "zs2li    ", "zi2s     ",
	"zli2s    ", "zli2i    ", "zb2s     ", "zs2b     ", "         ", "         ", "         ",
	"         ", "zkcuf    ", "sla      ", "sra      ", "sll      ", "srl      "
};
static BYTE tgap[] = "         \000";
static BYTE tnosize[] = "NoSize    \000";
static BYTE tbyte[] = "Byte      \000";
static BYTE tword[] = "Word      \000";
static BYTE tlong[] = "Long      \000";
static BYTE tmult[] = "Multiple  \000";
static BYTE tconst[] = "Constant  \000";
static BYTE tflex[] = "Flexable  \000";
static BYTE tconv[] = "Convert   \000";
static BYTE tlcall[] = "LongCall  \000";
static BYTE tvoid[] = "Void      \000";
static BYTE twierd[] = "WierdSize \000";
static BYTE tg[] = "G \000";
static BYTE te[] = "E \000";
static BYTE tl[] = "L \000";
static BYTE tc[] = "C \000";
static BYTE ts[] = "S \000";
static BYTE tu[] = "U \000";
static BYTE t2nd[] = "2nd \000";
static BYTE t1st[] = "1st \000";
static BYTE tquest[] = "?   \000";
static BYTE tcolon[] = ": \000";

static void dumpop(NODE *p)
{
	putstr(LULST, (const BYTE *)opnames[nodeop(p)]);
}

static void dumpsub(NODE *p)
{
	putstr(LULST, tgap);
	putstr(LULST, (const BYTE *)opnames[nodesub(p)]);
}

static void dumpsize(NODE *p)
{
	switch (nodesize(p)) {
	case SNONE:
		putstr(LULST, tnosize);
		break;
	case SBYTE:
		putstr(LULST, tbyte);
		break;
	case SWORD:
		putstr(LULST, tword);
		break;
	case SLONG:
		putstr(LULST, tlong);
		break;
	case SMULT:
		putstr(LULST, tmult);
		break;
	case SCONST:
		putstr(LULST, tconst);
		break;
	case SFLEX:
		putstr(LULST, tflex);
		break;
	case SCONV:
		putstr(LULST, tconv);
		break;
	case SLCALL:
		putstr(LULST, tlcall);
		break;
	case SVOID:
		putstr(LULST, tvoid);
		break;
	default:
		putstr(LULST, twierd);
		break;
	}
}

static void dumptag(NODE *p)
{
	switch (nodetag(p)) {
	case TDATA:
		putstr(LULST, tg);
		break;
	case TEXT:
		putstr(LULST, te);
		break;
	case TFRAME:
		putstr(LULST, tl);
		break;
	case TABS:
		putstr(LULST, tc);
		break;
	}
}

static void dumpsign(NODE *p)
{
	switch (nodesign(p)) {
	case 1:
		putstr(LULST, ts);
		break;
	case 0:
		putstr(LULST, tu);
		break;
	}
}

static void dumpfirst(NODE *p)
{
	switch (nodefirst(p)) {
	case 0:
		putstr(LULST, t2nd);
		break;
	case 1:
		putstr(LULST, t1st);
		break;
	case 0xFF:
		putstr(LULST, tquest);
		break;
	}
}

static void dumpvals(NODE *p)
{
	putdec(LULST, nodeval(p));
	putch(LULST, ' ');
	putdec(LULST, nodeval2(p));
}

static void indent(BYTE n)
{
	while (n != 0) {
		putch(LULST, ' ');
		putch(LULST, ' ');
		n--;
	}
}

void dumpnode(NODE *p, BYTE n)
{
	puthex4(LULST, p->adr);
	putstr(LULST, tcolon);
	indent(n);
	dumpop(p);
	dumpsub(p);
	dumpsize(p);
	dumptag(p);
	dumpsign(p);
	dumpfirst(p);
	dumpvals(p);
	putch(LULST, 0x0D);
}
