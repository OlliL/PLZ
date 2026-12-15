/*
 * genp3.c: P.GENP3.p (PLZ/SYS): jumps and labels: the jumps to a place not yet known form a chain through the code
 * (the links behind the jump codes)
 */
#include "plzsys.h"

WORD nochain; /* pjqp without a chain */
WORD *pjqp = &nochain; /* the chain that the last jump was added to */
static BYTE caseop[6] = { 0, 3, 2, 0, 0x0E, 0 }; /* the code of a CASE by size */

/* The word at p. */
WORD getw(const BYTE *p)
{
	return p[0] << 8 | p[1];
}

/* w at p. */
void putwat(BYTE *p, WORD w)
{
	p[0] = w >> 8;
	p[1] = (BYTE)w;
}

/* The next jump of a chain and the place of the link. */
WORD chainnext(WORD ref, WORD *posp)
{
	WORD next, pos;

	if (ref == 0 || ref == 0xFFFF) { /* 0xFFFF: codeoff, behind an error */
		next = 0;
		pos = 0;
	} else {
		pos = ref + 2;
		if (codebuf[ref] < 0xA8) {
			if (codebuf[pos] >= 0x80)
				pos += 2;
			else
				pos++;
		}
		next = getw(&codebuf[pos]);
	}
	*posp = pos;
	return next;
}

/* Fills in the jumps of a chain: the distance to adr. */
void fillchain(WORD ref, WORD adr)
{
	WORD w, op, d, at, dist, pos;

	if (nerrors == 0) {
		while (ref != 0) {
			at = getw(&codebuf[ref]);
			d = at & 0x7FF;
			op = at & 0xF800;
			dist = adr - d;
			if (S16(dist) < -0x400 || S16(dist) > 0x3FF) {
				errorp(252);
				break;
			}
			w = (dist & 0x7FF) | op;
			storew(w, &codebuf[ref]);
			ref = chainnext(ref, &pos);
			storew(0x3C * 0x100, &codebuf[pos]);
		}
		uflpos = 0;
	}
}

/* The offset of a jump code in codebuf (behind its prefix). */
WORD codeoff(BYTE *p)
{
	WORD r;

	if (p < codebuf || p >= &codeend)
		return 0xFFFF; /* the code is in lhsbuf, or there is none */
	r = (WORD)(p - codebuf);
	if (*p == 0x3E)
		r++;
	return r;
}

/* The jump over the statements of a CASE to its table. */
WORD casejump(WORD size, WORD *atp)
{
	WORD ref, at = 0;

	if (prev_jp == 1) {
		ref = 0;
	} else {
		if (size >= sizeof caseop) /* not a simple type: reported */
			size = 0;
		store_ext(0x3A, caseop[size], caseop[size], 0);
		putzw(0);
		ref = codeoff(codeptr - 2);
		at = pc;
		prev_jp = 1;
	}
	*atp = at;
	return ref;
}

/* A jump to a known place. */
void jumpback(BYTE op, BYTE size, WORD adr, WORD n)
{
	WORD d, w;
	BYTE b;

	if (prev_jp != 1) {
		d = adr - (pc + 2);
		if (op != 0xF8) {
			if (size == 4) {
				d--;
			} else if (size == 0) {
				if (n < 0x80)
					d -= 2;
				else
					d -= 3;
			}
		}
		if (S16(d) < -0x400 || S16(d) > 0x3FF)
			errorp(252);
		w = d & 0x7FF;
		if (uflpos == 1 && op == 0xF8) {
			fillchain(rand1, adr);
			backup();
			if (prev_jp == 1)
				return;
		}
		b = (BYTE)(w / 0x100) + op;
		if (op != 0xF8 && (size == 4 || size == 0)) {
			store_ext(0x3E, b, op, d);
			putz((BYTE)w);
			if (size == 0)
				putzn(n);
		} else {
			store_ext(0, b, op, d);
			putz((BYTE)w);
		}
		if (op == 0xF8) {
			prev_jp = 1;
			pjqp = &nochain;
		}
	}
}

