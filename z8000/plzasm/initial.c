/*
 * initial.c: initial.p of /bin/as (PLZ/SYS), the overlay of pass 1: sections (the location counter per section,
 * datasect) and initial values (records %1D %1E %1F, strings %41, repeats %40, %13 .. %12).
 */
#include "pass1.h"

/* Empties opbuffer. */
void resetopbuffer(void)
{
	opbufptr = &opbuffer[0];
}

/* lc += n, nothing written. */
void addtolc(WORD n)
{
	lc = (WORD)(lc + n);
}

/* Keeps lc in the section (b in absolute, c in relocatable mode). */
void updatemode(void)
{
	if (locmode == 1)
		sectab[sc].b = lc;
	else
		sectab[sc].c = lc;
}

/* Leaves the current section (its size, lc, mode kept) and enters section s. */
void intupdatelc(BYTE s)
{
	if (sc != 0xFF) {
		if (locmode == 0 && sectab[sc].f < lc)
			sectab[sc].f = lc;
		updatemode();
		sectab[sc].d = locmode;
	}
	sc = s;
	locmode = sectab[sc].d;
	if (locmode == 0)
		lc = sectab[sc].c;
	else
		lc = sectab[sc].b;
	locflag = 0;
	haslabels();
}

/* intupdatelc and record %0F with the section, when it changes. */
void updatelc(BYTE s)
{
	if (s != sc) {
		intupdatelc(s);
		iputbyteval(0x0F, s);
	}
}

/* The default section of declarations: data (f 1) or code (0); switched to at once under $SDEFAULT. */
void datasect(BYTE f)
{
	if (sectdefault == 0xFF)
		updatelc(f != 0 ? 1 : 0);
	savesc = f;
}

/* Makes lc even when the type t needs it: a fill byte (%1D, %20 %FF), or only the counter without
   initialisation. */
static void alignto(WORD t)
{
	if (alignpc(lc, t) != lc) {
		if (initmode == 1)
			lc += 1;
		else {
			advpc(1);
			iputbyte(0x1D);
			iputbyteval(0x20, 0xFF);
		}
	}
}

/* One initial value of size bytes (record code %1D byte, %1E word, %1F long and the expression from opbuffer); ?
   or an early ] leave the place uninitialised. */
static void initval(WORD t, WORD size, BYTE code)
{
	BYTE ok = 1;

	if (tok == 0x96 || emptybrks != 0) {
		alignto(t);
		addtolc(size);
		outpc();
		if (emptybrks == 0)
			advance();
	} else {
		if (initmode == 2)
			ok = initexpr();
		if (ok == 0)
			initmode = 1;
		if (initmode != 1) {
			alignto(t);
			advpc(size);
			iputbyte(code);
			iputopr();
			opbufptr = endopbufptr;
		}
	}
}

/* A BYTE initial value (or only the place). */
void initb(void)
{
	if (initmode != 1) {
		initval(0x73, 1, 0x1D);
		if (initmode != 1)
			return;
	}
	lc += 1;
}

/* A WORD initial value (or only the place, made even). */
void allocword(void)
{
	if (initmode != 1) {
		initval(0x74, 2, 0x1E);
		if (initmode != 1)
			return;
	}
	lc = (WORD)(alignpc(lc, 0x74) + 2);
}

/* A LONG initial value (or only the place, made even). */
void alloclong(void)
{
	if (initmode != 1) {
		initval(0x75, 4, 0x1F);
		if (initmode != 1)
			return;
	}
	lc = (WORD)(alignpc(lc, 0x75) + 4);
}

/* The initial values of a record: its fields in order, the end made even. */
void recordinit(WORD t)
{
	WORD m, p = symaddr(t), stop;

	if (initmode == 1)
		addtolc(S_VHI(p));
	else {
		m = S_VLO(p);
		stop = (WORD)(S_VHI(p) + lc);
		for (;;) {
			if (m == 0)
				break;
			p = symaddr(m);
			m = S_VLO(p);
			p = symaddr(S_VHI(p));
			alignto(S_VHI(p));
			initvar(S_VHI(p));
		}
		if (stop != lc)
			alignto(0x74);
	}
}

