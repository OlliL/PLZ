/*
 * createinst.c: CreateInst.p (PLZ/SYS): instructions from their operands
 */
#include "plzcg.h"

/* op reg,#val */
INST *instri(BYTE op, BYTE size, BYTE reg, WORD val)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MIMM);
	setopabs((ADRO *)o2, TABS, val);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

/* op reg,@reg2 */
INST *instrir(BYTE op, BYTE size, BYTE reg, BYTE reg2)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MIR);
	setopreg(o2, reg2);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

/* op reg,$+dist */
INST *instrra(BYTE op, BYTE size, BYTE reg, WORD dist)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MRA);
	setopabs((ADRO *)o2, TABS, dist);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

/* op reg,address in the data */
INST *instrda(BYTE op, BYTE size, BYTE reg, WORD adr)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MDA);
	setoprel((ADRO *)o2, TDATA, adr);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

INST *instcpir(BYTE op, BYTE size, BYTE reg, BYTE radr, BYTE rcnt, WORD cc)
{
	INST *r;
	REGO *o1, *o2, *o3, *o4;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MIR);
	setopreg(o2, radr);
	o3 = regopnd(rcnt);
	o4 = newopnd(MCC);
	setopabs((ADRO *)o4, TABS, cc);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	setopnd(r, 3, (OPND *)o3);
	setopnd(r, 4, (OPND *)o4);
	return r;
}

/* op reg,address(ireg) */
INST *instrdx(BYTE op, BYTE size, BYTE reg, WORD adr, BYTE ireg)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = regopnd(reg);
	o2 = newopnd(MX);
	setopreg(o2, ireg);
	setoprel((ADRO *)o2, TDATA, adr);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

/* op cc,@reg */
INST *instjp(BYTE op, BYTE size, WORD cc, BYTE reg)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = newopnd(MCC);
	setopabs((ADRO *)o1, TABS, cc);
	o2 = newopnd(MIR);
	setopreg(o2, reg);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}

INST *instjr(BYTE op, BYTE size, WORD cc, WORD dist)
{
	INST *r;
	REGO *o1, *o2;

	r = newinst(op, size);
	o1 = newopnd(MCC);
	setopabs((ADRO *)o1, TABS, cc);
	o2 = newopnd(MRA);
	setopabs((ADRO *)o2, TABS, dist);
	setopnd(r, 1, (OPND *)o1);
	setopnd(r, 2, (OPND *)o2);
	return r;
}
