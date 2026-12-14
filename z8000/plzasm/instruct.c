/*
 * instruct.c: instruct.p of /bin/as (PLZ/SYS), the overlay of pass 1: a line of the source (line: a label, a
 * directive, an instruction) and an instruction with its operands (oper, operand, address, makemode), its form
 * looked up in optab by the classes of the operands (matchop, findop, emitop).
 *
 * The tables (tables.s): optab entries of 4 bytes (a word, the first form, the class), opcls pairs of operand
 * classes (a form each, %FF continues with the next form), clsnm two codes per class (what an operand of the class
 * may be), sizetable the length of the code per class.
 */
#include "pass1.h"

#define TB(a) tables_image[(WORD)(a) - TABLES_BASE]
#define OPT_FORM(r) TB(A_optab + 4 * (WORD)(r) + 2)
#define OPT_CL(r) TB(A_optab + 4 * (WORD)(r) + 3)
#define OPCLS(i, j) TB(A_opcls + 2 * (WORD)(i) + (j))
#define CLSNM(c, k) TB(A_clsnm + 2 * (WORD)(c) + (k))
#define SIZETABLE(c) TB(A_sizetable + (WORD)(c))

BYTE opdirect;
BYTE shortseg;
BYTE xbyte;
BYTE xbflag;
BYTE opkind;

/* Whether the operand classes in oprbuf match the form i of optab (opcls: two classes per form, %FF continues with
   the next form; clsnm: the codes a class accepts). Sets opdirect when the form has a direct address (class 5 or
   6). */
static BYTE matchop(BYTE i)
{
	BYTE j = 0, k, n = 0, c;

	opdirect = 0;
	for (;;) {
		if (j >= 2)
			break;
		k = 0;
		for (;;) {
			c = OPCLS(i, j);
			if (c == 0xFF) {
				i += 1;
				j = 0;
				goto next;
			}
			if (c == 5 || c == 6)
				opdirect = TRUE;
			if (oprbuf[n] == CLSNM(c, k)) {
				j += 1;
				n += 1;
				goto next;
			}
			k += 1;
			if (k >= 2)
				return 0;
		}
next:;
	}
	return oprbuf[n] == 0 ? 1 : 0;
}

/* The optab entry of the instruction t whose form matches the operands (its entries: vlo the first, vhi the
   count); 0 when none. */
static WORD findop(WORD t)
{
	WORD p = symaddr(t), i, base_, count, r;

	for (;;) {
		if (oprptr > endopr)
			break;
		*oprptr = 0;
		oprptr++;
	}
	base_ = S_VLO(p);
	count = S_VHI(p); /* RET_BYTE, a local of findop */
	i = 0;
	for (;;) {
		if (i >= count) {
			r = 0;
			break;
		}
		r = (WORD)(base_ + i);
		if (matchop(OPT_FORM(r)) == 1)
			break;
		i += 1;
	}
	return r;
}

/* Writes the instruction t: the length of its class (2 more for a direct address when segmented, not for a short
   segment address), the extra byte (xbyte) when it has one, the address record and record %16 with the optab
   index, then opbuffer. Error %5B and a dummy of 4 bytes when no form matches. */
void emitop(WORD t)
{
	WORD ix = findop(t), len;
	BYTE cl;

	lc = alignpc(lc, 0x74);
	cl = OPT_CL(ix);
	len = SIZETABLE(cl);
	if (segmode == 0xFF && opdirect == 0xFF && shortseg == 0 && cl != 0x51 && cl != 0x52)
		len += 2;
	if (ix == 0) {
		as_error(0x5B);
		opbufptr = &opbuffer[0];
		advpc(4);
		outcw(0x16, ix);
	} else {
		if (xbflag == 0xFF) {
			putb(0x20);
			putb(xbyte);
			xbflag = 0;
		}
		advpc(len);
		outcw(0x16, ix);
		iputopr();
	}
}

