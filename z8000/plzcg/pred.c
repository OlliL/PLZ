/*
 * pred.c: Pred.p (PLZ/SYS): conditions of the peephole
 */
#include "plzcg.h"

BYTE samereg(OPND *o1, OPND *o2)
{
	BYTE yes, r1, r2;

	yes = 0;
	switch (opkind((ADRO *)o1)) {
	case MREG: case MIR: case MX: case MSX:
		r1 = opreg((REGO *)o1);
		break;
	case MBA:
		r1 = opbase((RXO *)o1);
		break;
	default:
		return yes;
	}
	switch (opkind((ADRO *)o2)) {
	case MREG: case MIR: case MX: case MSX:
		r2 = opreg((REGO *)o2);
		break;
	case MBA:
		r2 = opbase((RXO *)o2);
		break;
	default:
		return yes;
	}
	if (r1 == r2)
		yes = 1;
	return yes;
}

BYTE opiszero(OPND *o)
{
	BYTE yes, tag, atag;
	WORD n, val;

	yes = 0;
	if (opkind((ADRO *)o) == MIMM) {
		tag = oprel((ADRO *)o, &n);
		if (tag == TNONE || tag == TFRAME) {
			atag = opabs((ADRO *)o, &val);
			if (atag == TNONE || atag == TABS) {
				if ((WORD)(n + val) == 0)
					yes = 1;
				else
					yes = 0;
			}
		}
	}
	return yes;
}

/* 0..15 */
BYTE isnibble(OPND *o)
{
	BYTE yes, tag, atag;
	WORD n, val;

	yes = 0;
	if (opkind((ADRO *)o) == MIMM) {
		tag = oprel((ADRO *)o, &n);
		atag = opabs((ADRO *)o, &val);
		if ((tag == TNONE || tag == TFRAME) && atag == TABS && (WORD)(val +
		    n) < 0x10)
			yes = 1;
	}
	return yes;
}

BYTE is1to16(OPND *o)
{
	BYTE yes, tag, atag;
	WORD n, val;

	yes = 0;
	if (opkind((ADRO *)o) == MIMM) {
		tag = oprel((ADRO *)o, &n);
		atag = opabs((ADRO *)o, &val);
		if ((tag == TNONE || tag == TFRAME) && atag == TABS && (WORD)(val + n) > 0 && (WORD)(val + n)
		    <= 0x10)
			yes = 1;
	}
	return yes;
}

/* -1..-16 */
BYTE isneg16(OPND *o, BYTE size)
{
	BYTE yes = 0, tag, atag;
	WORD n, val;

	if (opkind((ADRO *)o) == MIMM) {
		tag = oprel((ADRO *)o, &n);
		atag = opabs((ADRO *)o, &val);
		if (tag == TNONE && atag == TABS) {
			switch (size) {
			case SBYTE:
				val = -(val | 0xFF00);
				break;
			case SWORD:
				val = -val;
				break;
			case SLONG:
				return yes;
			}
			if (val > 0 && val <= 0x10)
				return 1;
		}
	}
	yes = 0;
	return yes;
}

/* As is1to16, without a look at the kind. */
BYTE valis16(OPND *o)
{
	BYTE yes, tag, atag;
	WORD n, val;

	yes = 0;
	tag = oprel((ADRO *)o, &n);
	atag = opabs((ADRO *)o, &val);
	if ((tag == TNONE || tag == TFRAME) && atag == TABS && (WORD)(val + n) > 0 && (WORD)(val + n) <= 0x10)
		yes = 1;
	return yes;
}
