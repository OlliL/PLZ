/*
 * coerce.c: Coerce.p (PLZ/SYS): from where a value is (descriptor) to where it is wanted (specification)
 */
#include "plzcg.h"

/* what coerce does: by what is wanted (W...), mem and mode (M...) of the descriptor */
static BYTE actions[10][2][9] = {
	{ { 1, 2, 6, 0x0F, 3, 3, 3, 3, 1 }, { 1, 1, 1, 2, 2, 2, 2, 2, 9 } },
	{ { 1, 1, 1, 1, 1, 1, 1, 1, 1 }, { 1, 1, 1, 1, 1, 1, 1, 1, 1 } },
	{ { 1, 0, 6, 0x0F, 3, 3, 3, 3, 1 }, { 1, 1, 1, 0x10, 0x10, 0x10, 2, 2, 9 } },
	{ { 1, 1, 7, 0, 0, 0, 0x0E, 0x0E, 1 }, { 1, 1, 1, 8, 8, 8, 8, 8, 0x0A } },
	{ { 1, 0, 6, 0x0F, 3, 3, 3, 3, 1 }, { 1, 1, 1, 0x10, 0x10, 0x10, 0x10, 0x10, 9 } },
	{ { 1, 1, 7, 0, 0, 0, 0, 0, 1 }, { 1, 1, 1, 8, 8, 8, 8, 8, 0x0A } },
	{ { 1, 4, 4, 4, 5, 5, 5, 5, 1 }, { 1, 1, 1, 0x0C, 0x0C, 0x0C, 0x0D, 0x0D, 0 } },
	{ { 1, 0, 6, 0x0F, 3, 3, 3, 3, 1 }, { 1, 1, 1, 2, 2, 2, 2, 2, 0x0B } },
	{ { 1, 0x16, 0x16, 0x16, 0x15, 0x15, 0x15, 0x15, 1 }, { 1, 1, 1, 0x16, 0x16, 0x16, 0x16, 0x16, 0x11 } },
	{ { 1, 0x17, 0x17, 0x17, 0x18, 0x18, 0x18, 0x18, 1 }, { 1, 1, 1, 0x19, 0x19, 0x19, 0x1A, 0x1A, 0x12 } }
};

static WORD lowpart(WORD reg, BYTE size)
{
	WORD r;
	BYTE sz;

	sz = regsize(reg);
	r = reg;
	while (sz > size) {
		r = related(r, RLOHALF);
		sz = regsize(r);
	}
	return r;
}

static WORD takereg(SPEC *s)
{
	WORD reg;

	reg = findreg(larger(ssize(s), smin(s)), sbyter(s), snot0(s));
	if (reg == 0)
		fatal(56);
	if (smin(s) > ssize(s))
		reg = lowpart(reg, ssize(s));
	usereg(reg, 0);
	return reg;
}

/* The register of the address can be used again. */
static WORD ownreg(DESC *o)
{
	WORD reg;

	reg = dbase(o);
	if (reg == 0 || isfreereg(reg) == 0)
		reg = 0;
	if (reg == 0 && adrsize == idxsize) {
		reg = dindex(o);
		if (reg == 0 || isfreereg(reg) == 0)
			reg = 0;
	}
	return reg;
}

static WORD takeadrreg(DESC *o, SPEC *s)
{
	WORD reg;

	reg = ownreg(o);
	if (fits(reg, s) == 0)
		reg = 0;
	if (reg == 0)
		reg = findreg(adrsize, sbyter(s), snot0(s));
	if (reg == 0)
		fatal(56);
	usereg(reg, 0);
	return reg;
}

/* A new register. */
DESC *regdesc(SPEC *s)
{
	DESC *r;
	WORD reg;

	reg = takereg(s);
	r = newdesc(MREG, ssize(s));
	setreg(r, reg);
	return r;
}