/* A string initial value (record %41 and the bytes), strings that follow appended; returns the length so far,
   warning %51 when it is longer than max. */
static WORD string(WORD max, WORD n)
{
	WORD r = n;
	BYTE *p;
	BYTE len = tokbuf[0];

	r = (WORD)(r + len);
	tokbuf[0] = 0;
	if (r > max) {
		r = max;
		eolerror(0x51);
	}
	advpc(len);
	iputbyteval(0x41, len);
	iputbyte(0x20);
	p = &toktext[0];
	for (;;) {
		if (len <= 0)
			break;
		iputbyte(*p);
		len -= 1;
		p++;
	}
	advance();
	if (nexttok == 0x68)
		r = string(max, r);
	return r;
}

/* One element of a list of an open array: TRUE when it was an initial value. */
static BYTE initscalar(WORD t)
{
	BYTE ok = TRUE;
	WORD p;

	switch (t) {
	case 0x73: initval(0x73, 1, 0x1D); break;
	case 0x74: initval(0x74, 2, 0x1E); break;
	case 0x75: initval(0x75, 4, 0x1F); break;
	default:
		p = symaddr(t);
		if (S_KIND(p) == 0x78)
			ok = initscalar(S_VLO(p));
		else {
			eolerror(0x42);
			ok = 0;
		}
	}
	if (initmode == 1)
		ok = 0;
	return ok;
}

/* A repeated value: record %40 with a count (255 at most), the code and the expression; returns the count left. */
static WORD putrep(WORD n, BYTE code, WORD size)
{
	WORD cnt = 0xFF, tot; /* RET_BYTE, a local */

	if (n < cnt)
		cnt = n;
	tot = (WORD)(cnt * size);
	advpc(size);
	iputbyte(0x40);
	iputbyte((BYTE)cnt);
	iputbyte(code);
	flushb();
	addtolc((WORD)(tot - size));
	return (WORD)(n - cnt);
}

/* The initial values of an array: an open array takes its length from them (a string, a list); else no init, a
   string, a list, or one value for all (%40 repeats, between %13 and %12 when more than 255). */
void initarr(WORD t)
{
	WORD n, esz, tot, d, p;
	BYTE code;

	p = symaddr(t);
	t = S_VHI(p);
	d = S_VLO(p);
	p = symaddr(d);
	if (stararray == 0xFF) {
		n = 0;
		switch (initmode) {
		case 4:
			if (findtype(t) != 0x73)
				eolerror(0x8D);
			else
				n = string(0xFFFF, 0);
			p = symaddr(d);
			S_SETVHI(p, n);
			advance();
			break;
		case 3:
			eolerror(0x3F);
			break;
		case 2:
			n = 0;
			for (;;) {
				if (initscalar(t) == 0)
					break;
				n += 1;
			}
			p = symaddr(d);
			S_SETVHI(p, n);
			break;
		}
		return;
	}
	n = S_VHI(p);
	esz = getsize(t, 0);
	tot = (WORD)(esz * n);
	switch (initmode) {
	case 1:
		addtolc(tot);
		break;
	case 4:
		if (tot != n)
			eolerror(0x8D);
		else
			addtolc((WORD)(n - string(n, 0)));
		advance();
		break;
	case 2:
		for (;;) {
			if (n <= 0)
				break;
			initvar(t);
			n -= 1;
		}
		break;
	case 3:
		switch (t) {
		case 0x73: code = 0x1D; break;
		case 0x74: code = 0x1E; break;
		case 0x75: code = 0x1F; break;
		default: code = 0;
		}
		if (code == 0 || n < 3) {
			for (;;) {
				if (n <= 0)
					break;
				initvar(t);
				n -= 1;
			}
		} else {
			alignto(t);
			n = putrep(n, code, esz);
			if (n != 0) {
				iputbyte(0x13);
				for (;;) {
					n = putrep(n, code, esz);
					if (n == 0)
						break;
				}
				iputbyte(0x12);
			}
			opbufptr = endopbufptr;
		}
		break;
	}
}
