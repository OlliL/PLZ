/*
 * ifdo.c: ifdo.p of /bin/as (PLZ/SYS), the overlay of pass 1: the structured statements (IF .. CASE .. ELSE .. FI,
 * IF cc THEN .. ELSE .. FI, DO .. OD, EXIT, REPEAT) and the labels of the assembler.
 */
#include "pass1.h"

/* A new label of the assembler (kind %6B, absolute in absolute mode), not placed yet. */
WORD makelabel(void)
{
	WORD n = newsymbol();

	S_KIND(symptr) = 0x6B;
	S_ATTR(symptr) = locmode == 1 ? 1 : 0;
	S_SETVHI(symptr, 0);
	S_SETVLO(symptr, 0);
	return n;
}

/* Places the label n at lc (made even) in the current section. */
void locate(WORD n)
{
	if (n != 0) {
		symptr = symaddr(n);
		S_ATTR(symptr) |= 4;
		S_SETVHI(symptr, sc);
		if ((lc & 1) != 0)
			lc += 1;
		S_SETVLO(symptr, lc);
		S_GRP(symptr) = sectab[sc].g;
	}
}

/* EXIT [FROM label]: a jump to the end of the innermost DO (dolabelid) or of the named one; error %17 when there
   is none. */
void exitstmt(void)
{
	WORD n;

	advance();
	if (tok != 0xB0) {
		n = dolabelid;
		if (n == 0) {
			as_error(0x17);
			return;
		}
	} else {
		advance();
		n = curid;
		advance();
	}
	symptr = symaddr(n);
	for (;;) {
		if (S_KIND(symptr) != 0x6E && S_KIND(symptr) != 0x6C)
			break;
		symptr = symaddr(S_VLO(symptr));
	}
	if (S_KIND(symptr) != 0x6D)
		as_error(0x17);
	else
		jmpdir(S_VHI(symptr), 0);
}

/* REPEAT [FROM label]: a jump to the top of the innermost or the named DO; error %16 when there is none. */
void repeatstmt(void)
{
	WORD n;

	advance();
	if (tok != 0xB0) {
		n = dolabelid;
		if (n == 0) {
			as_error(0x16);
			return;
		}
	} else {
		advance();
		n = curid;
		advance();
	}
	symptr = symaddr(n);
	for (;;) {
		if (S_KIND(symptr) != 0x6E && S_KIND(symptr) != 0x6C)
			break;
		symptr = symaddr(S_VLO(symptr));
	}
	if (S_KIND(symptr) != 0x6D)
		as_error(0x16);
	else
		jmpdir(n, 0);
}

/* IF operand CASE v w THEN .. CASE .. ELSE .. FI: each value is compared with the operand (CPB, CP or CPL by its
   size); a further value of the same CASE jumps to its body on EQ (condcode 6), the last one to the next CASE on NE
   (%0E). Error %20 for a wrong value, %1F without FI. */
static void ifstmt(BYTE op)
{
	WORD cc = cpwid, lelse, lend, lfi;
	BYTE r;
	BYTE save1[128], save2[6];
	BYTE *s98, *s96;

	switch (op) {
	case 0x57: cc = cpbid; break;
	case 0x48: case 0x54: cc = cpwid; break;
	case 0x52: case 0x40: case 0x41: as_error(0x21); break; /* ALIGN = 1; cc unset in the original (not reached) */
	case 0x49: case 0x55: cc = cplid; break;
	default: cc = cpwid;
	}
	s96 = opbufptr;
	s98 = oprptr;
	copy(&opbuffer[0], &save1[0], 128);
	copy(&oprbuf[0], &save2[0], 5);
	lelse = 0;
	lend = 0;
	lfi = makelabel();
	for (;;) {
		switch (tok) {
		case 0xAD: case 0xAE: case 0xA1:
			if (lelse != 0) {
				iputeols();
				jmpdir(lfi, 0);
				locate(lend);
			}
			if (tok != 0xAD)
				goto outer_end;
			lelse = makelabel();
			lend = makelabel();
			advance();
			opbufptr = s96;
			oprptr = s98;
			copy(&save1[0], &opbuffer[0], 128);
			copy(&save2[0], &oprbuf[0], 5);
		}
		if (lend == 0) {
			/* without CASE in front (IF rr4, then a line): the labels as for a CASE (the original jumped to no
			   label, its address from unset memory) */
			lelse = makelabel();
			lend = makelabel();
		}
		r = oper();
		iputeols();
		if (r == 0) {
			as_error(0x20);
			skip2();
			opbufptr = &opbuffer[0];
		} else {
			emitop(cc);
			if (tok != 0xB1) {
				condcode = 6;
				jmpdir(lelse, TRUE);
				opbufptr = s96;
				oprptr = s98;
				continue;
			}
			advance();
		}
		condcode = 0x0E;
		jmpdir(lend, TRUE);
		locate(lelse);
		for (;;) {
			switch (tok) {
			case 0xA1: case 0xA8: case 0x7D:
				goto outer_end;
			case 0xAD: case 0xAE:
				goto outer_next;
			default:
				line();
			}
		}
outer_next:;
	}
outer_end:
	if (tok == 0xAE) {
		advance();
		for (;;) {
			if (tok == 0xA1 || tok == 0xA8 || tok == 0x7D)
				break;
			line();
		}
	} else
		locate(lend);
	if (tok == 0xA1)
		advance();
	else
		as_error(0x1F);
	locate(lfi);
}

