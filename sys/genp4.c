/*
 * genp4.c: P.GENP4.p (PLZ/SYS): changes of finished code: a label right behind the jump to it, additions to a
 * variable, the store of 0
 */
#include "plzsys.h"

/* The place of the jumps of a chain is here; a jump that leads only to the next code is taken out, a conditional
   jump over a jump is turned around. */
void setlabel(WORD chain)
{
	BYTE size, op, atpjqp;
	WORD off, adr, pos, n = 0;

	if (*pjqp == chain)
		atpjqp = 1;
	else
		atpjqp = 0;
	if (opc1 == 0x37 && rand1 != 0 && prev_jp == 0) {
		chain = joinchain(chain, rand1);
		backup();
	}
	off = codeoff(ptr1);
	if (off != 0xFFFF && off == chain && (codebuf[off] & 0xF8) == 0xF8) {
		chain = chainnext(off, &pos);
		prev_jp = 0;
		opc1 = 0xB5;
		backup();
		pjqp = &nochain;
	} else {
		off = codeoff(ptr2);
		if (*ptr2 == 0x3E && off != 0xFFFF) {
			if (codebuf[off] < 0xA8) {
				size = 0;
				n = codebuf[off + 2];
				if (n > 0x80)
					n = (n - 0x80) * 0x100 + codebuf[off + 3];
			} else {
				size = 4;
			}
		} else {
			size = 2;
		}
		if (prev_jp == 1 && off != 0xFFFF && off == chain) {
			chain = chainnext(chain, &pos);
			op = codebuf[off] & 0xF8;
			prev_jp = 0;
			opc1 = 0xB5;
			if (rand1 == 0) {
				off = codeoff(ptr1);
				if (*pjqp == off) {
					*pjqp = chainnext(off, &pos);
					backup();
					backup();
					jumpfwd(op, size, pjqp, n);
				} else {
					errorp(248);
				}
			} else {
				adr = rand1 + pc;
				backup();
				backup();
				jumpback(op, size, adr, n);
			}
			if (op == 0xF8) {
				if (pjqp != &nochain)
					*pjqp = chainnext(codeoff(ptr1), &pos);
				backup();
			} else {
				negjump(codeoff(ptr1));
			}
		}
	}
	if (atpjqp == 1)
		pjqp = &nochain;
	if (chain != 0)
		label(chain);
}

/* The code of +1, -1 or 0 to a variable. */
static void incvar(BYTE dir, BYTE kind, BYTE size, WORD adr)
{
	switch (dir) {
	case 0:
		return;
	case 0xFF:
		store_opc(kind + 0x5C + kind + size, adr);
		break;
	case 1:
		store_opc(kind + 0x62 + kind + size, adr);
		break;
	}
	putzn(adr);
}

/* v += 1, v -= 1 as one code. */
static BYTE isincdec(BYTE dir, BYTE size)
{
	BYTE r, kind;
	WORD adr;

	if (size == 4) {
		r = 0;
	} else if (opc2 == QLDC && ((S16((WORD)-1) <= S16(rand2) && S16(rand2) <= 1) || (size == 1 &&
	    abs((SHORT_INTEGER)rand2) <= 1)) && opc1 >= QLDAWE && opc1 <= QLDAWL && rand1 <= 0x7FFF) {
		r = 1;
		adr = rand1;
		kind = opc1 - 0x6F;
		if (rand2 == 0)
			dir = 0;
		else if ((SHORT_INTEGER)rand2 < 0)
			dir = -dir;
		backup();
		backup();
		incvar(dir, kind, size, adr);
	} else {
		r = 0;
	}
	return r;
}

/* v := 0 as one code. */
static BYTE isclear(BYTE size)
{
	BYTE r, kind;
	WORD adr;

	if (size == 4) {
		r = 0;
	} else if (rand2 == 0 && opc2 == QLDC && opc1 >= QLDAWE && opc1 <= QLDAWL && rand1 <= 0x7FFF) {
		r = 1;
		adr = rand1;
		kind = opc1 - 0x6F;
		backup();
		backup();
		store_opc(kind + 0x56 + kind + size, adr);
		putzn(adr);
	} else {
		r = 0;
	}
	return r;
}

/* v := v + constant as an addition to the variable. */
static BYTE isinplace(BYTE size)
{
	BYTE r, kind;
	WORD adr;
	INTEGER n;
	OBJ *t;

	if (rand1 == rand3 && opc2 == QINC && opc1 >= QLDAWE && opc1 <= QLDAWL && size != 4 && ((BYTE)(opc1 -
	    0x6F) == (BYTE)(opc3 - 0x78) / 2 || (BYTE)(opc1 - 0x6F) == (BYTE)(opc3 - 0x47))) {
		r = 1;
		n = S16(rand2);
		adr = rand1;
		kind = opc1 - 0x6F;
		backup();
		backup();
		backup();
		if (size == 4)
			t = tlong;
		else if (size == 2)
			t = tword;
		else
			t = tbyte;
		if (n < 0)
			putconst(0xFFFF, (WORD)n, t);
		else
			putconst(0, (WORD)n, t);
		addr(kind, adr);
		if (isincdec(1, size) == 0) {
			if (size != 4)
				store_opc(size + 0x94, 0);
			else
				store_ext(0x3E, QADDMW, QADDMW, 0);
		}
	} else {
		r = 0;
	}
	return r;
}

/* The code of := += -= for a variable of the type t, whose address the last code gives. */
void assign(BYTE op, OBJ *t)
{
	BYTE size = 0;

	switch (typesize(t)) {
	case 0:
		storestruct(t->val);
		return;
	case 1:
		size = 1;
		break;
	case 2:
		size = 0;
		break;
	case 4:
		size = 4;
		break;
	default:
		errorp(153);
		break;
	}
	switch (op) {
	case ADDTO:
		if (isincdec(1, size) == 0) {
			if (size != 4)
				store_opc(size + 0x94, 0);
			else
				store_ext(0x3E, QADDMW, QADDMW, 0);
		}
		break;
	case SUBFROM:
		if (isincdec(0xFF, size) == 0) {
			if (size != 4)
				store_opc(size + 0x96, 0);
			else
				store_ext(0x3E, QSUBMW, QSUBMW, 0);
		}
		break;
	default:
		if (isinplace(size) == 0 && isclear(size) == 0)
			store(typesize(t));
		break;
	}
}