static BYTE isfree(WORD reg, SPEC *s)
{
	BYTE yes, min;

	yes = 0;
	min = smin(s);
	switch (min) {
	case SNONE:
		yes = 1;
		break;
	case SBYTE: case SWORD: case SLONG: case SQUAD:
		for (;;) {
			if (reg == 0)
				return yes;
			if (regsize(reg) == min)
				break;
			reg = related(reg, RHIGH);
			reg = related(reg, RWHOLE);
		}
		if (isfreereg(reg) == 1)
			yes = 1;
		break;
	}
	return yes;
}

static DESC *toreg(DESC *o, SPEC *s)
{
	DESC *r;

	if (fits(dreg(o), s) != 1 || isfree(dreg(o), s) != 1) {
		r = regdesc(s);
		gen2(ILD, ssize(s), r, o);
		freedesc(o);
	} else {
		r = o;
	}
	return r;
}

/* From a register with an address to the place it points to. */
DESC *toind(DESC *o, SPEC *s)
{
	DESC *r = NULL;

	(void)s;
	if (regsize(dreg(o)) == adrsize) {
		r = newdesc(MIR, adrsize);
		setbase(r, dreg(o));
	} else {
		fatal(57);
	}
	freedesc(o);
	return r;
}

static DESC *toadr(DESC *o, SPEC *s)
{
	DESC *r;

	(void)s;
	r = newdesc(MREG, adrsize);
	setreg(r, dbase(o));
	freedesc(o);
	return r;
}

static DESC *topush(DESC *o, SPEC *s)
{
	DESC *r;
	WORD reg;

	if (dmode(o) == MIR && dmem(o) == 0)
		o = toadr(o, s);
	if (dmode(o) == MREG && dsize(o) == SBYTE) {
		o = toreg(o, &sbyte);
		reg = dreg(o);
		reg = related(reg, RWHOLE);
		setreg(o, reg);
		setsize(o, SWORD);
	}
	if (dmode(o) == MIMM) {
		gen2(IPUSHI, SWORD, &dstack, o);
		if (dsize(o) == SLONG)
			gen2(IPUSHI, SWORD, &dstack, &dzero);
	} else {
		gen2(IPUSH, dsize(o), &dstack, o);
	}
	switch (dsize(o)) {
	case SBYTE: case SWORD:
		adddepth(2);
		break;
	case SLONG:
		adddepth(4);
		break;
	}
	r = NULL;
	freedesc(o);
	return r;
}

/* From the notes or by LD. */
DESC *load(DESC *o, SPEC *s)
{
	DESC *r, *o2;

	o2 = notedreg(o);
	if (o2 == o) {
		r = regdesc(s);
		gen2(ILD, ssize(s), r, o2);
		freedesc(o2);
	} else if (isfreereg(dreg(o2)) == 0) {
		r = regdesc(s);
		gen2(ILD, ssize(s), r, o2);
		freedesc(o2);
	} else {
		r = toreg(o2, s);
	}
	return r;
}

/* LDA */
static DESC *loadadr(DESC *o, SPEC *s)
{
	DESC *r;
	WORD reg;

	reg = takeadrreg(o, s);
	r = newdesc(MREG, adrsize);
	setreg(r, reg);
	gen2(ILDA, SNONE, r, o);
	freedesc(o);
	return r;
}

static DESC *fromnote(DESC *o, SPEC *s)
{
	(void)s;
	return notedreg(o);
}

static DESC *loadind(DESC *o, SPEC *s)
{
	DESC *r;
	WORD reg;

	reg = takeadrreg(o, s);
	r = newdesc(MREG, adrsize);
	setreg(r, reg);
	gen2(ILD, adrsize, r, o);
	setreg(r, 0);
	setmode(r, MIR);
	setbase(r, reg);
	freedesc(o);
	return r;
}

DESC *pop(DESC *o, SPEC *s)
{
	DESC *r;
	BYTE min, size, sz2, byter;
	SPEC *s2;

	size = ssize(s);
	min = smin(s);
	byter = sbyter(s);
	sz2 = size;
	if (sz2 == SBYTE) {
		sz2 = SWORD;
		byter = 1;
	}
	s2 = newspec(WREG, sz2, min, byter, snot0(s));
	r = regdesc(s2);
	gen2(IPOP, sz2, r, o);
	if (size == SBYTE) {
		setreg(r, related(dreg(r), RLOHALF));
		setsize(r, SBYTE);
	}
	switch (sz2) {
	case SWORD:
		adddepth(-2);
		break;
	case SLONG:
		adddepth(-4);
		break;
	}
	freedesc(o);
	freespec(s2);
	return r;
}

