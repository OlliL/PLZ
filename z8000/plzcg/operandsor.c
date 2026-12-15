/*
 * operandsor.c: OperandSor.p (PLZ/SYS): constants 0 and 1
 */
#include "plzcg.h"

BYTE isconst(NODE *p)
{
	if (nodeop(p) == ZLDC)
		return 1;
	else
		return 0;
}

BYTE iszero(NODE *p)
{
	if (isconst(p) == 1 && nodeval(p) == 0)
		return 1;
	else
		return 0;
}

BYTE isone(NODE *p)
{
	if (isconst(p) == 1 && nodeval(p) == 1)
		return 1;
	else
		return 0;
}
