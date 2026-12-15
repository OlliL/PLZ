/*
 * opndcount.c: OpndCount.p (PLZ/SYS): the length of the instructions
 */
#include "plzcg.h"

/* the number of operands by the instruction */
BYTE opcount[46] = {
	2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 1, 0, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2,
	3, 2, 1, 2, 4, 4, 2, 1, 2, 3, 4, 1
};
/* how to count the length, by the instruction */
static BYTE lencode[54] = {
	3, 3, 2, 1, 1, 1, 3, 5, 2, 3, 1, 2, 7, 8, 3, 3, 4, 3, 2, 6, 3, 1, 0x0A, 3, 0x14, 3, 3, 9, 5, 5, 5, 5,
	0x14, 0x0B, 6, 3, 1, 3, 0x0F, 0, 0, 0, 8, 0x0E, 0x0F, 0, 0, 0, 0, 0, 0, 0, 6, 0
};

/* The bytes an operand takes behind the instruction. */
static BYTE extralen(BYTE size, BYTE kind)
{
	BYTE n = 0;

	switch (kind) {
	case MIMM: case MIMMS: case MCC:
		break;
	case MREG: case MIR:
		size = SNONE;
		break;
	case MDA: case MX: case MLAB:
		size = adrsize;
		break;
	case MBA: case MSX:
		size = idxsize;
		break;
	case MBX:
		size = SWORD;
		break;
	default:
		fatal(140);
		break;
	}
	switch (size) {
	case SNONE:
		n = 0;
		break;
	case SBYTE:
		n = 2;
		break;
	case SWORD:
		n = 2;
		break;
	case SLONG:
		n = 4;
		break;
	}
	return n;
}

void setlens(INST *i)
{
	BYTE n = 0;
	OPND *o1, *o2;

	while (i != NULL) {
		if (instop(i) == ISTMS) {
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			n = extralen(instsize(i), opkind((ADRO *)o1)) + 4 + extralen(instsize(i),
			    opkind((ADRO *)o2));
			setlen(i, n);
			i = nextinst(i);
			break;
		}
		instop(i);
		switch (lencode[instop(i)]) {
		case 0:
			n = 0;
			break;
		case 1: case 2: case 0x14:
			o1 = operand(i, 1);
			n = extralen(instsize(i), opkind((ADRO *)o1)) + 2;
			break;
		case 3: case 7:
			o2 = operand(i, 2);
			n = extralen(instsize(i), opkind((ADRO *)o2)) + 2;
			break;
		case 4: case 8: case 9: case 0x0A:
			n = 2;
			break;
		case 5:
			o1 = operand(i, 1);
			n = extralen(instsize(i), opkind((ADRO *)o1)) + 4;
			break;
		case 6:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			n = extralen(instsize(i), opkind((ADRO *)o1)) + 4 + extralen(instsize(i),
			    opkind((ADRO *)o2));
			break;
		case 0x0B:
			o1 = operand(i, 1);
			o2 = operand(i, 2);
			n = extralen(instsize(i), opkind((ADRO *)o1)) + 2 + extralen(instsize(i),
			    opkind((ADRO *)o2));
			break;
		case 0x0E: case 0x0F:
			n = 4;
			break;
		default:
			fatal(144);
			break;
		}
		setlen(i, n);
		i = nextinst(i);
	}
}