/* Defines the label of the line (the current token) at lc in the current section; an alias is followed, an
   undefined name becomes a label (kind %6B). Labels on the same place are chained (lastlabelid: kind %6E). Error
   %63 for a name that cannot be a label. */
void deflabel(void)
{
	WORD n = curid, p = symaddr(n);
	BYTE m;

	for (;;) {
		switch (S_KIND(p)) {
		case 0x6D: case 0x6E:
			iputeols();
			as_error(0x63);
			return;
		case 0x6C:
			n = S_VLO(p);
			p = symaddr(n);
			continue;
		case 0x79:
			S_KIND(p) = 0x6B;
			break;
		default:
			n = mchecksame(n, 0x80);
			p = symaddr(n);
			if (S_KIND(p) == 0x79)
				S_KIND(p) = 0x6B;
		}
		break;
	}
	if (lastlabelid != 0) {
		p = symaddr(lastlabelid);
		S_KIND(p) = 0x6E;
		S_SETVLO(p, n);
	}
	p = symaddr(n);
	S_SETVHI(p, sc);
	S_SETVLO(p, lc);
	S_GRP(p) = sectab[sc].g;
	S_ATTR(p) = S_ATTR(p) | 4 | locmode;
	m = 0x10 | 8;
	if ((S_ATTR(p) & m) == 0)
		S_ATTR(p) |= 0x80;
	lastlabelid = n;
}

/* A list of flags (kind %65) ORed into one byte (%20 and the byte into opbuffer). Its test for a repeated flag is
   `BYTE slocation AND FALSE AND f <> 0`: never true (no error %5C). */
static void makemode(void)
{
	BYTE f = 0;

	for (;;) {
		f = (BYTE)slocation | f;
		advance();
		if (tok != 0x65)
			break;
	}
	putb(0x20);
	putb(f);
}

/* An operand behind # (an immediate value, %44): <<seg>>value (%48, segmented only, else warning %AA), %D3 %D4 (the
   high or low half), else an expression. */
static BYTE operand(void)
{
	BYTE r = 1;

	advance();
	switch (tok) {
	case 0x95:
		if (segmode != 0xFF)
			eolerror(0xAA);
		putb(0x48);
		shortseg = TRUE;
		advance();
		r = oprexpr();
		if (tok != 0x95)
			eolerror(0xAB);
		else
			advance();
		break;
	case 0xD3: case 0xD4:
		opbufptr = lastopbufptr;
		putb(tok);
		lastopbufptr = opbufptr;
		putb(0x17);
		advance();
		r = oprexpr();
		break;
	default:
		r = oprexpr();
	}
	if (r != 0)
		putc2(0x44);
	return r;
}

/* An address operand behind a register name: reg(index) or reg(#disp) (%46 %45), else the register itself (%48
   %49 segmented, %54 %55 not). */
static BYTE address(void)
{
	BYTE r = 1;

	pname(0);
	advance();
	if (tok == 0x89 && (nexttok == 0x54 || nexttok == 0x8E)) {
		if (segmode == 0xFF && opkind != 0x55)
			eolerror(0x5C);
		deloprbyte();
		lastopbufptr = opbufptr;
		putb(0x17);
		advance();
		if (tok == 0x54) {
			pname(0xFF);
			advance();
			putc2(0x46);
		} else {
			advance();
			r = oprexpr();
			if (r != 0)
				putc2(0x45);
		}
		if (tok != 0x8A)
			as_error(0x28);
		else
			advance();
	} else if (segmode == 0xFF)
		putc2(opkind == 0x54 ? 0x48 : 0x49);
	else
		putc2(opkind == 0x54 ? 0x54 : 0x55);
	return r;
}

/* One operand into oprbuf (its class) and opbuffer (its value): # immediate, register pairs and flags, @ indirect,
   condition codes (condcode), registers, an expression or a direct address (%52), addr(reg) (%43). Returns 0 when
   the operand is wrong. */
