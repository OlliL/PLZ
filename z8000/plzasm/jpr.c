/*
 * jpr.c: jpr.p of /bin/as (PLZ/SYS), the overlay of pass 1: the jump optimizer: a dummy instruction, the range of
 * a jump, the jumps and their labels, the relaxation of JPR (JR or JP) and CALLR (CALR or CALL), the jump
 * directives.
 *
 * An open jump (its size not known yet) has three symbols: its label (kind %7F, the list of the section from
 * sectab.i linked by vlo, %FF the end; vhi its place), its place (kind %80: vhi the target symbol, vlo the address,
 * grp 1 nonsegmented or 2 segmented, attr the opcode %DA or %DB) and its target (kind %81: vhi the symbol jumped
 * to, vlo a symbol of kind %82 with an offset or %FF). The tables of jumpopt live in the symbol space (borrowsym):
 * jtab, a JREC of 6 bytes per open jump (dist INTEGER, grow WORD, between: the queue), then qtab, the queue entries
 * of 4 bytes (link, the number of a jump); growtab a word per jump. All are dmem addresses here.
 */
#include "pass1.h"

#define MA 4
#define MB 8
#define MC 1

#define J_DIST(n) S16(dget((WORD)(jtab + 6 * (WORD)(n))))
#define J_SETDIST(n, v) dput((WORD)(jtab + 6 * (WORD)(n)), (WORD)(v))
#define J_GROW(n) dget((WORD)(jtab + 6 * (WORD)(n) + 2))
#define J_SETGROW(n, v) dput((WORD)(jtab + 6 * (WORD)(n) + 2), (WORD)(v))
#define J_BETW(n) dget((WORD)(jtab + 6 * (WORD)(n) + 4))
#define J_SETBETW(n, v) dput((WORD)(jtab + 6 * (WORD)(n) + 4), (WORD)(v))
#define Q_LINK(q) dget((WORD)(q))
#define Q_SETLINK(q, v) dput((WORD)(q), (WORD)(v))
#define Q_NUM(q) dmem[(WORD)((q) + 2)]
#define GROWTAB(n) dget((WORD)(growtab + 2 * (WORD)(n)))
#define GROWTAB_SET(n, v) dput((WORD)(growtab + 2 * (WORD)(n)), (WORD)(v))

WORD jmemlen;
WORD jtab;
BYTE jprflag;
WORD growtab;
BYTE jchanged;
WORD qmiss;
WORD qtab;
WORD qn;
WORD jmem;
WORD lastjlab[15] = {0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF,
		     0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF};
BYTE njumps;
WORD jtabsz;
static BYTE msglong[] = " !=== long jump ===! ";
static BYTE msgshort[] = " !=== short jump ===! ";
static BYTE trc;
static WORD tcnt;
static BYTE msgnosp[] = "!=== Jump opt: no space, all set long ===!\r";
static BYTE msgcall[] = "\r!=== Jump opt called ===!\r";

/* A dummy instruction of 4 bytes (record %16 0) after an error. */
static void dummyins(void)
{
	advpc(4);
	outcw(0x16, 0);
}

/* Whether the distance d fits the short form: -254..256 for JPR (%DA, JR), -4092..4098 for CALLR (CALR). */
static BYTE inrange(INTEGER d, BYTE op)
{
	if (op == 0xDA)
		return d >= -254 && d <= 256 ? TRUE : FALSE;
	return d >= -4092 && d <= 4098 ? TRUE : FALSE;
}

/* The symbol behind t, its aliases followed (the kinds %6C %6D %6E %6F %70 %71 %72). */
static WORD basetype(WORD t)
{
	WORD r = symaddr(t);

	switch (S_KIND(r)) {
	case 0x6E: case 0x6D: case 0x70: case 0x72: case 0x6F: case 0x71: case 0x6C:
		r = basetype(S_VLO(r));
	}
	return r;
}

