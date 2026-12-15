/*
 * retype.c: Retype.p (PLZ/SYS): the sizes of constants, conversions and operators
 */
#include "plzcg.h"

static BYTE cnvfrom(NODE *p)
{
	BYTE size = 0;

	switch (nodesub(p)) {
	case ZB2W: case ZB2L: case ZB2S: case ZS2I: case ZS2LI: case ZS2B:
		size = SBYTE;
		break;
	case ZW2B: case ZW2L: case ZI2LI: case ZI2S:
		size = SWORD;
		break;
	case ZL2W: case ZL2B: case ZLI2S: case ZLI2I:
		size = SLONG;
		break;
	default:
		fatal(160);
		break;
	}
	return size;
}

static BYTE cnvto(NODE *p)
{
	BYTE size = 0;

	switch (nodesub(p)) {
	case ZW2B: case ZL2B: case ZS2B: case ZI2S: case ZLI2S: case ZB2S:
		size = SBYTE;
		break;
	case ZB2W: case ZL2W: case ZS2I: case ZLI2I:
		size = SWORD;
		break;
	case ZB2L: case ZW2L: case ZS2LI: case ZI2LI:
		size = SLONG;
		break;
	default:
		fatal(160);
		break;
	}
	return size;
}

static BYTE constsize(NODE *p)
{
	BYTE size = 0;

	if (nodeop(p) == ZLDC) {
		if (nodeval(p) < 0x100)
			size = 0x22;
		else
			size = 0x21;
	} else {
		fatal(161);
	}
	return size;
}

static BYTE isfixed(BYTE size)
{
	switch (size) {
	case SBYTE: case SWORD: case SLONG: case SMULT:
		return 1;
	default:
		return 0;
	}
}

static BYTE smaller(BYTE a, BYTE b)
{
	if (a < b)
		return a;
	else
		return b;
}

static BYTE realsize(BYTE size)
{
	BYTE r = 0;

	switch (size) {
	case 0x22:
		r = SBYTE;
		break;
	case 0x21:
		r = SWORD;
		break;
	case 0x20:
		r = SWORD;
		break;
	case SBYTE: case SWORD: case SLONG:
		r = size;
		break;
	default:
		fatal(162);
		break;
	}
	return r;
}

static BYTE common(BYTE a, BYTE b)
{
	if (isfixed(b) == 1)
		return b;
	else if (isfixed(a) == 1)
		return a;
	else
		return realsize(smaller(a, b));
}

static BYTE sonsize(NODE *p)
{
	BYTE size, k, s;
	NODE *q;

	size = SVOID;
	k = 0;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		s = nodesize(q);
		switch (s) {
		case SCONV:
			size = cnvto(q);
			break;
		case SLCALL:
			size = SLONG;
			break;
		case SCONST:
			size = smaller(size, constsize(q));
			break;
		case SFLEX:
			size = smaller(size, sonsize(q));
			break;
		default:
			size = s;
			break;
		}
		if (isfixed(size) == 1)
			break;
		k++;
	}
	return size;
}

void retype(NODE *p, BYTE size)
{
	BYTE s, k;

	if (nodeop(p) == ZCALL) {
		if (size == SLCALL)
			setnsize(p, SLONG);
		s = 0x20;
	} else {
		s = nodesize(p);
		switch (s) {
		case SCONST:
			setnsize(p, realsize(size));
			break;
		case SCONV:
			s = cnvfrom(p);
			setnsize(p, cnvto(p));
			break;
		case SFLEX:
			s = common(size, sonsize(p));
			setnsize(p, s);
			break;
		}
	}
	for (k = 0; son(p, k) != NULL; k++)
		retype(son(p, k), s);
}
