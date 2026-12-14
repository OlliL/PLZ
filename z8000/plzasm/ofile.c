/*
 * ofile.c: ofile.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the encoding of an instruction: its word built from bit
 * fields (collectbits, collectopcode; outputcheck puts a full word out), the operands by their kind, the forms of
 * optab and the formats (x5b8c), the code of a line (translateinstr).
 */
#include "pass2.h"

static BYTE x6176;
static WORD x6178;      /* the instruction word being built */
static BYTE x617a;      /* the current format byte */
static WORD x617c;      /* a REC (dmem) */
static BYTE x617e;      /* the operand number, then the place in the format row */
static WORD opcodtabptr; /* the optab entry (its index) */

/* An error of the output: the codes 8 %54 %E2 %E3 %E4 as they are, the others as %FD. */
void ofilerr(BYTE c)
{
	switch (c) {
	case 8: case 0x54: case 0xE2: case 0xE3: case 0xE4:
		saverror(c);
		break;
	default:
		saverror(0xFD);
	}
}

/* An error of the format (%FF): the word is given up. */
static void formaterror(void)
{
	instrerrflg = TRUE;
	saverror(0xFF);
	bitcount = 0x0F;
}

static void ifilerror(void) __attribute__((unused));
/* An error in the intermediate file (%FE; not called). */
static void ifilerror(void)
{
	instrerrflg = TRUE;
	saverror(0xFE);
}

/* A wrong operand (%5C). */
static void operror(void)
{
	instrerrflg = TRUE;
	saverror(0x5C);
}

/* n bits of v into the word at bitcount. */
static void collectbits(WORD v, BYTE n)
{
	if ((BYTE)(n - 1) > bitcount)
		formaterror();
	else {
		v = shift(v, (INTEGER)(bitcount - (n - 1)));
		x6178 |= v;
		bitcount = (BYTE)(bitcount - n);
	}
	x6178 = outputcheck(x6178);
}

/* A byte (k 1: the high or the low half; with BVAL the byte itself to the object) or a nibble (k 2) of v into the
   word. */
void collectopcode(WORD v, BYTE k)
{
	switch (k) {
	case 1:
		if (bvalflg == TRUE) {
			oputldbyte(0x32, 0, (BYTE)v);
			putlistbyte(0x32, (BYTE)v);
			return;
		}
		v &= 0xFF;
		if (bitcount == 0x0F)
			v = shift(v, 8);
		else if (bitcount != 7)
			formaterror();
		x6178 |= v;
		bitcount -= 8;
		break;
	case 2:
		v = shift(v & 0xF, S16(bitcount - 3));
		switch (bitcount) {
		case 0x0F: case 0x0B: case 7: case 3:
			break;
		default:
			formaterror();
		}
		x6178 |= v;
		bitcount -= 4;
		break;
	}
	x6178 = outputcheck(x6178);
}

/* The operand k as a nibble (error %78 when it does not fit). */
static void getnibfield(BYTE k)
{
	WORD v;

	switch (R_KIND(OFFP(k))) {
	case 0x32: case 0x34: case 0x36:
		break;
	default:
		operror();
	}
	v = R_F4(OFFP(k));
	if ((v & 0xFFF0) != 0) {
		instrerrflg = TRUE;
		saverror(0x78);
		v = 0;
	}
	collectopcode(v, 2);
}

/* Error %78 unless a is 0 or m. */
static void rangecheck(WORD a, WORD m)
{
	if (a != 0 && (a ^ m) != 0) {
		instrerrflg = TRUE;
		saverror(0x78);
	}
}

/* A byte value of q (its high byte 0 or %FF). */
static void p4aa0(WORD q)
{
	rangecheck(shiftr(R_F4(q), 8), 0xFF);
}

/* Whether the operand of type a, kind b, part c fits the class d (%20 byte, %21 word, %22 long, %25 address);
   else the error and a filler. */