/* The THEN .. ELSE .. FI of an IF on a condition code, lend the label of the false branch. */
static void ifelse(WORD lend)
{
	WORD lab = 0;

	resetopbuffer();
	for (;;) {
		if (tok == 0xAE || tok == 0xA1 || tok == 0xA8 || tok == 0x7D)
			break;
		line();
	}
	if (tok == 0xAE) {
		lab = makelabel();
		iputeols();
		jmpdir(lab, 0);
		locate(lend);
		advance();
		for (;;) {
			if (tok == 0xA1 || tok == 0xA8 || tok == 0x7D)
				break;
			line();
		}
		lend = lab;
	}
	if (tok == 0xA1)
		advance();
	else
		as_error(0x1F);
	locate(lend);
}

/* IF: on a condition code (IF cc THEN, error %20 without THEN) or on a register or memory operand (ifstmt); error
   %5A for anything else. */
void ifstart(void)
{
	WORD n;
	BYTE r;

	advance();
	opbufptr = &opbuffer[0];
	oprptr = &oprbuf[0];
	r = oper();
	if (r == 0) {
		as_error(0x6E);
		skip2();
		return;
	}
	switch (lastopr) {
	case 0x57: case 0x48: case 0x54: case 0x49: case 0x55:
		ifstmt(lastopr);
		break;
	case 0x58:
		if (tok != 0xB1)
			as_error(0x20);
		else {
			iputeols();
			advance();
		}
		n = makelabel();
		jmpdir(n, TRUE);
		ifelse(n);
		break;
	default: /* %52 %41 %40 too: ALIGN = 1 */
		as_error(0x5A);
	}
}

/* DO .. OD: the DO label (dolabelid: kind %6D, vlo its top, vhi its end; a label in front of DO names it), a jump
   back at OD, error %15 without OD. */
void dostmt(void)
{
	WORD svlab = dolabelid, pc, lend, ltop;
	BYTE s74, g;

	if (lastlabelid == 0)
		dolabelid = makelabel();
	else {
		dolabelid = lastlabelid;
		lastlabelid = 0;
	}
	ltop = makelabel();
	lend = makelabel();
	symptr = symaddr(dolabelid);
	S_KIND(symptr) = 0x6D;
	S_ATTR(symptr) |= 4;
	S_SETVLO(symptr, ltop);
	S_SETVHI(symptr, lend);
	locate(ltop);
	pc = lc;
	s74 = sc;
	g = sectab[sc].g;
	advance();
	for (;;) {
		if (tok == 0xA3 || tok == 0xA8 || tok == 0x7D) {
			iputeols();
			jmpdir(dolabelid, 0);
			if (lastlabelid != 0)
				lastlabelid = 0;
			if (tok == 0xA3)
				advance();
			else
				as_error(0x15);
			locate(lend);
			symptr = symaddr(dolabelid);
			S_KIND(symptr) = 0x6B;
			S_SETVHI(symptr, s74);
			S_SETVLO(symptr, pc);
			S_GRP(symptr) = g;
			break;
		}
		line();
	}
	dolabelid = svlab;
}
