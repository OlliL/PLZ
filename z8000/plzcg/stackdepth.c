/*
 * stackdepth.c: StackDepth.p (PLZ/SYS): the statement numbers
 */
#include "plzcg.h"

WORD depths[20]; /* the bytes on the stack behind the frame, by the nesting of the calls */
BYTE ndepth;

void putstmt(WORD pos)
{
	if (stmttab != NULL) {
		if (stmttab->n <= stmtno) {
			stmttab = stmttab->next;
			stmtno = 0;
			if (stmttab == NULL)
				return;
		}
		if (stmttab->tab[stmtno].val == pos) {
			setval(&dconst, pos);
			gen2(ISTMT, SNONE, &dconst, NULL);
			stmtno++;
		}
	}
}

void initstmt(void)
{
	stmttab = linetabs;
	stmtno = 0;
}