static BYTE p4ad2(BYTE a, BYTE b, BYTE c, BYTE d)
{
	BYTE ok = TRUE;

	switch (d) {
	case 0x20:
		if ((a != 0x3D || c == TRUE) && b != 0x3A) {
			saverror(0x5D);
			instrerrflg = TRUE;
			oputldbyte(0x32, 0xFF, 0xFF);
			putlistbyte(0x32, 0xFF);
			ok = 0;
		}
		break;
	case 0x21:
		if (a == 0x3C && c == TRUE && b != 0x3A) {
			saverror(0x5D);
			instrerrflg = TRUE;
			putlistword(0x34, 0xFFFF);
			oputldword(0x34, 0xFF, 0xFFFF);
			ok = 0;
		}
		break;
	case 0x22:
		if ((a != 0x3C && a != 0x38) || c != TRUE) {
			operror();
			putlistlong(0x36, 0xFFFF, 0xFFFF);
			oputldlong(0x36, 0, 0xFFFF, 0xFFFF);
			ok = 0;
		}
		break;
	case 0x25:
		if (c != TRUE) { /* ok stays TRUE: the address goes out behind the filler too */
			operror();
			putlistlong(0x36, 0xFFFF, 0xFFFF);
			oputsaddr(1, 0xFF, 0xFFFF);
		}
		break;
	}
	return ok;
}

/* An external of q (m %80: short). */
static void p4c1a(WORD q, BYTE m)
{
	x6176 = m | 0x23;
	switch (R_BC(q)) {
	case 0x4A: x6176 |= 0x40; break;
	case 0x49: x6176 |= 0x10; break;
	}
	oputexref(x6176, R_F8(q), R_F4(q));
}

/* A segmented address or value of the operand k for the class cl. */
static void p4ca2(BYTE k, BYTE cl)
{
	WORD a, v;
	BYTE s;

	x617c = OFFP(k);
	if (p4ad2(operandtype[k], R_KIND(x617c), R_BC(x617c), cl) == 0)
		return;
	v = R_F4(x617c);
	s = R_B6(x617c);
	switch (operandtype[k]) {
	case 0x3B:
		if (R_KIND(x617c) == 0x36) {
			oputldlong(0x36, 0, R_F2(x617c), v);
			putlistlong(0x36, R_F2(x617c), v);
		} else
			operror();
		break;
	case 0x3C:
		a = (WORD)(s * 256 | 0x8000);
		switch (R_KIND(x617c)) {
		case 0x23:
			p4c1a(x617c, 0);
			switch (cl) {
			case 0x20: putlistbyte(0x23, (BYTE)R_F8(x617c)); break;
			case 0x21: putlistword(0x23, R_F8(x617c)); break;
			case 0x22: case 0x25:
				putlistword(0x34, 0);
				putlistword(0x23, R_F8(x617c));
				break;
			}
			break;
		case 0x35:
			switch (R_BC(x617c)) {
			case 0x4A:
				oputsaddr(2, s, 0);
				putlistword(0x24, a);
				break;
			case 0x49:
				oputsaddr(4, s, v);
				putlistword(0x35, v);
				break;
			default:
				oputsaddr(0, s, v);
				putlistword(0x24, a);
				putlistword(0x35, v);
			}
			break;
		case 0x34: case 0x38:
			switch (R_BC(x617c)) {
			case 0x4A:
				oputsaddr(3, s, 0);
				putlistword(0x24, a);
				break;
			case 0x49:
				oputsaddr(5, 0, v);
				putlistword(0x34, v);
				break;
			case 0xFF:
				oputsaddr(1, s, v);
				putlistword(0x24, a);
				putlistword(0x34, v);
				break;
			default:
				ofilerr(0x11);
			}
			break;
		case 0x36:
			if (R_BC(x617c) != TRUE)
				operror();
			else {
				oputldlong(0x36, 0, a, v);
				putlistword(0x34, a);
				putlistword(0x34, v);
			}
			break;
		case 0x3A:
			switch (cl) {
			case 0x20:
				rangecheck(shiftr(v, 7), 0x1FF);
				if (instrerrflg != 0)
					saverror(0x5E);
				collectopcode(v, 1);
				break;
			case 0x21:
				oputldword(0x34, 0, v);
				putlistword(0x34, v);
				break;
			default:
				operror();
			}
			break;
		}
		break;
	case 0x3D:
		switch (R_KIND(x617c)) {
		case 0x23:
			p4c1a(x617c, 0x80);
			putlistword(0x23, R_F8(x617c));
			break;
		case 0x35:
			switch (R_BC(x617c)) {
			case 0x4A:
				oputsaddr(8, s, 0);
				putlistbyte(0x24, s);
				break;
			case 0x49:
				oputsaddr(0x0A, 0, v);
				putlistbyte(0x33, (BYTE)v);
				break;
			default:
				oputsaddr(6, s, v);
				putlistbyte(0x24, s);
				putlistbyte(0x33, (BYTE)v);
			}
			break;
		case 0x34: case 0x38:
			/* the original tests the kind here, not the part (bc): only the last branch is reached */
			switch (R_KIND(x617c)) {
			case 0x4A:
				oputsaddr(9, s, 0);
				putlistbyte(0x24, s);
				break;
			case 0x49:
				oputsaddr(0x0B, 0, v);
				putlistbyte(0x32, (BYTE)v);
				break;
			case 0xFF:
				oputsaddr(7, s, v);
				putlistbyte(0x24, s);
				putlistbyte(0x32, (BYTE)v);
				break;
			default:
				ofilerr(0x12);
			}
			break;
		case 0x36: case 0x66:
			if (R_BC(x617c) != TRUE)
				operror();
			else {
				oputsaddr(7, s, v);
				putlistbyte(0x32, s);
				putlistbyte(0x32, (BYTE)v);
			}
			break;
		case 0x3A:
			operror();
			break;
		}
		break;
	}
}

