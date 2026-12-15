/*
 * apply.c: Apply.p (PLZ/SYS): an instruction into the temporary file; what it does to the notes of the registers
 */
#include "plzcg.h"

/* After the instruction: which registers no longer hold what is noted. */
static void effects(BYTE op, DESC *o1, DESC *o2, DESC *o3, DESC *o4)
{
	(void)o4;
	switch (op) {
	case IADD: case IAND: case IDIV: case IMULT: case IOR: case ISUB: case IXOR: case IEXTS: case ISLA:
	    case ISLL: case ISRA: case ISRL:
		forgetreg(dreg(o1));
		break;
	case ICLR: case ICOM: case IDEC: case IINC: case INEG: case ITEST:
		if (dmode(o1) == MREG)
			forgetreg(dreg(o1));
		else
			forgetvar(o1);
		break;
	case ILABEL: case ICALL: case IRET:
		forgetall();
		break;
	case IBIT: case ICP: case ICPI: case IJP: case IJR: case INOP: case ICASE: case ISTMT:
		break;
	case ILD:
		forgetreg(dreg(o1));
		remember(dreg(o1), o2);
		break;
	case ILDA: case ILDRI: case ILDI: case ILDK:
		forgetreg(dreg(o1));
		break;
	case ISTI:
		forgetvar(o1);
		break;
	case ILDM:
		forgetall();
		break;
	case ISTM:
		forgetall();
		break;
	case IPOP:
		forgetreg(dreg(o1));
		break;
	case IPUSH: case IPUSHI:
		break;
	case IST:
		forgetvar(o1);
		remember(dreg(o2), o1);
		break;
	case ICPIR:
		forgetreg(dbase(o2));
		forgetreg(dreg(o3));
		break;
	case ISJP:
		forgetreg(dreg(o1));
		forgetreg(dbase(o2));
		forgetreg(dreg(o3));
		break;
	case IDJNZ:
		forgetreg(dreg(o1));
		break;
	case ILDIR: case ICPSIR:
		forgetreg(dbase(o1));
		forgetreg(dbase(o2));
		forgetreg(dreg(o3));
		break;
	default:
		forgetall();
		break;
	}
}

static void putvalue(DESC *o)
{
	BYTE tag;
	WORD base;

	tag = dtag(o);
	puttb(tag);
	if (tag != TNONE)
		puttw(doff(o));
	base = 0;
	switch (datag(o)) {
	case TABS:
		puttb(1);
		puttw(dval(o) + base);
		break;
	case TLAB:
		puttb(5);
		puttw(dval(o));
		break;
	default:
		if (base != 0) {
			puttb(1);
			puttw(base);
		} else {
			puttb(0);
		}
		break;
	}
}

static void putopnd(DESC *o)
{
	BYTE mode;

	if (o != NULL) {
		mode = dmode(o);
		if (mode == MSTK)
			mode = MIR;
		puttb(mode);
		switch (mode) {
		case MIR: case MBA: case MBX:
			puttb(regnum(dbase(o)));
			break;
		}
		if (mode == MREG)
			puttb(regnum(dreg(o)));
		if (mode == MX || mode == MBX)
			puttb(regnum(dindex(o)));
		switch (mode) {
		case MIMM: case MDA: case MX: case MBA: case MLAB: case MCC:
			putvalue(o);
			break;
		}
	}
}

/* R8 .. R15 changed: the procedure saves them. */
static void markused(BYTE op, DESC *o, BYTE size)
{
	if (op != ISTMS && op != ILDMS && dmode(o) == MREG && size != SBYTE)
		markproc(dreg(o));
}

/* The instruction op.size o1,o2. */
void gen2(BYTE op, BYTE size, DESC *o1, DESC *o2)
{
	fixbx(o1);
	markused(op, o1, size);
	fixbx(o2);
	puttb(0xFF);
	puttb(op);
	puttb(size);
	putopnd(o1);
	putopnd(o2);
	effects(op, o1, o2, NULL, NULL);
}

void gen4(BYTE op, BYTE size, DESC *o1, DESC *o2, DESC *o3, DESC *o4)
{
	fixbx(o1);
	markused(op, o1, size);
	fixbx(o2);
	fixbx(o3);
	fixbx(o4);
	puttb(0xFF);
	puttb(op);
	puttb(size);
	putopnd(o1);
	putopnd(o2);
	putopnd(o3);
	putopnd(o4);
	effects(op, o1, o2, o3, o4);
}

/* Without a change of the notes (entry, parameters). */
void gen2raw(BYTE op, BYTE size, DESC *o1, DESC *o2)
{
	fixbx(o1);
	markused(op, o1, size);
	fixbx(o2);
	puttb(0xFF);
	puttb(op);
	puttb(size);
	putopnd(o1);
	putopnd(o2);
}

void gen4raw(BYTE op, BYTE size, DESC *o1, DESC *o2, DESC *o3, DESC *o4)
{
	fixbx(o1);
	markused(op, o1, size);
	fixbx(o2);
	fixbx(o3);
	fixbx(o4);
	puttb(0xFF);
	puttb(op);
	puttb(size);
	putopnd(o1);
	putopnd(o2);
	putopnd(o3);
	putopnd(o4);
}
