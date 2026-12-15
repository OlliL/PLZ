/*
 * formtab.c: FormTab.p (PLZ/SYS): the parameters and results of the procedure: registers and places in the frame
 */
#include "plzcg.h"

static BYTE inframe; /* always 0: the parameters in registers are saved in the frame */
static BYTE ninparms;
static BYTE nresults;
static FORM inparms[256]; /* the parameters of the procedure from 1: size, place in the Z code, register
    (%FFFF: on the stack), offset */
static FORM results[256]; /* its results */
static WORD inlen;
static WORD reslen;
static WORD savelen;

void initforms(void)
{
	ninparms = 0;
	nresults = 0;
	inlen = 0;
	reslen = 0;
}

void addinparm(BYTE num, WORD size, WORD pos)
{
	ninparms++;
	inparms[ninparms].num = num;
	inparms[ninparms].size = size;
	inparms[ninparms].pos = pos;
	size += size & 1;
	inlen += size;
}

void addresult(BYTE num, WORD size, WORD pos)
{
	nresults++;
	results[nresults].num = num;
	results[nresults].size = size;
	results[nresults].pos = pos;
	size += size & 1;
	reslen += size;
}

void placeforms(void)
{
	BYTE k, step, n, kind;
	WORD size, reg, len, off;
	FORM *tab;

	step = 1;
	len = 0;
	for (;;) {
		if (step == 1) {
			k = 1;
			initparms();
			initstkoff();
			savelen = 0;
			tab = inparms;
			n = ninparms;
			kind = 0;
		} else if (step == 2) {
			k = 1;
			initparms();
			evenstkoff();
			savelen = 0;
			tab = results;
			n = nresults;
			kind = 1;
		} else {
			break;
		}
		while (k <= n) {
			size = tab[k].size;
			reg = takeparm(size, kind, &off);
			tab[k].reg = reg;
			if (reg == 0xFFFF)
				tab[k].off = off;
			k++;
		}
		k = n;
		while (k >= 1) {
			if (tab[k].reg == 0xFFFF) {
				k--;
			} else {
				size = tab[k].size;
				len += size;
				savelen += size;
				tab[k].off = -len;
				if (size == 1) {
					len++;
					savelen++;
				}
				k--;
			}
		}
		step++;
	}
}

void pushparm(WORD reg, WORD size)
{
	DESC *o1, *sp, *o3, *o4, *o5;

	sp = newdesc(MSTK, adrsize);
	setmem(sp, 1);
	setbase(sp, regsp);
	o1 = newdesc(MREG, regsize(reg));
	setreg(o1, reg);
	switch (size) {
	case 1:
		if (ishigh(reg) == 1) {
			o3 = newdesc(MREG, SBYTE);
			setreg(o3, bytereg(5));
			setreg(o1, bytereg(reg));
			gen2raw(ILD, SBYTE, o3, o1);
			setreg(o3, 6);
			setsize(o3, SWORD);
			gen2raw(IPUSH, SWORD, sp, o3);
			freedesc(o3);
		} else {
			reg++;
			setreg(o1, reg);
			setsize(o1, SWORD);
			gen2raw(IPUSH, SWORD, sp, o1);
		}
		freedesc(o1);
		freedesc(sp);
		break;
	case 2:
		gen2raw(IPUSH, SWORD, sp, o1);
		freedesc(o1);
		freedesc(sp);
		break;
	case 4:
		gen2raw(IPUSH, SLONG, sp, o1);
		freedesc(o1);
		freedesc(sp);
		break;
	case 8:
		freedesc(o1);
		freedesc(sp);
		sp = newdesc(MREG, SWORD);
		setreg(sp, 0x102);
		o5 = newdesc(MREG, adrsize);
		if (segment == 1)
			setreg(o5, 2);
		else
			setreg(o5, 4);
		o3 = newdesc(MREG, adrsize);
		setreg(o3, regsp);
		gen2raw(ILD, adrsize, o5, o3);
		o4 = &dimm8;
		gen2raw(IINC, adrsize, o5, o4);
		setmode(o5, MIR);
		o4 = &dimm3;
		gen4raw(ILDM, SNONE, o5, sp, o4, NULL);
		freedesc(sp);
		freedesc(o3);
		freedesc(o5);
		break;
	default:
		freedesc(o1);
		freedesc(sp);
		break;
	}
}

