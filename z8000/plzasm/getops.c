/*
 * getops.c: getops.p of /lib/as2 and /lib/asz2 (PLZ/SYS): the operands of an instruction or a value read from the
 * intermediate file into the records offsetpart (gettag, getoperand) and the expressions pass 1 left open, computed
 * on a stack of longs (alloperators, logoperators, abop, twoopex).
 *
 * The kinds of a REC: %30 %31 an address (absolute, relocatable), %32 %34 %36 a byte, word, long constant, %33 %35
 * %37 relocatable ones, %38 an absolute address (segmented), %3A a distance, %23 an external. The type of an operand
 * (operandtype, the result of gettag): %3B plain, %3C a segmented address, %3D a short one.
 */
#include "pass2.h"

static WORD x5f76[2];
static BYTE x5f7a;
static WORD x5f7c;
static WORD x5f8c;       /* a REC (dmem) */
static WORD *x5f8e;
static WORD *x5f90;
static BYTE itag;        /* the current record code */
static BYTE exsec[11];   /* the section of each entry, %FF none */
static WORD exstack[10][2];
static BYTE exindex;     /* the top of exstack, %FF empty */
static BYTE extag[11];   /* the kind of each entry */
static WORD exdisp;      /* the offset of an external */

/* exstack[i] for a BYTE index: %FF (an empty stack) reads far behind it in the original; a scratch entry here (no
   such input is known: the postfix of pass 1 has its operands first) */
static WORD scratch_ex[2];
static WORD *ex(BYTE i) { return i < 10 ? exstack[i] : scratch_ex; }

/* An error in an expression: %6E. */
void expressionerror(void)
{
	instrerrflg = TRUE;
	saverror(0x6E);
}

/* The symbol n, aliases followed (%6E %6D %6F %71). */
WORD findsymbol(WORD n)
{
	WORD p = symaddr(n);

	switch (S_KIND(p)) {
	case 0x6E: case 0x6D: case 0x6F: case 0x71:
		p = findsymbol(S_VLO(p));
	}
	return p;
}

/* The symbol n, a DO label (%6D) followed. */
WORD findsym2(WORD n)
{
	WORD p = symaddr(n);

	if (S_KIND(p) == 0x6D)
		p = findsymbol(S_VLO(p));
	return p;
}

/* Whether symptr is external. */
static BYTE symbolexternal(void)
{
	return (S_ATTR(symptr) & 8) != 0 ? TRUE : 0;
}

/* The value of symptr into q: a constant (%36), a field (its offset), a defined label (%35 relocatable, %34 or %38
   absolute; its section in *s), else error %32. Returns the kind; the type of the operand in *m. */
static BYTE settag(WORD q, BYTE *s, BYTE *m)
{
	BYTE k = 0x36;

	*s = TRUE;
	*m = 0x3B;
	R_SETF4(q, S_VLO(symptr));
	R_SETF2(q, 0);
	if (S_KIND(symptr) == 0x66)
		R_SETF2(q, S_VHI(symptr));
	else if (S_KIND(symptr) == 0x69) {
		symptr = findsymbol(S_VHI(symptr));
		R_SETF4(q, S_VLO(symptr));
	} else if ((S_ATTR(symptr) & 4) != 0) {
		if ((S_ATTR(symptr) & 1) != 0)
			k = segmode == TRUE ? 0x38 : 0x34;
		else
			k = 0x35;
		*s = (BYTE)S_VHI(symptr);
		if (segmode == TRUE)
			*m = 0x3C;
	} else {
		instrerrflg = TRUE;
		saverror(0x32);
		k = 0x34;
		S_SETVLO(symptr, 0);
	}
	return k;
}

/* Skips the records up to stop (or the end, record 3: endseg). */
static void scantag(BYTE stop)
{
	sequencecount = 0;
	itag = getifilebyte();
	for (;;) {
		if (itag == stop)
			break;
		switch (itag) {
		case 0x30: case 0x10: case 0x21: case 0x28: case 0x29: case 0x45: case 0x23:
			x5f7c = getifileword();
			break;
		case 0x20: case 0x40: case 0x42:
			x5f7a = getifilebyte();
			break;
		case 0x41:
			sequencecount = getifilebyte();
			itag = getifilebyte();
			break;
		case 0x22:
			x5f7c = getifileword();
			x5f7c = getifileword();
			break;
		case 0x03:
			endseg = TRUE;
			return;
		case 0x0F:
			x5f7a = getifilebyte();
			break;
		case 0x25:
			x5f7a = getifilebyte();
			x5f7c = getifileword();
			break;
		}
		if (sequencecount > 0)
			sequencecount -= 1;
		else
			itag = getifilebyte();
	}
}

