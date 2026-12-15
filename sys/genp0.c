/*
 * genp0.c: P.GENP0.p (PLZ/SYS): store_opc, through which every Z code goes; the last three codes are remembered
 * for the changes of P.GENP2.p to P.GENP4.p (backup takes the last one back). The names pc, file, uflpos, prev_jp,
 * pjqp, lin, stmt0 and stmt_num are those of the trace texts
 */
#include "plzsys.h"

BYTE opc1; /* the last code, the one before, the third last */
BYTE opc2;
BYTE opc3;
WORD rand1; /* their operands */
WORD rand2;
WORD rand3;
WORD pc1; /* their positions in the code */
WORD pc2;
WORD pc3;
static BYTE nocode[8];
BYTE *ptr1 = nocode; /* their places in the buffer; nocode: none yet */
BYTE *ptr2 = nocode;
BYTE *ptr3 = nocode;
WORD stmt0; /* the number of the statement whose first code comes (%FFFF none) */
WORD lin0; /* its line */
WORD pc;
WORD leftpc; /* as pc in lhsbuf */
BYTE file = 1; /* 1: code goes into codebuf, 0: into lhsbuf */
WORD stmt1; /* the statements that start with the last three codes */
WORD stmt2;
WORD stmt3;
WORD lin1;
WORD lin2;
WORD lin3;
BYTE uflpos; /* the last label has a chain of jumps not yet filled in and is the code 1, 2 or 3 (0: none) */
BYTE prev_jp; /* 1 behind a jump: no code is stored */
BYTE warned; /* 1: code behind a jump not yet reported */
static BYTE txenter[] = "Entering STORE_OPC/";

/* Stores a code with its operand for the memory of the last codes; the operand bytes are put by the caller. A
   label (%37) with a chain of jumps waits (uflpos) until three codes follow. */
void store_opc(BYTE opc, WORD rand)
{
	tracegen(txenter);
	if (prev_jp == 1 && opc != 0x37) {
		if (stmt0 != 0xFFFF) {
			delstmt(stmt0, lin0);
			stmt_num = stmt0;
			stmt0 = 0xFFFF;
		}
	} else {
		if (uflpos == 3) {
			fillchain(rand3, pc3);
			uflpos = 0;
		} else if (uflpos > 0) {
			uflpos++;
		}
		if (stmt3 != 0xFFFF)
			addline(stmt3, pc3);
		ptr3 = ptr2;
		ptr2 = ptr1;
		pc3 = pc2;
		pc2 = pc1;
		if (file == 1) {
			ptr1 = codeptr;
			pc1 = pc;
		} else {
			ptr1 = leftptr;
			pc1 = leftpc;
			leftcnt++;
		}
		opc3 = opc2;
		opc2 = opc1;
		opc1 = opc;
		rand3 = rand2;
		rand2 = rand1;
		rand1 = rand;
		if (debug == 1) {
			stmt3 = stmt2;
			stmt2 = stmt1;
			lin3 = lin2;
			lin2 = lin1;
			if (file == 0 || opc1 == 0x37) {
				stmt1 = 0xFFFF;
			} else {
				stmt1 = stmt0;
				stmt0 = 0xFFFF;
				lin1 = lin0;
			}
		}
		putz(opc);
		if (opc == 0x37 && rand != 0) {
			fillufl();
			uflpos = 1;
		}
	}
}