/* What a jump to t can be: 3 a label of the current section with the same mode (absolute or not, x), so its size
   is open; 2 a label of another section or mode (long); 0 anything else. */
static BYTE kindof(WORD t, BYTE x)
{
	WORD p = basetype(t);
	BYTE f = S_ATTR(p) & (MA | MB | MC), k = 0;

	if (((MA | MB) & f) == MA) {
		k = 3;
		if (S_VHI(p) != sc || (f & MC) != x)
			k = 2;
	}
	return k;
}

/* The size of a jump of distance a (b with the worst growth of the jumps in between) for the opcode op: 1 short
   (both in range), 3 short now but open, 2 long. */
static BYTE jumpsize(INTEGER a, INTEGER b, BYTE op)
{
	BYTE k = 2;

	if (inrange(a, op) != 0) {
		k = 1;
		if (inrange(b, op) == 0)
			k = 3;
	}
	return k;
}

/* Writes a jump of n bytes: the address record, record %16 with the opcode c, and %20 and the condition code when
   it has one (b). */
static void emit(WORD a, BYTE b, WORD c)
{
	advpc(a);
	outcw(0x16, c);
	if (b != 0)
		iputbyteval(0x20, condcode);
}

/* The long form of JPR (%DA: JP, opcode %B5 with a condition, %B8 without) or CALLR (CALL, %27): 4 bytes (6
   segmented); with -^ the message. */
static void longjmp_(BYTE c, BYTE op)
{
	WORD opc = 0x27;

	if (trace != 0)
		tcnt = PUTSEQ(2, &msglong[0], 21, &trc);
	if (op == 0xDA)
		opc = c != 0 ? 0xB5 : 0xB8;
	emit(segmode != 0 ? 6 : 4, c, opc);
}

/* The short form of JPR (%DA: JR, opcode %BA with a condition, %BB without) or CALLR (CALR, %29): 2 bytes; with -^
   the message. */
static void shortjmp(BYTE c, BYTE op)
{
	WORD opc = 0x29;

	if (trace != 0)
		tcnt = PUTSEQ(2, &msgshort[0], 22, &trc);
	if (op == 0xDA)
		opc = c != 0 ? 0xBA : 0xBB;
	emit(2, c, opc);
}

/* A jump label of the assembler for a jump whose size is open: three symbols (the label, kind %7F, in the list of
   the section, linked by vlo; its place %80 with the address; its target %81) and one more open jump in the section
   (g). */
static WORD newlabel(void)
{
	WORD r, b, c, p;

	jprflag = TRUE;
	r = newsymbol();
	b = newsymbol();
	c = newsymbol();
	p = symaddr(c);
	S_KIND(p) = 0x81;
	S_SETVHI(p, 0xFF);
	S_SETVLO(p, 0xFF);
	S_ATTR(p) = 0;
	p = symaddr(b);
	S_KIND(p) = 0x80;
	S_SETVHI(p, c);
	S_SETVLO(p, lc);
	S_GRP(p) = segmode == TRUE ? 2 : 1;
	S_ATTR(p) = 0;
	p = symaddr(r);
	S_KIND(p) = 0x7F;
	S_GRP(p) = sectab[sc].g;
	S_ATTR(p) = locmode | 0x40;
	S_SETVHI(p, b);
	S_SETVLO(p, 0xFF);
	if (sectab[sc].i == 0xFF)
		sectab[sc].i = r;
	else {
		p = symaddr(lastjlab[sc]);
		S_SETVLO(p, r);
	}
	sectab[sc].g += 1;
	lastjlab[sc] = r;
	return r;
}

/* jprflag: whether the current section has open jumps. */
void haslabels(void)
{
	jprflag = sectab[sc].g > 0 ? TRUE : FALSE;
}

/* An entry of the queue of the jumps in between (qtab); *f TRUE when the memory is full (counted in qmiss; the
   entry is then the one behind the last, written again and again). */
