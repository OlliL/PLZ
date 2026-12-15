/*
 * genp2.c: P.GENP2.p (PLZ/SYS): the codes of variables, operators and calls: a load or store takes the address
 * code before it back and becomes one code with the address
 */
#include "plzsys.h"

/* the codes of a load by size (1, 2, 4 bytes): external */
static BYTE ldext[3][2] = {
	{ 'y', 'y' }, { 'x', 'x' }, { 'G', 'G' }
};
/* data of the module, the second for addresses from %8000 */
static BYTE ldglob[3][2] = {
	{ 0x7B, 6 }, { 0x7A, 5 }, { 0x48, 0x12 }
};
/* frame: short offsets, long ones */
static BYTE ldloc[3][2] = {
	{ 0x10, 0x7D }, { 0, 0x7C }, { 'I', 'I' }
};
static BYTE stext[3][2] = { { 's', 's' }, { 'r', 'r' }, { 'D', 'D' } }; /* the codes of a store */
static BYTE stglob[3][2] = { { 0x75, 9 }, { 0x74, 8 }, { 0x45, 0x13 } };
static BYTE stloc[3][2] = { { 'w', 'w' }, { 'v', 'v' }, { 'F', 'F' } };

/* The row of a size in the tables above (a size that is none: behind an error). */
static BYTE sizeidx(BYTE size)
{
	return size == 4 ? 2 : size == 2 ? 1 : 0;
}

/* Loads through the address on the stack. */
static void loadind(BYTE size)
{
	if (size == 4)
		store_opc(QLDIL, 0);
	else
		store_opc(2 - size + 0x29, 0);
}

/* Loads the variable whose address the last code gives. */
void load(BYTE size)
{
	WORD adr;
	BYTE k, op;

	adr = rand1;
	k = sizeidx(size);
	switch (opc1) {
	case QLDAWE:
		backup();
		store_opc(ldext[k][0], adr);
		putzn(adr);
		break;
	case QLDAWG:
		backup();
		op = ldglob[k][0];
		if (adr < 0x8000) {
			store_opc(op, adr);
		} else {
			store_ext(0x3A, ldglob[k][1], op, adr);
			adr -= 0x8000;
		}
		putzn(adr);
		break;
	case QLDAWL:
		backup();
		op = ldloc[k][1];
		if (adr < 0x10 && size != 4) {
			store_ext(0, ldloc[k][0] + (BYTE)adr, op, adr);
		} else {
			store_opc(op, adr);
			putzn(adr);
		}
		break;
	case QINC:
		if (size == 4) {
			store_opc(QLDIL, 0);
		} else {
			backup();
			store_opc(2 - size + 0x6C, adr);
			putzn(adr);
		}
		break;
	case QIXA:
		if (size == rand1 && size != 4) {
			backup();
			store_opc(2 - size + 0x2D, 0);
		} else {
			loadind(size);
		}
		break;
	default:
		loadind(size);
		break;
	}
}

/* Stores through the address on the stack. */
static void storeind(BYTE size)
{
	if (size == 4)
		store_opc(QSTIL, 0);
	else
		store_opc(2 - size + 0x2B, 0);
}

/* Stores into the variable whose address the last code gives. */
void store(BYTE size)
{
	WORD adr;
	BYTE k, op;

	adr = rand1;
	k = sizeidx(size);
	switch (opc1) {
	case QLDAWE:
		backup();
		store_opc(stext[k][0], adr);
		putzn(adr);
		break;
	case QLDAWG:
		backup();
		op = stglob[k][0];
		if (adr < 0x8000) {
			store_opc(op, adr);
		} else {
			store_ext(0x3A, stglob[k][1], op, adr);
			adr -= 0x8000;
		}
		putzn(adr);
		break;
	case QLDAWL:
		backup();
		store_opc(stloc[k][0], adr);
		putzn(adr);
		break;
	case QINC:
		if (size == 4) {
			store_opc(QSTIL, 0);
		} else {
			backup();
			store_opc(2 - size + 0x6A, adr);
			putzn(adr);
		}
		break;
	case QIXA:
		if (size == rand1 && size != 4) {
			backup();
			store_opc(2 - size + 0x2F, 0);
		} else {
			storeind(size);
		}
		break;
	default:
		storeind(size);
		break;
	}
}

/* A code for a structure of n bytes; opx for sizes from %8000. */
static void structcode(BYTE op, BYTE opx, WORD n)
{
	if (n < 0x8000) {
		if (n != 0)
			store_opc(op, n);
	} else {
		store_ext(0x3A, opx, op, n);
		n -= 0x8000;
	}
	putzn(n);
}

/* The address of a structure as its value. */
void loadstruct(WORD n)
{
	structcode(QLDMM, 0x14, n);
}

/* Stores the structure on the stack. */
void storestruct(WORD n)
{
	structcode(QSTMM, 0x15, n);
}

/* Copies a structure of n bytes. */
void copystruct(WORD n)
{
	structcode(QMOVM, 0x0A, n);
}

/* Whether the last code is the value of a structure, and its place. */
BYTE isstruct(BYTE **startp, BYTE **stopp)
{
	BYTE r, *start = NULL, *stop = NULL;

	if (opc1 == QLDMM) {
		r = 1;
		start = ptr1;
		stop = codeptr - 1;
	} else {
		r = 0;
	}
	*startp = start;
	*stopp = stop;
	return r;
}

/* Makes the code start .. stop no operations (a structure value that is not needed), or takes it back. */
void dropcode(BYTE *start, BYTE *stop)
{
	if (*start != 0x3A && *start != 0x4B)
		errorp(247);
	if (start == ptr1) {
		backup();
	} else {
		if (start == ptr2)
			opc2 = 0x4A;
		else if (start == ptr3)
			opc3 = 0x4A;
		while (start <= stop) {
			*start = 0x39;
			start++;
		}
	}
}

