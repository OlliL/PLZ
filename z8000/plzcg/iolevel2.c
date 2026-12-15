/*
 * iolevel2.c: IO.Level2.p (PLZ/SYS): the buffers of the Z code, the object, the temporary and the listing file
 */
#include "plzcg.h"

static WORD objpos; /* the bytes put into the object file */
static BYTE zbuf[512];
static WORD zpos;
static WORD zlen;
static BYTE objbuf[512];
static WORD objfill;
static BYTE tmpbuf[512]; /* the temporary file: pass 2 writes the instructions, pass 3 reads them */
static WORD tmppos;
static WORD tmplen;
static BYTE lstbuf[512];
static WORD lstfill;

void flush(BYTE lu)
{
	switch (lu) {
	case LUTMP:
		if (tmppos != 0) {
			putblock(LUTMP, tmpbuf, tmppos);
			tmppos = 0;
		}
		tmplen = 0;
		break;
	case LUOBJ:
		if (objfill != 0) {
			putblock(LUOBJ, objbuf, objfill);
			objfill = 0;
		}
		break;
	case LULST:
		if (lstfill != 0) {
			putblock(LULST, lstbuf, lstfill);
			lstfill = 0;
		}
		break;
	}
}

/* A byte of the Z code. */
BYTE getzb(void)
{
	BYTE b;

	if (zpos == zlen) {
		zlen = getblock(LUZ, zbuf, 0x200);
		zpos = 0;
	}
	b = zbuf[zpos];
	zpos++;
	return b;
}

WORD getzw(void)
{
	BYTE lo, hi;

	hi = getzb();
	lo = getzb();
	return lo + hi * 0x100;
}

/* A byte of the temporary file. */
BYTE gettb(void)
{
	BYTE b;

	if (tmppos == tmplen) {
		tmplen = getblock(LUTMP, tmpbuf, 0x200);
		tmppos = 0;
	}
	b = tmpbuf[tmppos];
	tmppos++;
	return b;
}

WORD gettw(void)
{
	BYTE lo, hi;

	hi = gettb();
	lo = gettb();
	return lo + hi * 0x100;
}

void puttb(BYTE b)
{
	if (tmppos == 0x200) {
		putblock(LUTMP, tmpbuf, 0x200);
		tmppos = 0;
	}
	tmpbuf[tmppos] = b;
	tmppos++;
}

void puttw(WORD w)
{
	puttb((BYTE)(w / 0x100));
	puttb((BYTE)w);
}

/* A byte of the object file. */
void putob(BYTE b)
{
	if (objfill == 0x200) {
		putblock(LUOBJ, objbuf, 0x200);
		objfill = 0;
	}
	objbuf[objfill] = b;
	objfill++;
	objpos++;
}

void putow(WORD w)
{
	putob((BYTE)(w / 0x100));
	putob((BYTE)w);
}

static void putlb(BYTE b)
{
	if (lstfill == 0x200) {
		putblock(LULST, lstbuf, 0x200);
		lstfill = 0;
	}
	lstbuf[lstfill] = b;
	lstfill++;
}

/* From the Z code to the object file. */
BYTE copyb(void)
{
	BYTE b;

	b = getzb();
	putob(b);
	return b;
}

WORD copyw(void)
{
	WORD w;

	w = getzw();
	putow(w);
	return w;
}

void copyn(BYTE n)
{
	while (n != 0) {
		putob(getzb());
		n--;
	}
}

void getzn(BYTE *p, BYTE n)
{
	while (n != 0) {
		*p = getzb();
		p++;
		n--;
	}
}

void puton(BYTE *p, BYTE n)
{
	while (n != 0) {
		putob(*p);
		p++;
		n--;
	}
}

WORD where(void)
{
	return objpos;
}

void initio(void)
{
	objpos = 0;
	zpos = 0;
	zlen = 0;
	tmppos = 0;
	tmplen = 0;
	objfill = 0;
	lstfill = 0;
}

void putch(BYTE lu, BYTE c)
{
	if (lu == LULST)
		putlb(c);
	else
		putbuf(lu, &c, 1);
}

void blanks(BYTE lu, BYTE n)
{
	while (n != 0) {
		putch(lu, ' ');
		n--;
	}
}
