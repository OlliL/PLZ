/*
 * displace.c: Displace.p (PLZ/SYS): address + index: ZDISP
 */
#include "plzcg.h"

static BYTE isfreer(WORD reg)
{
	return isfreereg(reg);
}

static DESC *indexreg(DESC *o)
{
	DESC *r;
	WORD reg;

	r = newdesc(MREG, idxsize);
	reg = dindex(o);
	setreg(r, reg);
	return r;
}

static DESC *basereg(DESC *o)
{
	DESC *r;
	WORD reg;

	r = newdesc(MREG, idxsize);
	reg = dbase(o);
	if (segment == 1)
		reg = related(reg, RLOHALF);
	setreg(r, reg);
	return r;
}

static DESC *dispda(DESC *o, DESC *i)
{
	if (dmode(i) == MIMM) {
		addval(o, dval(i));
	} else {
		pushregs();
		usedesc(o);
		i = coerce(i, &sindex);
		popregs();
		setmode(o, MX);
		setindex(o, dreg(i));
	}
	freedesc(i);
	return o;
}

static DESC *dispba(DESC *o, DESC *i)
{
	DESC *b;

	switch (dmode(i)) {
	case MIMM:
		addval(o, dval(i));
		break;
	case MREG:
		setmode(o, MBX);
		setindex(o, dreg(i));
		break;
	default:
		if (isfreer(dbase(o)) == 1) {
			b = basereg(o);
			gen2(IADD, idxsize, b, i);
			freedesc(b);
		} else {
			pushregs();
			usedesc(o);
			i = coerce(i, &sindex);
			popregs();
			setmode(o, MBX);
			setindex(o, dreg(i));
		}
		break;
	}
	freedesc(i);
	return o;
}

static DESC *dispx(DESC *o, DESC *i)
{
	DESC *x;

	switch (dmode(i)) {
	case MIMM:
		addval(o, dval(i));
		break;
	case MREG:
		x = indexreg(o);
		gen2(IADD, idxsize, i, x);
		freedesc(x);
		if (dtag(o) == TFRAME && dindex(o) == regfpo)
			addval(o, depth());
		setindex(o, dreg(i));
		break;
	default:
		if (isfreer(dindex(o)) == 1) {
			x = indexreg(o);
			gen2(IADD, idxsize, x, i);
			freedesc(x);
		} else {
			pushregs();
			usedesc(o);
			i = coerce(i, &sindex);
			popregs();
			x = indexreg(o);
			gen2(IADD, idxsize, i, x);
			freedesc(x);
			if (dtag(o) == TFRAME && dindex(o) == regfpo)
				addval(o, depth());
			setindex(o, dreg(i));
		}
		break;
	}
	freedesc(i);
	return o;
}

static DESC *dispir(DESC *o, DESC *i)
{
	DESC *b;

	switch (dmode(i)) {
	case MIMM:
		setmode(o, MBA);
		setval(o, dval(i));
		break;
	case MREG:
		if (isfreer(dbase(o)) == 1) {
			b = basereg(o);
			gen2(IADD, idxsize, b, i);
			freedesc(b);
		} else {
			setmode(o, MBX);
			setindex(o, dreg(i));
		}
		break;
	default:
		if (isfreer(dbase(o)) == 1) {
			b = basereg(o);
			gen2(IADD, idxsize, b, i);
			freedesc(b);
		} else {
			pushregs();
			usedesc(o);
			i = coerce(i, &sindex);
			popregs();
			setmode(o, MBX);
			setindex(o, dreg(i));
		}
		break;
	}
	freedesc(i);
	return o;
}

static DESC *dispbx(DESC *o, DESC *i)
{
	DESC *x;

	switch (dmode(i)) {
	case MIMM:
		addval(o, dval(i));
		break;
	case MREG:
		if (isfreer(dindex(o)) == 1) {
			x = indexreg(o);
			gen2(IADD, idxsize, x, i);
			freedesc(x);
		} else {
			x = indexreg(o);
			gen2(IADD, idxsize, i, x);
			freedesc(x);
			setindex(o, dreg(i));
		}
		break;
	default:
		if (isfreer(dindex(o)) == 1) {
			x = indexreg(o);
			gen2(IADD, idxsize, x, i);
			freedesc(x);
		} else {
			pushregs();
			usedesc(o);
			i = coerce(i, &sindex);
			popregs();
			x = indexreg(o);
			gen2(IADD, idxsize, i, x);
			freedesc(x);
			setindex(o, dreg(i));
		}
		break;
	}
	freedesc(i);
	return o;
}

DESC *displace(NODE *p, SPEC *s)
{
	DESC *r = NULL, *o1, *o2, *a, *i;
	SPEC *s1, *s2, *s3, *s4;

	(void)s;
	s3 = newspec(WADR, adrsize, SNONE, 0, 1);
	s4 = newspec(WSRC, idxsize, SNONE, 0, 1);
	s1 = orderspc2(p, s3, s4, &s2);
	pushregs();
	o1 = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = eval(son(p, 1), s2);
	popregs();
	a = orderdesc(p, o1, o2, &i);
	pushregs();
	usedesc(i);
	a = coerce(a, s3);
	popregs();
	pushregs();
	usedesc(a);
	i = coerce(i, s4);
	popregs();
	switch (dmode(a)) {
	case MDA:
		r = dispda(a, i);
		break;
	case MBA:
		r = dispba(a, i);
		break;
	case MIR:
		r = dispir(a, i);
		break;
	case MX:
		r = dispx(a, i);
		break;
	case MBX:
		r = dispbx(a, i);
		break;
	}
	freespec(s1);
	freespec(s2);
	return r;
}

/* BX has no constant part: it goes into the index. */
void fixbx(DESC *o)
{
	DESC *x, *c;
	WORD d;

	if (o != NULL && dmode(o) == MBX) {
		if (dtag(o) == TFRAME && dbase(o) == regfp)
			d = depth();
		else
			d = 0;
		if ((WORD)(dval(o) + doff(o) + d) != 0) {
			c = newdesc(MIMM, idxsize);
			setval(c, dval(o) + d);
			settag(c, dtag(o), doff(o));
			setatag(o, TNONE);
			settag(o, TNONE, 0);
			if (isfreer(dindex(o)) == 1) {
				x = indexreg(o);
				gen2(IADD, idxsize, x, c);
				freedesc(x);
			} else {
				pushregs();
				usedesc(o);
				c = coerce(c, &sindex);
				popregs();
				x = indexreg(o);
				gen2(IADD, idxsize, c, x);
				freedesc(x);
				setindex(o, dreg(c));
			}
			freedesc(c);
		}
	}
}
