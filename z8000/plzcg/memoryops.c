/*
 * memoryops.c: MemoryOps.p (PLZ/SYS): += and -= in the memory
 */
#include "plzcg.h"

/* 1..16: INC, DEC. */
BYTE isstep(DESC *o)
{
	BYTE yes, size;
	WORD v;

	yes = 0;
	if (dmode(o) == MIMM) {
		size = dsize(o);
		if (size == SBYTE || size == SWORD) {
			v = dval(o);
			if (v > 0 && v < 0x11)
				yes = 1;
		}
	}
	return yes;
}

BYTE addmem(BYTE op, DESC *o1, DESC *o2)
{
	BYTE done;

	done = 0;
	if (dmode(o2) == MREG && op != ZISS) {
		gen2(IADD, dsize(o2), o2, o1);
		gen2(IST, dsize(o2), o1, o2);
		done = 1;
	}
	return done;
}
