/*
 * genp6.c: P.GENP6.p (PLZ/SYS): addresses, constants, conversions; the queue of constants that were taken as LONG
 * before their type was known; the list of errors of a line
 */
#include "plzsys.h"

#define NLONGQ 64
static BYTE *longq[NLONGQ]; /* the codes of constants planned as LONG */
static BYTE **lqget = longq;
static BYTE **lqput = longq;
static BYTE lqcnt;
/* the code of a conversion by the sizes from, to */
static BYTE convcode[5][5] = {
	{ 0, 0x36, 0x22, 0x0F, 1 }, { 0x0C, 0, 0x13, 0x0D, 1 }, { 0x23, 0x35, 0, 0x12, 1 },
	{ 0x10, 0x0E, 0x14, 0, 1 }, { 1, 1, 1, 1, 1 }
};

/* The start code of a procedure, n the frame of its locals. */
void beginproc(WORD n)
{
	if (n == 0) {
		store_opc(0x33, n);
	} else {
		store_ext(0, QENT, 0x33, n);
		putzn(n);
	}
}

/* Space for the results of a call. */
void reserve(WORD n)
{
	switch (n) {
	case 0:
		break;
	case 2:
		store_ext(0, 0x92, 0x91, n);
		break;
	case 4:
		store_ext(0, 0x93, 0x91, n);
		break;
	default:
		store_ext(0, QMST, 0x91, n);
		putzn(n);
		break;
	}
}

/* A constant planned as LONG into the queue; error 236 at 16. */
void addlong(BYTE *p)
{
	if (lqcnt == 0x10 || lqput == longq + NLONGQ) {
		error(236);
	} else {
		*lqput = p;
		lqput++;
		lqcnt++;
	}
}

/* The next one from the queue. */
static BYTE *nextlong(void)
{
	BYTE *p;

	if (lqget == lqput) {
		p = NULL;
	} else {
		p = *lqget;
		lqget++;
		lqcnt--;
	}
	return p;
}

/* Empties the queue. */
BYTE clearlongs(void)
{
	BYTE empty;

	if (lqget == lqput)
		empty = 1;
	else
		empty = 0;
	lqcnt = 0;
	lqput = longq;
	lqget = longq;
	return empty;
}

/* The type t is known: unless it is LONG the constants of the queue become words and no operations. */
void fixlongs(OBJ *t)
{
	WORD n, v;
	BYTE *p, *q;

	if (basetype(t) == BLONG || basetype(t) == BLINT) {
		clearlongs();
	} else {
		for (;;) {
			q = nextlong();
			if (q == NULL)
				break;
			switch (*q) {
			case 0x3E:
				*q = 0x39;
				break;
			case 0x3B:
				q++;
				*q -= 0x16;
				break;
			case 0x41:
				*q = 0x31;
				break;
			case 0x42:
				*q = 0x32;
				break;
			default:
				p = q + 3;
				n = getw(p);
				if (S16(n) < 0) {
					v = ~n;
					*q = 0x7E;
				} else {
					v = n;
					*q = 0x7F;
				}
				q++;
				if (v < 0x80)
					storew(v * 0x100 + 0x39, q);
				else
					storew(v | 0x8000, q);
				storew(0x3939, q + 2);
				break;
			}
		}
	}
}

/* The code of a constant of the type t. */
void putconst(WORD hi, WORD lo, OBJ *t)
{
	BYTE b;

	b = basetype(t);
	if (b == BPTR && tpointer->val == 4)
		b = BLONG;
	if (noext != 0 && b == BCONST)
		b = BWORD;
	switch (b) {
	case BLONG: case BLINT: case BCONST:
		if (hi == 0 && lo <= 0x10) {
			store_ext(0x3E, (BYTE)lo + 0x80, QLDCL, lo);
		} else if (hi == 0xFFFF && lo == 0xFFFF) {
			store_ext(0x3E, 0x20, QLDCL, 0xFFFF);
		} else {
			store_opc(QLDCL, lo);
			putzw(hi);
			putzw(lo);
		}
		if (b == BCONST)
			addlong(ptr1);
		break;
	default:
		if (S16(lo) >= 0) {
			if (lo <= 0x10) {
				store_ext(0, (BYTE)(lo + 0x80), QLDC, lo);
			} else {
				store_opc(QLDC, lo);
				putzn(lo);
			}
		} else if (lo == 0xFFFF) {
			store_ext(0, 0x20, QLDC, 0xFFFF);
		} else {
			store_ext(0, QLDC2, QLDC, lo);
			putzn(~lo);
		}
		break;
	}
}

