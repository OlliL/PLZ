/*
 * loadstore.c: LoadStore.p (PLZ/SYS): variables, constants, jumps, assignments
 */
#include "plzcg.h"

static BYTE wantadr[8] = { 5, 0, 5, 5, 5, 5, 5, 5 };

DESC *condjump(NODE *p, SPEC *s)
{
	DESC *r, *o2, *o3;
	SPEC *s1, *s2;
	BYTE size, op;
	NODE *p1, *p2;

	(void)s;
	p1 = son(p, 0);
	p2 = son(p, 1);
	size = nodesize(p);
	s1 = newspec(WSRC, size, SNONE, 0, 0);
	pushregs();
	r = eval(p1, s1);
	if (dmode(r) == MREG && nodesize(son(p1, 0)) == SVOID && nodesize(son(p2, 0)) == SVOID) {
		usedesc(r);
		s2 = newspec(WREG, size, SNONE, 1, 1);
		o3 = regdesc(s2);
		gen2(ILD, size, o3, r);
		freedesc(r);
		r = o3;
		freespec(s2);
	}
	popregs();
	pushregs();
	usedesc(r);
	o2 = eval(p2, s1);
	popregs();
	r = order4(p, r, s1, o2, s1, &s1, &o2, &s1);
	if (dmode(o2) == MIMM && dmode(r) != MIMM && size != SLONG) {
		r = coerce(r, s1);
		if (dmode(r) == MREG)
			op = ICP;
		else
			op = ICPI;
		gen2(op, size, r, o2);
	} else {
		s2 = newspec(WREG, size, SNONE, 0, 0);
		pushregs();
		usedesc(o2);
		r = coerce(r, s2);
		popregs();
		pushregs();
		usedesc(r);
		o2 = coerce(o2, s1);
		popregs();
		gen2(ICP, size, r, o2);
		freespec(s2);
	}
	setval(&dcc, ccof(nodesub(p)));
	setval(&dlabel, nodeval(p));
	gen2(IJP, SNONE, &dcc, &dlabel);
	freespec(s1);
	freedesc(o2);
	freedesc(r);
	r = NULL;
	return r;
}

DESC *jump(NODE *p, SPEC *s)
{
	(void)s;
	setval(&dcc, 8);
	setval(&dlabel, nodeval(p));
	gen2(IJP, SNONE, &dcc, &dlabel);
	return NULL;
}

DESC *label(NODE *p, SPEC *s)
{
	DESC *r = NULL;

	(void)s;
	setval(&dlabel, nodeval(p));
	gen2(ILABEL, SNONE, &dlabel, NULL);
	return r;
}

static BYTE wantind(BYTE want)
{
	return wantadr[want];
}

DESC *literal(NODE *p, SPEC *s)
{
	DESC *r;
	WORD v;

	(void)s;
	v = nodeval(p);
	if (nodesize(p) == SBYTE)
		v = (BYTE)v;
	r = newdesc(MIMM, nodesize(p));
	setval(r, v);
	return r;
}

DESC *variable(NODE *p, SPEC *s)
{
	DESC *r = NULL;
	WORD off;

	(void)s;
	switch (nodetag(p)) {
	case TDATA: case TEXT:
		r = newdesc(MDA, nodesize(p));
		settag(r, nodetag(p), nodeval(p));
		setmem(r, 1);
		break;
	case TFRAME:
		varoff(nodeval(p), &off);
		if ((optshare & segment) == 1) {
			r = newdesc(MBA, nodesize(p));
			settag(r, TFRAME, off);
			setbase(r, regfp);
			setatag(r, TNONE);
		} else {
			r = newdesc(MX, nodesize(p));
			settag(r, TFRAME, off);
			setreg(r, regfpo);
			setatag(r, TNONE);
		}
		setmem(r, 1);
		break;
	default:
		fatal(104);
		break;
	}
	return r;
}

DESC *indirect(NODE *p, SPEC *s)
{
	DESC *r;
	SPEC *s1;

	s1 = newspec(wantind(swant(s)), adrsize, SNONE, 0, 1);
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	r = coerce(r, s1);
	setmem(r, 1);
	setsize(r, nodesize(p));
	freespec(s1);
	return r;
}

DESC *address(NODE *p, SPEC *s)
{
	DESC *r = NULL;
	WORD off;

	(void)s;
	switch (nodetag(p)) {
	case TDATA: case TEXT:
		r = newdesc(MDA, nodesize(p));
		settag(r, nodetag(p), nodeval(p));
		break;
	case TFRAME:
		varoff(nodeval(p), &off);
		if ((optshare & segment) == 1) {
			r = newdesc(MBA, nodesize(p));
			settag(r, TFRAME, off);
			setbase(r, regfp);
			setatag(r, TNONE);
		} else {
			r = newdesc(MX, nodesize(p));
			settag(r, TFRAME, off);
			setindex(r, regfpo);
			setatag(r, TNONE);
		}
		break;
	default:
		fatal(100);
		break;
	}
	return r;
}

