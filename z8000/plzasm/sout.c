/*
 * sout.c: sout.p of /lib/as2 (PLZ/SYS): the output in a.out (E711 nonsegmented, E607 segmented): the object buffer
 * (unit 6) and the relocation buffer (unit 8, a temporary file), a relocation word per word of code, the positions
 * in the object file (SEEK), the symbol table (entries of 14 bytes), the segment table and the header, the
 * relocation file copied behind the code; the files of pass 2 opened (inip2f). The procedures have the names of the
 * original with sout_ in front (outdispatch.c chooses between this module and zobj.c).
 */
#include "pass2.h"

static WORD bssoffset;
static WORD bssiz[2];
static WORD codeoffset;
static WORD codesiz[2];
static WORD dataoffset;
static WORD datasiz[2];
static BYTE *header;     /* the header in objbuffer */
static WORD hiword;
static WORD imsiz[2];
static WORD loword;
static WORD offset_;
static BYTE orepcnt;     /* repeats of the next value */
static BYTE *osegtptr;   /* a segment table entry in objbuffer */
static BYTE *osymbyteptr;
static BYTE osymbyts;
static WORD osymcnt;
static BYTE *osymptr;    /* a symbol table entry in objbuffer */
static BYTE osymsize;
static BYTE x640d;
static BYTE rel = TRUE;  /* relocation words are written */
static BYTE relbuffer[128];
static WORD relcount;
static WORD relsiz[2];
static WORD relword;     /* the relocation word of the next code word */
static WORD seek_bytes[2];
static WORD x649c;
static BYTE *symbyteptr;
static WORD symptr1;     /* a symbol (dmem) */
static BYTE symnamsize;
static BYTE tempb;
static WORD templ[2];
static WORD tempw;

static void wput(BYTE *p, WORD w) { p[0] = (BYTE)(w >> 8); p[1] = (BYTE)w; }

/* A byte of relocation (unit 8, blocks of 128). */
static void rputbyte(BYTE c)
{
	if (rel == TRUE) {
		relbuffer[relcount] = c;
		relcount += 1;
		if (relcount == 0x80) {
			writefile(8, &relbuffer[0], 0x80);
			relcount = 0;
		}
	}
}

static void rputword(WORD w)
{
	rputbyte((BYTE)(w / 256));
	rputbyte((BYTE)w);
}

/* Room for n bytes in objbuffer (written out when full); returns where they go. */
static WORD objchk(BYTE n)
{
	WORD r;

	if ((WORD)(n + objcount) > 0x80) {
		writefile(6, &objbuffer[0], objcount);
		objcount = 0;
	}
	r = objcount;
	objcount = (WORD)(objcount + n);
	return r;
}

/* A byte of code (not in a bss section: error %54); the relocation word at each even address. */
static void oputbyte(BYTE c)
{
	if (obj == TRUE) {
		if (sectab[currentsection].e != 2) {
			objbuffer[objchk(1)] = c;
			if ((sectab[currentsection].c & 1) == 0)
				rputword(relword);
			sectab[currentsection].c += 1;
		} else
			ofilerr(0x54);
	}
}

static void oputword(WORD w)
{
	oputbyte((BYTE)(w / 256));
	oputbyte((BYTE)w);
}

static void arelocate(void)
{
	relword = 0;
}

/* The relocation word of a value of section s; returns the base of the section. */
static WORD relocate(BYTE s)
{
	relword = segmode == TRUE ? (WORD)((s * 256 & 0xFF00) | 1) : 0;
	switch (sectab[s].e) {
	case 0: relword |= 2; break;
	case 1: relword |= 4; break;
	case 2: relword |= 6; break;
	}
	return sectab[s].b;
}

void sout_oputldbyte(BYTE op, BYTE s, BYTE c)
{
	(void)s;
	switch (op) {
	case 0x32: arelocate(); break;
	case 0x33: ofilerr(0x0A); break;
	default: ofilerr(1);
	}
	for (;;) {
		oputbyte(c);
		if (orepcnt == 0)
			break;
		orepcnt -= 1;
	}
}

void sout_oputldword(BYTE op, BYTE s, WORD w)
{
	switch (op) {
	case 0x34:
		arelocate();
		break;
	case 0x35:
		offset_ = relocate(s);
		w = (WORD)(w + offset_);
		break;
	default:
		ofilerr(3);
	}
	for (;;) {
		oputword(w);
		if (orepcnt == 0)
			break;
		orepcnt -= 1;
	}
}