/* A byte operand k (BVAL, the byte fields): a constant, a distance, else not absolute. */
void p518c(BYTE k)
{
	if (operandtype[k] != 0x3B) {
		if (segmode == TRUE)
			p4ca2(k, 0x20);
		else
			operror();
		return;
	}
	x617c = OFFP(k);
	switch (R_KIND(x617c)) {
	case 0x32: case 0x34: case 0x36:
		p4aa0(x617c);
		collectopcode(R_F4(x617c), 1);
		break;
	case 0x3A:
		rangecheck(shiftr(R_F4(x617c), 7), 0x1FF);
		if (instrerrflg == TRUE)
			saverror(0x5E);
		collectopcode(R_F4(x617c), 1);
		break;
	default:
		getnonabsolutebyte(x617c);
	}
}

/* A word operand k (WVAL, the word fields). */
void getwordfield(BYTE k)
{
	if (operandtype[k] != 0x3B) {
		if (segmode == TRUE)
			p4ca2(k, 0x21);
		else
			operror();
		return;
	}
	x617c = OFFP(k);
	if (R_BC(x617c) != TRUE) {
		operror();
		return;
	}
	switch (R_KIND(x617c)) {
	case 0x3A: case 0x32: case 0x36: R_KIND(x617c) = 0x34; break;
	case 0x33: R_KIND(x617c) = 0x35; break;
	}
	switch (R_KIND(x617c)) {
	case 0x34: case 0x35:
		oputldword(R_KIND(x617c), R_B6(x617c), R_F4(x617c));
		putlistword(R_KIND(x617c), R_F4(x617c));
		break;
	case 0x23:
		oputexref(0x23, R_F8(x617c), R_F4(x617c));
		putlistword(0x23, R_F8(x617c));
		break;
	default:
		operror();
	}
}

/* A long operand k (LVAL, the long fields); after an error %FFFF:%FFFF. UNSET: m when the operand is not plain
   (the original: a byte of the frame, read after an error of p4ca2 for the mark of the listing): measured (corpus
   expr_seg_ss) it is no mark, the value is listed with one blank behind it; here 0. */
