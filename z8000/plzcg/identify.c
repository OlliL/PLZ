/*
 * identify.c: Identify.p (PLZ/SYS): the next Z code: its prefix and the numbers in it
 */
#include "plzcg.h"

/* the Z codes with a number in them: first, last, its code in templates, how the number is made */
RNG ranges[40] = {
	{ 0, 0x0F, 0x7C, 0 }, { 0x10, 0x1F, 0x7D, 0 }, { 0x20, 0x20, 0x7F, 4 }, { 0x21, 0x24, 0x69, 1 },
	{ 0x25, 0x28, 0x68, 1 }, { 0x33, 0x33, 0x53, 0 }, { 0x34, 0x34, 0x54, 0 }, { 0x80, 0x90, 0x7F, 0 },
	{ 0x91, 0x93, 0x4E, 2 }, { 0x98, 0x9F, 0x4F, 1 }, { 0xA0, 0xA7, 0x50, 1 }, { 0xA8, 0xAF, 0xA8, 3 },
	{ 0xB0, 0xB7, 0xB0, 3 }, { 0xB8, 0xBF, 0xB8, 3 }, { 0xC0, 0xC7, 0xC0, 3 }, { 0xC8, 0xCF, 0xC8, 3 },
	{ 0xD0, 0xD7, 0xD0, 3 }, { 0xD8, 0xDF, 0xD8, 3 }, { 0xE0, 0xE7, 0xE0, 3 }, { 0xE8, 0xEF, 0xE8, 3 },
	{ 0xF0, 0xF7, 0xF0, 3 }, { 0xF8, 0xFF, 0xF8, 3 }, { 0xFF, 0, 0, 0 }, { 0x70, 0x77, 0x70, 3 },
	{ 0x78, 0x7F, 0x78, 3 }, { 0x80, 0x90, 0x3D, 0 }, { 0x98, 0x9F, 0x98, 3 }, { 0xA0, 0xA7, 0xA0, 3 },
	{ 0xA8, 0xAF, 0xA8, 3 }, { 0xB0, 0xB7, 0xB0, 3 }, { 0xB8, 0xBF, 0xB8, 3 }, { 0xC0, 0xC7, 0xC0, 3 },
	{ 0xC8, 0xCF, 0xC8, 3 }, { 0xD0, 0xD7, 0xD0, 3 }, { 0xD8, 0xDF, 0xD8, 3 }, { 0xE0, 0xE7, 0xE0, 3 },
	{ 0xE8, 0xEF, 0xE8, 3 }, { 0xF0, 0xF7, 0xF0, 3 }, { 0xFF, 0, 0, 0 }, { 0, 0, 0, 0 }
};
static BYTE shorts[23] = {
	0xF8, 0xF9, 2, 3, 0, 0x7A, 0x7B, 0x70, 0x74, 0x75, 0x55, 0, 0, 0, 0x0E, 0, 0, 0, 0x48, 0x45, 0x4B,
	0x4C, 0
};

static WORD rangeval(BYTE b, BYTE lo, BYTE how)
{
	WORD r = 0, v;

	v = (BYTE)(b - lo);
	switch (how) {
	case 0:
		r = v;
		break;
	case 1:
		r = v + 1;
		break;
	case 2:
		r = v * 2;
		break;
	case 3:
		r = b & 7;
		if (r > 3)
			r |= 0xFFF8;
		break;
	case 4:
		r = 0xFFFF;
		break;
	default:
		fatal(7);
		break;
	}
	return r;
}

static BYTE shortcode(BYTE pre, BYTE b, BYTE *codep, WORD *valp)
{
	BYTE how, code, k;
	WORD val;

	k = findrange(pre, b);
	if (k < 0x27) {
		code = ranges[k].code;
		val = rangeval(b, ranges[k].lo, ranges[k].how);
		switch (ranges[k].how) {
		case 0: case 1: case 2: case 4:
			how = 1;
			break;
		default:
			how = 0;
			break;
		}
	} else {
		how = 0;
		val = 0;
		code = b;
	}
	*codep = code;
	*valp = val;
	return how;
}

static WORD speccode(BYTE b, BYTE *codep)
{
	WORD val = 0;
	BYTE code;

	switch (b) {
	case 0:
		val = 0x7FFF;
		break;
	case 1:
		val = (WORD)-0x8000;
		break;
	case 5: case 6: case 7: case 8: case 9: case 0x0A: case 0x12: case 0x13: case 0x14: case 0x15:
		val = 0x8000;
		break;
	case 2: case 3: case 0x0E:
		val = 0;
		break;
	default:
		fatal(8);
		break;
	}
	code = shorts[b];
	*codep = code;
	return val;
}

static WORD plaincode(BYTE b, BYTE *codep)
{
	WORD val;
	BYTE code;

	val = 0;
	code = b;
	*codep = code;
	return val;
}

static BYTE prefixed(BYTE pre, BYTE b, WORD *valp, BYTE *codep)
{
	BYTE how = 0, code = 0;
	WORD val = 0;

	switch (pre) {
	case 0x3A:
		how = 5;
		val = speccode(b, &code);
		break;
	case 0x3B:
		how = 4;
		val = plaincode(b, &code);
		break;
	default:
		fatal(9);
		break;
	}
	*valp = val;
	*codep = code;
	return how;
}

/* One statement: up to the end of its tree. */
NODE *readtree(BYTE *parmsp, BYTE *lastp)
{
	NODE *p = NULL;
	BYTE parms, last, how, pre, b, kind, nres;
	WORD val = 0, val2;

	parms = 0;
	last = 0;
	do {
		val = 0;
		pre = 0;
		val2 = 0;
		kind = zcnext(&b, &nres);
		if (kind == EINSTR) {
			switch (b) {
			case 0x3A: case 0x3B:
				how = b;
				b = zcbyte();
				pre = prefixed(how, b, &val2, &b);
				break;
			case 0x3E:
				how = b;
				b = zcbyte();
				pre = shortcode(how, b, &b, &val);
				break;
			default:
				how = 0x39;
				pre = shortcode(how, b, &b, &val);
				break;
			}
			p = newcode(pre, how, b, val, val2);
		} else if (kind == EEND) {
			p = NULL;
			last = 1;
			break;
		} else if (kind == ESTMT) {
			p = stmtcode(b, p);
		} else if (kind == EPARMS) {
			p = readforms(b, nres);
			parms = 1;
		}
	} while (isempty() != 1);
	*parmsp = parms;
	*lastp = last;
	return p;
}
