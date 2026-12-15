/*
 * peepoptim.c: PeepOptim.p (PLZ/SYS): small improvements
 */
#include "plzcg.h"

/* LD r,#0: XOR r,r */
static INST *mkclear(OPND *o, BYTE size)
{
	INST *r = NULL, *i;
	REGO *o2;

	switch (size) {
	case SBYTE: case SWORD:
		r = newinst(IXOR, size);
		break;
	case SLONG:
		r = newinst(IXOR, SWORD);
		break;
	}
	setlen(r, 2);
	setopnd(r, 1, o);
	setopnd(r, 2, o);
	if (size == SLONG) {
		i = newinst(IXOR, SWORD);
		setlen(i, 2);
		o2 = regopnd(opreg((REGO *)o) + 1);
		setopnd(i, 1, (OPND *)o2);
		setopnd(i, 2, (OPND *)o2);
		linkinst(r, i);
	}
	return r;
}

static INST *mkldk(OPND *o1, OPND *o2)
{
	INST *r;

	r = newinst(ILDK, SWORD);
	setlen(r, 2);
	setopnd(r, 1, o1);
	setopnd(r, 2, o2);
	return r;
}

static INST *mkinc(OPND *o1, OPND *o2, BYTE size)
{
	INST *r;

	r = newinst(IINC, size);
	setlen(r, 2);
	setopnd(r, 1, o1);
	setopnd(r, 2, o2);
	return r;
}

static INST *mkdec(OPND *o1, OPND *o2, BYTE size)
{
	INST *r;

	r = newinst(IDEC, size);
	setlen(r, 2);
	setopnd(r, 1, o1);
	setopnd(r, 2, o2);
	return r;
}

static void negate(ADRO *o, BYTE size)
{
	WORD n;

	n = opabsval(o);
	switch (size) {
	case SBYTE:
		n = -(n | 0xFF00);
		break;
	case SWORD:
		n = -n;
		break;
	}
	setopabs(o, TABS, n);
}

/* LD #0: XOR; LD #0..15: LDK; ADD and SUB of 0: gone, of 1..16: INC, DEC; LDA r,n(r): INC. */
void peephole(INST *i)
{
	INST *r;
	OPND *o1, *o2;
	REGO *o3, *o4;
	BYTE size;

	while (i != NULL) {
		r = NULL;
		switch (instop(i)) {
		case ILD:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			if (opkind((ADRO *)o1) == MREG) {
				if (opiszero(o2) == 1)
					r = mkclear(o1, instsize(i));
				else if (isnibble(o2) == 1 && instsize(i) == SWORD)
					r = mkldk(o1, o2);
			}
			break;
		case IADD:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			if (opiszero(o2) == 1) {
				i = remove(i);
			} else {
				size = instsize(i);
				if (size == SBYTE || size == SWORD) {
					if (is1to16(o2) == 1) {
						r = mkinc(o1, o2, size);
					} else if (isneg16(o2, size) == 1) {
						negate((ADRO *)o2, size);
						r = mkdec(o1, o2, size);
					}
				}
			}
			break;
		case ISUB:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			if (opiszero(o2) == 1) {
				i = remove(i);
			} else {
				size = instsize(i);
				if (size == SBYTE || size == SWORD) {
					if (is1to16(o2) == 1) {
						r = mkdec(o1, o2, size);
					} else if (isneg16(o2, size) == 1) {
						negate((ADRO *)o2, size);
						r = mkinc(o1, o2, size);
					}
				}
			}
			break;
		case ILDA:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			if (samereg(o1, o2) == 1 && valis16(o2) == 1) {
				o4 = newopnd(MIMM);
				setopabs((ADRO *)o4, TABS, opabsval((ADRO *)o2));
				if (segment == 1)
					o3 = regopnd(opreg((REGO *)o1) + 1);
				else
					o3 = (REGO *)o1;
				r = mkinc((OPND *)o3, (OPND *)o4, SWORD);
			}
			break;
		}
		if (r != NULL)
			replace(i, r);
		i = nextinst(i);
	}
}
