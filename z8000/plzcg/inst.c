/*
 * inst.c: Inst.p (PLZ/SYS): the records of the instructions and their operands; the kind (M...) says which record
 * an operand is
 */
#include "plzcg.h"

/* the operands of the 16 registers */
static REGO regs[16] = {
	{ 2, 0 }, { 2, 1 }, { 2, 2 }, { 2, 3 }, { 2, 4 }, { 2, 5 }, { 2, 6 }, { 2, 7 }, { 2, 8 }, { 2, 9 },
	{ 2, 0x0A }, { 2, 0x0B }, { 2, 0x0C }, { 2, 0x0D }, { 2, 0x0E }, { 2, 0x0F }
};

BYTE instop(INST *i)
{
	return i->op;
}

BYTE instsize(INST *i)
{
	return i->size;
}

BYTE instlen(INST *i)
{
	return i->len;
}

INST *nextinst(INST *i)
{
	return i->next;
}

/* From 1. */
OPND *operand(INST *i, BYTE k)
{
	if (opnds(i->op) >= k)
		return i->opnds[(BYTE)(k - 1)];
	else
		return NULL;
}

void setlen(INST *i, BYTE len)
{
	i->len = len;
}

void setopnd(INST *i, BYTE k, OPND *o)
{
	if (opnds(i->op) >= k)
		i->opnds[(BYTE)(k - 1)] = o;
}

REGO *regopnd(BYTE reg)
{
	return &regs[reg];
}

REGO *newopnd(BYTE kind)
{
	REGO *o, *pr;
	IDXO *pi;
	ADRO *pa;
	RXO *px;

	switch (kind) {
	case MIR:
		pr = alloc(sizeof *pr, 2, SWORD);
		pr->reg = 0;
		o = pr;
		break;
	case MIMM: case MDA: case MRA: case MLAB: case MCC: case MIMMS:
		pa = alloc(sizeof *pa, 8, SWORD);
		pa->tag = TNONE;
		pa->atag = TNONE;
		o = (REGO *)pa;
		break;
	case MX: case MSX: case MBA:
		pi = alloc(sizeof *pi, 10, SWORD);
		pi->reg = 0;
		pi->tag = TNONE;
		pi->atag = TNONE;
		o = (REGO *)pi;
		break;
	case MBX:
		px = alloc(sizeof *px, 3, SWORD);
		px->index = 0;
		px->base = 0;
		o = (REGO *)px;
		break;
	default:
		o = NULL;
		break;
	}
	o->kind = kind;
	return o;
}

BYTE opkind(ADRO *o)
{
	return o->kind;
}

BYTE opreg(REGO *o)
{
	REGO *pr;
	IDXO *pi;
	RXO *px;

	switch (o->kind) {
	case MREG: case MIR:
		pr = o;
		return pr->reg;
	case MX: case MSX:
		pi = (IDXO *)o;
		return pi->reg;
	case MBX:
		px = (RXO *)o;
		return px->index;
	default:
		return 0;
	}
}

BYTE opbase(RXO *o)
{
	RXO *px;
	IDXO *pi;

	switch (o->kind) {
	case MBX:
		px = o;
		return px->base;
	case MBA:
		pi = (IDXO *)o;
		return pi->reg;
	default:
		return 0;
	}
}

/* The part that is relocated. */
BYTE oprel(ADRO *o, WORD *offp)
{
	BYTE tag;
	WORD off;
	ADRO *pa;
	IDXO *pi;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB:
		pa = o;
		tag = pa->tag;
		if (tag != TNONE)
			off = pa->off;
		else
			off = 0;
		break;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		tag = pi->tag;
		if (tag != TNONE)
			off = pi->off;
		else
			off = 0;
		break;
	default:
		tag = TNONE;
		off = 0;
		break;
	}
	*offp = off;
	return tag;
}

