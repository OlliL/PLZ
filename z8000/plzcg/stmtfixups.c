/*
 * stmtfixups.c: StmtFixups.p (PLZ/SYS): the addresses of the statements
 */
#include "plzcg.h"

LTAB *curtab;
BYTE curline;

static void addstmt(WORD adr)
{
	if (curtab != NULL) {
		if (curtab->n <= curline) {
			curtab = curtab->next;
			curline = 0;
			if (curtab == NULL)
				return;
		}
		adr = (BYTE)adr * 0x100 + adr / 0x100;
		curtab->tab[curline].val = adr;
		curline++;
	}
}

void stmtadrs(INST *i, WORD adr)
{
	while (i != NULL) {
		if (instop(i) == ISTMT)
			addstmt(adr);
		adr += instlen(i);
		i = nextinst(i);
	}
}