BYTE oper(void)
{
	BYTE r = 1, f;

	lastopbufptr = opbufptr;
	putb(0x17);
	oprexprflag = 0;
	opkind = tok;
	switch (tok) {
	case 0x8E:
		r = operand();
		break;
	case 0x64:
		putc2(opkind);
		f = (BYTE)slocation;
		for (;;) {
			advance();
			if (tok != 0x64)
				break;
			f = (BYTE)slocation | f;
		}
		putb(0x20);
		putb(f);
		break;
	case 0x65:
		putc2(opkind);
		makemode();
		break;
	case 0x8F:
		advance();
		if (segmode == 0xFF) {
			if (tok == 0x54)
				putc2(0x47);
			else if (tok == 0x55)
				putc2(0x41);
			else
				as_error(0x5C);
			pname(0xFF);
			advance();
		} else if (tok == 0x54) {
			putc2(0x41);
			pname(0xFF);
			advance();
		} else
			as_error(0x5C); /* ALIGN = 1: @RRn and @address only for ALIGN = 0 */
		break;
	case 0x58: case 0x5D: case 0x59: case 0x5B: case 0x61: case 0x62: case 0x63: case 0x5F: case 0x60:
		condcode = sflags;
		putc2(opkind);
		pname(0);
		advance();
		break;
	case 0x54: case 0x55:
		r = address();
		break;
	case 0x56: case 0x57:
		putc2(opkind);
		pname(0);
		advance();
		break;
	case 0x51: case 0x52: case 0x53:
		r = 0;
		break;
	default:
		if (tok == 0x95) {
			if (segmode == 0)
				eolerror(0xAA);
			shortseg = TRUE;
			putb(0x48);
			advance();
		}
		r = oprexpr();
		if (r != 0) {
			if (shortseg == 0xFF) {
				if (tok != 0x95)
					as_error(0xAB);
				else
					advance();
			}
			if (tok == 0x89 && nexttok == 0x54) {
				if (oprexprflag == 0xFF) {
					putb(0x18);
					oprexprflag = 0;
				} else
					deloprbyte();
				advance();
				pname(0xFF);
				putc2(0x43);
				advance();
				if (tok != 0x8A) {
					as_error(0x28);
					r = 0;
				} else
					advance();
				return r;
			}
			putc2(0x52);
		}
	}
	if (oprexprflag == 0xFF) {
		putb(0x18);
		oprexprflag = 0;
	} else
		deloprbyte();
	return r;
}

/* An instruction: its operands (sflags is their number; kind %5E has an extra byte in grp), then emitop. */
static void asminstruction(void)
{
	BYTE n;
	WORD t, p;

	opbufptr = &opbuffer[0];
	oprptr = &oprbuf[0];
	n = sflags;
	t = curid;
	if (tok == 0x5E) {
		p = symaddr(curid);
		xbyte = S_GRP(p);
		xbflag = TRUE;
	}
	advance();
	shortseg = 0;
	for (;;) {
		if (n == 0)
			break;
		n -= 1;
		if (oper() == 0)
			break;
	}
	emitop(t);
}

/* One line of the source: a label (name:), DO, IF, EXIT, REPEAT, JPR/CALLR (jmpop), an instruction, a directive, a
   data line (BVAL, WVAL, LVAL); warning %5B for anything else. seencode after the first. */
void line(void)
{
	if (nexttok == 0x91) {
		deflabel();
		labelscan();
		return;
	}
	if (tok != 0xA2) {
		iputeols();
		lastlabelid = 0;
	}
	switch (tok) {
	case 0xA2: dob3f8(); break;
	case 0xA0: ifstart(); break;
	case 0xAF: exitstmt(); break;
	case 0xBB: repeatstmt(); break;
	case 0xA8: return;
	case 0xDA: case 0xDB: jmpop(tok); break;
	case 0x51: case 0x5E: asminstruction(); break;
	case 0x53: directive(); break;
	case 0x52: datastmt(); break;
	default:
		eolerror(0x5B);
		advance();
	}
	if (seencode == 0)
		seencode = TRUE;
}