void pushparms(void)
{
	BYTE k;
	WORD reg, size;

	k = ninparms;
	while (k >= 1) {
		reg = inparms[k].reg;
		size = inparms[k].size;
		if (reg == 0xFFFF) {
			k--;
		} else {
			pushparm(reg, size);
			k--;
		}
	}
	movesp(savelen);
}

static void loadres(WORD off, WORD reg, WORD size)
{
	BYTE sz = 0;
	DESC *o1, *o2, *o3;

	switch (reg) {
	case 0x0C:
		reg = 0x0A;
		break;
	case 0x104:
		reg = 0x102;
		break;
	case 0x10C:
		reg = 0x10A;
		break;
	case 0x108:
		if (size == 8)
			reg = 0x102;
		else
			fatal(255);
		break;
	}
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
		sz = SNONE;
		break;
	default:
		fatal(255);
		break;
	}
	o1 = newdesc(MREG, sz);
	setreg(o1, reg);
	o2 = newdesc(MX, sz);
	off = off - 0x0C - loclen;
	settag(o2, TFRAME, off);
	setindex(o2, regfpo);
	switch (size) {
	case 1:
		setsize(o1, SWORD);
		setreg(o1, bytereg(reg));
		gen2raw(ILD, SBYTE, o1, o2);
		break;
	case 2: case 4:
		gen2raw(ILD, sz, o1, o2);
		break;
	case 8:
		o3 = &dimm3;
		gen4raw(ILDM, SNONE, o1, o2, o3, NULL);
		break;
	default:
		fatal(255);
		break;
	}
	freedesc(o1);
	freedesc(o2);
}

void loadress(void)
{
	BYTE k;
	WORD reg, off, size;

	for (k = 1; k <= nresults; k++) {
		reg = results[k].reg;
		if (reg == 0xFFFF)
			break;
		off = results[k].off;
		size = results[k].size;
		loadres(off, reg, size);
	}
}

/* From the place of a variable in the Z code to its offset in the frame. */
WORD varoff(WORD pos, WORD *offp)
{
	WORD reg, off = 0, r, o, p;
	BYTE k;

	reg = 0xFFFF;
	if (pos < loclen) {
		off = 0xFFF4 - loclen + pos;
	} else if (pos >= loclen && (WORD)(loclen + inlen) > pos) {
		for (k = 1; k <= ninparms; k++) {
			p = inparms[k].pos;
			if (p <= pos && (WORD)(inparms[k].size + p) > pos) {
				o = inparms[k].off;
				r = inparms[k].reg;
				if (S16(o) >= 0) {
					off = o + parmbase + (pos - p);
					*offp = off;
					return reg;
				}
				off = o - 0x0C - loclen + (pos - p);
				if (inframe != 0) {
					*offp = off;
					return reg;
				}
				reg = r;
				*offp = off;
				return reg;
			}
		}
		fatal(254);
	} else if ((WORD)(loclen + inlen) <= pos && (WORD)(loclen + inlen + reslen) > pos) {
		for (k = 1; k <= nresults; k++) {
			p = results[k].pos;
			if (p <= pos && (WORD)(results[k].size + p) > pos) {
				o = results[k].off;
				if (S16(o) >= 0) {
					off = o + parmbase + (pos - p);
					*offp = off;
					return reg;
				}
				off = o - 0x0C - loclen + (pos - p);
				*offp = off;
				return reg;
			}
		}
		fatal(254);
	} else {
		fatal(254);
	}
	*offp = off;
	return reg;
}
