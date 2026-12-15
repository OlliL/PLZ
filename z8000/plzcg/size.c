/*
 * size.c: Size.p (PLZ/SYS): sizes
 */
#include "plzcg.h"

BYTE larger(BYTE a, BYTE b)
{
	if (a > b)
		return a;
	else
		return b;
}

BYTE doubled(BYTE size)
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
	default:
		fatal(170);
		break;
	}
	return r;
}
