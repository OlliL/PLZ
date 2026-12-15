/*
 * outparm.c: OutParm.p (PLZ/SYS): the results of a call
 */
#include "plzcg.h"

static WORD regstaken;
/* the registers for results: number, bits taken, bits that must be free, size */
static PREG outregs[22] = {
	{ 9, 0x10, 0x10, 1 }, { 0x0A, 0x30, 0x30, 2 }, { 0x0B, 0x30, 0x20, 1 }, { 0x0C, 0xF0, 0xF0, 4 },
	{ 0x0D, 0x70, 0x40, 1 }, { 0x0E, 0xF0, 0xC0, 2 }, { 0x0F, 0xF0, 0x80, 1 },
	{ 0x101, 0x1F0, 0x100, 1 }, { 0x102, 0x3F0, 0x300, 2 }, { 0x103, 0x3F0, 0x200, 1 },
	{ 0x104, 0xFF0, 0xF00, 4 }, { 0x105, 0x7F0, 0x400, 1 }, { 0x106, 0xFF0, 0xC00, 2 },
	{ 0x107, 0xFF0, 0x800, 1 }, { 0x108, 0xFFF0, 0xFF00, 8 }, { 0x109, 0x1FF0, 0x1000, 1 },
	{ 0x10A, 0x3FF0, 0x3000, 2 }, { 0x10B, 0x3FF0, 0x2000, 1 }, { 0x10C, 0xFFF0, 0xF000, 4 },
	{ 0x10D, 0x4FF0, 0x4000, 1 }, { 0x10E, 0xFFF0, 0xC000, 2 }, { 0x10F, 0xFFF0, 0x8000, 1 }
};
/* the registers for parameters */
static PREG inregs[22] = {
	{ 0x10D, 0x4000, 0x4000, 1 }, { 0x10E, 0xC000, 0xC000, 2 }, { 0x10F, 0xC000, 0x8000, 1 },
	{ 0x10C, 0xF000, 0xF000, 4 }, { 0x109, 0xD000, 0x1000, 1 }, { 0x10A, 0xF000, 0x3000, 2 },
	{ 0x10B, 0xF000, 0x2000, 1 }, { 0x105, 0xF400, 0x400, 1 }, { 0x106, 0xFC00, 0xC00, 2 },
	{ 0x107, 0xFC00, 0x800, 1 }, { 0x104, 0xFF00, 0xF00, 4 }, { 0x101, 0xFD00, 0x100, 1 },
	{ 0x102, 0xFF00, 0x300, 2 }, { 0x103, 0xFF00, 0x200, 1 }, { 0x108, 0xFF00, 0xFF00, 8 },
	{ 0x0D, 0xFF40, 0x40, 1 }, { 0x0E, 0xFFC0, 0xC0, 2 }, { 0x0F, 0xFFC0, 0x80, 1 },
	{ 0x0C, 0xFFF0, 0xF0, 4 }, { 9, 0xFFD0, 0x10, 1 }, { 0x0A, 0xFFF0, 0x30, 2 },
	{ 0x0B, 0xFFF0, 0x20, 1 }
};
static OPAR outparms[256]; /* the results of a call in a statement */
static WORD noutparm;
static WORD curparm;
static WORD stackoff;

INTEGER callparms(NODE *p, WORD reslen)
{
	INTEGER len;
	NODE *q, *q1;
	BYTE op;

	q = parent(p);
	op = nodeop(q);
	if (op == ZCNV || op == ZBIN || op == ZRTNTYP || op == ZUOP)
		addflag(p, 0x10);
	if (newcall == 0 && nout > 1)
		fatal(250);
	if (newcall == 1 && nout > 1) {
		newcall = 0;
		nout = 1;
		addflag(p, 1);
		movesp(reslen);
		if (S16(reslen) > 0) {
			popdepth();
			adddepth(S16(reslen));
			pushdepth();
		}
	} else {
		q1 = son(p, 0);
		if (nodesize(q1) == SVOID) {
			resreg(nodeval2(q1), &reslen);
			if (S16(reslen) > 0) {
				movesp(reslen);
				popdepth();
				adddepth(S16(reslen));
				pushdepth();
			}
			if (newcall == 1) {
				addflag(p, 2);
				newcall = 0;
				nout = 1;
			} else {
				addflag(p, 4);
			}
		} else if (newcall == 1) {
			addflag(p, 8);
			newcall = 0;
			nout = 1;
		} else {
			fatal(250);
		}
	}
	len = S16(placeparms(p));
	movesp((WORD)len);
	if (len > 0) {
		popdepth();
		adddepth(len);
		pushdepth();
	}
	return len;
}

static void findouts(NODE *p)
{
	NODE *q;
	WORD size = 0;

	switch (nodeop(p)) {
	case ZSTI:
		noutparm++;
		switch (nodesize(p)) {
		case SBYTE:
			size = 1;
			break;
		case SWORD:
			size = 2;
			break;
		case SLONG:
			size = 4;
			break;
		}
		outparms[noutparm].size = size;
		break;
	case ZSTM:
		noutparm++;
		size = nodeval(p);
		outparms[noutparm].size = size;
		break;
	default:
		return;
	}
	q = son(p, 0);
	findouts(q);
	q = son(p, 1);
	findouts(q);
}