/* Joins two chains. */
WORD joinchain(WORD a, WORD b)
{
	WORD r = 0, n, pos;

	if (nerrors == 0) {
		if (a == 0) {
			r = b;
		} else {
			r = a;
			n = r;
			do {
				n = chainnext(n, &pos);
			} while (n != 0);
			putwat(&codebuf[pos], b);
		}
	}
	return r;
}

/* A jump to a place not yet known: added to the chain. */
void jumpfwd(BYTE op, BYTE size, WORD *chain, WORD n)
{
	WORD old, d;

	if (prev_jp != 1) {
		if (uflpos == 1 && op == 0xF8) {
			*chain = joinchain(rand1, *chain);
			backup();
			if (prev_jp == 1)
				return;
		}
		if (op == 0xF8)
			size = 2;
		switch (size) {
		case 4:
			d = pc + 3;
			store_ext(0x3E, (BYTE)(d / 0x100) + op, op, 0);
			putz((BYTE)d);
			break;
		case 0:
			if (n < 0x80)
				d = pc + 4;
			else
				d = pc + 5;
			store_ext(0x3E, (BYTE)(d / 0x100) + op, op, 0);
			putz((BYTE)d);
			putzn(n);
			break;
		default:
			d = pc + 2;
			store_ext(0, (BYTE)(d / 0x100) + op, op, 0);
			putz((BYTE)d);
			break;
		}
		old = *chain;
		*chain = codeoff(ptr1);
		store_pseudo(2, old);
		if (op == 0xF8) {
			prev_jp = 1;
			pjqp = chain;
		}
	}
}

/* The jump of a relation of numbers (taken when the relation is false). */
WORD reljump(BYTE rel, BYTE sgn, BYTE size)
{
	WORD r;
	BYTE op = 0, unsop;

	if (sgn == 0)
		unsop = 0x28;
	else
		unsop = 0;
	switch (rel) {
	case NE:
		op = 0xA8;
		unsop = 0;
		break;
	case EQ:
		op = 0xD0;
		unsop = 0;
		break;
	case GE:
		op = 0xC0;
		break;
	case LE:
		op = 0xC8;
		break;
	case GT:
		op = 0xB0;
		break;
	case LT:
		op = 0xB8;
		break;
	default:
		errorp(251);
		break;
	}
	r = 0;
	jumpfwd(op + unsop, size, &r, 0);
	return r;
}

/* The jump of = or <> of structures of n bytes. */
WORD structjump(BYTE rel, BYTE dir, WORD n)
{
	WORD r;
	BYTE op = 0;

	if (dir == 1)
		dir = 0;
	else
		dir = (BYTE)(0x70 - 0x98);
	switch (rel) {
	case NE:
		op = 0x98;
		break;
	case EQ:
		op = 0xA0;
		break;
	default:
		errorp(164);
		break;
	}
	r = 0;
	jumpfwd(op + dir, 0, &r, n);
	return r;
}

/* Turns the condition of a jump around. */
void negjump(WORD ref)
{
	WORD op;

	if (ref != 0 && ref != 0xFFFF && nerrors == 0) {
		op = codebuf[ref] & 0xF8;
		if (op <= 0xF0) {
			if (op >= 0xD8)
				op = 0x1C8 - op;
			else if (op >= 0xA8)
				op = 0x178 - op;
			else if (op >= 0x98)
				op = 0x138 - op;
			else if (op == 0x70)
				op = 0x78;
			else if (op == 0x78)
				op = 0x70;
			else
				errorp(246);
		} else {
			errorp(246);
		}
		codebuf[ref] = (BYTE)op | (codebuf[ref] & 7);
	}
}

/* A label for the jumps of a chain. */
void label(WORD chain)
{
	prev_jp = 0;
	if (opc1 == 0x37 && ((rand1 == 0 && chain == 0) || (rand1 != 0 && chain != 0))) {
		rand1 = joinchain(chain, rand1);
	} else {
		if (opc1 == 0x37 && chain == 0) {
			chain = rand1;
			rand1 = 0;
		}
		store_pseudo(0x37, chain);
	}
}