/* A reference to the external symbol number lo (error %E3 above 4095), plus hi. */
void sout_oputexref(BYTE op, WORD hi, WORD lo)
{
	if (lo > 0x0FFF) {
		ofilerr(0xE3);
		lo &= 0x0FFF;
	}
	lo = (WORD)(lo * 16);
	for (;;) {
		if (segmode == TRUE) {
			switch (op) {
			case 0x23:
				relword = lo | 9;
				oputword(0x8000);
				relword = lo | 8;
				oputword(hi);
				break;
			case 0xA3: case 0xE3: case 0xB3:
				relword = lo | 0x0A;
				if (hi > 0xFF) {
					ofilerr(0xE2);
					hi &= 0xFF;
				}
				oputword(hi);
				break;
			case 0x63:
				relword = lo | 9;
				oputword(0x8000);
				break;
			case 0x33:
				relword = lo | 8;
				oputword(hi);
				break;
			default:
				ofilerr(0x0F);
			}
		} else if (op == 0x23) {
			relword = lo | 8;
			oputword(hi);
		} else
			ofilerr(5);
		if (orepcnt == 0)
			break;
		orepcnt -= 1;
	}
}

void sout_oputldlong(BYTE op, BYTE s, WORD a, WORD b)
{
	for (;;) {
		arelocate();
		switch (op) {
		case 0x36:
			oputword(a);
			arelocate();
			oputword(b);
			break;
		case 0x37:
			oputword(a);
			sout_oputldword(0x35, s, b);
			break;
		case 0x23:
			oputword(0);
			sout_oputexref(0x23, a, b);
			break;
		default:
			ofilerr(2);
		}
		if (orepcnt == 0)
			break;
		orepcnt -= 1;
	}
}

/* A segmented address of section s (k: 0 1 long, 2 3 the segment, 4 5 the offset, 6..%0B short). */
void sout_oputsaddr(BYTE k, BYTE s, WORD v)
{
	if ((k & 1) != 0)
		arelocate();
	else
		tempw = relocate(s);
	x649c = (WORD)(s * 256 | 0x8000);
	for (;;) {
		switch (k) {
		case 0: case 1:
			relword |= 0x11;
			oputword(x649c);
			relword = (relword & 0xFFEF) | 1;
			oputword(v);
			break;
		case 2: case 3:
			relword |= 0x11;
			oputword(x649c);
			break;
		case 4: case 5:
			relword |= 1;
			oputword(v);
			break;
		case 6: case 8: case 0x0A: case 7: case 9: case 0x0B:
			relword |= 0x21;
			oputword((WORD)(s * 256 | (v & 0xFF)));
			break;
		default:
			ofilerr(0x0D);
		}
		if (orepcnt == 0)
			break;
		orepcnt -= 1;
	}
}

void sout_oputrep(BYTE n)
{
	orepcnt = (BYTE)(n - 1);
}

/* The offset of address v of the current section in the code of the object (seek_bytes). */
static void ocalcoffset(WORD v)
{
	templ[0] = 0;
	seek_bytes[0] = 0;
	seek_bytes[1] = 0;
	if (segmode == TRUE) {
		tempb = 0;
		for (;;) {
			if (tempb == currentsection)
				break;
			if (sectab[tempb].e != 2) {
				templ[1] = sectab[tempb].f;
				ladd(templ, seek_bytes, seek_bytes);
			}
			tempb += 1;
		}
	} else {
		if (sectab[currentsection].e == 1) {
			seek_bytes[0] = codesiz[0];
			seek_bytes[1] = codesiz[1];
		}
		templ[1] = sectab[currentsection].b;
		ladd(templ, seek_bytes, seek_bytes);
	}
	templ[1] = v;
	ladd(templ, seek_bytes, seek_bytes);
}

static void oseekchk(BYTE rc)
{
	if (rc != 0x80) {
		iolun = 6;
		ioerrn = tempb;
		fatal(4);
	}
}

/* The object file to a place (k: 0 its start, 1 behind the header, 2 the address v, 3 the symbols, 4 the
   relocation): objbuffer written, the block there read in and the file back there. */
