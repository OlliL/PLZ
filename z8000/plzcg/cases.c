/*
 * cases.c: Cases.p (PLZ/SYS): CASE
 */
#include "plzcg.h"

/* The table copied: values and addresses. */
DESC *casetab(NODE *p, SPEC *s)
{
	DESC *r = NULL;
	WORD n, adr;
	BYTE size;

	(void)s;
	size = nodesize(p);
	n = nodeval(p);
	setval(&dconst, n);
	gen2(ICASE, size, &dconst, NULL);
	while (n != 0) {
		switch (size) {
		case SBYTE:
			puttb(zcbyte());
			break;
		case SWORD:
			puttb(zcbyte());
			puttb(zcbyte());
			break;
		case SLONG:
			puttb(zcbyte());
			puttb(zcbyte());
			puttb(zcbyte());
			puttb(zcbyte());
			break;
		}
		adr = zcbyte() * 0x100;
		adr += zcbyte();
		puttw(zcpos() + adr);
		n--;
	}
	return r;
}

DESC *casejump(NODE *p, SPEC *s)
{
	DESC *r, *o2, *o3;
	WORD reg;
	SPEC *s1;

	(void)s;
	s1 = newspec(WREG, nodesize(p), SNONE, 0, 0);
	pushregs();
	r = eval(son(p, 0), s1);
	popregs();
	r = coerce(r, s1);
	reg = findreg(adrsize, 0, 1);
	if (reg == 0)
		fatal(43);
	usereg(reg, 0);
	o2 = newdesc(MIR, adrsize);
	setbase(o2, reg);
	reg = findreg(SWORD, 0, 0);
	if (reg == 0)
		fatal(43);
	usereg(reg, 0);
	o3 = newdesc(MREG, SWORD);
	setreg(o3, reg);
	setval(&dlabel, nodeval(p));
	gen4(ISJP, nodesize(p), r, o2, o3, &dlabel);
	freespec(s1);
	freedesc(r);
	freedesc(o2);
	freedesc(o3);
	r = NULL;
	return r;
}