/* A symbol (record %23): an external (%23, its number) or settag. */
static BYTE externalsym(WORD q)
{
	WORD n = getifileword();
	BYTE r, b6;

	symptr = findsymbol(n);
	if (symbolexternal() == TRUE) {
		R_KIND(q) = 0x23;
		R_SETF4(q, S_VLO(symptr));
		r = segmode == TRUE ? 0x3C : 0x3B;
	} else {
		R_KIND(q) = settag(q, &b6, &r);
		R_B6(q) = b6;
	}
	return r;
}

/* Clears the record q. */
void initop(WORD q)
{
	R_SETF8(q, 0);
	R_SETFA(q, 0);
	R_B6(q) = 0xFF;
	R_BC(q) = 0xFF;
	R_SETF2(q, 0);
	R_SETF4(q, 0);
}

/* A long constant (%22). */
static void longword(WORD q)
{
	R_KIND(q) = 0x36;
	R_SETF2(q, getifileword());
	R_SETF4(q, getifileword());
}

/* The value of the record code into q; returns the type of the operand. */
BYTE gettag(BYTE code, WORD q)
{
	BYTE r = 0x3B, b;
	WORD v[2];

	R_BC(q) = 0xFF;
	switch (code) {
	case 0x20:
		R_KIND(q) = 0x32;
		R_SETF4(q, getifilebyte());
		break;
	case 0x21:
		R_KIND(q) = 0x34;
		R_SETF4(q, getifileword());
		break;
	case 0x22:
		longword(q);
		break;
	case 0x25:
		R_B6(q) = getifilebyte();
		R_SETF4(q, getifileword());
		R_KIND(q) = 0x36;
		r = 0x3C;
		break;
	case 0x23:
		r = externalsym(q);
		break;
	case 0x11:
		R_KIND(q) = 0x30;
		R_SETF4(q, getifileword());
		break;
	case 0x10:
		R_KIND(q) = 0x31;
		R_SETF4(q, getifileword());
		break;
	case 0x29:
		R_KIND(q) = 0x30;
		R_SETF4(q, getifileword() + sectab[currentsection].i);
		break;
	case 0x28:
		R_KIND(q) = 0x31;
		R_SETF4(q, getifileword() + sectab[currentsection].i);
		break;
	case 0x42:
		b = getifilebyte();
		code = getifilebyte();
		r = gettag(code, q);
		R_KIND(q) += 1;
		R_B6(q) = b;
		break;
	case 0x45:
		x5f76[1] = getifileword();
		x5f76[0] = 0;
		x5f8e = x5f76;
		code = getifilebyte();
		r = gettag(code, q);
		switch (R_KIND(q)) {
		case 0x32: case 0x34: case 0x33: case 0x35: case 0x36: case 0x38:
			v[0] = R_F2(q);
			v[1] = R_F4(q);
			ladd(v, x5f8e, x5f8e);
			R_SETF2(q, x5f76[0]);
			R_SETF4(q, x5f76[1]);
			break;
		case 0x23:
			R_SETF8(q, x5f76[1]);
			break;
		default:
			v[0] = R_F2(q);
			v[1] = R_F4(q);
			ladd(v, x5f8e, x5f8e);
			R_SETF8(q, x5f76[1]);
		}
		break;
	case 0x48:
		code = getifilebyte();
		r = gettag(code, q);
		r = 0x3D;
		break;
	}
	return r;
}

/* q := 0, the FALSE of a comparison. */
static void falsify(WORD *q)
{
	q[0] = 0;
	q[1] = 0;
}

/* q := %00FF:%00FF, the TRUE of a comparison in pass 2 (pass 1: -1). */
static void truthify(WORD *q)
{
	q[0] = 0xFF;
	q[1] = 0xFF;
}

/* The logical operators and comparisons on exstack[i], exstack[exindex] (a shift by 0 leaves a: lshr writes
   nothing). */
