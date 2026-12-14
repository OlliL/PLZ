/*
 * zobj.c: zobj.p of /lib/asz2 (PLZ/SYS): the output in zobj (-z, t.out): runs of bytes (' ') and words ('!') of up
 * to 254 values (a count 'A' n in front when more than one), relocatable values ('B' section), externals ('#' with
 * 'E' an offset, 'H' 'I' 'J' the parts), segmented addresses ('%%' '$'), the records of sections (%0F), location
 * counters, repeats (%40), symbols and the head of the module. The procedures have the names of the original with
 * zobj_ in front (outdispatch.c).
 */
#include "pass2.h"

static WORD osymcnt;
static WORD bssoffset;   /* the size of all sections */
static BYTE bssiz;       /* a section number (oputsyms) */
static WORD x63e4;
static BYTE *codeoffset; /* the name of a symbol (dmem) */
static WORD codesiz;     /* a symbol (dmem) */
static BYTE x63ea;       /* the length of its name */
static BYTE x63eb;
static WORD dataoffset;
static BYTE x63f0[255];  /* the bytes of a run */
static WORD x64f0[255];  /* the words of a run */
static BYTE x66ee = 1;   /* the number of values in the run */
static BYTE x66ef;       /* the kind of the open run (%32 bytes, %34 words) or of the last record */
/* x66f0 (a WORD) is never used */

/* A byte to the object (blocks of 128). */
static void pz5efa(BYTE c)
{
	if (obj == TRUE) {
		objbuffer[objcount] = c;
		objcount += 1;
		if (objcount == 0x80) {
			writefile(6, &objbuffer[0], 0x80);
			objcount = 0;
		}
	}
}

static void pz5f4a(WORD w)
{
	pz5efa((BYTE)(w / 256));
	pz5efa((BYTE)w);
}

/* The run of bytes. */
static void pz5f70(void)
{
	if (x66ee > 1) {
		pz5efa('A');
		pz5efa(x66ee);
	}
	pz5efa(' ');
	x63eb = 0;
	for (;;) {
		pz5efa(x63f0[x63eb]);
		x63eb += 1;
		if (x63eb == x66ee)
			break;
	}
}

/* The run of words. */
static void pz5fbe(void)
{
	if (x66ee > 1) {
		pz5efa('A');
		pz5efa(x66ee);
	}
	pz5efa('!');
	x63eb = 0;
	for (;;) {
		pz5f4a(x64f0[x63eb]);
		x63eb += 1;
		if (x63eb == x66ee)
			break;
	}
}

/* The open run out; k the kind of what follows. */
static void pz6010(BYTE k)
{
	switch (x66ef) {
	case 0x32: pz5f70(); break;
	case 0x34: pz5fbe(); break;
	}
	x66ef = k;
}

void zobj_oputldbyte(BYTE op, BYTE s, BYTE c)
{
	switch (op) {
	case 0x32:
		if (x66ef == 0x32) {
			x63f0[x66ee] = c;
			x66ee += 1;
			if (x66ee == 0xFF) {
				pz6010(0x32);
				x66ef = 0;
			}
		} else {
			pz6010(0x32);
			x63f0[0] = c;
			x66ee = 1;
		}
		break;
	case 0x33:
		pz6010(0x33);
		pz5efa('B');
		pz5efa(s);
		pz5efa(' ');
		pz5efa(c);
		break;
	default:
		ofilerr(1);
	}
}

void zobj_oputldword(BYTE op, BYTE s, WORD w)
{
	switch (op) {
	case 0x34:
		if (x66ef == 0x34) {
			x64f0[x66ee] = w;
			x66ee += 1;
			if (x66ee == 0xFF) {
				pz6010(0x34);
				x66ef = 0;
			}
		} else {
			pz6010(0x34);
			x64f0[0] = w;
			x66ee = 1;
		}
		break;
	case 0x35: case 0x75: case 0xB5:
		switch (op) {
		case 0x35:
			pz6010(0x35);
			break;
		case 0x75:
			pz6010(0x75);
			pz5efa('G');
			break;
		case 0xB5:
			pz6010(0xB5);
			pz5efa('F');
			break;
		}
		pz5efa('B');
		pz5efa(s);
		pz5efa('!');
		pz5f4a(w);
		break;
	default:
		ofilerr(3);
	}
}