static void oseek(BYTE k, WORD v)
{
	writefile(6, &objbuffer[0], objcount);
	seek_bytes[0] = 0;
	switch (k) {
	case 0:
		seek_bytes[1] = 0;
		break;
	case 1:
		seek_bytes[1] = 0x18;
		break;
	case 2: case 4: case 3:
		seek_bytes[0] = imsiz[0];
		seek_bytes[1] = imsiz[1];
		if (k == 2)
			ocalcoffset(v);
		else if (k == 3)
			ladd(seek_bytes, seek_bytes, seek_bytes);
		templ[1] = segmode == TRUE ? (WORD)(16 * nextsect + 0x18) : 0x18 + 16;
		ladd(templ, seek_bytes, seek_bytes);
		break;
	default:
		ofilerr(7);
	}
	tempb = SEEK(6, seek_bytes[0], seek_bytes[1], 0);
	oseekchk(tempb);
	readfile(6, &objbuffer[0], 0x80);
	objcount = 0;
	tempb = SEEK(6, seek_bytes[0], seek_bytes[1], 0);
	oseekchk(tempb);
}

static void rseekchk(BYTE rc)
{
	if (rc != 0x80) {
		iolun = 8;
		ioerrn = tempb;
		fatal(4);
	}
}

/* The relocation file to a place (k: 5 its start, 2 the address v, 6 the end of the code). */
static void rseek(BYTE k, WORD v)
{
	writefile(8, &relbuffer[0], relcount);
	switch (k) {
	case 5:
		seek_bytes[0] = 0;
		seek_bytes[1] = 0;
		break;
	case 2:
		ocalcoffset(v);
		if ((seek_bytes[1] & 1) != 0) {
			templ[1] = 1;
			templ[0] = 0;
			ladd(templ, seek_bytes, seek_bytes);
		}
		break;
	case 6:
		seek_bytes[0] = imsiz[0];
		seek_bytes[1] = imsiz[1];
		break;
	default:
		ofilerr(0x0C);
	}
	tempb = SEEK(8, seek_bytes[0], seek_bytes[1], 0);
	rseekchk(tempb);
	if (k == 5 || k == 2) {
		readfile(8, &relbuffer[0], 0x80);
		tempb = SEEK(8, seek_bytes[0], seek_bytes[1], 0);
		rseekchk(tempb);
	}
	relcount = 0;
}

void sout_oputbegsec(BYTE s)
{
	currentsection = s;
}

/* A new location counter v of the current section: the files there (not in a bss section). */
void sout_oputlocnt(BYTE k, WORD v)
{
	switch (k) {
	case 0x11: ofilerr(8); break;
	case 0x10: break;
	default: ofilerr(4);
	}
	if (sectab[currentsection].e != 2) {
		rseek(2, v);
		oseek(2, v);
	}
	sectab[currentsection].c = v;
}

/* Record %0C: skipped. */
void sout_oputmess(void)
{
	tempb = getifilebyte();
	for (;;) {
		tempw = getifilebyte();
		tempb -= 1;
		if (tempb == 0)
			break;
	}
}

/* The type of a symbol of kind k (4 a section, 5 6 global, 7 external, %0E local). */
static BYTE assigntype(BYTE k)
{
	BYTE r = 0;

	if (segmode == TRUE && k != 4)
		r |= 0x40;
	switch (k) {
	case 4: r |= 0x1E; break;
	case 7: r |= 0x20; break;
	case 6: r |= 1 | 0x20; break;
	case 5: case 0x0E:
		if (k == 5)
			r |= 0x20;
		switch (sectab[S_VHI(symptr1)].e) {
		case 0: r |= 2; break;
		case 1: r |= 3; break;
		case 2: r |= 4; break;
		}
		break;
	default:
		ofilerr(8);
	}
	return r;
}

/* A symbol table entry (14 bytes: the value as two words, the type, the name; a name longer than 8 continues in
   further entries, its length in front with bit 7); returns the number of entries. */
