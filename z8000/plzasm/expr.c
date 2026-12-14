/*
 * expr.c: expr.p of /bin/as (PLZ/SYS), the overlay of pass 1: the expressions: the stacks of the operands, the
 * evaluation of the postfix in opbuffer, the parser (oprexpr, relation, sum, term), offsets in arrays and records
 * (offset).
 *
 * The postfix: %20 a byte, %21 a word, %22 a long constant, %23 a symbol (a word, its index), %45 an offset, %25
 * <<segment>>, the operators by their codes (%85 + %86 - %87 * %88 / %A9 MOD %A4 OR %A5 AND %AB XOR %CE %CF the
 * shifts, %CB negation, %AA NOT, %90 %98 %92 %93 %99 %9A the comparisons); %17 .. %18 enclose an expression that
 * needs a record. The type of an entry of exprstack: 0 a constant, 1 a symbol plus a constant, 2 a symbol (its index
 * on relstack).
 */
#include "pass1.h"

typedef struct {
	WORD v[2]; /* a, b: the value, high word first */
	BYTE c;    /* its type */
} ENT;

BYTE etop = 0xFF;
static ENT exprstack[10];
BYTE extype = 1;
static BYTE *inptr;
static WORD relstack[10];
BYTE sp2 = 0xFF;
static WORD templong1[2];
static WORD templong2[2];
static WORD *l1ptr = templong1;
static WORD *l2ptr = templong2;

/* exprstack[i] and relstack[i]: i is a BYTE, etop - 1 of an empty stack %FE, %FF. The original then reads and
   writes far behind the stacks; here a scratch entry takes it (no such input is known). */
static ENT scratch_ent;
static WORD scratch_rel;
static ENT *ent(BYTE i) { return i < 10 ? &exprstack[i] : &scratch_ent; }
static WORD *rel(BYTE i) { return i < 10 ? &relstack[i] : &scratch_rel; }

/* Pushes a long value on the operand stack exprstack (error %EC and extype 3 when it is full). */
static void exprpush(WORD *p)
{
	if (10 - 1 <= etop && etop != 0xFF) {
		as_error(0xEC);
		extype = 3;
	} else {
		etop += 1;
		ent(etop)->v[0] = p[0];
		ent(etop)->v[1] = p[1];
	}
}

/* Drops the top of exprstack. */
static void pop(void)
{
	etop -= 1;
}

/* Sets the type of the top of exprstack. */
static void markstack(BYTE t)
{
	ent(etop)->c = t;
}

/* Pushes a symbol index on the stack relstack (error %EC and extype 3 when it is full). */
static void push2(WORD w)
{
	if (10 - 1 <= sp2 && sp2 != 0xFF) {
		as_error(0xEC);
		extype = 3;
	} else {
		sp2 += 1;
		*rel(sp2) = w;
	}
}

/* Drops the top of relstack. */
static void pop2(void)
{
	sp2 -= 1;
}

/* Whether the two symbols on top of relstack are defined in the same section (their difference is a constant);
   when they lie in different jump groups (grp) the jumps of that section are resolved first (jumpopt). */
static BYTE samesect(void)
{
	BYTE s1, s2, g1, g2;
	WORD p = symaddr(*rel(sp2));

	if ((S_ATTR(p) & 4) == 0)
		return 0;
	s1 = (BYTE)S_VHI(p);
	g1 = S_GRP(p);
	p = symaddr(*rel((BYTE)(sp2 - 1)));
	if ((S_ATTR(p) & 4) == 0)
		return 0;
	s2 = (BYTE)S_VHI(p);
	g2 = S_GRP(p);
	if (s1 != s2)
		return 0;
	if (g1 != g2)
		jumpopt(s1);
	return TRUE;
}

/* res := x op y (longmath.c); the comparisons give -1 or 0; an unknown operator 0 (and a shift by 0: lshr does not
   write its result). */
