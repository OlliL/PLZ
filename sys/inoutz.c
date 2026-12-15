/*
 * inoutz.c: P.INOUTZ.p (PLZ/SYS): the statement numbers of the listing
 */
#include "plzsys.h"

/* n stars. */
BYTE *stars(BYTE *p, BYTE n)
{
	BYTE *q, i;

	q = p;
	for (i = 1; i <= n; i++) {
		*q = 0x2A;
		q++;
	}
	return q;
}

/* Statement n starts in line ln. */
void addstmt(WORD n, WORD ln)
{
	n &= 0x7FFF;
	if (ln == lineno) {
		if (stmtnext > n)
			stmtnext = n;
	} else if ((WORD)(lineno - 1) == ln && stmtline > n) {
		stmtline = n;
	}
}

/* It does not. */
void delstmt(WORD n, WORD ln)
{
	n &= 0x7FFF;
	if (ln == lineno) {
		if (n == stmtnext)
			stmtnext = 0xFFFF;
	} else if ((WORD)(lineno - 1) == ln && n == stmtline) {
		stmtline = 0xFFFF;
	}
}
