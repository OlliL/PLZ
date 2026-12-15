/*
 * desc.c: Desc.p (PLZ/SYS): the descriptor of an operand: mode (M...), size, base and index register, address
 * (tag, off) and constant (atag, val); mem 1: the value is in the memory there, 0: the address itself is the value
 */
#include "plzcg.h"

static DESC descs[25]; /* the descriptors; the list of the free ones starts in element 0 */

/* next is %FFFF in a descriptor that is in use. */
static void dcheck(DESC *o)
{
	if (o->next != 0xFFFF && o->next != 0)
		fatal(71);
}

BYTE dmode(DESC *o)
{
	dcheck(o);
	return o->mode;
}

BYTE dsize(DESC *o)
{
	dcheck(o);
	return o->size;
}

BYTE dmem(DESC *o)
{
	dcheck(o);
	return o->mem;
}

BYTE dtag(DESC *o)
{
	dcheck(o);
	return o->tag;
}

WORD doff(DESC *o)
{
	dcheck(o);
	if (o->tag != TNONE)
		return o->off;
	else
		return 0;
}

WORD dbase(DESC *o)
{
	dcheck(o);
	switch (o->mode) {
	case MIR: case MBA: case MBX: case MSTK:
		return o->base;
	default:
		return 0;
	}
}

WORD dreg(DESC *o)
{
	dcheck(o);
	if (o->mode == MREG)
		return o->reg;
	else
		return 0;
}

WORD dindex(DESC *o)
{
	dcheck(o);
	if (o->mode == MX || o->mode == MBX)
		return o->reg;
	else
		return 0;
}

BYTE datag(DESC *o)
{
	dcheck(o);
	return o->atag;
}

WORD dval(DESC *o)
{
	dcheck(o);
	if (o->atag == TABS || o->atag == TLAB)
		return o->val;
	else
		return 0;
}

void setmode(DESC *o, BYTE mode)
{
	dcheck(o);
	switch (mode) {
	case MIMM: case MDA: case MCC:
		o->reg = 0;
		o->base = 0;
		break;
	case MIR:
		o->reg = 0;
		o->tag = TNONE;
		o->atag = TNONE;
		break;
	case MX:
		o->base = 0;
		break;
	case MBA:
		o->reg = 0;
		break;
	case MBX:
		break;
	}
	o->mode = mode;
}

void setsize(DESC *o, BYTE size)
{
	dcheck(o);
	o->size = size;
}

void setmem(DESC *o, BYTE mem)
{
	dcheck(o);
	o->mem = mem;
}

void settag(DESC *o, BYTE tag, WORD off)
{
	dcheck(o);
	o->tag = tag;
	o->off = off;
}

void setreg(DESC *o, WORD reg)
{
	dcheck(o);
	o->reg = reg;
}

void setbase(DESC *o, WORD reg)
{
	dcheck(o);
	o->base = reg;
}

void setindex(DESC *o, WORD reg)
{
	dcheck(o);
	o->reg = reg;
}

void setatag(DESC *o, BYTE tag)
{
	dcheck(o);
	o->atag = tag;
}

void setval(DESC *o, WORD val)
{
	dcheck(o);
	switch (o->mode) {
	case MIMM: case MBA: case MDA: case MX: case MCC: case MBX:
		o->atag = TABS;
		o->val = val;
		break;
	case MIR:
		o->mode = MBA;
		o->tag = TNONE;
		o->atag = TABS;
		o->val = val;
		break;
	case MLAB:
		o->atag = TLAB;
		o->val = val;
		break;
	default:
		fatal(72);
		break;
	}
}

void addval(DESC *o, WORD val)
{
	dcheck(o);
	switch (o->mode) {
	case MIMM: case MBA: case MDA: case MX: case MBX:
		break;
	case MIR:
		o->mode = MBA;
		o->atag = TNONE;
		o->tag = TNONE;
		break;
	default:
		fatal(73);
		break;
	}
	if (o->atag != TNONE) {
		o->val += val;
	} else if (val != 0) {
		o->atag = TABS;
		o->val = val;
	}
}

void initdesc(void)
{
	DESC *o;

	o = descs;
	for (;;) {
		if (o == &descs[0x18]) {
			o->next = 0;
			break;
		}
		o->next = (WORD)(o + 1 - descs);
		o++;
	}
}

DESC *newdesc(BYTE mode, BYTE size)
{
	DESC *r;

	if (descs[0].next == 0)
		fatal(70);
	r = &descs[descs[0].next];
	descs[0].next = r->next;
	r->mem = 0;
	r->mode = mode;
	r->size = size;
	r->base = 0;
	r->reg = 0;
	r->tag = TNONE;
	r->atag = TNONE;
	r->next = 0xFFFF;
	return r;
}

void freedesc(DESC *o)
{
	if (o != NULL && o->next == 0xFFFF) {
		o->next = descs[0].next;
		descs[0].next = (WORD)(o - descs);
	}
}
