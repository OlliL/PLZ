/*
 * objtabz.c: P.OBJTABZ.p (PLZ/SYS): the types of the language, the test of types, the use of the table
 */
#include "plzsys.h"

static BYTE *strinit;
/* the names of the types of the language */
static BYTE typename[46] = {
	2, 0x2A, 0x42, 2, 0x2A, 0x57, 2, 0x2A, 0x58, 2, 0x2A, 0x53, 2, 0x2A, 0x49, 2, 0x2A, 0x45, 2, 0x2A,
	0x5E, 2, 0x2A, 0x41, 2, 0x2A, 0x52, 2, 0x2A, 0x50, 2, 0x2A, 0x43, 2, 0x2A, 0x4C, 2, 0x2A, 0x20, 2,
	0x2A, 0x54, 2, 0x2A, 0x4E, 0
};
/* their sizes; addresses have 4 bytes for U8000S */
static WORD sizes[16] = {
	1, 2, 4, 1, 2, 4, 2, 0, 0, 0, 2, 0, 2, 2, 2, 0
};
BYTE *strsave;
OBJ *objsave;
static WORD minfree = 0xFFFF; /* the least space left */

/* The types of the language. */
void inittypes(void)
{
	OBJ *o;
	BYTE i, j, b;

	settab();
	objlast = objfirst - 1;
	if (machine == U8000S) {
		sizes[7 - 1] = 4;
		sizes[0x0D - 1] = 4;
		sizes[0x0E - 1] = 4;
		sizes[0x0F - 1] = 4;
	}
	i = 0;
	j = 0;
	for (;;) {
		b = i + 1;
		if (typename[j] == 0)
			break;
		o = newobj(&typename[j], 1);
		o->kind = OTYPE;
		o->val = sizes[i];
		o->base = b;
		switch (b) {
		case 1:
			tbyte = o;
			break;
		case 4:
			tshort = o;
			break;
		case 2:
			tword = o;
			break;
		case 5:
			tint = o;
			break;
		case 3:
			tlong = o;
			break;
		case 6:
			tlint = o;
			break;
		case 7:
			tpointer = o;
			break;
		case 8:
			tarray = o;
			break;
		case 9:
			trecord = o;
			break;
		case 0x0A:
			tproc = o;
			break;
		case 0x0B:
			tconst = o;
			break;
		case 0x0C:
			tlabel = o;
			break;
		case 0x0D:
			taddr = o;
			o->typ = tpointer;
			o->link = NULL;
			break;
		case 0x0E:
			tstring = o;
			o->typ = tpointer;
			o->link = tbyte;
			break;
		case 0x0F:
			tnil = o;
			o->typ = tpointer;
			o->link = NULL;
			break;
		}
		i++;
		j += 3;
	}
	objmod = objlast + 1;
	strinit = strlow;
	objproc = objmod;
}

/* Whether two types fit: the same, a constant and a number, pointers by the names of their targets. */
BYTE compatible(OBJ *a, OBJ *b)
{
	BYTE r;
	OBJ *t;

	if (a == b) {
		r = 1;
	} else {
		r = 0;
		if (b == tconst || b == taddr || b == tstring || b == tnil) {
			t = b;
			b = a;
			a = t;
		}
		if (a == tconst) {
			if (basetype(b) < BPTR)
				r = 1;
		} else if (basetype(a) == BPTR && basetype(b) == BPTR) {
			if (a == tnil) {
				r = 1;
			} else if (a == tstring) {
				if (typesize(b->link) == 1)
					r = 1;
			} else if (a == taddr || a->id == b->id) {
				r = compatible(a->link, b->link);
			}
		}
	}
	return r;
}

/* The least space left in objtab. */
void chkfree(void)
{
	WORD n;

	n = tabspace(strlow, objlast + 1);
	if (n < minfree)
		minfree = n;
}

/* How full the table was, in percent. */
BYTE pctfull(void)
{
	BYTE r;
	WORD n, pc;

	n = tabspace(strinit, objmod);
	pc = (WORD)(n + 0x32) / 0x64;
	r = (BYTE)(0x64 - (WORD)(pc / 2 + minfree) / pc);
	if ((SHORT_INTEGER)r < 0)
		r = 0;
	return r;
}

void putchr(BYTE lu, BYTE c)
{
	put(lu, &c, 1);
}

void putstr(BYTE lu, BYTE *p, WORD n)
{
	put(lu, p, n);
}

/* The text up to a /. */
void puttext(BYTE lu, BYTE *p)
{
	WORD n;
	BYTE *q;

	n = 0;
	for (q = p; *q != textend && n != textmax; q++)
		n++;
	put(lu, p, n);
}