static void execop(BYTE op, WORD *x, WORD *y, WORD *res)
{
	WORD t[2];
	WORD *p = t;

	p[0] = 0;
	p[1] = 0;
	switch (op) {
	case 0xCB: lneg(y, p); break;
	case 0xAA: lnot(y, p); break;
	case 0x87: lmul(x, y, p); break;
	case 0x88: as_ldiv(x, y, p); break;
	case 0xA9: lmod(x, y, p); break;
	case 0xCF: lshr(x, y, p); break;
	case 0xCE: lshl(x, y, p); break;
	case 0xA5: land(x, y, p); break;
	case 0x85: ladd(x, y, p); break;
	case 0x86: lsub(x, y, p); break;
	case 0xA4: lor(x, y, p); break;
	case 0xAB: lxor(x, y, p); break;
	case 0x93: p[1] = lgt(x, y); p[0] = p[1]; break;
	case 0x92: p[1] = llt(x, y); p[0] = p[1]; break;
	case 0x9A: p[1] = lge(x, y); p[0] = p[1]; break;
	case 0x99: p[1] = lle(x, y); p[0] = p[1]; break;
	case 0x90: p[1] = leq(x, y); p[0] = p[1]; break;
	case 0x98: p[1] = lne(x, y); p[0] = p[1]; break;
	}
	res[0] = p[0];
	res[1] = p[1];
}

/* The address (vlo) of the symbol relstack[i] as a long into res. */
static void getsymval(WORD *res, BYTE i)
{
	WORD p = symaddr(*rel(i));

	res[0] = 0;
	res[1] = S_VLO(p);
}

/* the comparisons and the difference */
static int isdiffop(BYTE op)
{
	switch (op) {
	case 0x86: case 0x93: case 0x92: case 0x9A: case 0x99: case 0x90: case 0x98:
		return 1;
	}
	return 0;
}

/* the operators a relocatable value takes a constant with */
static int isaddop(BYTE op)
{
	switch (op) {
	case 0x85: case 0x86: case 0xCB: case 0xAA:
		return 1;
	}
	return 0;
}

/* Applies the operator at inptr when the right operand is a symbol (type 2): a difference or comparison of two
   symbols of the same section gives a constant; anything else makes the expression invalid (extype 3). */
static void topisrel(void)
{
	if (*inptr == 0xCB || *inptr == 0xAA) {
		extype = 3;
		return;
	}
	switch (ent((BYTE)(etop - 1))->c) {
	case 2:
		if (!isdiffop(*inptr)) {
			extype = 3;
			break;
		}
		if (samesect() == 0) {
			extype = 3;
			return;
		}
		getsymval(l2ptr, sp2);
		getsymval(l1ptr, (BYTE)(sp2 - 1));
		execop(*inptr, l1ptr, l2ptr, l1ptr);
		pop2();
		pop2();
		pop();
		pop();
		if (sp2 == 0xFF)
			extype = 1;
		exprpush(l1ptr);
		markstack(0);
		inptr++;
		break;
	case 0:
		if (*inptr != 0x85) {
			extype = 3;
			return;
		}
		execop(*inptr, ent((BYTE)(etop - 1))->v, ent(etop)->v, l1ptr);
		pop();
		pop();
		exprpush(l1ptr);
		markstack(1);
		inptr++;
		break;
	case 1:
		if (!isdiffop(*inptr)) {
			extype = 3;
			break;
		}
		if (samesect() == 0) {
			extype = 3;
			return;
		}
		getsymval(l1ptr, (BYTE)(sp2 - 1));
		execop(0x85, l1ptr, ent((BYTE)(etop - 1))->v, l1ptr);
		getsymval(l2ptr, sp2);
		execop(*inptr, l1ptr, l2ptr, l1ptr);
		pop2();
		pop2();
		pop();
		pop();
		if (sp2 == 0xFF)
			extype = 1;
		exprpush(l1ptr);
		markstack(0);
		inptr++;
		break;
	}
}

/* Applies the operator at inptr when the right operand is a constant (type 0): unary operators, constant op
   constant, symbol or relocatable plus or minus a constant (type 1). */