static WORD allocq(BYTE *f)
{
	WORD a = (WORD)(qtab + 4 * qn);

	if ((WORD)((WORD)((qn + 1) * 4) + jtabsz) > jmemlen) {
		*f = TRUE;
		qmiss += 1;
	} else {
		*f = FALSE;
		qn += 1;
	}
	return a;
}

/* The address of the target of the jump label x plus y: returns 0 when it overflows a word, the address in *v. */
static BYTE fits(WORD x, WORD y, WORD *v)
{
	WORD p = symaddr(x);
	LONG sum = y;

	if (S_VLO(p) != 0xFF) {
		p = symaddr(S_VLO(p));
		sum += (LONG)S_VHI(p) << 16 | S_VLO(p);
		if ((WORD)(sum >> 16) != 0)
			return 0;
	}
	*v = (WORD)sum;
	return 1;
}

/* The open jumps that lie between lo and hi (the queue of their numbers, built with allocq) and the most they can
   grow together (*total). *ok FALSE when the queue ran out of memory. Returns the first entry. */
static WORD chain(WORD lo, WORD hi, WORD *total, BYTE *ok)
{
	BYTE n = 0, f, m = FALSE;
	WORD nx, v, p, q = 0, first = 0;

	*ok = TRUE;
	*total = 0;
	p = symaddr(sectab[sc].i);
	for (;;) {
		nx = S_VLO(p);
		p = symaddr(S_VHI(p));
		v = S_VLO(p);
		if (v != lo) {
			if ((v < lo && v >= hi) || (v > lo && v < hi)) {
				m = TRUE;
				if (first == 0) {
					first = allocq(&f);
					q = first;
				} else {
					Q_SETLINK(q, allocq(&f));
					q = Q_LINK(q);
				}
				if (f == TRUE)
					*ok = FALSE;
				Q_NUM(q) = n;
				*total = (WORD)(*total + (WORD)(BYTE)(longtable[S_GRP(p)] - shorttable[S_GRP(p)]));
			} else if (m == TRUE) {
				Q_SETLINK(q, 0);
				break;
			}
		}
		if (nx == 0xFF) {
			if (first != 0)
				Q_SETLINK(q, 0);
			break;
		}
		p = symaddr(nx);
		n += 1;
	}
	return first;
}

/* First pass over the open jumps of the section: each gets its distance (dist) or is marked long (grow %FFFF); for
   the short ones the jumps in between are chained. FALSE when the memory for the chains was not enough (the result
   of the last chain). */
static BYTE relax(void)
{
	BYTE r = TRUE, n = 0, f, ok;
	INTEGER d, w = 2, delta, e;
	WORD p, v = 0, base_, cur, nx, t, ty, s, g;

	nx = sectab[sc].i;
	if (segmode != 0)
		w = 4;
	qmiss = 0;
	qn = 0;
	for (;;) {
		cur = nx;
		if (cur == 0xFF)
			break;
		p = symaddr(cur);
		d = S16(0 - S_GRP(p));
		nx = S_VLO(p);
		f = S_ATTR(p) & 1;
		p = symaddr(S_VHI(p));
		base_ = S_VLO(p);
		t = S_VHI(p);
		ty = S_VHI(symaddr(t));
		p = basetype(ty);
		s = S_VLO(p);
		d = S16(d + S_GRP(p));
		if (kindof(ty, f) != 3)
			J_SETGROW(n, 0xFFFF);
		else {
			ok = fits(t, s, &v);
			if (ok == 0)
				J_SETGROW(n, 0xFFFF);
			else {
				delta = S16(v - base_);
				e = S16(d * w + delta);
				p = symaddr(S_VHI(symaddr(cur)));
				switch (jumpsize(delta, e, S_ATTR(p))) {
				case 2: J_SETGROW(n, 0xFFFF); break;
				case 1: J_SETDIST(n, 0); break;
				case 3: J_SETDIST(n, delta); break;
				}
			}
		}
		n += 1;
	}
	n = 0;
	p = symaddr(sectab[sc].i);
	for (;;) {
		nx = S_VLO(p);
		p = symaddr(S_VHI(p));
		base_ = S_VLO(p);
		p = symaddr(S_VHI(p));
		p = basetype(S_VHI(p));
		if (J_GROW(n) != 0xFFFF && J_DIST(n) != 0) {
			v = S_VLO(p);
			J_SETBETW(n, chain(base_, v, &g, &r));
			J_SETGROW(n, g);
		}
		if (nx == 0xFF)
			break;
		p = symaddr(nx);
		n += 1;
	}
	return r;
}

