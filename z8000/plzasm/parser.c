/*
 * parser.c: parser.p of /bin/as (PLZ/SYS), the overlay of pass 1: the frame of a module, its statements (skip1,
 * skip2, stmt, pbody), the register operand (pname).
 */
#include "pass1.h"

/* Skips to the next block (GLOBAL, EXTERNAL, CONSTANT, INTERNAL, TYPE, END) or line. */
void skip1(void)
{
	for (;;) {
		switch (tok) {
		case 0xB8: case 0xC1: case 0xC0: case 0xC2: case 0xB2: case 0xA8: case 0x7D:
			return;
		case 0x51: case 0x52: case 0x53:
			datasect(0);
			return;
		default:
			advance();
		}
	}
}

/* Skips to the next statement. */
void skip2(void)
{
	for (;;) {
		switch (tok) {
		case 0xA0: case 0xA1: case 0xA2: case 0xA3: case 0xBB: case 0xAF: case 0xAE: case 0xA8: case 0x7D:
		case 0x51: case 0x52: case 0x53:
			return;
		default:
			advance();
		}
	}
}

/* One statement of the module: GLOBAL, EXTERNAL, INTERNAL (decls with their scope), CONSTANT, TYPE, a code line
   outside a procedure (warning %3E), a data line, a directive. */
void stmt(void)
{
	switch (tok) {
	case 0xB8:
		advance();
		sflag = 0x10;
		decls();
		break;
	case 0xC1:
		advance();
		sflag = 8;
		decls();
		break;
	case 0xC2:
		advance();
		sflag = 0x80;
		decls();
		break;
	case 0xC0:
		advance();
		sflag = 2;
		constdec();
		break;
	case 0xB2:
		advance();
		sflag = 0x80;
		typedecls();
		break;
	case 0xA8: case 0x7D:
		as_error(0xC7);
		tok = 0xA8;
		break;
	case 0x51:
		eolerror(0x3E);
		datasect(0);
		for (;;) {
			line();
			if (tok == 0xA8 || tok == 0x7D)
				break;
		}
		if (tok == 0xA8 && nextid != modid) {
			advance();
			advance();
			datasect(1);
		}
		break;
	case 0x52:
		datastmt();
		break;
	case 0x53:
		directive();
		break;
	default:
		eolerror(0x3E);
		skip1();
	}
}

/* The module: init, the directives in front, name MODULE (modid, the sections), its statements up to END name
   (error 5 for another name, %C6 for text behind it). */
void pbody(void)
{
	init();
	for (;;) {
		if (tok != 0x53)
			break;
		directive();
	}
	modid = curid;
	sections();
	if (typ != 0x54) {
		eolerror(0x3D);
		skip1();
	} else {
		symptr = symaddr(curid);
		S_KIND(symptr) = 0x6B;
		advance();
		if (tok == 0xB9)
			advance();
		else {
			eolerror(0x3D);
			skip1();
		}
	}
	for (;;) {
		if (tok == 0xA8 || tok == 0x7D)
			break;
		datasect(1);
		stmt();
	}
	advance();
	if (curid != modid)
		as_error(5);
	advance();
	if (tok != 0x7D) {
		as_error(0xC6);
		for (;;) {
			advance();
			if (tok == 0x7D)
				break;
		}
	}
	iputeols();
	if (locmode == 0 && sc != 0xFF && sectab[sc].f < lc)
		sectab[sc].f = lc;
}

/* A register number (vlo of the current token) into opbuffer; warning %5C for register 0 where it is not allowed
   (f). */
void pname(BYTE f)
{
	WORD p = symaddr(curid);

	putb(0x20);
	putb((BYTE)S_VLO(p));
	if (f == 0xFF && S_VLO(p) == 0)
		eolerror(0x5C);
}