static void logoperators(BYTE i)
{
	WORD *a = ex(i), *b = ex(exindex);

	switch (itag) {
	case 0xA5: land(a, b, a); break;
	case 0xA4: lor(a, b, a); break;
	case 0xAB: lxor(a, b, a); break;
	case 0xCF: lshr(a, b, a); break;
	case 0xCE: lshl(a, b, a); break;
	case 0x90: if (leq(a, b) == 0) falsify(a); else truthify(a); break;
	case 0x98: if (lne(a, b) == 0) falsify(a); else truthify(a); break;
	case 0x93: if (lgt(a, b) == 0) falsify(a); else truthify(a); break;
	case 0x92: if (llt(a, b) == 0) falsify(a); else truthify(a); break;
	case 0x9A: if (lge(a, b) == 0) falsify(a); else truthify(a); break;
	case 0x99: if (lle(a, b) == 0) falsify(a); else truthify(a); break;
	}
}

/* Every operator on two constants; the section of the result. */
static void alloperators(BYTE i)
{
	WORD *a = ex(i), *b = ex(exindex);

	switch (itag) {
	case 0x85: ladd(a, b, a); break;
	case 0x86: lsub(a, b, a); break;
	case 0x87: lmul(a, b, a); break;
	case 0x88: as_ldiv(a, b, a); break;
	case 0xA9: lmod(a, b, a); break;
	default: logoperators(i);
	}
	extag[i] = 0x36;
	if (exsec[i] == TRUE) {
		if (exsec[exindex] != TRUE)
			exsec[i] = exsec[exindex];
	} else if (exsec[exindex] != TRUE)
		exsec[i] = TRUE;
}

/* The operator with an absolute right operand: on two constants all, with a relocatable value or an external only
   +. */
static void abop(BYTE i)
{
	switch (extag[exindex]) {
	case 0x32: case 0x34: case 0x36:
		alloperators(i);
		break;
	case 0x33: case 0x35: case 0x37:
		if (itag == 0x85) {
			x5f8e = ex(i);
			ladd(x5f8e, ex(exindex), x5f8e);
			extag[i] = 0x35;
			exsec[i] = exsec[exindex];
		} else
			expressionerror();
		break;
	case 0x23:
		if (itag == 0x85) {
			x5f76[0] = 0;
			x5f76[1] = exdisp;
			x5f8e = x5f76;
			x5f90 = ex(i);
			ladd(x5f8e, x5f90, x5f8e);
			exdisp = x5f76[1];
			extag[i] = 0x23;
			exsec[i] = exsec[exindex];
			ex(i)[0] = ex(exindex)[0];
			ex(i)[1] = ex(exindex)[1];
		} else
			expressionerror();
		break;
	}
}

/* A binary operator on the two top entries (i below); relocatable minus relocatable is a constant (operandtype of j
   plain). */
static void twoopex(BYTE i, BYTE j)
{
	if (exindex < 1) {
		expressionerror();
		return;
	}
	switch (extag[i]) {
	case 0x32: case 0x34: case 0x36:
		abop(i);
		break;
	case 0x33: case 0x35: case 0x37: case 0x38:
		x5f8e = ex(i);
		x5f90 = ex(exindex);
		switch (extag[exindex]) {
		case 0x32: case 0x34: case 0x36:
			if (itag == 0x85)
				ladd(x5f8e, x5f90, x5f8e);
			else if (itag == 0x86)
				lsub(x5f8e, x5f90, x5f8e);
			else
				expressionerror();
			break;
		default:
			if (itag == 0x86) {
				switch (extag[exindex]) {
				case 0x33: case 0x35: case 0x37: case 0x38:
					lsub(x5f8e, x5f90, x5f8e);
					operandtype[j] = 0x3B;
					extag[i] = 0x36;
					exsec[i] = TRUE;
				}
			} else
				expressionerror();
		}
		break;
	case 0x23:
		x5f76[0] = 0;
		x5f76[1] = exdisp;
		x5f8e = x5f76;
		x5f90 = ex(exindex);
		switch (extag[exindex]) {
		case 0x32: case 0x34: case 0x36:
			if (itag == 0x85) {
				ladd(x5f8e, x5f90, x5f8e);
				exdisp = x5f76[1];
				extag[i] = 0x23;
			} else if (itag == 0x86) {
				lsub(x5f8e, x5f90, x5f8e);
				exdisp = x5f76[1];
				extag[i] = 0x23;
			} else
				expressionerror();
			break;
		default:
			expressionerror();
		}
		break;
	}
	exindex -= 1;
}

