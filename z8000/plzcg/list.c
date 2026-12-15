/*
 * list.c: List.p (PLZ/SYS): the listing
 */
#include <time.h>
#include "plzcg.h"

static BYTE mnemos[] =
    "ADD     AND     BIT     CALL    CLR     COM     CP      CP      DEC     DIV     EXTS    INC     JP      JR      LD      LDA     LD      LD      LDK     LDM     MULT    NEG     NOP     OR      POP     PUSH    PUSH    RET     SLA     SLL     SRA     SRL     ST      ST      STM     SUB     TEST    XOR     CPIR    SJP     CASE    LABEL   DJNZ    LDIR    CPSIR                                                   LDM     LDM     "; /* 8 characters by the instruction (I...) */
static BYTE tlabel[] = "LABEL \000";
static BYTE ccnames[] =
    "FALSE\000LT\000   LE\000   ULE\000  OV\000   MI\000   EQ\000   ULT\000  TRUE\000 GE\000   GT\000   UGT\000  NOV\000  PL\000   NE\000   UGE\000  ";
static BYTE tlist[] = "Symbolic Listing of file \000";
static BYTE tgener[] = "\rGenerated on \000";
static BYTE tproc[] = "\rProcedure \000";
static BYTE tnl2[3] = { 0x0D, 0x0D, 0 };
static BYTE tendl[] = "\rEnd of Listing\r\000\000";

static BYTE lstsize(BYTE size)
{
	BYTE r = 0;

	switch (size) {
	case SBYTE:
		r = SWORD;
		break;
	case SWORD:
		r = SLONG;
		break;
	case SLONG:
		r = SQUAD;
		break;
	}
	return r;
}

/* The size an operand is printed with: DIV, EXTS, MULT, the searches and LDA have two. */
static BYTE opndsize(INST *i, BYTE k)
{
	BYTE size;

	size = instsize(i);
	switch (instop(i)) {
	case IDIV: case IEXTS: case IMULT:
		if (k == 1)
			size = lstsize(size);
		break;
	case ICPIR: case ISJP: case ILDIR: case ICPSIR:
		if (k == 3)
			size = SWORD;
		break;
	case ILDA:
		if (k == 1)
			size = adrsize;
		break;
	}
	return size;
}

static void lstop(INST *i)
{
	BYTE n, *p;

	n = 0;
	p = &mnemos[(WORD)(instop(i) * 8)];
	while (*p != 0x20) {
		putch(LULST, *p);
		p++;
		n++;
	}
	switch (instsize(i)) {
	case SBYTE:
		putch(LULST, 'B');
		n++;
		break;
	case SLONG:
		putch(LULST, 'L');
		n++;
		break;
	}
	blanks(LULST, 7 - n);
}

static void lstreg(BYTE reg, BYTE size)
{
	putch(LULST, 'R');
	switch (size) {
	case SBYTE:
		if (reg < 8) {
			putch(LULST, 'H');
		} else {
			putch(LULST, 'L');
			reg -= 8;
		}
		break;
	case SLONG:
		putch(LULST, 'R');
		break;
	case SQUAD:
		putch(LULST, 'Q');
		break;
	}
	putdec(LULST, reg);
}

static void lstimm(ADRO *o)
{
	BYTE tag, atag;
	WORD n, val;

	putch(LULST, '#');
	tag = oprel(o, &n);
	switch (tag) {
	case TEXT:
		putch(LULST, 'E');
		break;
	case TDATA:
		putch(LULST, 'G');
		break;
	case TFRAME:
		putch(LULST, 'L');
		break;
	case TPROG:
		putch(LULST, 'P');
		break;
	}
	if (tag != TNONE) {
		putch(LULST, ':');
		putdec(LULST, n);
	}
	atag = opabs(o, &val);
	if (atag != TNONE) {
		if (tag != TNONE)
			putch(LULST, '+');
		putdec(LULST, val);
	}
}

static void lstdist(ADRO *o)
{
	BYTE tag;
	WORD n;

	tag = opabs(o, &n);
	if (tag != TNONE) {
		if ((SHORT_INTEGER)n >= 0) {
			putch(LULST, '+');
			putch(LULST, 0x25);
			puthex(LULST, (WORD)(SHORT_INTEGER)n);
		} else {
			putch(LULST, '-');
			putch(LULST, 0x25);
			puthex(LULST, (WORD)-(SHORT_INTEGER)n);
		}
	}
}

static void lstlabel(ADRO *o)
{
	BYTE tag;
	WORD n;

	tag = opabs(o, &n);
	if (tag != TNONE) {
		putstr(LULST, tlabel);
		putdec(LULST, n);
	}
}

static void lstcc(ADRO *o)
{
	BYTE tag;
	WORD n;

	tag = opabs(o, &n);
	if (tag != TNONE && n < 0x10)
		putstr(LULST, &ccnames[(WORD)(n * 6)]);
}

static void lstadr(ADRO *o)
{
	BYTE tag, atag;
	WORD n, val;

	tag = oprel(o, &n);
	switch (tag) {
	case TEXT:
		putch(LULST, 'E');
		break;
	case TDATA:
		putch(LULST, 'G');
		break;
	case TFRAME:
		putch(LULST, 'L');
		break;
	case TPROG:
		putch(LULST, 'P');
		break;
	}
	if (tag != TNONE) {
		putch(LULST, ':');
		putdec(LULST, n);
	}
	atag = opabs(o, &val);
	if (atag != TNONE) {
		if (tag != TNONE)
			putch(LULST, '+');
		putdec(LULST, val);
	}
}

static void lstr(REGO *o, BYTE size)
{
	lstreg(opreg(o), size);
}

static void lstir(REGO *o)
{
	putch(LULST, '@');
	lstreg(opreg(o), adrsize);
}