void zobj_oputexref(BYTE op, WORD hi, WORD lo)
{
	pz6010(0x23);
	if ((op & 0x80) != 0)
		pz5efa('H');
	switch (op) {
	case 0x23: case 0xA3: break;
	case 0x63: case 0xE3: pz5efa('J'); break;
	case 0x33: case 0xB3: pz5efa('I'); break;
	case 0x2B: pz5efa('G'); break;
	case 0x27: pz5efa('F'); break;
	default: ofilerr(0x0F);
	}
	if (hi > 0) {
		pz5efa('E');
		pz5f4a(hi);
	}
	pz5efa('#');
	pz5f4a(lo);
}

void zobj_oputldlong(BYTE op, BYTE s, WORD a, WORD b)
{
	pz6010(op);
	switch (op) {
	case 0x36:
		break;
	case 0x37:
		pz5efa('B');
		pz5efa(s);
		break;
	case 0x23:
		zobj_oputldword(0x34, 0, 0);
		zobj_oputexref(0x23, a, b);
		return;
	default:
		ofilerr(2);
	}
	pz5efa('"');
	pz5f4a(a);
	pz5f4a(b);
}

void zobj_oputsaddr(BYTE k, BYTE s, WORD v)
{
	pz6010(k);
	switch (k) {
	case 0:
		pz5efa('%');
		pz5efa(s);
		pz5f4a(v);
		break;
	case 1:
		pz5efa('$');
		pz5efa(s);
		zobj_oputldword(0x34, s, v);
		break;
	case 2: case 3:
		pz5efa('$');
		pz5efa(s);
		break;
	case 4: zobj_oputldword(0x35, s, v); break;
	case 5: zobj_oputldword(0x34, s, v); break;
	case 6:
		pz5efa('H');
		pz5efa('%');
		pz5efa(s);
		pz5f4a(v);
		break;
	case 8: case 9:
		pz5efa('H');
		pz5efa('$');
		pz5efa(s);
		break;
	case 0x0A: zobj_oputldbyte(0x33, s, (BYTE)v); break;
	case 7:
		pz5efa('H');
		pz5efa('$');
		pz5efa(s);
		zobj_oputldbyte(0x32, s, (BYTE)v);
		break;
	case 0x0B: zobj_oputldbyte(0x32, s, (BYTE)v); break;
	default: ofilerr(0x0D);
	}
}

void zobj_oputbegsec(BYTE s)
{
	pz6010(0x0F);
	pz5efa(0x0F);
	pz5efa(s);
}

void zobj_oputlocnt(BYTE k, WORD v)
{
	pz6010(k);
	pz5efa(k);
	pz5f4a(v);
}

/* Record %0C copied. */
void zobj_oputmess(void)
{
	pz6010(0x0C);
	x63eb = getifilebyte();
	pz5efa(0x0C);
	pz5efa(x63eb);
	for (;;) {
		pz5efa(getifilebyte());
		x63eb -= 1;
		if (x63eb == 0)
			break;
	}
}

void zobj_oputrep(BYTE n)
{
	pz6010(0x40);
	pz5efa(0x40);
	pz5efa(n);
}

/* The name of the symbol (codeoffset, x63ea). */
static void pz6508(void)
{
	x63eb = 0;
	for (;;) {
		pz5efa(codeoffset[x63eb]);
		x63eb += 1;
		if (x63eb == x63ea)
			break;
	}
}

/* The symbol n: its record, the length and the place of its name. */
static void pz6546(WORD n)
{
	codesiz = findsym2(n);
	x63ea = S_LEN(codesiz) & 0x7F;
	x63e4 = codesiz;
	codeoffset = DM(x63e4 + 8);
}

/* A symbol record (k 4 a section, 7 external, 5 6 global); returns 1 for an external. */
static WORD oputsym(BYTE k, BYTE s, WORD n)
{
	WORD r = 0;

	pz6546(n);
	switch (k) {
	case 4:
		pz5efa(k);
		pz5efa((BYTE)(x63ea + 3));
		pz5efa((BYTE)S_VLO(codesiz));
		pz5f4a(sectab[s].f);
		break;
	case 7:
		pz5efa(k);
		pz5efa((BYTE)(x63ea + 2));
		pz5f4a(0);
		r = 1;
		break;
	case 5: case 6:
		pz5efa(k);
		pz5efa((BYTE)(x63ea + 7));
		switch (S_KIND(codesiz)) {
		case 0x71: case 0x6F: case 0x6E:
			codesiz = findsym2(S_VLO(codesiz));
		}
		pz5f4a(S_VHI(codesiz));
		pz5f4a(S_VLO(codesiz));
		pz5efa(0);
		pz5f4a(0);
		break;
	default:
		ofilerr(0x10);
	}
	pz6508();
	return r;
}