static WORD oputsym(BYTE k, BYTE s, WORD n)
{
	osymptr = &objbuffer[objchk(14)];
	symptr1 = findsym2(n);
	symnamsize = S_LEN(symptr1) & 0x7F;
	symbyteptr = DM(symptr1 + 8);
	hiword = 0;
	osymptr[5] = 0;
	if (segmode == TRUE) {
		switch (k) {
		case 4:
			osymptr[5] = s;
			hiword = (WORD)(s * 256);
			loword = sectab[s].b;
			break;
		case 5: case 6: case 7: case 0x0E:
			switch (S_KIND(symptr1)) {
			case 0x71: case 0x6F: case 0x6E:
				symptr1 = findsym2(S_VLO(symptr1));
			}
			if (k != 7) {
				osymptr[5] = (BYTE)S_VHI(symptr1);
				hiword = (WORD)(S_VHI(symptr1) * 256);
			}
			loword = S_VLO(symptr1);
			break;
		default:
			ofilerr(9);
		}
	} else {
		switch (k) {
		case 4:
			loword = sectab[s].b;
			break;
		case 5: case 6: case 7: case 0x0E:
			switch (S_KIND(symptr1)) {
			case 0x71: case 0x6F: case 0x6E:
				symptr1 = findsym2(S_VLO(symptr1));
			}
			loword = S_VLO(symptr1);
			if (k == 5 || k == 0x0E)
				loword = (WORD)(loword + sectab[S_VHI(symptr1)].b);
			break;
		default:
			ofilerr(9);
		}
	}
	wput(osymptr, hiword);
	wput(osymptr + 2, loword);
	osymptr[4] = assigntype(k);
	osymbyts = 6;
	osymbyteptr = osymptr + 6;
	if (symnamsize > 8) {
		symnamsize += 1;
		osymbyts += 1;
		*osymbyteptr = symnamsize | 0x80;
		osymbyteptr++;
	}
	osymsize = (BYTE)(symnamsize + 6);
	for (;;) {
		if (osymbyts % 14 == 0)
			osymbyteptr = &objbuffer[objchk(14)];
		*osymbyteptr = *symbyteptr;
		osymbyteptr++;
		symbyteptr++;
		osymbyts += 1;
		if (osymbyts == osymsize)
			break;
	}
	for (;;) {
		if (osymbyts % 14 == 0)
			break;
		*osymbyteptr = 0;
		osymbyteptr++;
		osymbyts += 1;
	}
	return (WORD)(osymbyts / 14);
}

/* The size of the symbol table into the header. */
static void oputosymsiz(void)
{
	oseek(0, 0xFF);
	header = &objbuffer[objchk(0x18)];
	wput(header + 12, (WORD)(osymcnt * 14));
}

/* The symbols of the hashtab: the externals used (with -u also the undefined ones used, made external; their
   number in vlo), the globals. */
static void scansym(void)
{
	WORD i = 0, n, t, wp = dget(A_wtab);
	BYTE a;

	for (;;) {
		if (i == 0x07F7)
			break;
		if (hashtab[i] >= wp) {
			symptr1 = findsym2(hashtab[i]);
			switch (S_KIND(symptr1)) {
			case 0x6E: case 0x6B: case 0x6F: case 0x71:
				if ((S_LEN(symptr1) & 0x7F) != 0) {
					switch (S_KIND(symptr1)) {
					case 0x6F: case 0x71:
						t = S_VLO(symptr1);
						symptr1 = findsym2(S_VLO(symptr1));
						break;
					case 0x6E:
						t = S_VLO(symptr1);
						break;
					default:
						t = hashtab[i];
					}
					a = S_ATTR(symptr1);
					if (((8 | 0x10 | 0x80) & a) == 0) {
						if (uoption != 0 && (a & 0x20) != 0) {
							S_ATTR(symptr1) = a | 8;
							n = oputsym(7, 0, hashtab[i]);
							symptr1 = findsym2(t);
							S_SETVLO(symptr1, osymcnt);
							osymcnt = (WORD)(osymcnt + n);
						}
					} else if ((a & 0x80) == 0) {
						if ((a & 0x10) != 0)
							osymcnt = (WORD)(osymcnt + oputsym((a & 1) == 0 ? 5 : 6, 0, hashtab[i]));
						else if ((a & 8) != 0) {
							n = oputsym(7, 0, hashtab[i]);
							symptr1 = findsym2(t);
							S_SETVLO(symptr1, osymcnt);
							osymcnt = (WORD)(osymcnt + n);
						}
					}
				}
			}
		}
		i += 1;
	}
}

/* The symbol table: the sections, then the symbols. */
void sout_oputsyms(void)
{
	oseek(3, 0xFF);
	tempb = 0;
	if (nextsect > 0) {
		for (;;) {
			if (sectab[tempb].a != 0xFFFF)
				osymcnt = (WORD)(osymcnt + oputsym(4, tempb, sectab[tempb].a));
			tempb += 1;
			if (tempb == nextsect)
				break;
		}
	}
	scansym();
	oputosymsiz();
}

/* The segment table (16 bytes per entry): one per section segmented, one for all otherwise. */
static void oputsegt(void)
{
	tempb = 0;
	for (;;) {
		if (tempb == nextsect)
			break;
		osegtptr = &objbuffer[objchk(0x10)];
		for (int z = 0; z < 16; z++)
			osegtptr[z] = 0;
		if (segmode == TRUE) {
			osegtptr[0] = tempb;
			switch (sectab[tempb].e) {
			case 0:
				wput(osegtptr + 4, sectab[tempb].f);
				wput(osegtptr + 10, 1);
				break;
			case 1:
				wput(osegtptr + 6, sectab[tempb].f);
				wput(osegtptr + 10, 2);
				break;
			case 2:
				wput(osegtptr + 8, sectab[tempb].f);
				wput(osegtptr + 10, 4);
				break;
			}
		} else {
			osegtptr[0] = 0;
			wput(osegtptr + 4, codesiz[1]);
			wput(osegtptr + 6, datasiz[1]);
			wput(osegtptr + 8, bssiz[1]);
			wput(osegtptr + 10, 2 | 4 | 1);
			break;
		}
		tempb += 1;
	}
}