/* Makes the open jump c (label j) long (attr: %40 off, %80 on) and adds its growth to the distance of every jump
   that has it in between. */
static void setlong(BYTE c, WORD j)
{
	BYTE delta, n = 0;
	WORD p = symaddr(j), q;

	S_ATTR(p) = (BYTE)((S_ATTR(p) ^ 0x40) | 0x80);
	p = symaddr(S_VHI(p));
	delta = (BYTE)(longtable[S_GRP(p)] - shorttable[S_GRP(p)]);
	for (;;) {
		q = J_BETW(n);
		for (;;) {
			if (q == 0)
				break;
			if (Q_NUM(q) == c) {
				if (J_DIST(n) < 0)
					J_SETDIST(n, J_DIST(n) - (INTEGER)delta);
				else
					J_SETDIST(n, J_DIST(n) + (INTEGER)delta);
				break;
			}
			q = Q_LINK(q);
		}
		if (n == (BYTE)(njumps - 1))
			break;
		n += 1;
	}
}

/* The growth of the section behind each open jump (growtab, cumulative), record %2B and the section to the
   intermediate file; the section has no open jumps any more. */
static BYTE fill(void)
{
	WORD p = symaddr(sectab[sc].i), sum = 0, nx;
	BYTE n = 0;

	if (jmemlen == 0) {
		jmem = borrowsym((WORD)(njumps * 2), &jmemlen);
		if (jmemlen == 0)
			return FALSE;
		growtab = jmem;
	} else
		growtab = jtab;
	for (;;) {
		nx = S_VLO(p);
		if ((S_ATTR(p) & 0x80) != 0) {
			p = symaddr(S_VHI(p));
			sum = (WORD)(sum + (WORD)(BYTE)(longtable[S_GRP(p)] - shorttable[S_GRP(p)]));
		}
		GROWTAB_SET(n, sum);
		if (nx == 0xFF)
			break;
		n += 1;
		p = symaddr(nx);
	}
	iputbyte(0x2B);
	iputbyte(sc);
	sectab[sc].i = 0xFF;
	sectab[sc].g = 0;
	return TRUE;
}

/* Makes every open jump long whose distance (with the growth so far) is out of range, until nothing changes. */
static void growall(void)
{
	BYTE n = 0, chg = 0;
	WORD nx, cur = sectab[sc].i, p = symaddr(cur);

	for (;;) {
		nx = S_VLO(p);
		if ((S_ATTR(p) & 0x80) == 0) {
			if (inrange(J_DIST(n), S_ATTR(symaddr(S_VHI(p)))) == 0) {
				chg = TRUE;
				setlong(n, cur);
				jchanged = TRUE;
			}
		}
		if (nx == 0xFF) {
			if (chg == 0)
				break;
			chg = 0;
			n = 0;
			cur = sectab[sc].i;
			p = symaddr(cur);
		} else {
			p = symaddr(nx);
			cur = nx;
			n += 1;
		}
	}
}

/* Second pass: a jump that was short with the worst case but is out of range now, or was marked long, is set
   long. */
