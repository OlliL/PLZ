/*
 * machcode2.c: MachCode2.p (PLZ/SYS): the register and the words behind the instruction
 */
#include "plzcg.h"

static BYTE tmode[] = "RegA:unknown mode\000";
static BYTE timrel[] = "AddrFin:IM:invalid reltag\000";
static BYTE timabs[] = "AddrFin:IM:invalid abstag\000";
static BYTE tsize[] = "AddrFin:bad size\000";
static BYTE tdarel[] = "AddrFin:DA:invalid reltag\000";
static BYTE txrel[] = "AddrFin:X:invalid reltag\000";
static BYTE tsxrel[] = "AddrFin:SX:invalid reltag\000";
static BYTE tbarel[] = "AddrFin:BA:invalid reltag\000";
static BYTE tunknown[] = "AddrFin:unknown mode\000\000";

WORD regbits(REGO *o)
{
	WORD r = 0;

	switch (opkind((ADRO *)o)) {
	case MREG:
		r = opreg(o);
		break;
	case MIR:
		r = opreg(o);
		break;
	case MIMM: case MIMMS: case MCC: case MDA:
		r = 0;
		break;
	case MX: case MSX:
		r = opreg(o);
		break;
	case MBX: case MBA:
		r = opbase((RXO *)o);
		break;
	default:
		badform(tmode);
		break;
	}
	return r;
}

/* The address or the immediate value of an operand. */
void addrfin(BYTE size, REGO *o)
{
	WORD n, off, val;
	BYTE tag, atag;

	switch (opkind((ADRO *)o)) {
	case MREG: case MIR:
		break;
	case MIMM: case MIMMS: case MCC:
		tag = oprel((ADRO *)o, &off);
		if (tag == TNONE || tag == TFRAME) {
		} else {
			badform(timrel);
		}
		atag = opabs((ADRO *)o, &val);
		if (atag == TNONE || atag == TABS) {
		} else {
			badform(timabs);
		}
		n = val + off;
		switch (size) {
		case SNONE: case SWORD:
			putcw(n);
			break;
		case SBYTE:
			putcw(n * 0x100 + n);
			break;
		case SLONG:
			putcw(0);
			putcw(n);
			break;
		default:
			badform(tsize);
			break;
		}
		break;
	case MDA:
		tag = oprel((ADRO *)o, &off);
		atag = opabs((ADRO *)o, &val);
		switch (tag) {
		case TDATA:
			putadr(val, off, 0);
			break;
		case TEXT:
			putext(val, off);
			break;
		case TPROG:
			putadr(val, off, 1);
			break;
		default:
			badform(tdarel);
			break;
		}
		break;
	case MX:
		tag = oprel((ADRO *)o, &off);
		atag = opabs((ADRO *)o, &val);
		switch (tag) {
		case TDATA:
			putadr(val, off, 0);
			break;
		case TEXT:
			putext(val, off);
			break;
		case TFRAME:
			putadr(val, off, 2);
			break;
		case TPROG:
			putadr(val, off, 1);
			break;
		default:
			badform(txrel);
			break;
		}
		break;
	case MSX:
		tag = oprel((ADRO *)o, &off);
		atag = opabs((ADRO *)o, &val);
		if (tag == TFRAME)
			putsadr(val, off, 2);
		else
			badform(tsxrel);
		break;
	case MBA:
		tag = oprel((ADRO *)o, &off);
		atag = opabs((ADRO *)o, &val);
		if (tag == TNONE || tag == TFRAME)
			putcw(val + off);
		else
			badform(tbarel);
		break;
	case MBX:
		putcw(opreg(o) * 0x100);
		break;
	default:
		badform(tunknown);
		break;
	}
}