/* The sizes of the code, data and bss (each section made even) and of the image. */
static void modulesize(BYTE n, BYTE s)
{
	templ[0] = 0;
	for (;;) {
		templ[1] = fixsecsize(sectab[s].f);
		sectab[s].f = templ[1];
		switch (sectab[s].e) {
		case 0: ladd(templ, codesiz, codesiz); break;
		case 1: ladd(templ, datasiz, datasiz); break;
		case 2: ladd(templ, bssiz, bssiz); break;
		}
		s += 1;
		if (s == n)
			break;
	}
	ladd(codesiz, datasiz, imsiz);
}

/* The bases of the sections (nonsegmented: code, data, bss one after the other). */
static void setupaddresses(void)
{
	tempb = 0;
	for (;;) {
		if (segmode == TRUE)
			sectab[tempb].b = 0;
		else {
			switch (sectab[tempb].e) {
			case 0:
				sectab[tempb].b = codeoffset;
				codeoffset = (WORD)(codeoffset + sectab[tempb].f);
				break;
			case 1:
				sectab[tempb].b = dataoffset;
				dataoffset = (WORD)(dataoffset + sectab[tempb].f);
				break;
			case 2:
				sectab[tempb].b = (WORD)(datasiz[1] + bssoffset);
				bssoffset = (WORD)(bssoffset + sectab[tempb].f);
				break;
			}
		}
		sectab[tempb].c = 0;
		tempb += 1;
		if (tempb == nextsect)
			break;
	}
}

/* The header: magic, image size, bss size, the size of the segment table. */
static void oputheader(void)
{
	header = &objbuffer[objchk(0x18)];
	if (segmode == TRUE) {
		wput(header, 0xE607);
		wput(header + 10, (WORD)(nextsect * 16));
	} else {
		wput(header, 0xE711);
		wput(header + 10, 0x10);
	}
	wput(header + 2, imsiz[0]);
	wput(header + 4, imsiz[1]);
	wput(header + 6, bssiz[0]);
	wput(header + 8, bssiz[1]);
	wput(header + 14, 0);
	wput(header + 16, 0);
	wput(header + 18, 0);
	wput(header + 20, 0);
	wput(header + 22, 0);
}

/* The module: the sizes, the header, the segment table, the bases of the sections (OUTKIND 1: the image is not
   filled with zeros first, p749a). */
void sout_oputmod(void)
{
	modulesize(nextsect, 0);
	oputheader();
	oputsegt();
	setupaddresses();
}

/* The relocation behind the code (unit 8 copied to unit 6). */
static void p75ac(void)
{
	BYTE rc;

	templ[0] = 0;
	for (;;) {
		templ[1] = get(8, &relbuffer[0], 0x80, &rc);
		x640d = rc;
		if (x640d == 0x80 || x640d == 0xC9) {
			if (templ[1] > 0) {
				ladd(templ, relsiz, relsiz);
				writefile(6, &relbuffer[0], templ[1]);
			}
			if (x640d == 0xC9)
				break;
		} else {
			ofilerr(6);
			break;
		}
	}
}

/* The end of the module: the relocation copied behind the code. */
void sout_oputendmod(void)
{
	rseek(6, 0xFF);
	oseek(4, 0xFF);
	rseek(5, 0xFF);
	p75ac();
}

/* The files of pass 2: the listing (unit 5, -l), the object (6), the relocation (8, temporary); the intermediate
   file from its start when it was written in blocks; the source from its start. */
void sout_inip2f(void)
{
	if (mlist == TRUE)
		as_fopen(5, &lstfnb[0], 1);
	if (obj == TRUE)
		as_fopen(6, &objfnb[0], 1);
	as_fopen(8, &relfnb[0], 1);
	if (ifileflg == TRUE) {
		if (SEEK(7, 0, 0, 0) != 0x80)
			ofilerr(0x0E);
		readfile(7, &ifilebuf[0], 0x100);
	}
	if (SEEK(4, 0, 0, 0) != 0x80)
		ofilerr(0x0C);
}
