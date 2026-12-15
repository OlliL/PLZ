/*
 * genp1.c: P.GENP1.p (PLZ/SYS): the buffer of the code, backup, the code of the left side of an assignment
 */
#include "plzsys.h"

static BYTE saveopc; /* the last code of the left side (endleft) */
static WORD saverand;
static BYTE *saveptr;
static WORD savepc;
BYTE *leftptr; /* the next place in lhsbuf */
WORD leftcnt; /* the number of codes in lhsbuf */
static BYTE txnl1[2] = { 0x0D, 0x2F };
static BYTE txnl2[2] = { 0x0D, 0x2F };
static BYTE txnl3[2] = { 0x0D, 0x2F };
static BYTE txbackup[] = "Entering BACKUP/";

/* Trace: the 8 bytes before p and its address (that of the original). */
static void dumplast(BYTE *p)
{
	BYTE i, wid;

	WORD adr;

	adr = (WORD)(p - codearea + CODEADR);
	p -= 8;
	for (i = 1; i <= 8; i++) {
		putdec(lutrace, *p);
		p++;
	}
	wid = numwid;
	numwid = 7;
	putdec(lutrace, adr);
	numwid = wid;
	puttext(lutrace, txnl1);
}

/* Trace: the state of the code generation. */
void tracegen(BYTE *p)
{
	if (tracing == 1) {
		puttext(lutrace, p);
		puttext(lutrace, txnl2);
		dumplast(codeptr);
		puttext(lutrace, txnl3);
	}
}

/* w at p, the high byte first. */
void storew(WORD w, BYTE *p)
{
	*p = (BYTE)(w / 0x100);
	p++;
	*p = (BYTE)w;
}

/* Fills in the jumps to the last label (uflpos). */
void fillufl(void)
{
	switch (uflpos) {
	case 0:
		break;
	case 1:
		fillchain(rand1, pc1);
		break;
	case 2:
		fillchain(rand2, pc2);
		break;
	case 3:
		fillchain(rand3, pc3);
		break;
	}
	uflpos = 0;
}

/* A code with a prefix (pre 0: none); kept is remembered as the last code. */
void store_ext(BYTE pre, BYTE opc, BYTE kept, WORD rand)
{
	if (pre != 0) {
		store_opc(pre, rand);
		putz(opc);
	} else {
		store_opc(opc, rand);
	}
	if (prev_jp != 1 || opc == 0x37)
		opc1 = kept;
}

/* Takes the last code back. */
void backup(void)
{
	tracegen(txbackup);
	if (prev_jp != 1 && opc1 != 0x4A) {
		if (&codebuf[1] <= ptr1 && ptr1 < &codeend) {
			pc = pc1;
			codeptr = ptr1;
		} else {
			leftpc = pc1;
			leftptr = ptr1;
			leftcnt--;
		}
		if (debug == 1) {
			if (file == 1 && opc1 != 0x37) {
				if (stmt0 != 0xFFFF) {
					delstmt(stmt0, lin0);
					stmt_num = stmt0;
					stmt0 = (stmt_num & 0x8000) | stmt1;
				} else {
					stmt0 = stmt1;
					lin0 = lin1;
				}
			}
			stmt1 = stmt2;
			stmt2 = stmt3;
			stmt3 = 0xFFFF;
			lin1 = lin2;
			lin2 = lin3;
		}
		pc1 = pc2;
		pc2 = pc3;
		ptr1 = ptr2;
		ptr2 = ptr3;
		opc1 = opc2;
		opc2 = opc3;
		opc3 = 0x4A;
		rand1 = rand2;
		rand2 = rand3;
		if (uflpos > 0)
			uflpos--;
		if ((*ptr1 & 0xF8) == 0xF8) {
			prev_jp = 1;
			opc1 = 0xF8;
		}
	}
}

/* The code goes into lhsbuf. */
void beginleft(void)
{
	file = 0;
	opc1 = 0x4A;
}

/* The code goes into codebuf again; the state of the left side is kept. */
void endleft(void)
{
	if (file == 0) {
		saveopc = opc1;
		saverand = rand1;
		saveptr = ptr1;
		savepc = pc1;
	}
	file = 1;
	opc1 = 0x4A;
}

/* The start of a procedure. */
void initgen(void)
{
	pc = 0;
	codeptr = &codebuf[1];
	casestk = &codebuf[0x3E6];
	leftptr = lhsbuf;
	leftpc = 0;
	leftcnt = 0;
	opc1 = 0x4A;
	prev_jp = 0;
	warned = 1;
	pjqp = &nochain;
	uflpos = 0;
	stmt0 = 0xFFFF;
	stmt1 = 0xFFFF;
	stmt2 = 0xFFFF;
	stmt3 = 0xFFFF;
}

/* The end of a procedure: the last jumps and lines, the code to the file. */
void endgen(void)
{
	fillufl();
	if (stmt3 != 0xFFFF)
		addline(stmt3, pc3);
	if (stmt2 != 0xFFFF)
		addline(stmt2, pc2);
	if (stmt1 != 0xFFFF)
		addline(stmt1, pc1);
	if (machine == U80)
		put(7, &codebuf[1], (WORD)(codeptr - &codebuf[1]));
	else
		writecode();
}

/* Copies code into codebuf. */
static void copycode(BYTE *p, BYTE *stop)
{
	while (p < stop) {
		*codeptr = *p;
		codeptr++;
		p++;
		if (codeptr >= casestk) {
			errorp(232);
			codeptr = &codebuf[1];
		}
	}
}

/* The code of the left side (lhsbuf) behind that of the right side. */
void copyleft(void)
{
	BYTE f;

	if (prev_jp != 1) {
		if (leftcnt > 0) {
			if (file == 0) {
				saveopc = opc1;
				saverand = rand1;
				saveptr = ptr1;
				savepc = pc1;
			}
			copycode(lhsbuf, saveptr);
			pc += savepc;
			f = file;
			file = 1;
			store_opc(*saveptr, saverand);
			file = f;
			opc1 = saveopc;
			if (leftcnt > 1)
				opc2 = 0x4A;
			copycode(saveptr + 1, leftptr);
			pc += leftpc - savepc - 1;
		}
		leftptr = lhsbuf;
		leftpc = 0;
		leftcnt = 0;
	}
}

/* What is no code for the pc: %0B the head of a CASE table, %35 no code, %37 a label, 2 the link of a chain, 3
   the end of a call for the U8000, 4 a byte argument, 5 the size of the results. */
void store_pseudo(BYTE kind, WORD n)
{
	WORD len = 0;

	if (prev_jp != 1) {
		switch (kind) {
		case 0x0B:
			store_ext(0x3A, (BYTE)n + 0x0B, 0x4A, 0);
			len = 2;
			break;
		case 0x35:
			store_opc(0x4A, 0);
			putz(0);
			len = 2;
			break;
		case 0x37:
			store_opc(0x37, n);
			len = 1;
			break;
		case 2:
			putzw(n);
			len = 2;
			break;
		case 3:
			putz(0x4A);
			putz(1);
			len = 2;
			break;
		case 4:
			if (machine == U80)
				return;
			putz(0x4A);
			putz(2);
			len = 2;
			break;
		case 5:
			if (machine == U80)
				return;
			putz(0x4A);
			putz(4);
			putzw(n);
			len = 4;
			break;
		default:
			errorp(241);
			break;
		}
		if (file == 1)
			pc -= len;
		else
			leftpc -= len;
	}
}