static void lstx(ADRO *o)
{
	BYTE tag, atag;
	WORD n, val;

	tag = oprel(o, &n);
	switch (tag) {
	case TEXT:
		putch(LULST, 'E');
		break;
	case TDATA:
		putch(LULST, 'G');
		break;
	case TFRAME:
		putch(LULST, 'L');
		break;
	case TPROG:
		putch(LULST, 'P');
		break;
	}
	if (tag != TNONE) {
		putch(LULST, ':');
		putdec(LULST, n);
	}
	atag = opabs(o, &val);
	if (atag != TNONE) {
		if (tag != TNONE)
			putch(LULST, '+');
		putdec(LULST, val);
	}
	putch(LULST, '(');
	lstreg(opreg((REGO *)o), idxsize);
	putch(LULST, ')');
}

/* A short address: in bars. */
static void lstsx(ADRO *o)
{
	BYTE tag, atag;
	WORD n, val;

	tag = oprel(o, &n);
	putch(LULST, '|');
	switch (tag) {
	case TEXT:
		putch(LULST, 'E');
		break;
	case TDATA:
		putch(LULST, 'G');
		break;
	case TFRAME:
		putch(LULST, 'L');
		break;
	case TPROG:
		putch(LULST, 'P');
		break;
	}
	if (tag != TNONE) {
		putch(LULST, ':');
		putdec(LULST, n);
	}
	atag = opabs(o, &val);
	if (atag != TNONE) {
		if (tag != TNONE)
			putch(LULST, '+');
		putdec(LULST, val);
	}
	putch(LULST, '|');
	putch(LULST, '(');
	lstreg(opreg((REGO *)o), idxsize);
	putch(LULST, ')');
}

static void lstba(RXO *o)
{
	BYTE tag, atag;
	WORD n, val;

	lstreg(opbase(o), adrsize);
	putch(LULST, '(');
	tag = oprel((ADRO *)o, &n);
	switch (tag) {
	case TEXT:
		putch(LULST, 'E');
		break;
	case TDATA:
		putch(LULST, 'G');
		break;
	case TFRAME:
		putch(LULST, 'L');
		break;
	case TPROG:
		putch(LULST, 'P');
		break;
	}
	if (tag != TNONE) {
		putch(LULST, ':');
		putdec(LULST, n);
	}
	atag = opabs((ADRO *)o, &val);
	if (atag != TNONE) {
		if (tag != TNONE)
			putch(LULST, '+');
		putdec(LULST, val);
	}
	putch(LULST, ')');
}

static void lstbx(RXO *o)
{
	lstreg(opbase(o), adrsize);
	putch(LULST, '(');
	lstreg(opreg((REGO *)o), idxsize);
	putch(LULST, ')');
}

static void lstopnd(REGO *o, BYTE size)
{
	switch (opkind((ADRO *)o)) {
	case MREG:
		lstr(o, size);
		break;
	case MIMM:
		lstimm((ADRO *)o);
		break;
	case MIMMS:
		lstimm((ADRO *)o);
		break;
	case MCC:
		lstcc((ADRO *)o);
		break;
	case MDA:
		lstadr((ADRO *)o);
		break;
	case MX:
		lstx((ADRO *)o);
		break;
	case MSX:
		lstsx((ADRO *)o);
		break;
	case MIR:
		lstir(o);
		break;
	case MBA:
		lstba((RXO *)o);
		break;
	case MBX:
		lstbx((RXO *)o);
		break;
	case MRA:
		lstdist((ADRO *)o);
		break;
	case MLAB:
		lstlabel((ADRO *)o);
		break;
	}
}

void lstproc(INST *i, WORD adr)
{
	BYTE k, new;
	OPND *o;
	WORD stmt;

	stmt = 0;
	new = 0;
	while (i != NULL) {
		switch (instop(i)) {
		case ISTMT:
			stmt++;
			new = 1;
			break;
		case ICASE:
			break;
		default:
			blanks(LULST, 3);
			puthexw(LULST, adr, 5);
			blanks(LULST, 1);
			if (instlen(i) == 0)
				blanks(LULST, 2);
			else
				puthexw(LULST, instlen(i), 2);
			if (new == 1) {
				putdecw(LULST, stmt, 4);
				new = 0;
			} else {
				blanks(LULST, 4);
			}
			blanks(LULST, 3);
			lstop(i);
			for (k = 1; opnds(instop(i)) >= k; k++) {
				if (k > 1)
					putch(LULST, ',');
				o = operand(i, k);
				lstopnd((REGO *)o, opndsize(i, k));
			}
			putch(LULST, 0x0D);
			break;
		}
		adr += instlen(i);
		i = nextinst(i);
	}
}

/* The date; SOURCE_DATE_EPOCH in the environment: that time (UTC), for a listing that can be compared. */
static const char *datetext(void)
{
	const char *env = getenv("SOURCE_DATE_EPOCH");
	time_t now;

	if (env != NULL) {
		now = (time_t)strtol(env, NULL, 10);
		return asctime(gmtime(&now));
	}
	now = time(NULL);
	return ctime(&now);
}

void lsthead(void)
{
	BYTE *p;

	putstr(LULST, version);
	putstr(LULST, tlist);
	for (p = files[5]; *p != 0 && *p != 0x20; p++)
		putch(LULST, *p);
	putstr(LULST, tgener);
	putstr(LULST, (const BYTE *)datetext());
	putch(LULST, 0x0D);
}

void lstpname(BYTE k)
{
	putstr(LULST, tproc);
	putdec(LULST, k);
	putstr(LULST, tnl2);
}

void lstend(void)
{
	putstr(LULST, tendl);
}

void checkmax(WORD n, WORD max, BYTE *text)
{
	if (n > max)
		badform(text);
}
