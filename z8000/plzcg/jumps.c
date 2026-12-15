/*
 * jumps.c: Jumps.p (PLZ/SYS): the conditions of the comparisons
 */
#include "plzcg.h"

/* the condition codes of ZEQ .. ZUGT */
static BYTE cctab[10] = {
	6, 2, 9, 1, 0x0A, 0x0E, 3, 0x0F, 7, 0x0B
};

BYTE ccof(BYTE op)
{
	op -= 0x24;
	return cctab[op];
}
