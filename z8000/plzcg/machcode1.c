/*
 * machcode1.c: MachCode1.p (PLZ/SYS): the words of an instruction by its form
 */
#include "plzcg.h"

static BYTE tf1[] = "Fmt1:invalid mode\000";
static BYTE tf2[] = "Fmt2:invalid mode\000";
static BYTE tf3[] = "Fmt3:val>16\000";
static BYTE tf3b[] = "Fmt3:invalid mode\000";
static BYTE tf5[] = "Fmt5: val>15\000";
static BYTE tf5b[] = "Fmt5:invalid mode\000";
static BYTE tf6[] = "Fmt6:invalid mode\000";
static BYTE tf7[] = "Fmt7:invalid mode\000";
static BYTE tf8[] = "Fmt8:RA>256\000";
static BYTE tf10[] = "Fmt10:invalid mode\000";
static BYTE tf11[] = "Fmt11:invalid mode\000";
static BYTE tf12[] = "Fmt12:eek\000";
static BYTE tf12b[] = "Fmt12:opr2 illegal mode\000";
static BYTE tform1[] = "FormCode:illegal instruction\000";
static BYTE tf13[] = "Fmt13:eek\000";
static BYTE tf13b[] = "Fmt13:opr1 illegal mode\000";
static BYTE tf14[] = "Fmt14\000";
static BYTE tf14b[] = "Fmt24:Val>255\000";
static BYTE tf17[] = "Fmt17:Val>15\000";
static BYTE tf18[] = "Fmt18:bad mode\000";
static BYTE tf19[] = "Fmt19:bad mode\000";
static BYTE tf19b[] = "Fmt19:bad mode\000";
static BYTE tf20[] = "Fmt20:bad mode\000";
static BYTE tf24[] = "Fmt24:bad mode\000";
static BYTE tf24b[] = "Fmt24:Val>255\000";
static BYTE tform2[] = "FormCode:illegal instruction\000";
static BYTE tform3[] = "FormCode:illegal instruction\000";

void forms1(BYTE op, BYTE form, BYTE size, WORD code, REGO *o1, ADRO *o2, OPND *o3, OPND *o4)
{
	BYTE r;
	WORD n, bits;

	(void)o3;
	(void)o4;
	switch (form) {
	case 1:
		bits = modeof((REGO *)o2, tf1);
		putcw(opreg(o1) | code | (regbits((REGO *)o2) * 0x10) | bits);
		addrfin(size, (REGO *)o2);
		break;
	case 2:
		bits = modeof(o1, tf2);
		putcw((regbits(o1) * 0x10) | code | bits);
		addrfin(size, o1);
		break;
	case 3:
		n = opabsval(o2) + oprelof(o2);
		if (n > 0x10)
			badform(tf3);
		bits = modeof(o1, tf3b);
		putcw((regbits(o1) * 0x10) | code | bits | (n - 1));
		addrfin(size, o1);
		break;
	case 4:
		putcw((BYTE)(opreg(o1) * 0x10) | code);
		if (op == ISLL || op == ISLA)
			putcw(opabsval(o2));
		else
			putcw(-opabsval(o2));
		break;
	case 5:
		checkmax(opabsval(o2), 0x0F, tf5);
		bits = modeof(o1, tf5b);
		putcw((regbits(o1) * 0x10) | code | opabsval(o2) | bits);
		addrfin(size, o1);
		break;
	case 6:
		bits = modeof(o1, tf6);
		putcw((regbits(o1) * 0x10) | code | bits);
		addrfin(size, o1);
		break;
	case 7:
		bits = modeof((REGO *)o2, tf7);
		putcw((regbits((REGO *)o2) * 0x10) | code | opabsval((ADRO *)o1) | bits);
		addrfin(size, (REGO *)o2);
		break;
	case 8:
		checkmax(opabsval(o2), 0x100, tf8);
		putcw((opabsval((ADRO *)o1) * 0x100) | code | opabsval(o2));
		break;
	case 9:
		putcw(opabsval((ADRO *)o1) | code);
		break;
	case 0x0A:
		bits = modeof((REGO *)o2, tf10);
		r = opreg(o1);
		putcw(regbits((REGO *)o2) | (r * 0x10) | code | bits);
		addrfin(size, (REGO *)o2);
		break;
	case 0x0B:
		bits = modeof(o1, tf11);
		r = opreg((REGO *)o2);
		putcw(regbits(o1) | (r * 0x10) | code | bits);
		addrfin(size, o1);
		break;
	case 0x0C: case 0x10:
		r = opreg(o1);
		switch (opkind(o2)) {
		case MIMM: case MIR: case MDA: case MX: case MSX: case MREG:
			code = modeof((REGO *)o2, tf12) | code;
			break;
		case MBA:
			getbin(size, ISTMT, &code);
			break;
		case MBX:
			getbin(size, 0x2E, &code);
			break;
		default:
			badform(tf12b);
			break;
		}
		putcw((regbits((REGO *)o2) * 0x10) | r | code);
		addrfin(size, (REGO *)o2);
		break;
	default:
		badform(tform1);
		break;
	}
}