static void topisnum(void)
{
	if (*inptr == 0xCB || *inptr == 0xAA) {
		execop(*inptr, ent(etop)->v, ent(etop)->v, l1ptr);
		pop();
		exprpush(l1ptr);
		inptr++;
		return;
	}
	switch (ent((BYTE)(etop - 1))->c) {
	case 2: case 1:
		if (!isaddop(*inptr)) {
			extype = 3;
			break;
		}
		execop(*inptr, ent((BYTE)(etop - 1))->v, ent(etop)->v, l1ptr);
		pop();
		pop();
		exprpush(l1ptr);
		markstack(1);
		inptr++;
		break;
	case 0:
		execop(*inptr, ent((BYTE)(etop - 1))->v, ent(etop)->v, l1ptr);
		pop();
		pop();
		exprpush(l1ptr);
		inptr++;
		break;
	}
}

/* Applies the operator at inptr when the right operand is relocatable (type 1): only differences and comparisons
   within one section, as topisrel. */
static void topisnumx(void)
{
	if (*inptr == 0xCB || *inptr == 0xAA) {
		extype = 3;
		return;
	}
	switch (ent((BYTE)(etop - 1))->c) {
	case 2:
		if (!isdiffop(*inptr)) {
			extype = 3;
			break;
		}
		if (samesect() == 0) {
			extype = 3;
			return;
		}
		getsymval(l2ptr, sp2);
		execop(0x85, l2ptr, ent(etop)->v, l2ptr);
		getsymval(l1ptr, (BYTE)(sp2 - 1));
		execop(*inptr, l1ptr, l2ptr, l1ptr);
		pop2();
		pop2();
		pop();
		pop();
		if (sp2 == 0xFF)
			extype = 1;
		exprpush(l1ptr);
		markstack(0);
		inptr++;
		break;
	case 0:
		if (*inptr != 0x85) {
			extype = 3;
			return;
		}
		execop(*inptr, ent((BYTE)(etop - 1))->v, ent(etop)->v, l1ptr);
		pop();
		pop();
		exprpush(l1ptr);
		markstack(1);
		inptr++;
		break;
	case 1:
		if (!isdiffop(*inptr)) {
			extype = 3;
			break;
		}
		if (samesect() == 0) {
			extype = 3;
			return;
		}
		getsymval(l1ptr, (BYTE)(sp2 - 1));
		execop(0x85, l1ptr, ent((BYTE)(etop - 1))->v, l1ptr);
		getsymval(l2ptr, sp2);
		execop(0x85, l2ptr, ent(etop)->v, l2ptr);
		execop(*inptr, l1ptr, l2ptr, l1ptr);
		pop2();
		pop2();
		pop();
		pop();
		if (sp2 == 0xFF)
			extype = 1;
		exprpush(l1ptr);
		markstack(0);
		inptr++;
		break;
	}
}

/* One step of evalexpr: TRUE at the end of the expression (%18 or opbufptr), else the reduction by the type of the
   top of exprstack. */
static BYTE reduce(void)
{
	if (*inptr == 0x18 || inptr == opbufptr)
		return TRUE;
	switch (ent(etop)->c) {
	case 2: topisrel(); break;
	case 0: topisnum(); break;
	case 1: topisnumx(); break;
	}
	return 0;
}

/* Computes the postfix expression from inptr on with its stacks: %20 byte, %21 word, %22 long constants, %23 a
   symbol (aliases followed; a constant, a field offset, a label: its address when placed, else pushed as a symbol),
   %25 and %45 give up (extype %FF). extype: 1 a constant, 2 relocatable, 3 invalid, 4 empty, %FF not computable in
   pass 1. */
