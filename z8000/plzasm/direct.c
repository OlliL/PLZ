/*
 * direct.c: direct.p of /bin/as (PLZ/SYS), the overlay of pass 1: the directives ($ABS $REL $SECTION $SDEFAULT $IF
 * $ELSE $FI $THEN $LISTON $LISTOFF $TTY $BEX $PAGE $SEGMENTED $NONSEGMENTED $DATA $CODE $EVEN).
 */
#include "pass1.h"

BYTE indatablk;

/* Whether the current token is $CODE (%F1) inside a $DATA block (indatablk). */
BYTE iscond(void)
{
	if (indatablk != 0 && tok == 0x53 && slocation == 0xF1)
		return TRUE;
	return 0;
}

/* $ABS (m 1) and $REL (m 0): the mode of the section and its location counter, the value given (longval; error
   %6E when it is no constant within 64K) or the counter of that mode kept in the section. Error %3D outside a
   module. */
static void orgstmt(BYTE m)
{
	BYTE ok;
	WORD sym = 0, v[2], p;

	if (modid == 0)
		as_error(0x3D);
	advance();
	updatemode();
	if ((lflags & 1) != 0)
		ok = TRUE;
	else {
		ok = operand3(&sym, &longval[0], &longval[1]);
		if (ok != 0) {
			if (ok == 0xFF) {
				ok = 1;
				p = symaddr(sym);
				if ((S_ATTR(p) & 4) != 0) {
					v[0] = 0;
					v[1] = S_VLO(p);
					ladd(longval, v, longval);
					if (longval[0] != 0)
						as_error(0x6E);
				} else
					ok = 0xFF;
			}
		} else {
			as_error(0x6E);
			return;
		}
	}
	locflag = 0;
	if (locmode == 0 && sc != 0xFF && sectab[sc].f < lc)
		sectab[sc].f = lc;
	locmode = m;
	if (ok != 0xFF)
		lc = longval[1];
	else if (locmode == 0)
		lc = sectab[sc].c;
	else
		lc = sectab[sc].b;
}

/* Skips the source of a false $IF branch up to its $ELSE or $FI (nested $IF counted); at the end of the source
   warnings %B6, %C7. */
static void skipblk(void)
{
	WORD t, depth = 0;

	for (;;) {
		switch (tok) {
		case 0x7D:
			eolerror(0xB6);
			eolerror(0xC7);
			return;
		case 0x53:
			t = slocation;
			advance();
			switch (t) {
			case 0xE3:
				depth += 1;
				advance();
				if (tok == 0x53 && slocation == 0xEB)
					advance();
				break;
			case 0xE1:
				if (depth == 0)
					return;
				break;
			case 0xE2:
				if (depth > 0)
					depth -= 1;
				else {
					cndlevel -= 1;
					return;
				}
				break;
			}
			break;
		default:
			advance();
		}
	}
}

/* The condition of $IF: a constant (not 0), a defined name, $SEGMENTED or $NONSEGMENTED; else warning %B7 and
   %FF. */
static BYTE condval(void)
{
	WORD p = symaddr(curid);

	if (p != 0) {
		tvalhi = S_VHI(p);
		slocation = S_VLO(p);
		sflags = S_ATTR(p);
	}
	switch (typ) {
	case 0x51:
		return (tvalhi | slocation) != 0 ? 1 : 0;
	case 0x52:
		return (sflags & 4) != 0 ? 1 : 0;
	case 0x54:
		return 0;
	case 0x50:
		if (tok == 0x53) {
			switch (slocation) {
			case 0xEA:
				return segmode != 0 ? 1 : 0;
			case 0xE5:
				return segmode == 0 ? 1 : 0;
			}
		}
	}
	eolerror(0xB7);
	return 0xFF;
}

/* $SECTION name: switches to a known section, or makes a new one (15 at most, error %BA) whose kind comes from the
   end of its name (_P code 0, _B 2, else 1). The name characters are indexed by the length byte minus 2 and 1 as a
   BYTE (a name of one character reads 255 bytes behind its start). */
static void secstmt(void)
{
	BYTE kind, c, len;
	WORD q;

	if (modid == 0)
		as_error(0x3D);
	advance();
	updatemode();
	if (sectdefault == 0xFF)
		savesc = sc;
	sectdefault = 0;
	if ((sflags & 4) != 0) {
		if (sectab[tvalhi].a != curid) {
			eolerror(0x63);
			return;
		}
		updatelc((BYTE)tvalhi);
		/* ALIGN = 0 only: the predefined sections checked */
	} else {
		if (curid == 0) {
			/* no name (a number): the original writes the new section into the symbol NIL, address 0 of the data */
			eolerror(0x63);
			return;
		}
		if (nextsect >= 15) {
			as_error(0xBA);
			advance();
			return;
		}
		symptr = symaddr(curid);
		S_SETVHI(symptr, nextsect);
		updatelc(nextsect);
		S_ATTR(symptr) = sflags | 4;
		sectab[nextsect].a = curid;
		kind = 1;
		q = (WORD)(symptr + 8);
		len = S_LEN(symptr);
		if (dmem[(WORD)(q + (BYTE)(len - 2))] == 0x5F) {
			c = dmem[(WORD)(q + (BYTE)(len - 1))] | 0x20;
			if (c == 0x62)
				kind = 2;
			else if (c == 0x70)
				kind = 0;
		}
		sectab[nextsect].e = kind;
		nextsect += 1;
	}
	advance();
}