void forms2(BYTE op, BYTE form, BYTE size, WORD code, ADRO *o1, REGO *o2, ADRO *o3, OPND *o4)
{
	BYTE r;
	WORD n;

	(void)op;
	(void)o4;
	switch (form) {
	case 0x0D:
		r = opreg(o2);
		switch (opkind(o1)) {
		case MIR: case MDA: case MX: case MSX:
			code = modeof((REGO *)o1, tf13) | code;
			break;
		case MBA:
			getbin(size, 0x2F, &code);
			break;
		case MBX:
			getbin(size, 0x30, &code);
			break;
		default:
			badform(tf13b);
			break;
		}
		putcw((regbits((REGO *)o1) * 0x10) | r | code);
		addrfin(size, (REGO *)o1);
		break;
	case 0x0E:
		code = modeof((REGO *)o1, tf14) | code;
		putcw((regbits((REGO *)o1) * 0x10) | code);
		addrfin(size, (REGO *)o1);
		n = opabsval((ADRO *)o2) + oprelof((ADRO *)o2);
		if (size == SBYTE) {
			checkmax(n, 0xFF, tf14b);
			n += n * 0x100;
		}
		putcw(n);
		break;
	case 0x0F:
		r = opreg((REGO *)o1);
		n = opabsval((ADRO *)o2) + oprelof((ADRO *)o2);
		putcw((BYTE)(r * 0x100) | code | n);
		break;
	case 0x11:
		r = opreg((REGO *)o1);
		n = opabsval((ADRO *)o2) + oprelof((ADRO *)o2);
		checkmax(n, 0x0F, tf17);
		putcw(code | n | (BYTE)(r * 0x10));
		break;
	case 0x12:
		r = opreg((REGO *)o1);
		switch (opkind((ADRO *)o2)) {
		case MDA: case MX: case MSX:
			break;
		case MBA:
			getbin(size, 0x31, &code);
			break;
		case MBX:
			getbin(size, 0x32, &code);
			break;
		default:
			badform(tf18);
			break;
		}
		putcw((regbits(o2) * 0x10) | r | code);
		addrfin(size, o2);
		break;
	case 0x13:
		r = opreg((REGO *)o1);
		n = opabsval(o3);
		putcw((regbits(o2) * 0x10) | code | modeof(o2, tf19));
		putcw(r * 0x100 + n);
		addrfin(size, o2);
		break;
	case 0x1D:
		r = opreg(o2);
		n = opabsval(o3);
		putcw((regbits((REGO *)o1) * 0x10) | code | modeof((REGO *)o1, tf19b));
		putcw(r * 0x100 + n);
		addrfin(size, (REGO *)o1);
		break;
	case 0x14:
		r = opreg(o2);
		n = opabsval(o3);
		putcw((regbits((REGO *)o1) * 0x10) | code | modeof((REGO *)o1, tf20));
		putcw(r * 0x100 + n);
		addrfin(size, (REGO *)o1);
		break;
	case 0x15:
		putcw(code);
		break;
	case 0x16:
		putcw((opreg((REGO *)o1) * 0x10) | code);
		putcw(opabsval((ADRO *)o2) + oprelof((ADRO *)o2));
		break;
	case 0x17:
		putcw((opreg((REGO *)o1) * 0x10) | code);
		break;
	case 0x18:
		putcw((regbits((REGO *)o1) * 0x10) | code | modeof((REGO *)o1, tf24));
		addrfin(size, (REGO *)o1);
		n = opabsval((ADRO *)o2) + oprelof((ADRO *)o2);
		if (size == SBYTE) {
			checkmax(n, 0xFF, tf24b);
			n += n * 0x100;
		}
		putcw(n);
		break;
	default:
		badform(tform2);
		break;
	}
}

void forms3(BYTE op, BYTE form, BYTE size, WORD code, REGO *o1, REGO *o2, REGO *o3, OPND *o4)
{
	(void)op;
	(void)size;
	switch (form) {
	case 0x19:
		putcw((opreg(o2) * 0x10) | code);
		putcw((opreg(o3) * 0x100) | (opreg(o1) * 0x10) | opabsval((ADRO *)o4));
		break;
	case 0x1A:
		putcw((opreg(o1) * 0x100) | code | opabsval((ADRO *)o2));
		break;
	case 0x1B:
		putcw((opreg(o2) * 0x10) | code);
		putcw((opreg(o3) * 0x100) | (opreg(o1) * 0x10));
		break;
	case 0x1C:
		putcw((opreg(o2) * 0x10) | code);
		putcw((opreg(o3) * 0x100) | (opreg(o1) * 0x10) | opabsval((ADRO *)o4));
		break;
	default:
		badform(tform3);
		break;
	}
}