static void evalexpr(void)
{
	WORD n, p, v[2];

	etop = 0xFF;
	sp2 = 0xFF;
	extype = 4;
	if (*inptr == 0x17)
		inptr++;
	for (;;) {
		switch (*inptr) {
		case 0x45: case 0x25:
			extype = 0xFF;
			return;
		case 0x21:
			inptr++;
			templong1[0] = 0;
			templong1[1] = (WORD)(256 * *inptr);
			inptr++;
			templong1[1] = (WORD)(templong1[1] + *inptr);
			exprpush(templong1);
			markstack(0);
			if (extype == 4)
				extype = 1;
			inptr++;
			break;
		case 0x20:
			inptr++;
			templong1[0] = 0;
			templong1[1] = *inptr;
			exprpush(templong1);
			markstack(0);
			if (extype == 4)
				extype = 1;
			inptr++;
			break;
		case 0x22:
			inptr++;
			templong1[0] = (WORD)(256 * *inptr);
			inptr++;
			templong1[0] = (WORD)(templong1[0] + *inptr);
			inptr++;
			templong1[1] = (WORD)(256 * *inptr);
			inptr++;
			templong1[1] = (WORD)(templong1[1] + *inptr);
			exprpush(templong1);
			markstack(0);
			if (extype == 4)
				extype = 1;
			inptr++;
			break;
		case 0x23:
			inptr++;
			n = (WORD)(256 * *inptr);
			inptr++;
			n = (WORD)(n + *inptr);
			p = symaddr(n);
			if ((S_ATTR(p) & 4) == 0)
				extype = 0xFF;
			for (;;) {
				switch (S_KIND(p)) {
				case 0x6F: case 0x71: case 0x6C: case 0x6E: case 0x6D: case 0x70: case 0x72:
					n = S_VLO(p);
					p = symaddr(S_VLO(p));
					continue;
				}
				break;
			}
			switch (S_KIND(p)) {
			case 0x66:
				v[0] = S_VHI(p);
				v[1] = S_VLO(p);
				exprpush(v);
				markstack(0);
				if (extype == 4)
					extype = 1;
				break;
			case 0x69: case 0x6A:
				p = symaddr(S_VHI(p));
				templong1[0] = 0;
				templong1[1] = S_VLO(p);
				exprpush(templong1);
				markstack(0);
				if (extype == 4)
					extype = 1;
				break;
			case 0x6B:
				if ((S_ATTR(p) & 1) != 0) {
					jumpopt((BYTE)S_VHI(p));
					p = symaddr(n);
					templong1[0] = 0;
					templong1[1] = S_VLO(p);
					exprpush(templong1);
					markstack(0);
					if (extype == 4)
						extype = 1;
				} else {
					push2(n);
					templong1[0] = 0;
					templong1[1] = 0;
					exprpush(templong1);
					markstack(2);
					if (extype != 0xFF)
						extype = 2;
				}
				break;
			}
			inptr++;
			break;
		default:
			if (reduce() != 0 || extype == 4 || extype == 3)
				return;
		}
		if (inptr == opbufptr)
			return;
	}
}

/* Parses a term: primaries joined by * / MOD AND and the shifts, the operators written behind their operands. */
static BYTE term(void)
{
	BYTE r = primary(), op;

	if (r != 0) {
		for (;;) {
			op = tok;
			switch (op) {
			case 0x87: case 0x88: case 0xA9: case 0xA5: case 0xCE: case 0xCF:
				advance();
				r = primary();
				putb(op);
				oprexprflag = TRUE;
				continue;
			}
			break;
		}
	}
	return r;
}

/* Parses a sum: terms joined by + - OR XOR. */
static BYTE sum(void)
{
	BYTE r = term(), op;

	if (r != 0) {
		for (;;) {
			op = tok;
			switch (op) {
			case 0x85: case 0x86: case 0xA4: case 0xAB:
				advance();
				r = term();
				putb(op);
				oprexprflag = TRUE;
				continue;
			}
			break;
		}
	}
	return r;
}

/* Parses a relation: sums joined by the comparisons. */
BYTE relation(void)
{
	BYTE r = sum(), op;

	if (r != 0) {
		for (;;) {
			op = tok;
			switch (op) {
			case 0x90: case 0x98: case 0x93: case 0x92: case 0x9A: case 0x99:
				advance();
				r = sum();
				putb(op);
				oprexprflag = TRUE;
				continue;
			}
			break;
		}
	}
	return r;
}