void p5398(BYTE k)
{
	WORD hi, lo;
	BYTE m = 0;

	x617c = OFFP(k);
	if (operandtype[k] != 0x3B) {
		if (segmode == TRUE)
			p4ca2(k, 0x22);
		else
			operror();
	} else if (R_BC(x617c) != TRUE)
		operror();
	else {
		hi = 0;
		lo = R_F4(x617c);
		m = 0x36;
		switch (R_KIND(x617c)) {
		case 0x35: case 0x33:
			m = 0x37;
			R_KIND(x617c) = 0x37;
			break;
		case 0x34: case 0x32:
			R_KIND(x617c) = 0x36;
			break;
		case 0x36:
			hi = R_F2(x617c);
			break;
		case 0x23:
			hi = R_F8(x617c);
			break;
		default:
			operror();
			R_KIND(x617c) = 0x36;
			hi = 0xFFFF;
			lo = 0xFFFF;
			instrerrflg = 0;
		}
		oputldlong(R_KIND(x617c), R_B6(x617c), hi, lo);
		putlistlong(m, hi, lo);
	}
	if (instrerrflg == TRUE) {
		instrerrflg = 0;
		oputldlong(0x36, 0, 0xFFFF, 0xFFFF);
		putlistlong(m, 0xFFFF, 0xFFFF);
	}
}

/* An address operand (format %23 %24 %25): a word, segmented the address. */
static void p54f8(void)
{
	BYTE n = (BYTE)(x617a - 0x23);

	if (segmode == 0)
		getwordfield(n);
	else
		p4ca2(n, 0x25);
}

/* The fields of the condition codes, flags and the special forms. */
static void p552e(void)
{
	WORD v;
	BYTE nb;

	if (x617a == 0x3A) {
		collectbits(0, 2);
		return;
	}
	if (x617a == 0x4B) {
		collectbits(R_F4(OFFP(0)) & 3, 2);
		return;
	}
	switch (x617a) {
	case 0x0D: v = 2; nb = 2; break;
	case 0x0E: v = 4; nb = 2; break;
	case 0x14: case 0x15:
		v = x617a == 0x15 ? shiftr(R_F4(OFFP(0)), 4) & 0xF : R_F4(OFFP(0)) & 0xF;
		nb = 2;
		break;
	case 0x43: v = 0x8E; nb = 1; break;
	case 0x44: v = 0x8F; nb = 1; break;
	case 0x45: v = 0x0F; nb = 1; break;
	case 0x46: v = 0x4F; nb = 1; break;
	case 0x47: v = 4; nb = 2; break;
	case 0x48: v = 8; nb = 2; break;
	case 0x49: v = 0; nb = 2; break;
	case 0x4A: v = 0x0C; nb = 2; break;
	default:
		formaterror();
		return;
	}
	collectopcode(v, nb);
}

