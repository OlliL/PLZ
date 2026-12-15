/*
 * readsymcod.c: ReadSymCod.p (PLZ/SYS): the instructions from the temporary file (written by Apply.p)
 */
#include "plzcg.h"

static REGO *readopnd(BYTE op)
{
	REGO *o;
	BYTE tag, atag, kind;
	WORD n, val;

	kind = gettb();
	if (kind == MREG)
		o = regopnd(gettb());
	else
		o = newopnd(kind);
	if (kind == MBA || kind == MBX)
		setopbas((RXO *)o, gettb());
	switch (kind) {
	case MIR: case MX: case MBX:
		setopreg(o, gettb());
		break;
	}
	switch (kind) {
	case MIMM: case MCC: case MDA: case MX: case MBA: case MLAB:
		tag = gettb();
		if (tag != 0)
			n = gettw();
		else
			n = 0;
		atag = gettb();
		if (atag != 0)
			val = gettw();
		else
			val = 0;
		setoprel((ADRO *)o, tag, n);
		setopabs((ADRO *)o, atag, val);
		break;
	}
	if (kind == MIMM) {
		switch (op) {
		case IINC: case IDEC: case ILDM: case ISTM:
			setkind(o, MIMMS);
			break;
		case ILDK:
			setkind(o, MIMMS);
			break;
		}
	}
	if (kind == MX && segment == 1 && (tag == 0 || tag == 4) && (WORD)(n + val) < 0x100)
		setkind(o, MSX);
	return o;
}

static void readinst(INST *i, BYTE size)
{
	REGO *o;
	BYTE k, op;

	(void)size;
	op = instop(i);
	for (k = 1; opnds(op) >= k; k++) {
		o = readopnd(op);
		setopnd(i, k, (OPND *)o);
	}
	setlens(i);
}

static void readtabb(BW *p, WORD n)
{
	while (n != 0) {
		p->val = gettb();
		p->lab = gettw();
		p++;
		n--;
	}
}

static void readtabw(PAIR *p, WORD n)
{
	while (n != 0) {
		p->val = gettw();
		p->adr = gettw();
		p++;
		n--;
	}
}

static void readtabl(TRIP *p, WORD n)
{
	while (n != 0) {
		p->hi = gettw();
		p->lo = gettw();
		p->lab = gettw();
		p++;
		n--;
	}
}

static void readtable(INST *i)
{
	WORD n;
	REGO *o, *t = NULL;

	o = readopnd(instop(i));
	setopnd(i, 1, (OPND *)o);
	n = opabsval((ADRO *)o);
	switch (instsize(i)) {
	case SBYTE:
		t = newtable(SBYTE, n);
		readtabb(tableof((BW *)t), n);
		break;
	case SWORD:
		t = newtable(SWORD, n);
		readtabw((PAIR *)tableof((BW *)t), n);
		break;
	case SLONG:
		t = newtable(SLONG, n);
		readtabl((TRIP *)tableof((BW *)t), n);
		break;
	}
	setopnd(i, 2, (OPND *)t);
}

/* The save of registers (ISTMS) is left out when no register needs it. */
INST *readproc(void)
{
	INST *first, *last, *i;
	BYTE op, size;

	first = NULL;
	switch (gettb()) {
	case 0xFD:
		return first;
	case 0xFF:
		break;
	default:
		fatal(141);
		break;
	}
	for (;;) {
		op = gettb();
		size = gettb();
		if (op == 0x33 && regsused[curproc] == 0) {
			readopnd(op);
			readopnd(op);
			readopnd(op);
			if (gettb() != 0xFF)
				fatal(142);
		} else {
			i = newinst(op, size);
			if (op == 0x28)
				readtable(i);
			else
				readinst(i, size);
			if (first == NULL)
				first = i;
			else
				linkinst(last, i);
			last = i;
			switch (gettb()) {
			case 0xFD:
				fatal(143);
				break;
			case 0xFC:
				goto out;
			case 0xFF:
				break;
			default:
				fatal(142);
				break;
			}
		}
	}
out:
	;
	return first;
}