static DESC *popind(DESC *o, SPEC *s)
{
	DESC *r;

	r = pop(o, s);
	r = toind(r, s);
	return r;
}

static DESC *popbyte(DESC *o, SPEC *s)
{
	if (ssize(s) == SBYTE)
		return pop(o, s);
	else
		return o;
}

BYTE overlaps(DESC *o1, DESC *o2)
{
	WORD r1 = 0, r2, r3;

	if (dmode(o1) == MSTK)
		r1 = dbase(o1);
	else
		fatal(58);
	switch (dmode(o2)) {
	case MIR: case MBA: case MBX:
		r2 = dbase(o2);
		break;
	default:
		r2 = 0;
		break;
	}
	if (dmode(o2) == MX || dmode(o2) == MBX)
		r3 = dindex(o2);
	else
		r3 = 0;
	if (sharebits(r1, r2) == 1 || sharebits(r1, r3) == 1)
		return 1;
	else
		return 0;
}

static DESC *storepush(DESC *o, SPEC *s)
{
	(void)s;
	switch (dsize(o)) {
	case SBYTE:
		o = load(o, &sbyte);
		setsize(o, SWORD);
		setreg(o, related(dreg(o), RWHOLE));
		break;
	case SLONG:
		if (overlaps(&dframe, o) == 1)
			o = load(o, &slong);
		break;
	}
	gen2(IPUSH, dsize(o), &dstack, o);
	switch (dsize(o)) {
	case SWORD:
		adddepth(2);
		break;
	case SLONG:
		adddepth(4);
		break;
	}
	freedesc(o);
	return NULL;
}

static DESC *tostkparm(DESC *o, SPEC *s, WORD here)
{
	DESC *o2;

	o2 = newdesc(MX, dsize(o));
	setindex(o2, regsp);
	settag(o2, TFRAME, soff(s));
	switch (dsize(o)) {
	case SBYTE:
		o = load(o, &sbyte);
		setsize(o, SWORD);
		setreg(o, related(dreg(o), RWHOLE));
		break;
	case SWORD:
		o = load(o, &sword);
		break;
	case SLONG:
		o = load(o, &slong);
		break;
	}
	if (here == 0)
		gen2(IPUSH, dsize(o), &dstack, o);
	else
		gen2(IST, dsize(o), o2, o);
	if (here == 0) {
		switch (dsize(o)) {
		case SWORD:
			adddepth(2);
			break;
		case SLONG:
			adddepth(4);
			break;
		}
	}
	freedesc(o);
	freedesc(o2);
	return NULL;
}

static DESC *popparmb(DESC *o, SPEC *s)
{
	DESC *r, *o2;
	WORD reg;

	reg = sreg(s);
	r = newdesc(MREG, regsize(reg));
	setreg(r, reg);
	o2 = newdesc(MX, SWORD);
	settag(o2, TFRAME, 1);
	setindex(o2, regsp);
	gen2raw(ILD, SBYTE, r, o2);
	movesp(0xFFFE);
	adddepth(-2);
	freedesc(o2);
	freedesc(o);
	return r;
}

static DESC *popparmw(DESC *o, SPEC *s)
{
	DESC *r;

	r = newdesc(MREG, SWORD);
	setreg(r, sreg(s));
	gen2raw(IPOP, SWORD, r, o);
	adddepth(-2);
	freedesc(o);
	return r;
}

static DESC *popparml(DESC *o, SPEC *s)
{
	DESC *r;

	r = newdesc(MREG, SLONG);
	setreg(r, sreg(s));
	gen2raw(IPOP, SLONG, r, o);
	adddepth(-4);
	freedesc(o);
	return r;
}

