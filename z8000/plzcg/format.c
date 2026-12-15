/*
 * format.c: Format.p (PLZ/SYS): from the instructions to the machine code
 */
#include "plzcg.h"

void putcode(INST *i)
{
	BYTE op, size, n, form;
	OPND *o1 = NULL, *o2 = NULL, *o3 = NULL, *o4 = NULL;
	WORD code;

	initwords();
	while (i != NULL) {
		op = instop(i);
		switch (op) {
		case ILABEL: case ICASE: case ISTMT:
			i = nextinst(i);
			break;
		default:
			size = instsize(i);
			form = getbin(size, op, &code);
			n = opnds(op);
			if (n > 0)
				o1 = operand(i, 1);
			if (n > 1)
				o2 = operand(i, 2);
			if (n > 2)
				o3 = operand(i, 3);
			if (n > 3)
				o4 = operand(i, 4);
			if (form <= 0x0C)
				forms1(op, form, size, code, (REGO *)o1, (ADRO *)o2, o3, o4);
			else if (form <= 0x18 || form == 0x1D)
				forms2(op, form, size, code, (ADRO *)o1, (REGO *)o2, (ADRO *)o3, o4);
			else
				forms3(op, form, size, code, (REGO *)o1, (REGO *)o2, (REGO *)o3, o4);
			i = nextinst(i);
			break;
		}
	}
	flushwords();
}

INST *newinst(BYTE op, BYTE size)
{
	INST *r;
	WORD len;
	BYTE k;

	len = opnds(op) * 2 + 0x0A;
	r = alloc(sizeof *r, len, memmask);
	r->op = op;
	r->size = size;
	r->len = 0;
	r->next = NULL;
	r->prev = NULL;
	for (k = 0; opnds(op) != k; k++)
		r->opnds[k] = NULL;
	return r;
}