static void recheck(void)
{
	BYTE n = 0, f;
	WORD p, nx, base_, v = 0, cur = sectab[sc].i, t, u;

	p = symaddr(cur);
	for (;;) {
		nx = S_VLO(p);
		u = S_VHI(p);
		p = symaddr(u);
		base_ = S_VLO(p);
		t = S_VHI(p);
		f = S_ATTR(p);
		p = symaddr(t);
		p = basetype(S_VHI(p));
		if (J_GROW(n) != 0xFFFF) {
			v = S_VLO(p);
			if (base_ >= v) {
				(void)fits(t, v, &v);
				base_ = (WORD)(base_ + J_GROW(n));
			} else
				(void)fits(t, (WORD)(J_GROW(n) + v), &v);
			if (inrange(J_DIST(n), f) == 0 && inrange(S16(v - base_), f) == TRUE) {
				setlong(n, cur);
				jchanged = TRUE;
			}
		} else {
			setlong(n, cur);
			jchanged = TRUE;
		}
		if (nx == 0xFF)
			break;
		cur = nx;
		p = symaddr(nx);
		n += 1;
	}
}

/* Moves the labels of the section that lie behind open jumps (grp) by the growth of those jumps (growtab). */
static void fixsyms(void)
{
	WORD cur = dget(A_wtab), p;

	for (;;) {
		if (cur >= nextpos)
			break;
		p = symaddr(cur);
		if (S_KIND(p) == 0x6B) {
			if ((S_ATTR(p) & (locmode | MA)) != 0 && S_VHI(p) == sc && S_GRP(p) != 0) {
				S_SETVLO(p, (WORD)(S_VLO(p) + GROWTAB((BYTE)(S_GRP(p) - 1))));
				S_GRP(p) = 0;
			}
		}
		cur = (WORD)(cur + ((S_LEN(p) & 0x7F) + 8 + 1) / 2);
	}
}

/* No memory for the optimisation: every open jump of the section is long. */
static void alllong(void)
{
	WORD p, nx;

	if (trace != 0)
		tcnt = PUTSEQ(2, &msgnosp[0], 43, &trc);
	p = symaddr(sectab[sc].i);
	for (;;) {
		nx = S_VLO(p);
		S_ATTR(p) = (BYTE)((S_ATTR(p) ^ 0x40) | 0x80);
		if (nx == 0xFF)
			break;
		p = symaddr(nx);
	}
	jchanged = TRUE;
}

/* Clears the table of the open jumps (jtab). */
static void clrtab(void)
{
	BYTE n = 0;

	for (;;) {
		J_SETDIST(n, 0);
		J_SETGROW(n, 0);
		J_SETBETW(n, 0);
		if (n == (BYTE)(njumps - 1))
			break;
		n += 1;
	}
}

/* Decides the size of every open jump of section s (relax, recheck, growall; all long without memory), writes the
   result (fill) and moves the labels (fixsyms). Called when a section is left or a symbol difference crosses open
   jumps. */
void jumpopt(BYTE s)
{
	BYTE old, r;

	if (ovfdone != 0)
		return;
	old = sc;
	intupdatelc(s);
	if (sectab[sc].i == 0xFF) {
		intupdatelc(old);
		return;
	}
	if (trace != 0)
		tcnt = PUTSEQ(2, &msgcall[0], 27, &trc);
	njumps = sectab[sc].g;
	jchanged = 0;
	jtabsz = (WORD)(njumps * 6);
	jmem = borrowsym(jtabsz, &jmemlen);
	for (;;) {
		if (jmemlen == 0) {
			alllong();
			break;
		}
		jtab = jmem;
		clrtab();
		qtab = (WORD)(jtab + 6 * (WORD)njumps);
		r = relax();
		if (r == 0) {
			jmem = borrowsym((WORD)((WORD)((qmiss + qn) * 4) + jtabsz), &jmemlen);
			if (jmemlen == 0) {
				alllong();
				break;
			}
			jtab = jmem;
			clrtab();
			qtab = (WORD)(jtab + 6 * (WORD)njumps);
			r = relax();
		}
		recheck();
		growall();
		break;
	}
	r = fill();
	if (r == 0) {
		as_error(0xE7);
		if (tok != 0x7D)
			symovf();
	} else {
		addtolc(GROWTAB((BYTE)(njumps - 1)));
		if (sc == old) {
			advpc(0);
			jprflag = 0;
		}
		if (jchanged == TRUE) {
			fixsyms();
			jchanged = 0;
		}
	}
	intupdatelc(old);
}