WORD oprelof(ADRO *o)
{
	ADRO *pa;
	IDXO *pi;
	BYTE tag;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB:
		pa = o;
		tag = pa->tag;
		if (tag != TNONE)
			return pa->off;
		else
			return 0;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		tag = pi->tag;
		if (tag != TNONE)
			return pi->off;
		else
			return 0;
	default:
		return 0;
	}
}

/* The constant part. */
BYTE opabs(ADRO *o, WORD *valp)
{
	BYTE tag;
	WORD val;
	ADRO *pa;
	IDXO *pi;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB: case MCC: case MIMMS:
		pa = o;
		tag = pa->atag;
		if (tag != TNONE)
			val = pa->val;
		else
			val = 0;
		break;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		tag = pi->atag;
		if (tag != TNONE)
			val = pi->val;
		else
			val = 0;
		break;
	default:
		tag = TNONE;
		val = 0;
		break;
	}
	*valp = val;
	return tag;
}

WORD opabsval(ADRO *o)
{
	ADRO *pa;
	IDXO *pi;
	BYTE tag;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB: case MCC: case MIMMS:
		pa = o;
		tag = pa->atag;
		if (tag != TNONE)
			return pa->val;
		else
			return 0;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		tag = pi->atag;
		if (tag != TNONE)
			return pi->val;
		else
			return 0;
	default:
		return 0;
	}
}

void setkind(REGO *o, BYTE kind)
{
	o->kind = kind;
}

void setopreg(REGO *o, BYTE reg)
{
	REGO *pr;
	IDXO *pi;
	RXO *px;

	switch (o->kind) {
	case MIR:
		pr = o;
		pr->reg = reg;
		break;
	case MX: case MSX:
		pi = (IDXO *)o;
		pi->reg = reg;
		break;
	case MBX:
		px = (RXO *)o;
		px->index = reg;
		break;
	}
}

void setopbas(RXO *o, BYTE reg)
{
	RXO *px;
	IDXO *pi;

	switch (o->kind) {
	case MBX:
		px = o;
		px->base = reg;
		break;
	case MBA:
		pi = (IDXO *)o;
		pi->reg = reg;
		break;
	}
}

void setoprel(ADRO *o, BYTE tag, WORD off)
{
	ADRO *pa;
	IDXO *pi;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB:
		pa = o;
		pa->tag = tag;
		pa->off = off;
		break;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		pi->tag = tag;
		pi->off = off;
		break;
	}
}

void setopabs(ADRO *o, BYTE tag, WORD val)
{
	ADRO *pa;
	IDXO *pi;

	switch (o->kind) {
	case MIMM: case MDA: case MRA: case MLAB: case MCC: case MIMMS:
		pa = o;
		pa->atag = tag;
		pa->val = val;
		break;
	case MX: case MSX: case MBA:
		pi = (IDXO *)o;
		pi->atag = tag;
		pi->val = val;
		break;
	}
}

static WORD tabsize(BYTE size, WORD n)
{
	WORD len = 0;

	switch (size) {
	case SBYTE:
		len = 4 * n;
		break;
	case SWORD:
		len = 4 * n;
		break;
	case SLONG:
		len = n * 6;
		break;
	}
	return len;
}

REGO *newtable(BYTE size, WORD n)
{
	return alloc((n + 1) * sizeof(TRIP), tabsize(size, n), SWORD);
}

BW *tableof(BW *o)
{
	return o;
}

/* The instruction i replaced by those of list. */
void replace(INST *i, INST *list)
{
	INST *before, *after;

	before = i->prev;
	after = i->next;
	before->next = list;
	list->prev = before;
	while (list->next != NULL)
		list = list->next;
	list->next = after;
	after->prev = list;
}

/* r: the one before it. */
INST *remove(INST *i)
{
	INST *r, *after;

	r = i->prev;
	after = i->next;
	r->next = after;
	after->prev = r;
	return r;
}

void linkinst(INST *i, INST *next)
{
	i->next = next;
	next->prev = i;
}