/* The address of an external. */
static void extaddr(WORD n)
{
	store_opc(QLDAWE, n);
	putzn(n);
}

/* The address of data of the module. */
void dataadr(WORD a)
{
	if (a < 0x8000) {
		store_opc(QLDAWG, a);
		putzn(a);
	} else {
		store_ext(0x3A, 7, QLDAWG, a);
		putzn(a - 0x8000);
	}
}

/* The address of a local, parameter or result. */
static void frameadr(WORD a)
{
	store_opc(QLDAWL, a);
	putzn(a);
}

/* The address of the variable o. */
void varaddr(OBJ *o)
{
	switch (o->kind) {
	case OINTERN: case OGLOBAL:
		dataadr(o->val);
		break;
	case OEXTERN:
		extaddr(o->val);
		break;
	case OLOCAL: case OPARM: case ORESULT:
		frameadr(o->val);
		break;
	default:
		errorp(255);
		break;
	}
}

/* An address by its kind: 0 external, 1 data, 2 frame. */
void addr(BYTE k, WORD a)
{
	switch (k) {
	case 0:
		extaddr(a);
		break;
	case 1:
		dataadr(a);
		break;
	case 2:
		frameadr(a);
		break;
	default:
		errorp(255);
		break;
	}
}

/* U8000S: the pointer on the stack made comparable. */
void segcmp(void)
{
	if (opc1 != QLDCL)
		store_ext(0x3B, 0x24, 0x24, 0);
}

/* Adds an offset to the address on the stack. */
void addoffset(WORD n)
{
	WORD m;

	if (n != 0) {
		m = rand1;
		switch (opc1) {
		case QINC:
			backup();
			addoffset(n + m);
			break;
		case QLDAWG:
			backup();
			dataadr(n + m);
			break;
		case QLDAWL:
			backup();
			frameadr(n + m);
			break;
		default:
			if (S16(n) > 0) {
				if (S16(n) <= 4) {
					store_ext(0, (BYTE)(n - 1 + 0x21), QINC, n);
				} else {
					store_opc(QINC, n);
					putzn(n);
				}
			} else if (S16(n) >= -4) {
				store_ext(0, (BYTE)(-n - 1 + 0x25), QINC, n);
			} else {
				store_ext(0, QDEC, QINC, n);
				putzn(-n);
			}
			break;
		}
	}
}

/* Multiplies the index by the size of an element. */
void mulindex(WORD n)
{
	WORD m;

	if (opc1 == QLDC) {
		m = rand1;
		backup();
		addoffset((LONG)m * n);
	} else {
		store_opc(QIXA, n);
		putzn(n);
	}
}

/* A SHORT_INTEGER made an INTEGER. */
void extshort(void)
{
	if (machine == U80)
		store_opc(QS2I, 0);
	else
		store_ext(0x3B, 0x22, 0x22, 0);
}

/* The size of a type for convcode: 0, 1, 2, 3; pointers 2, structures 4. */
static BYTE sizeclass(OBJ *t)
{
	switch (basetype(t)) {
	case BSHORT:
		return 2;
	case BARRAY: case BRECORD:
		return 4;
	default:
		return typesize(t) - 1;
	}
}

/* The code of a conversion. */
void convert(OBJ *t1, OBJ *t2)
{
	BYTE k2, k1, op;

	k2 = sizeclass(t2);
	k1 = sizeclass(t1);
	if (k2 > 4 || k1 > 4) {
		errorp(163);
	} else {
		op = convcode[k1][k2];
		switch (op) {
		case 0:
			break;
		case 1:
			if (t1->val != t2->val)
				errorp(163);
			break;
		case QB2W:
			store_opc(QB2W, 0);
			break;
		case 0x22:
			if (machine == U80)
				store_opc(QS2I, 0);
			else
				store_ext(0x3B, op, op, 0);
			break;
		case 0x23:
			if (machine != U80)
				store_ext(0x3B, op, op, 0);
			break;
		case 0x13:
			if (machine == U80) {
				store_ext(0x3B, 0x0C, 0x0C, 0);
				store_opc(QS2I, 0);
			} else {
				store_ext(0x3B, op, op, 0);
			}
			break;
		case QS2I:
			if (machine == U80) {
				if (opc1 == QS2I && opc2 != 0x4A)
					backup();
				store_pseudo(0x35, 0);
			}
			store_opc(QS2I, 0);
			break;
		default:
			if (op >= 0x0C && op <= 0x15) {
				if (op == 0x0D && basetype(t1) == BINT)
					op = 0x11;
				store_ext(0x3B, op, op, 0);
			} else {
				errorp(250);
			}
			break;
		}
	}
}