/* $DATA inside a procedure (curprocid): the statements up to $CODE go to the data section; then back to the
   section and mode before. */
static void ifblk(void)
{
	BYTE sv7a, sv78, sv74;

	advance();
	if (curprocid != 0 && indatablk == 0) {
		sv7a = sflag;
		sv78 = sectdefault;
		sectdefault = 0;
		sv74 = sc;
		indatablk = TRUE;
		for (;;) {
			if (tok == 0x7D) {
				eolerror(0xC7);
				break;
			}
			if (tok == 0xA8)
				break;
			if (tok == 0x53) {
				if (slocation == 0xF1) {
					iputeols();
					advance();
					iputeols();
					break;
				}
				if (slocation == 0xF0) {
					advance();
					continue;
				}
			}
			stmt();
		}
		sflag = sv7a;
		indatablk = 0;
		updatemode();
		sectdefault = sv78;
		updatelc(sv74);
	}
}

/* $LISTON, $LISTOFF (listoff counts nesting; records %19 %40, %1A %19 0) and their options $TTY, $BEX (records %19
   with 1, 2, %41, %42); error %B9 for anything else. */
static void listctl(void)
{
	BYTE neg = slocation == 0xE4 ? TRUE : 0;

	if ((lflags & 2) != 0) {
		if (neg == 0xFF) {
			listoff -= 1;
			if (listoff == 0) {
				iputbyte(0x19);
				iputbyte(0x40);
			}
		} else {
			if (listoff == 0) {
				iputbyte(0x1A);
				iputbyte(0x19);
				iputbyte(0);
			}
			listoff += 1;
		}
		advance();
	} else {
		advance();
		for (;;) {
			if (tok != 0x53 || slocation <= 0xEC) {
				as_error(0xB9);
				break;
			}
			iputbyte(0x19);
			switch (slocation) {
			case 0xED: iputbyte(neg == 0xFF ? 0x41 : 1); break;
			case 0xEE: iputbyte(neg == 0xFF ? 2 : 0x42); break;
			}
			if ((lflags & 2) != 0) {
				advance();
				break;
			}
			advance();
		}
	}
}

/* A directive (kind %53, its code in slocation): $SECTION, $LISTON/$LISTOFF, $PAGE (%19 %80 %1A), $ABS, $REL (the
   jumps of the section decided first), $SDEFAULT, $IF/$ELSE/$FI/$THEN (cndlevel), $NONSEGMENTED, $SEGMENTED (error
   %B8 after code), $DATA, $CODE (a code block outside a procedure), $EVEN. Error %B9 when it does not start a
   line. */
void directive(void)
{
	BYTE c, s74, s78;

	iputeols();
	if ((lflags & 1) == 0)
		as_error(0xB9);
	switch (slocation) {
	case 0xE9:
		secstmt();
		break;
	case 0xE4: case 0xEC:
		listctl();
		break;
	case 0xE6:
		iputbyte(0x19);
		iputbyte(0x80);
		iputbyte(0x1A);
		advance();
		break;
	case 0xE0:
		jumpopt(sc);
		orgstmt(1);
		break;
	case 0xE7:
		jumpopt(sc);
		orgstmt(0);
		break;
	case 0xE8:
		if (modid == 0)
			as_error(0x3D);
		advance();
		updatemode();
		if (indatablk != 0)
			updatelc(0);
		else {
			sectdefault = TRUE;
			datasect(savesc);
		}
		break;
	case 0xE3:
		advance();
		c = condval();
		advance();
		if (tok == 0x53 && slocation == 0xEB)
			advance();
		if (c != 0xFF) {
			cndlevel += 1;
			if (c == 0)
				skipblk();
		}
		break;
	case 0xE1:
		if (cndlevel <= 0) {
			eolerror(0xB6);
			advance();
		} else {
			advance();
			skipblk();
		}
		break;
	case 0xE2:
		if (cndlevel <= 0)
			eolerror(0xB6);
		else
			cndlevel -= 1;
		advance();
		break;
	case 0xEB:
		eolerror(0xB6);
		advance();
		break;
	case 0xE5:
		if (segmode == 0xFF)
			as_error(0xB8);
		advance();
		break;
	case 0xEA:
		if (seencode == 0xFF)
			as_error(0xB8);
		segmode = TRUE;
		advance();
		break;
	case 0xF0:
		ifblk();
		break;
	case 0xF1:
		advance();
		if (curprocid == 0) {
			if (modid == 0)
				eolerror(0x3D);
			else if (localdecl != 0)
				eolerror(0x47);
			else {
				s74 = sc;
				s78 = sectdefault;
				lc = alignpc(lc, 0x74);
				outpc();
				for (;;) {
					if (tok == 0xA8 || tok == 0x7D)
						break;
					if (tok == 0x53) {
						if (slocation == 0xF1)
							advance();
						else if (slocation == 0xF0) {
							advance();
							break;
						} else
							directive();
					} else
						line();
				}
				iputeols();
				updatemode();
				sectdefault = s78;
				updatelc(s74);
			}
		}
		break;
	case 0xF2:
		if ((lc & 1) != 0)
			lc += 1;
		outpc();
		advance();
		break;
	default:
		eolerror(0xFF);
		advance();
	}
}