/* The code of a unary operator for a value of the type t; constants are computed at once. */
OBJ *unary(BYTE op, OBJ *t, OBJ *want)
{
	OBJ *r;
	BYTE b, k, wide = 0;
	WORD n;

	r = t;
	if (r == tconst)
		b = basetype(want);
	else
		b = basetype(t);
	if (op == KINC || op == KDEC) {
		if (b != BPTR || t == tnil) {
			errorp(151);
		} else {
			t = t->link;
			if (t == NULL) /* a wrong type, reported */
				;
			else if (op == KINC)
				addoffset(t->val);
			else
				addoffset(-t->val);
		}
	} else {
		if (b < BPTR || b == BCONST) {
			if (opc1 == QLDC) {
				n = rand1;
				wide = opc1;
				backup();
				switch (op) {
				case KABS:
					n = (WORD)abs(S16(n));
					break;
				case KNOT:
					n = ~n;
					break;
				case MINUS:
					n = -n;
					break;
				}
				putconst(0, n, tword);
			} else if (op != PLUS) { /* the original stores a code of no meaning for + */
				switch (op) {
				case KABS:
					wide = 9;
					break;
				case KNOT:
					wide = 0x0B;
					break;
				case MINUS:
					wide = 0x0A;
					break;
				}
				switch (b) {
				case BLONG: case BLINT: case BCONST:
					k = 0x16;
					break;
				default:
					k = 0;
					break;
				}
				store_ext(0x3B, wide + k, wide, 0);
				if (b == BCONST && k != 0)
					addlong(ptr1);
			}
		} else {
			errorp(151);
		}
	}
	return r;
}

/* The code of a binary operator; error 150 for types that do not match. */
OBJ *binary(BYTE op, OBJ *t1, OBJ *t2, OBJ *want)
{
	OBJ *r = NULL;
	BYTE b, k = 0, wide = 0, uns = 0;

	if (compatible(t1, t2) == 0) {
		errorp(150);
	} else {
		if (t1 == tconst)
			r = t2;
		else
			r = t1;
		if (r == tconst)
			b = basetype(want);
		else
			b = basetype(r);
		switch (b) {
		case BBYTE: case BWORD:
			uns = 1;
			wide = 0;
			break;
		case BINT: case BSHORT:
			uns = 0;
			wide = 0;
			break;
		case BCONST: case BLONG:
			uns = 1;
			wide = 0x16;
			break;
		case BLINT:
			uns = 0;
			wide = 0x16;
			break;
		default:
			errorp(152);
			break;
		}
		switch (op) {
		case PLUS:
			if (wide == 0)
				store_opc(QADD, 0);
			else
				store_ext(0, QADDL, QADD, 0);
			break;
		case MINUS:
			if (wide == 0)
				store_opc(QSUB, 0);
			else
				store_ext(0, QSUBL, QSUB, 0);
			break;
		default:
			switch (op) {
			case STAR:
				k = 0;
				break;
			case SLASH:
				k = 2;
				break;
			case KMOD:
				k = 4;
				break;
			case KAND:
				k = 6;
				uns = 0;
				break;
			case KOR:
				k = 7;
				uns = 0;
				break;
			case KXOR:
				k = 8;
				uns = 0;
				break;
			default:
				errorp(254);
				break;
			}
			store_ext(0x3B, k + uns + wide, k, 0);
			break;
		}
		if (b == BCONST && wide != 0)
			addlong(ptr1);
	}
	return r;
}

/* The call of the procedure p, size the bytes of its single result. */
void gencall(OBJ *p, BYTE size)
{
	BYTE op, op2;
	WORD n;

	switch (p->kind) {
	case OEXTERN:
		if (size == 1)
			op = QCALLBE;
		else
			op = QCALLWE;
		store_opc(op, 0);
		putzn(p->val);
		break;
	case OINTERN: case OGLOBAL:
		if (size == 1) {
			op = 0xA0;
			op2 = QCALLBG;
		} else {
			op = 0x98;
			op2 = QCALLWG;
		}
		n = p->val;
		if (n <= 8) {
			store_opc((BYTE)n - 1 + op, 0);
		} else {
			store_opc(op2, 0);
			putzn(n);
		}
		opc1 = op;
		break;
	default:
		errorp(253);
		break;
	}
	if (size == 4)
		store_pseudo(3, 0);
}

/* A word from the stack at the end of codebuf. */
static WORD casepop(void)
{
	if (casestk + 2 >= &codeend)
		return 0; /* empty: behind an error */
	casestk += 2;
	return getw(casestk);
}

/* A word on the stack at the end of codebuf (the values of a CASE). */
void casepush(WORD w)
{
	putwat(casestk, w);
	casestk -= 2;
	if (casestk <= codeptr) {
		errorp(232);
		codeptr = &codebuf[1];
		casestk += 2;
	}
}

/* The table of a CASE: the values and the jumps to their statements. */
void casetable(WORD size, WORD n)
{
	WORD k, cnt, pc0;

	if (nerrors == 0) {
		if (size == 4)
			k = 2;
		else
			k = 2 - size;
		store_pseudo(0x0B, k);
		putzn(n);
		for (;;) {
			cnt = casepop();
			if (cnt == 0)
				break;
			pc0 = casepop();
			while (cnt != 0) {
				cnt--;
				if (size == 1) {
					putz((BYTE)casepop());
				} else {
					if (size == 4)
						putzw(casepop());
					putzw(casepop());
				}
				putzw(pc0 - (pc + 2));
			}
		}
	}
}