void initstkoff(void)
{
	stackoff = 0;
}

void evenstkoff(void)
{
	if ((stackoff & 1) == 1)
		stackoff++;
}

static WORD stkoff(WORD size)
{
	WORD off;

	if (size > 1 && (stackoff & 1) == 1)
		stackoff++;
	off = stackoff;
	stackoff += size;
	return off;
}

/* A register by its size, else a place on the stack. */
WORD takeparm(WORD size, BYTE out, WORD *offp)
{
	WORD reg, off, r, bits, test;
	BYTE k;

	k = 0;
	for (;;) {
		if (k >= 0x16) {
			regstaken = 0xFFFF;
			reg = 0xFFFF;
			off = stkoff(size);
			break;
		}
		if (size == 1) {
		} else if (size == 2) {
		} else if (size == 4) {
		} else if (size == 8) {
		} else {
			regstaken = 0xFFFF;
			reg = 0xFFFF;
			off = stkoff(size);
			break;
		}
		if (out == 1 && outregs[k].size == size) {
			r = outregs[k].reg;
			bits = outregs[k].bits;
			test = outregs[k].test;
			if ((test & regstaken) == 0) {
				reg = r;
				regstaken |= bits;
				off = 0xFFFF;
				break;
			}
		}
		if (out == 0 && inregs[k].size == size) {
			r = inregs[k].reg;
			bits = inregs[k].bits;
			test = inregs[k].test;
			if ((test & regstaken) == 0) {
				reg = r;
				regstaken |= bits;
				off = 0xFFFF;
				break;
			}
		}
		k++;
	}
	*offp = off;
	return reg;
}

void initparms(void)
{
	regstaken = 0x0F;
}

static WORD placeouts(void)
{
	WORD len = 0, k, size = 0, reg, off = 0;

	if (noutparm != 0) {
		initparms();
		initstkoff();
		k = noutparm;
		len = 0;
		while (S16(k) >= 1) {
			size = outparms[k].size;
			reg = takeparm(size, 1, &off);
			outparms[k].reg = reg;
			outparms[k].off = off;
			k--;
		}
		if (off == 0xFFFF) {
			len = 0;
		} else {
			len = off + size;
			len += len & 1;
		}
	}
	return len;
}

WORD outparams(NODE *p, WORD *np)
{
	WORD len, n;

	noutparm = 0;
	findouts(p);
	if (noutparm == 0) {
		len = 0;
		n = 0;
	} else {
		len = placeouts();
		n = noutparm;
		curparm = n;
	}
	*np = n;
	return len;
}

static DESC *regresult(WORD reg, BYTE size)
{
	DESC *r;

	r = newdesc(MREG, size);
	if (size == SBYTE)
		setreg(r, reg);
	else
		setreg(r, reg);
	return r;
}

DESC *callresult(NODE *p, DESC *o)
{
	DESC *r;
	NODE *q;
	BYTE flags, size;
	WORD n, reg;

	r = o;
	q = son(p, 0);
	n = nodeval2(q);
	switch (n) {
	case 1:
		size = SBYTE;
		reg = 9;
		break;
	case 2:
		size = SWORD;
		reg = 0x0A;
		break;
	case 4:
		size = SLONG;
		reg = 0x0C;
		break;
	case 8:
		size = SQUAD;
		reg = 0x108;
		break;
	default:
		return r;
	}
	flags = nodeflags(p);
	if ((flags & 2) == 2 || (flags & 4) == 4) {
		if ((flags & 0x10) == 0x10 || size == SQUAD) {
			pushparm(reg, n);
			switch (n) {
			case 1: case 2:
				addouter(2);
				break;
			case 4: case 8:
				addouter(n);
				break;
			}
		} else {
			r = regresult(reg, size);
		}
	}
	return r;
}

DESC *nextout(DESC *o, WORD *sizep, WORD *offp)
{
	DESC *r;
	WORD size, off, reg;
	BYTE sz = 0;

	(void)o;
	if (S16(curparm) < 1)
		fatal(249);
	size = outparms[curparm].size;
	reg = outparms[curparm].reg;
	off = outparms[curparm].off;
	switch (size) {
	case 1:
		sz = SBYTE;
		break;
	case 2:
		sz = SWORD;
		break;
	case 4:
		sz = SLONG;
		break;
	case 8:
		sz = SQUAD;
		break;
	}
	if (reg != 0xFFFF)
		r = regresult(reg, sz);
	else
		r = &dresult;
	curparm--;
	*sizep = size;
	*offp = off;
	return r;
}

WORD nextsize(void)
{
	if (S16(curparm) < 1)
		return 0;
	else
		return outparms[curparm].size;
}

DESC *resdesc(NODE *p, DESC *o)
{
	DESC *r = NULL;
	BYTE flags;

	flags = nodeflags(p);
	if ((flags & 1) == 1)
		r = NULL;
	else if ((flags & 2) == 2 || (flags & 4) == 4)
		r = o;
	else if ((flags & 8) == 8)
		r = o;
	else
		fatal(248);
	return r;
}
