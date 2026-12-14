/*
 * recur.c: recur.p of /bin/as (PLZ/SYS), the overlay of pass 1: local blocks (localdelete, locals), fields and
 * SIZEOF, the primaries of an expression.
 */
#include "pass1.h"

/* At the end of a local block: every local name (the list lastlocal, linked by vhi) is taken out of the hashtab
   (its slot freed) and the outer symbol of that name, hidden while the block was open, is visible again. */
void localdelete(void)
{
	WORD found, h;
	BYTE len;

	for (;;) {
		if (lastlocal == 0)
			break;
		symptr = symaddr(lastlocal);
		lastlocal = S_VHI(symptr);
		/* A nameless symbol (a name declared twice, mchecksame) is in no slot of the hashtab (the original: error
		   %FF). */
		if ((S_LEN(symptr) & 0x7F) == 0)
			continue;
		len = (BYTE)((S_LEN(symptr) & 0x7F) + 1);
		copy(S_LENP(symptr), tokstr, len);
		found = find(tokstr, &h);
		if (found == 0)
			as_error(0xFF);
		hashtab[h] = 1;
		sameflag = 0;
		found = find(tokstr, &h);
		sameflag = TRUE;
		if (found != 0) {
			symptr = symaddr(hashtab[h]);
			S_ATTR(symptr) &= 0xBF;
		}
	}
}

/* The LOCAL declarations of a procedure (in the data section; localdecl set while they are read). */
void locals(void)
{
	if (tok == 0xB7) {
		datasect(1);
		lastlocal = 0;
		localdecl = TRUE;
		for (;;) {
			advance();
			decls();
			if (tok != 0xB7)
				break;
		}
		localdecl = 0;
	}
}

/* Calls dostmt (a procedure of its own in the original). */
void dob3f8(void)
{
	dostmt();
}

/* Parses .field (or [index]) behind a record name: the offset of the field (and of the fields and elements behind
   it); error %66 when no field name follows, the offset 0 (the original returns an unset word of its stack frame). */
WORD field(void)
{
	WORD t, r;

	advance();
	if (tok != 0x69 && tok != 0x6A) {
		as_error(0x66);
		return 0;
	}
	symptr = symaddr(curid);
	symptr = symaddr(S_VHI(symptr));
	r = S_VLO(symptr);
	t = S_VHI(symptr);
	advance();
	if (tok == 0x8D)
		r = (WORD)(r + field());
	else if (tok == 0x8B)
		r = (WORD)(r + offset(t));
	return r;
}

/* The size of the type of the name t with the selectors behind it (.field, [index]), for SIZEOF. */
static WORD typeof_(WORD t)
{
	WORD p;
	BYTE f = 0, ind = 0;

	p = symaddr(t);
	if (S_KIND(p) == 0x78)
		ind = TRUE;
	for (;;) {
		if (nexttok == 0x8D) {
			f = 0;
			ind = 0;
			advance();
			advance();
			for (;;) {
				if (nexttok != 0x8D)
					break;
				advance();
				advance();
			}
			p = symaddr(curid);
			t = S_VHI(p);
		} else {
			if (nexttok != 0x8B)
				break;
			for (;;) {
				advance();
				if (tok == 0x8C)
					break;
			}
			if (f == 0xFF) {
				p = symaddr(t);
				if (ind != 0) {
					t = S_VLO(p);
					ind = 0;
				} else {
					if (S_KIND(p) == 0x78)
						p = symaddr(S_VLO(p));
					t = S_VHI(p);
				}
			}
			f = TRUE;
		}
	}
	p = symaddr(t);
	if (ind != 0)
		return getsize(S_VLO(p), f);
	if (S_KIND(p) == 0x78)
		p = symaddr(S_VLO(p));
	return getsize(S_VHI(p), f);
}

/* SIZEOF: the size of a type, a variable, BYTE (1), WORD (2), LONG (4) as a long constant; of a label the postfix of
   the size of its procedure (%CA). Warning %65 when the operand has no size. */