/* Parses an expression; a leading %D8 or %D9 (segment or offset of an address, segmented only: else warning %AA) is
   written in front of its own %17. */
BYTE oprexpr(void)
{
	if (tok == 0xD8 || tok == 0xD9) {
		if (segmode != 0xFF)
			eolerror(0xAA);
		opbufptr = lastopbufptr;
		putb(tok);
		lastopbufptr = opbufptr;
		putb(0x17);
		advance();
	}
	return relation();
}

/* Parses an expression into opbuffer from opbufptr on and computes it: 1 and the value in res when it is a
   constant, else %FF. */
static BYTE evaluate(WORD *res)
{
	BYTE r;

	inptr = opbufptr;
	r = oprexpr();
	if (r != 0) {
		evalexpr();
		if (extype == 1) {
			res[0] = ent(etop)->v[0];
			res[1] = ent(etop)->v[1];
			r = extype;
		} else
			r = 0xFF;
	} else
		r = 0xFF;
	return r;
}

/* evaluate from the start of opbuffer. */
BYTE constexpr(WORD *res)
{
	opbufptr = &opbuffer[0];
	return evaluate(res);
}

/* evaluate behind the bytes already in opbuffer and removes the expression again. */
BYTE speconstexpr(WORD *res)
{
	BYTE *save = opbufptr, r;

	r = evaluate(res);
	opbufptr = save;
	return r;
}

/* Parses an operand expression into opbuffer (enclosed in %17 .. %18 when it needs a record): ok (TRUE: a symbol
   plus a constant), the symbol and the constant hi:lo. UNSET: sym when no single symbol is left, hi and lo when
   the expression is invalid or not parsed: results of the original never written (its callers' variables keep
   what they had); here they are left as the caller passed them. */
BYTE operand3(WORD *sym, WORD *hi, WORD *lo)
{
	BYTE ok;

	opbufptr = &opbuffer[0];
	lastopbufptr = opbufptr;
	putb(0x17);
	inptr = opbufptr;
	oprexprflag = 0;
	ok = oprexpr();
	if (ok != 0) {
		evalexpr();
		if (extype != 3) {
			if (sp2 == 0) {
				*sym = *rel(sp2);
				ok = TRUE;
			}
			if (etop == 0) {
				*hi = ent(etop)->v[0];
				*lo = ent(etop)->v[1];
			} else {
				*hi = 0;
				*lo = 0;
			}
		} else
			ok = 0;
	}
	if (oprexprflag == 0xFF) {
		putb(0x18);
		oprexprflag = 0;
	} else
		deloprbyte();
	return ok;
}

/* The offset of [index, ...] behind a name of the array type t (index times size per dimension; error %67 when t is
   not an array, %72 when an index is not a constant), and of the selectors behind it. */
WORD offset(WORD t)
{
	WORD v[2] = {0, 0}, p, size, r = 0;
	BYTE ok;

	if (t < 0xF2) {
		as_error(0x67);
		return r;
	}
	p = symaddr(t);
	for (;;) {
		if (S_KIND(p) != 0x78)
			break;
		p = symaddr(S_VLO(p));
	}
	if (S_KIND(p) != 0x76) {
		as_error(0x67);
		return r;
	}
	size = getsize(S_VHI(p), 0);
	p = symaddr(S_VLO(p));
	advance();
	for (;;) {
		ok = speconstexpr(v);
		if (ok == 0xFF) {
			as_error(0x72);
			break;
		}
		if (S_VLO(p) == 0) {
			if (tok != 0x8C) {
				as_error(0x72);
				break;
			}
			r = (WORD)(r + v[1] * size);
			break;
		}
		p = symaddr(S_VLO(p));
		r = (WORD)(r + S_VHI(p) * v[1] * size);
	}
	advance();
	if (tok == 0x8D)
		r = (WORD)(r + field());
	else if (tok == 0x8B) {
		p = symaddr(t);
		r = (WORD)(r + offset(S_VHI(p)));
	}
	return r;
}