static DESC *popparmq(DESC *o, SPEC *s)
{
	DESC *r, *o2, *o3;

	(void)s;
	r = newdesc(MREG, SWORD);
	setreg(r, 0x102);
	o2 = newdesc(MIR, adrsize);
	setbase(o2, regsp);
	o3 = &dimm3;
	gen4raw(ILDM, SNONE, r, o2, o3, NULL);
	movesp(0xFFF8);
	adddepth(-8);
	freedesc(o2);
	freedesc(o);
	return r;
}

static DESC *popparm(DESC *o, SPEC *s)
{
	DESC *r = NULL;
	WORD reg;

	reg = sreg(s);
	switch (regsize(reg)) {
	case SBYTE:
		r = popparmb(o, s);
		break;
	case SWORD:
		r = popparmw(o, s);
		break;
	case SLONG:
		r = popparml(o, s);
		break;
	case SQUAD:
		r = popparmq(o, s);
		break;
	default:
		fatal(59);
		break;
	}
	return r;
}

static DESC *moveparm(DESC *o, SPEC *s, BYTE size)
{
	DESC *r, *o1, *o2, *o3;
	WORD off, reg;

	if (size == SWORD)
		reg = 2;
	else
		reg = 4;
	off = soff(s);
	o1 = newdesc(MREG, size);
	setreg(o1, reg);
	o2 = newdesc(MIR, adrsize);
	setbase(o2, regsp);
	setmem(o2, 1);
	o3 = newdesc(MX, size);
	setindex(o3, regsp);
	settag(o3, TFRAME, off);
	gen2raw(IPOP, size, o1, o2);
	if (size == SWORD)
		adddepth(-2);
	else
		adddepth(-4);
	if (off != 0) {
		gen2raw(IST, size, o3, o1);
		r = o3;
		freedesc(o2);
	} else {
		gen2raw(IST, size, o2, o1);
		r = o2;
		freedesc(o3);
	}
	freedesc(o1);
	freedesc(o);
	return r;
}

/* LDIR */
static DESC *blockparm(DESC *o, SPEC *s)
{
	DESC *r, *o1, *o2, *o3;
	WORD radr, rcnt, len, off;
	SPEC *s2;

	len = slen(s);
	switch (len) {
	case 2:
		r = moveparm(o, s, SWORD);
		break;
	case 4:
		r = moveparm(o, s, SLONG);
		break;
	default:
		len += len & 1;
		s2 = newspec(WREG, SWORD, SWORD, 1, 0);
		if (segment == 1)
			radr = takereg(&slong);
		else
			radr = takereg(s2);
		rcnt = takereg(s2);
		freespec(s2);
		off = soff(s);
		r = newdesc(MREG, adrsize);
		setbase(r, radr);
		setreg(r, radr);
		o2 = newdesc(MREG, adrsize);
		setreg(o2, regsp);
		o1 = newdesc(MREG, SWORD);
		setreg(o1, rcnt);
		o3 = &dconst;
		setatag(o3, TABS);
		setval(o3, len / 2);
		gen2raw(ILD, SWORD, o1, o3);
		gen2raw(ILD, adrsize, r, o2);
		setval(o3, len + off);
		if (segment == 1)
			setreg(r, dreg(r) + 2);
		gen2raw(IADD, SWORD, r, o3);
		setmem(r, 1);
		setmode(r, MIR);
		gen4raw(ILDIR, SWORD, r, o, o1, NULL);
		freedesc(o1);
		freedesc(o2);
		freedesc(o);
		freereg(rcnt);
		freereg(radr);
		break;
	}
	return r;
}

static DESC *regparm(DESC *o, SPEC *s)
{
	DESC *r, *o3;
	BYTE size = 0;

	if (dmode(o) == MIR && dmem(o) == 0)
		o = toadr(o, s);
	switch (slen(s)) {
	case 1:
		size = SBYTE;
		break;
	case 2:
		size = SWORD;
		break;
	case 4:
		size = SLONG;
		break;
	case 8:
		size = SQUAD;
		break;
	}
	r = newdesc(MREG, size);
	setreg(r, sreg(s));
	if (size == SQUAD) {
		o3 = &dimm3;
		gen4raw(ILDM, SNONE, r, o, o3, NULL);
	} else {
		gen2raw(ILD, size, r, o);
	}
	freedesc(o);
	return r;
}