/* The symbols of kind k in the order of the symbol space: 7 the externals used (their number in vlo), 5 the
   globals, %0E the internals (not asked for). */
static void scansym(BYTE k)
{
	WORD n = 0, i, t;
	BYTE a, len;

	(void)n;
	i = dget(A_wtab);
	for (;;) {
		if (i >= nextpos)
			break;
		codesiz = findsym2(i);
		len = S_LEN(codesiz) & 0x7F;
		switch (S_KIND(codesiz)) {
		case 0x6E: case 0x6B: case 0x6F: case 0x71:
			if (len != 0) {
				switch (S_KIND(codesiz)) {
				case 0x6F: case 0x71:
					t = S_VLO(codesiz);
					codesiz = findsym2(S_VLO(codesiz));
					break;
				case 0x6E:
					t = S_VLO(codesiz);
					break;
				default:
					t = i;
				}
				a = S_ATTR(codesiz);
				switch (k) {
				case 0x0A:
					break;
				case 0x0E:
					if ((a & 0x80) != 0)
						osymcnt = (WORD)(osymcnt + oputsym(0x0E, 0, i));
					break;
				case 5:
					if ((a & 4) != 0 && (a & 0x10) != 0)
						osymcnt = (WORD)(osymcnt + oputsym((a & 1) == 0 ? 5 : 6, 0, i));
					break;
				case 7:
					if ((a & 8) != 0 && (a & 0x20) != 0) {
						n = oputsym(7, 0, i);
						codesiz = findsym2(t);
						S_SETVLO(codesiz, osymcnt);
						osymcnt = (WORD)(osymcnt + n);
					}
					break;
				}
			}
		}
		i = (WORD)((len + 8 + 1) / 2 + i);
	}
}

/* The sections, the externals, the globals. */
void zobj_oputsyms(void)
{
	bssiz = 0;
	if (nextsect > 0) {
		for (;;) {
			if (sectab[bssiz].a != 0xFFFF)
				osymcnt = (WORD)(osymcnt + oputsym(4, bssiz, sectab[bssiz].a));
			bssiz += 1;
			if (bssiz == nextsect)
				break;
		}
	}
	scansym(7);
	scansym(5);
}

/* The sizes of the sections (made even) summed. */
static void pz68f0(BYTE n, BYTE s)
{
	for (;;) {
		dataoffset = fixsecsize(sectab[s].f);
		sectab[s].f = dataoffset;
		bssoffset = (WORD)(bssoffset + dataoffset);
		s += 1;
		if (s == n)
			break;
	}
}

/* The head of the module: 1 (segmented) or 2, the name of the first symbol (the module), the size, %0C 1 0. */
void zobj_oputmod(void)
{
	pz68f0(nextsect, 0);
	pz6546(dget(A_wtab));
	if (segmode == TRUE) {
		pz5efa(1);
		pz5efa((BYTE)(x63ea + 4));
		pz5f4a(0);
	} else {
		pz5efa(2);
		pz5efa((BYTE)(x63ea + 2));
	}
	pz5f4a(bssoffset);
	pz6508();
	pz5efa(0x0C);
	pz5efa(1);
	pz5efa(0);
}

void zobj_oputendmod(void)
{
	pz6010(3);
	pz5efa(3);
}

/* The files of pass 2: the listing (unit 5, -l), the object (6); the intermediate file and the source from their
   start. */
void zobj_inip2f(void)
{
	if (mlist == TRUE)
		as_fopen(5, &lstfnb[0], 1);
	if (obj == TRUE)
		as_fopen(6, &objfnb[0], 1);
	if (ifileflg == TRUE) {
		if (SEEK(7, 0, 0, 0) != 0x80)
			ofilerr(0x0E);
		readfile(7, &ifilebuf[0], 0x100);
	}
	if (SEEK(4, 0, 0, 0) != 0x80)
		ofilerr(0x0C);
}