/* One field of the format (x617a). */
static void p5664(void)
{
	WORD lim = 0, a, b;

	switch (x617a) {
	case 0x0F: case 0x10: case 0x11: case 0x12: case 0x13:
		getnibfield((BYTE)(x617a - 15));
		return;
	case 0x42:
		x617a = (BYTE)(x617a - 0x42 + 1);
		if ((R_F4(OFFP(x617a)) & 0xFF) > 7) {
			instrerrflg = TRUE;
			saverror(0x5D);
		}
		getnibfield(x617a);
		return;
	case 0x40: case 0x41:
		x617a = (BYTE)(x617a - 0x40 + 1);
		if (R_F4(OFFP(x617a)) > 7) {
			instrerrflg = TRUE;
			saverror(0x5D);
		}
		getnibfield(x617a);
		return;
	case 0x16: case 0x17: case 0x18:
		x617a = (BYTE)(x617a - (0x16 - 1));
		R_SETF4(OFFP(x617a), R_F4(OFFP(x617a)) - 1);
		getnibfield(x617a);
		return;
	case 0x19: case 0x1A:
		x617a = (BYTE)(x617a - (0x19 - 2));
		R_SETF4(OFFP(x617a), R_F4(OFFP(x617a)) * 5);
		R_SETF4(OFFP(x617a), R_F4(OFFP(x617a)) - 1);
		getnibfield(x617a);
		return;
	case 0x0A: collectopcode(0, 2); return;
	case 0x0B: collectopcode(15, 2); return;
	case 0x0C: collectopcode(14, 2); return;
	case 0x1B: collectopcode(0, 1); return;
	case 0x1C: collectopcode(0xFF, 1); return;
	case 0x1D: case 0x1E: case 0x1F:
		x617a = (BYTE)(x617a - 0x1D);
		p518c(x617a);
		return;
	case 0x20: case 0x21: case 0x22:
		if (bitcount != 0x0F)
			formaterror();
		x617a = (BYTE)(x617a - 0x20);
		getwordfield(x617a);
		return;
	case 0x23: case 0x24: case 0x25:
		p54f8();
		return;
	case 0x27: case 0x28:
		x617a = (BYTE)(x617a - 0x26);
		p5398(x617a);
		return;
	case 0x38: collectbits(0, 1); return;
	case 0x39: collectbits(1, 1); return;
	case 0x3F:
		oputldword(0x34, 0, 1);
		putlistword(0x34, 1);
		return;
	}
	a = R_F4(OFFP(0));
	b = R_F4(OFFP(1));
	switch (x617a) {
	case 0x29:
		rangecheck(shiftr(a, 11), 0x1F);
		if (instrerrflg == TRUE)
			saverror(0x5E);
		collectopcode(shiftr(a, 8), 2);
		collectopcode(a, 1);
		break;
	case 0x2A: collectbits(~a & 3, 2); break;
	case 0x2B: collectbits(a & 7, 3); break;
	case 0x2C: collectbits(a & 0x1FF, 9); break;
	case 0x2D: collectbits(b & 7, 3); break;
	case 0x2E: case 0x2F: case 0x30: case 0x35: case 0x36: case 0x37:
		switch (x617a) {
		case 0x2E: case 0x35: lim = 8; break;
		case 0x2F: case 0x36: lim = 0x10; break;
		case 0x30: case 0x37: lim = 0x20; break;
		}
		if (b > lim) { /* b < 0: never, b is a WORD */
			instrerrflg = TRUE;
			saverror(0x5D);
		}
		if (x617a >= 0x35)
			b = (WORD)(0 - b);
		oputldword(0x34, 0, b);
		putlistword(0x34, b);
		break;
	case 0x34: collectbits((WORD)(0 - b) & 7, 3); break;
	case 0x31:
		if ((b & 0xFF80) != 0) {
			instrerrflg = TRUE;
			saverror(0x5E);
		}
		collectbits(b & 0x7F, 7);
		break;
	case 0x32: collectbits(b & 0x7FFF, 0x0F); break;
	case 0x33:
		b -= 1;
		if ((b & 0xFFFE) != 0) {
			instrerrflg = TRUE;
			saverror(0x5D);
		}
		collectbits(b, 1);
		break;
	case 0x3B: collectbits(a | b, 4); break;
	case 0x3C: collectbits(a | b | R_F4(OFFP(2)), 4); break;
	case 0x3D: collectbits(a | b | R_F4(OFFP(2)) | R_F4(OFFP(3)), 4); break;
	case 0x3E: collectbits(~(a | b) & 3, 2); break;
	default: p552e();
	}
}

/* The instruction of the optab entry opcodtabptr by the rows of its format (x5b8c[cl]). */
static void assembleinstr(void)
{
	WORD opw;
	INTEGER sh;
	BYTE f;

	x617e = 0;
	x6178 = 0;
	opw = OPT_A(opcodtabptr);
	f = OPT_CL(opcodtabptr);
	for (;;) {
		x617a = x5b8c[5 * (WORD)f + x617e];
		switch (x617a) {
		case 0:
			return;
		case 0xFF:
			f += 1;
			x617e = 0xFF;
			break;
		case 9:
			if (bitcount != 0x0F)
				formaterror();
			bitcount = 0xFF;
			x6178 = outputcheck(opw);
			break;
		case 1: collectopcode(shiftr(opw, 8), 1); break;
		case 2: case 3:
			sh = x617a == 2 ? 0x0C : 4;
			collectopcode(shiftr(opw, sh), 2);
			break;
		case 4: collectopcode(opw, 2); break;
		case 5: collectbits(shiftr(opw, 7) & 1, 1); break;
		case 6: collectbits(shiftr(opw, 3) & 1, 1); break;
		case 7: collectbits(shiftr(opw, 6) & 3, 2); break;
		case 8: collectbits(shiftr(opw, 9) & 0x7F, 7); break;
		default: p5664();
		}
		x617e += 1;
		if (x617e == 5)
			return;
	}
}