static DESC *adrparm(DESC *o, SPEC *s)
{
	DESC *r;
	WORD reg;

	reg = sreg(s);
	r = newdesc(MREG, adrsize);
	setreg(r, reg);
	gen2raw(ILDA, SNONE, r, o);
	freedesc(o);
	return r;
}

static DESC *stkparm(DESC *o, SPEC *s)
{
	DESC *r, *o1, *o2;
	BYTE size;

	if (dmode(o) == MIR && dmem(o) == 0)
		o = toadr(o, s);
	size = dsize(o);
	o1 = newdesc(MX, size);
	setindex(o1, regspo);
	if (dmode(o) == MIMM) {
		if (size == SLONG) {
			settag(o1, TFRAME, soff(s) + 2);
			gen2(ILD, SWORD, o1, o);
		} else if (size == SBYTE) {
			o2 = newdesc(MREG, SWORD);
			setreg(o2, 2);
			gen2(ILDK, SNONE, o2, o);
			setsize(o2, SBYTE);
			setreg(o2, bytereg(1));
			settag(o1, TFRAME, soff(s));
			gen2(IST, SBYTE, o1, o2);
			freedesc(o2);
		} else {
			settag(o1, TFRAME, soff(s));
			gen2(IST, size, o1, o);
		}
	} else {
		settag(o1, TFRAME, soff(s));
		gen2(IST, size, o1, o);
	}
	freedesc(o1);
	r = NULL;
	freedesc(o);
	return r;
}

static DESC *stkparmm(DESC *o, SPEC *s)
{
	DESC *o1, *o2;

	o1 = newdesc(MX, dsize(o));
	setindex(o1, regspo);
	settag(o1, TFRAME, soff(s));
	o2 = newdesc(MREG, dsize(o));
	switch (dsize(o)) {
	case SBYTE:
		setreg(o2, bytereg(1));
		break;
	case SWORD:
		setreg(o2, 2);
		break;
	case SLONG:
		setreg(o2, 4);
		break;
	}
	gen2(ILD, dsize(o), o2, o);
	gen2(IST, dsize(o), o1, o2);
	freedesc(o);
	freedesc(o1);
	freedesc(o2);
	return NULL;
}

DESC *coerce(DESC *o, SPEC *s)
{
	DESC *r = NULL;

	switch (actions[swant(s)][dmem(o)][dmode(o)]) {
	case 3:
		r = loadadr(o, s);
		break;
	case 0x0E:
		r = loadadr(o, s);
		r = toind(r, s);
		break;
	case 2:
		r = load(o, s);
		break;
	case 6:
		r = toreg(o, s);
		break;
	case 7:
		r = toind(o, s);
		break;
	case 0x0F:
		r = toadr(o, s);
		break;
	case 8:
		r = loadind(o, s);
		break;
	case 4:
		r = topush(o, s);
		break;
	case 5:
		r = loadadr(o, s);
		r = topush(r, s);
		break;
	case 0x0C:
		r = storepush(o, s);
		break;
	case 0x0D:
		r = tostkparm(o, s, 0);
		break;
	case 9:
		r = pop(o, s);
		break;
	case 0x0A:
		r = popind(o, s);
		break;
	case 0x0B:
		r = popbyte(o, s);
		break;
	case 0x10:
		r = fromnote(o, s);
		break;
	case 0:
		r = o;
		break;
	case 0x11:
		r = popparm(o, s);
		break;
	case 0x12:
		r = blockparm(o, s);
		break;
	case 0x13:
		r = o;
		break;
	case 0x15:
		r = adrparm(o, s);
		break;
	case 0x16:
		r = regparm(o, s);
		break;
	case 0x17:
		r = stkparm(o, s);
		break;
	case 0x18:
		r = loadadr(o, s);
		r = stkparm(o, s);
		break;
	case 0x19:
		r = stkparmm(o, s);
		break;
	case 0x1A:
		r = tostkparm(o, s, 1);
		break;
	default:
		fatal(55);
		break;
	}
	return r;
}