static DESC *longconst(DESC *o)
{
	DESC *r, *o2;
	SPEC *s1;
	WORD reg;

	s1 = newspec(WREG, SLONG, SNONE, 0, 0);
	r = regdesc(s1);
	reg = dreg(r);
	clearreg(related(reg, RHIHALF));
	o2 = newdesc(MREG, SWORD);
	setreg(o2, related(reg, RLOHALF));
	gen2(ILD, SWORD, o2, o);
	freespec(s1);
	freedesc(o2);
	return r;
}

/* Which side of an assignment comes first: for the results of calls. */
void setorder(NODE *p)
{
	BYTE first;
	NODE *p1, *p2;

	first = nodefirst(p);
	p1 = son(p, 0);
	p2 = son(p, 1);
	if (first == 0) {
		addflag(p2, 0x10);
		if (height(p2) > 1)
			addflag(p1, 0x10);
	} else if (first == 1) {
		addflag(p1, 0x10);
		if (height(p1) > 1)
			addflag(p2, 0x10);
	}
}

DESC *assign(NODE *p, SPEC *s)
{
	SPEC *s1, *s2, *s3, *s4, *s5;
	DESC *o1, *o2, *dst, *src, *o6;
	WORD size, off, next = 0;
	BYTE iscall;

	(void)s;
	setorder(p);
	iscall = 0;
	s3 = newspec(WADR, adrsize, SNONE, 0, 1);
	s4 = newspec(WSRCI, nodesize(p), SNONE, 0, 0);
	s1 = orderspec(p, s3, s4, &s2);
	pushregs();
	o1 = eval(son(p, 0), s1);
	popregs();
	pushregs();
	usedesc(o1);
	o2 = eval(son(p, 1), s2);
	popregs();
	dst = orderdesc(p, o1, o2, &src);
	if (src == NULL) {
		src = nextout(src, &size, &off);
		iscall = 1;
	}
	pushregs();
	usedesc(src);
	dst = coerce(dst, s3);
	popregs();
	pushregs();
	usedesc(dst);
	if (dmode(dst) == MBA || dmode(dst) == MBX) {
		if (dmode(src) == MIMM || dmode(src) == MSTK) {
			freespec(s4);
			s4 = newspec(WREG, nodesize(p), SNONE, 0, 0);
		}
	}
	if ((iscall != 1 || dmode(src) != MSTK || size != 1) && (dmode(src) != MREG || dsize(src) != SBYTE))
		src = coerce(src, s4);
	popregs();
	if (dmode(src) == MSTK) {
		if (nodesize(p) == SLONG && overlaps(src, dst) == 1) {
			s5 = newspec(WREG, SLONG, SNONE, 0, 0);
			src = pop(src, s5);
			freespec(s5);
		}
		if (nodesize(p) == SBYTE) {
			next = nextsize();
			if (iscall == 1 && size == 1 && (off & 1) == 0) {
				s5 = newspec(WREG, SBYTE, SNONE, 1, 0);
				src = load(src, s5);
				freespec(s5);
			} else {
				s5 = newspec(WREG, SBYTE, SNONE, 0, 0);
				src = pop(src, s5);
				freespec(s5);
			}
		}
	}
	switch (dmode(src)) {
	case MIMM:
		if (dsize(src) == SLONG) {
			pushregs();
			usedesc(dst);
			o6 = longconst(src);
			popregs();
			gen2(IST, SLONG, dst, o6);
			freedesc(o6);
		} else {
			gen2(ISTI, dsize(src), dst, src);
		}
		break;
	case MSTK:
		if (iscall == 1 && nodesize(p) == SBYTE) {
			gen2(IST, SBYTE, dst, src);
			if ((off & 1) == 0 && next == 0)
				movesp(0xFFFE);
		} else {
			gen2(IPOP, nodesize(p), dst, src);
			if (iscall == 0) {
				switch (nodesize(p)) {
				case SWORD:
					adddepth(-2);
					break;
				case SLONG:
					adddepth(-4);
					break;
				}
			}
		}
		break;
	default:
		gen2(IST, nodesize(p), dst, src);
		break;
	}
	freespec(s3);
	freespec(s4);
	freedesc(dst);
	freedesc(src);
	return NULL;
}