/* The operand k into offsetpart[k]: an open expression %17 .. %18 (computed here), %D8 %D9 its segment or offset,
   %D3 %D4 its high or low byte, else a single value (gettag). */
void getoperand(BYTE k)
{
	BYTE j, op, r;
	WORD p;

	operandtype[k] = 0x3B;
	initop(OFFP(k));
	itag = getifilebyte();
	switch (itag) {
	case 0x17:
		exindex = 0xFF;
		exdisp = 0;
		for (;;) {
			itag = getifilebyte();
			j = (BYTE)(exindex - 1);
			x5f8c = OFFP(k);
			switch (itag) {
			case 0x18:
				if (exindex > 0) {
					expressionerror();
					R_SETF4(x5f8c, 0);
					R_SETF2(x5f8c, 0);
					R_KIND(x5f8c) = 0x34;
				} else {
					R_SETF2(x5f8c, exstack[0][0]);
					R_SETF4(x5f8c, exstack[0][1]);
					R_KIND(x5f8c) = extag[0];
					if (extag[0] == 0x23)
						R_SETF8(x5f8c, exdisp);
					R_B6(x5f8c) = exsec[0];
				}
				return;
			case 0x85: case 0x86: case 0x87: case 0x88: case 0xA9: case 0xA5: case 0xA4: case 0xAB: case 0xCE:
			case 0xCF: case 0x90: case 0x98: case 0x93: case 0x92: case 0x9A: case 0x99:
				twoopex(j, k);
				if (instrerrflg == TRUE)
					goto out;
				break;
			case 0xCB:
				switch (extag[exindex]) {
				case 0x32: case 0x34: case 0x36:
					x5f8e = ex(exindex);
					lneg(x5f8e, x5f8e);
					extag[exindex] = 0x36;
					break;
				default:
					expressionerror();
					goto out;
				}
				break;
			case 0xAA:
				x5f8e = ex(exindex);
				switch (extag[exindex]) {
				case 0x32: case 0x34: case 0x36:
					lnot(x5f8e, x5f8e);
					extag[exindex] = 0x36;
					break;
				default:
					expressionerror();
					goto out;
				}
				break;
			case 0xCA:
				p = symaddr(ex(exindex)[1]);
				switch (S_KIND(p)) {
				case 0x6F: case 0x71: ex(exindex)[1] = getsize(S_VHI(p), 0); break;
				case 0x78: ex(exindex)[1] = getsize(S_VLO(p), 0); break;
				default:
					instrerrflg = TRUE;
					saverror(0x65);
					ex(exindex)[1] = 0; /* the original leaves the index of the symbol as the value */
				}
				break;
			default:
				exindex += 1;
				if (exindex < 10) {
					initop(X5F7E);
					r = gettag(itag, X5F7E);
					exstack[exindex][0] = R_F2(X5F7E);
					exstack[exindex][1] = R_F4(X5F7E);
					extag[exindex] = R_KIND(X5F7E);
					if (R_KIND(X5F7E) == 0x23)
						exdisp = R_F8(X5F7E);
					exsec[exindex] = R_B6(X5F7E);
					if (operandtype[k] < r)
						operandtype[k] = r;
				} else {
					expressionerror();
					goto out;
				}
			}
		}
out:
		scantag(0x18);
		R_SETF2(x5f8c, 0);
		R_SETF4(x5f8c, 0);
		R_KIND(x5f8c) = 0x36;
		R_B6(x5f8c) = 0xFF;
		break;
	case 0xD8: case 0xD9:
		op = itag;
		getoperand(k);
		R_BC(OFFP(k)) = op == 0xD8 ? 0x4A : 0x49;
		break;
	case 0xD3: case 0xD4:
		op = itag;
		getoperand(k);
		if (R_KIND(OFFP(k)) == 0x34 || R_KIND(OFFP(k)) == 0x36) {
			if (op == 0xD3)
				R_SETF4(OFFP(k), shiftr(R_F4(OFFP(k)), 8));
			R_SETF4(OFFP(k), R_F4(OFFP(k)) & 0xFF);
			R_KIND(OFFP(k)) = 0x32;
			R_B6(OFFP(k)) = 1;
		} else
			R_BC(OFFP(k)) = op == 0xD3 ? 0x47 : 0x46;
		break;
	default:
		operandtype[k] = gettag(itag, OFFP(k));
	}
}
