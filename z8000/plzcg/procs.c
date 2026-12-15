/*
 * procs.c: Procs.p (PLZ/SYS): entry, end and call of a procedure
 */
#include "plzcg.h"

WORD loclen;
/* the code of the entry and of the end; %FE: here comes the length of the frame, %FD: the end */
static BYTE entryseg[59] = {
	6, 0x19, 7, 3, 0x0E, 2, 0x0C, 6, 0x0E, 7, 2, 0x0C, 2, 0x0E, 0xFE, 8, 0x0F, 0xFD, 9, 0x0B, 3, 2, 0x0F,
	1, 0, 1, 0, 4, 0xFE, 0x0B, 0x0D, 7, 0x1B, 0, 0x0C, 0, 1, 0, 8, 0xFD, 9, 0x0B, 3, 2, 0x0F, 1, 0, 1, 0,
	4, 7, 0x1B, 0, 0x0C, 0, 1, 0, 8, 0xFD
};
static BYTE exitseg[70] = {
	6, 0x0E, 7, 2, 0x0E, 2, 0x0C, 6, 0x18, 7, 2, 0x0C, 3, 0x0E, 7, 0x1B, 0, 0x0C, 0, 1, 0, 8, 0xFD, 6,
	0x18, 3, 2, 0, 3, 0x0F, 0xFE, 8, 0x0F, 6, 0x19, 3, 3, 0x0F, 2, 0, 6, 0x19, 3, 3, 0x0F, 2, 0x0E, 6,
	0x0E, 3, 2, 0x0E, 2, 0x0F, 0xFD, 6, 0x19, 3, 3, 0x0F, 2, 0x0E, 6, 0x0E, 3, 2, 0x0E, 2, 0x0F, 0xFD
};
static BYTE entryns[62] = {
	6, 0x19, 3, 3, 0x0F, 2, 0x0E, 6, 0x0E, 3, 2, 0x0E, 2, 0x0F, 0xFE, 8, 0x0F, 0xFD, 6, 0x18, 3, 2, 0x0E,
	3, 0x0F, 6, 0x18, 3, 2, 1, 3, 0x0F, 0xFE, 0x0B, 0x0F, 9, 0x0C, 0, 0x0C, 0, 1, 0, 8, 3, 1, 0xFD, 6,
	0x18, 3, 2, 0x0E, 3, 0x0F, 7, 0x1B, 0, 0x0C, 0, 1, 0, 8, 0xFD
};
static BYTE exitns[24] = {
	6, 0x0E, 3, 2, 0x0F, 2, 0x0E, 6, 0x18, 3, 2, 0x0E, 3, 0x0F, 7, 0x1B, 0, 0x0C, 0, 1, 0, 8, 0xFD, 0
};

static void putframe(BYTE op, BYTE reg, WORD len)
{
	if (len > 0) {
		if (len > 0x10) {
			if (op == IINC)
				op = IADD;
			else
				op = ISUB;
		}
		puttb(op);
		puttb(3);
		puttb(2);
		puttb(reg);
		puttb(1);
		puttb(0);
		puttb(1);
		puttw(len);
	}
}

static void putcodes(BYTE *p, WORD len)
{
	BYTE op, reg, n;

	for (;;) {
		if (*p == 0xFD) {
			break;
		} else if (*p == 0xFE) {
			puttb(0xFF);
			p++;
			op = *p;
			p++;
			reg = *p;
			putframe(op, reg, len);
			p++;
		} else {
			n = *p;
			p++;
			puttb(0xFF);
			while (n != 0) {
				puttb(*p);
				p++;
				n--;
			}
		}
	}
}

DESC *enter(NODE *p, SPEC *s)
{
	BYTE *c;

	(void)s;
	regsused[procno] = 0;
	loclen = nodeval(p);
	forgetall();
	if (segment == 1)
		c = entryseg;
	else
		c = entryns;
	putcodes(c, loclen + 0x0C);
	saveframe(1);
	pushparms();
	return NULL;
}

DESC *leave(NODE *p, SPEC *s)
{
	DESC *r;
	BYTE *c;

	(void)s;
	loadress();
	if (regsused[procno] == 1)
		saveframe(0);
	if (segment == 1)
		c = exitseg;
	else
		c = exitns;
	putcodes(c, nodeval(p));
	puttb(0xFC);
	r = NULL;
	procno++;
	return r;
}

DESC *call(NODE *p, SPEC *s)
{
	DESC *r, *o2;
	SPEC *s1, *s2, *s3;
	NODE *q;
	BYTE k, ncalls;
	WORD tot, n, size, plen;

	saveregs();
	s1 = &spush;
	pushdepth();
	plen = (WORD)callparms(p, outlen);
	k = 0;
	ncalls = 0;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		if (nodesize(q) == SVOID && k == 0) {
			k++;
		} else {
			if (nodedepth(q) > 1 && (nodedepth(q) != 2 || nodeop(q) != ZLDM))
				ncalls++;
			if (ncalls > 1)
				break;
			k++;
		}
	}
	k = 0;
	tot = 0;
	s2 = &sregparm;
	s3 = &sstkparm;
	for (;;) {
		q = son(p, k);
		if (q == NULL)
			break;
		pushregs();
		r = eval(q, s1);
		if ((k == 0 && r == NULL) || r == NULL) {
			k++;
			popregs();
		} else {
			if (ncalls > 1) {
				if (nodereg(q) != 0xFFFF) {
					r = coerce(r, s1);
					n = nodelen(q);
					n += n & 1;
					tot += n;
				} else {
					setsoff(s3, nodeoff(q) + tot);
					setslen(s3, nodelen(q));
					r = coerce(r, s3);
				}
			} else if (nodereg(q) != 0xFFFF) {
				setsreg(s2, nodereg(q));
				setslen(s2, nodelen(q));
				r = coerce(r, s2);
			} else {
				setsoff(s3, nodeoff(q));
				setslen(s3, nodelen(q));
				r = coerce(r, s3);
			}
			freedesc(r);
			popregs();
			k++;
		}
	}
	if (ncalls > 1) {
		k = nodesons(p) - 1;
		size = tot;
		while ((SHORT_INTEGER)k >= 0) {
			q = son(p, k);
			if (nodesize(q) == SVOID && k == 0)
				break;
			if (nodeop(q) == ZLDM) {
				k--;
			} else {
				r = newdesc(MSTK, SWORD);
				setmem(r, 1);
				setbase(r, regsp);
				if (nodereg(q) != 0xFFFF) {
					setsreg(s2, nodereg(q));
					setslen(s2, nodelen(q));
					setsbase(s2, size);
					o2 = coerce(r, s2);
					freedesc(o2);
				}
				n = nodelen(q);
				n += n & 1;
				size -= n;
				k--;
			}
		}
	}
	r = newdesc(MDA, SNONE);
	settag(r, nodetag(p), nodeval(p));
	gen2(ICALL, SNONE, r, NULL);
	freedesc(r);
	movesp(-plen);
	addouter(-plen);
	r = &dresult;
	r = callresult(p, r);
	popdepth();
	r = resdesc(p, r);
	r = restregs(s, r);
	return r;
}

DESC *marker(NODE *p, SPEC *s)
{
	WORD v;

	(void)s;
	v = nodeval(p);
	setval(&dconst, v);
	return NULL;
}