static BYTE sizeop(void)
{
	WORD n = 0, p;

	advance();
	switch (typ) {
	case 0x52: case 0x53:
		switch (tok) {
		case 0x6F: case 0x71: case 0x70: case 0x72:
			n = typeof_(curid);
			break;
		case 0x78:
			if (nexttok == 0x8D || nexttok == 0x8B)
				n = typeof_(curid);
			else {
				p = symaddr(curid);
				n = S_VHI(p);
			}
			break;
		default:
			eolerror(0x65);
		}
		break;
	case 0x50:
		switch (tok) {
		case 0xAC: n = 1; break;
		case 0xB3: n = 2; break;
		case 0xD5: n = 4; break;
		default: eolerror(0x65);
		}
		break;
	case 0x54:
		putb(0x22);
		putw(0);
		putw(curid);
		putb(0xCA);
		advance();
		oprexprflag = TRUE;
		if (tok == 0x8D || tok == 0x8B)
			eolerror(0x65);
		return 1;
	default:
		eolerror(0x65);
	}
	advance();
	putb(0x22);
	putw(0);
	putw(n);
	return 1;
}

/* Parses a primary into opbuffer: + - NOT (%CB %AA), SIZEOF, $ (a new label here), ( relation ), <<segment>>offset
   (%25, segmented), a number or string (%20 %21 %22), a name (%23; an array or record selector adds %45 and the
   offset; the name is marked used, attr %20). Returns 0 when the token cannot start a primary. */
BYTE primary(void)
{
	BYTE r = 1;
	WORD n = curid, off, q, t;
	WORD v[2] = {0, 0};

	switch (typ) {
	case 0x50:
		switch (tok) {
		case 0x85:
			advance();
			r = primary();
			break;
		case 0x86:
			advance();
			r = primary();
			putb(0xCB);
			oprexprflag = TRUE;
			break;
		case 0xAA:
			advance();
			r = primary();
			putb(0xAA);
			oprexprflag = TRUE;
			break;
		case 0xCA:
			r = sizeop();
			break;
		case 0x94:
			advance();
			q = makelabel();
			locate(q);
			putb(0x23);
			putw(q);
			break;
		case 0x89:
			advance();
			r = relation();
			if (tok != 0x8A)
				as_error(0x28);
			else
				advance();
			break;
		case 0x9B:
			if (segmode == 0)
				eolerror(0xAA);
			putb(0x25);
			advance();
			r = speconstexpr(v);
			if (r == 0xFF) {
				eolerror(0x70);
				putb(0xFF);
			} else {
				if (v[0] != 0 || v[1] > 0x7F)
					eolerror(0x78);
				putb((BYTE)v[1]);
			}
			if (tok != 0x9C)
				eolerror(0xAC);
			else
				advance();
			r = speconstexpr(v);
			if (r == 0xFF) {
				eolerror(0x70);
				putw(0xFF);
			} else {
				if (v[0] != 0)
					eolerror(0x79);
				putw(v[1]);
			}
			break;
		default:
			r = 0;
		}
		break;
	case 0x51:
		switch (tok) {
		case 0x67: case 0x68:
			if (tvalhi != 0) {
				putb(0x22);
				putw(tvalhi);
				putw(slocation);
			} else if (slocation > 0xFF) {
				putb(0x21);
				putw(slocation);
			} else {
				putb(0x20);
				putb((BYTE)slocation);
			}
			break;
		case 0x69: case 0x6A: case 0x66:
			putb(0x23);
			putw(n);
			break;
		}
		advance();
		break;
	case 0x52: case 0x54:
		if (nexttok == 0x91)
			r = 0;
		else {
			symptr = symaddr(curid);
			t = S_VHI(symptr);
			if (typ == 0x54)
				S_KIND(symptr) = 0x6B;
			switch (S_KIND(symptr)) {
			case 0x6F: case 0x71:
				symptr = symaddr(S_VLO(symptr));
			}
			S_ATTR(symptr) |= 0x20;
			advance();
			if (tok == 0x8D || tok == 0x8B) {
				if (tok == 0x8B)
					off = offset(t);
				else
					off = field();
				putb(0x45);
				putw(off);
			}
			putb(0x23);
			putw(n);
		}
		break;
	default:
		r = 0;
	}
	return r;
}