/* jumpopt for every section (at the end of pass 1). */
void jumpall(void)
{
	BYTE n = 0;

	for (;;) {
		jumpopt(n);
		sectab[n].i = 0;
		n += 1;
		if (n == nextsect)
			break;
	}
}

/* A jump to t with the condition c2 (condcode) and the opcode c3: short or long when that is known, else (and not
   -j) a new open jump label and record %27; returns the place symbol of the label (0 when none). a4: an offset added
   to the target. */
static WORD jump(WORD t, BYTE c2, BYTE c3, WORD a4)
{
	WORD lab, sz, p, r = 0;
	BYTE k;
	INTEGER e, d, w = 2;

	if (segmode != 0)
		w = 4;
	k = kindof(t, locmode & 1);
	if (k == 3) {
		p = basetype(t);
		d = S16(S_VLO(p) + a4 - lc);
		e = S16(((long)S16(S_GRP(p)) - (long)sectab[sc].g) * w + d);
		k = jumpsize(d, e, c3);
	}
	switch (k) {
	case 1:
		shortjmp(c2, c3);
		break;
	case 2:
		longjmp_(c2, c3);
		break;
	default:
		if (jflag == 0) {
			if (sectab[sc].g == 0xFF)
				jumpopt(sc);
		} else {
			longjmp_(c2, c3);
			return r;
		}
		lab = newlabel();
		p = symaddr(lab);
		r = S_VHI(p);
		p = symaddr(r);
		S_ATTR(p) = c3;
		sz = shorttable[S_GRP(p)];
		p = symaddr(S_VHI(p));
		S_SETVHI(p, t);
		lc = alignpc(lc, 0x74);
		advpc(sz);
		outcw(0x27, lab);
		if (c2 == TRUE) {
			iputbyte(2);
			iputbyteval(0x20, condcode);
		} else
			iputbyte(1);
	}
	return r;
}

/* An unconditional JPR to t (the jumps of DO, EXIT, REPEAT, IF) and record %23 of the target. */
void jmpdir(WORD t, BYTE c)
{
	(void)jump(t, c, 0xDA, 0);
	outcw(0x23, t);
}

/* A jump with condition and offset a4; with an offset the place records a symbol of kind %82 for it. */
static void jmpcond(WORD t, BYTE c2, BYTE c3, WORD a4)
{
	WORD r = jump(t, c2, c3, a4), lab, p;

	if (a4 != 0) {
		if (r != 0) {
			lab = newsymbol();
			p = symaddr(lab);
			S_KIND(p) = 0x82;
			S_ATTR(p) = 0;
			S_SETVHI(p, 0);
			S_SETVLO(p, a4);
			p = symaddr(S_VHI(symaddr(r)));
			S_SETVLO(p, lab);
		}
		iputopr();
	} else
		outcw(0x23, t);
}

/* JPR and CALLR (op %DA, %DB), the instructions whose size the assembler chooses: an optional condition code (not
   for CALLR), then the target; error %5C (and a dummy instruction) for a wrong operand. */
void jmpop(BYTE op)
{
	BYTE f = 0, ok;
	WORD a = 0, b = 0, c = 0;

	advance();
	if (tok == 0x58) {
		if (op == 0xDB) {
			dummyins();
			as_error(0x5C);
			return;
		}
		condcode = (BYTE)slocation;
		advance();
		f = TRUE;
	}
	ok = operand3(&a, &b, &c);
	if (ok != TRUE) {
		dummyins();
		as_error(0x5C);
	} else
		jmpcond(a, f, op, c);
}