/* x / 2 as plzcg compiles an INTEGER divided by 2: `sra r,#1`, rounded down (-19 / 2 is -10; C rounds to 0) */
static INTEGER half(INTEGER x)
{
	return x >= 0 ? (INTEGER)(x / 2) : (INTEGER)(-((1 - x) / 2));
}

/* The code of the instruction ix (0: a dummy %FFFF %FFFF after an error of pass 1): its operands by the forms of
   opcls (distances of the jumps relative to the next instruction), then assembleinstr. */
void translateinstr(WORD ix)
{
	INTEGER v, base_;
	BYTE j = 0, fm;

	if (ix == 0) {
		oputldlong(0x36, 0, 0xFFFF, 0xFFFF);
		putlistword(0x34, 0xFFFF);
		putlistword(0x34, 0xFFFF);
		return;
	}
	opcodtabptr = ix;
	x617e = 0;
	instrerrflg = 0;
	fm = OPT_FORM(opcodtabptr);
	for (;;) {
		switch (OPCLS(fm, j)) {
		case 0x12:
			goto done;
		case 0x1C:
			getoperand(x617e);
			goto done;
		case 0xFF:
			fm += 1;
			j = 0xFF;
			x617e -= 1;
			break;
		case 6: case 0x0C: case 0x0D:
			getoperand(x617e);
			x617e += 1;
			getoperand(x617e);
			break;
		case 9: case 0x0A: case 0x0B:
			getoperand(x617e);
			switch (R_KIND(OFFP(x617e))) {
			case 0x32: case 0x34: case 0x36:
				if (addrmode == 'R') {
					instrerrflg = TRUE;
					saverror(0x5E);
				}
				break;
			case 0x33: case 0x35:
				if (addrmode == 'A') {
					instrerrflg = TRUE;
					saverror(0x5E);
				}
				break;
			case 0x23:
				instrerrflg = TRUE;
				saverror(0x5E);
				break;
			}
			if (R_B6(OFFP(x617e)) != currentsection && R_B6(OFFP(x617e)) != TRUE) {
				instrerrflg = TRUE;
				saverror(0x5E);
			}
			v = S16(R_F4(OFFP(x617e)));
			base_ = S16(SIZETABLE(OPT_CL(opcodtabptr)) + locntr);
			switch (OPCLS(fm, j)) {
			case 9: v = half(S16(v - base_)); break;
			case 0x0B: v = half(S16(base_ - v)); break;
			case 0x0A: v = S16(v - base_); break;
			}
			R_SETF4(OFFP(x617e), (WORD)v);
			R_KIND(OFFP(x617e)) = 0x3A;
			break;
		case 0x11:
			getoperand(x617e);
			R_SETF4(OFFP(x617e), shiftr(R_F4(OFFP(x617e)), 4));
			if (R_F4(OFFP(x617e)) == 0)
				operror();
			break;
		case 8:
			getoperand(x617e);
			R_SETF4(OFFP(x617e), R_F4(OFFP(x617e)) & 0xF);
			if (R_F4(OFFP(x617e)) == 0)
				operror();
			break;
		default:
			getoperand(x617e);
		}
		x617e += 1;
		j += 1;
		if (j == 2)
			break;
		if (x617e >= 5) {
			instrerrflg = TRUE;
			saverror(0xFF);
			break;
		}
	}
done:
	assembleinstr();
}
