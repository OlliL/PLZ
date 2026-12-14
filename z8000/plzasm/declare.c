/*
 * declare.c: declare.p of /bin/as (PLZ/SYS), the overlay of pass 1: names, constants, declarations (types, arrays,
 * records, variables with initial values, labels, procedures, the LOCAL copies of names).
 */
#include "pass1.h"

typedef struct REC {
	WORD a;        /* the symbol of an external declared again */
	WORD b;        /* its old size (vlo) */
	struct REC *c; /* the next */
} REC;

BYTE newnames;
BYTE nrecs;
static REC recs[20];
static REC *lastrec = &recs[0];
WORD freesyms;

/* A record of recs for an external name declared again (20 at most); NIL when they are used up. */
static REC *nextcomrec(void)
{
	REC *p = 0;

	if (nrecs <= 0x13) {
		p = &recs[nrecs];
		nrecs += 1;
	}
	return p;
}

/* Makes the symbol n undefined (kind %79). */
static void clrsym(WORD n)
{
	symptr = symaddr(n);
	S_KIND(symptr) = 0x79;
	S_SETVLO(symptr, 0);
	S_ATTR(symptr) = 0;
	S_SETVHI(symptr, 0);
}

/* A symbol without name: from the free list (freesyms) or new. */
static WORD getsym(void)
{
	WORD n;

	if (freesyms != 0) {
		n = freesyms;
		freesyms = S_VLO(symaddr(n));
	} else
		n = newsymbol();
	clrsym(n);
	return n;
}

/* Puts the symbol n on the free list. */
static void freesym(WORD n)
{
	S_SETVLO(symaddr(n), freesyms);
	freesyms = n;
}

/* The attr of n when it is defined (a label, an alias, a constant, an undefined name only with attr 4), else 0. */
static BYTE flagsof(WORD n)
{
	WORD p = symaddr(n);

	switch (S_KIND(p)) {
	case 0x6C: case 0x6B: case 0x79: case 0x66:
		if ((S_ATTR(p) & 4) == 0)
			return 0;
	}
	return S_ATTR(p);
}

/* Whether n is defined already (warning %63). */
static BYTE isdef(WORD n)
{
	if (flagsof(n) != 0) {
		eolerror(0x63);
		return TRUE;
	}
	return 0;
}

/* The symbol a declaration of n in the scope m (%10 GLOBAL, 8 EXTERNAL, %80 INTERNAL) takes: aliases followed; a
   name defined before gets a fresh symbol (warning %63), except an external declared again, whose old size is kept
   in recs. */
WORD mchecksame(WORD n, BYTE m)
{
	WORD r = n;
	BYTE f;

	symptr = symaddr(n);
	for (;;) {
		switch (S_KIND(symptr)) {
		case 0x71: case 0x6F: case 0x6E:
			n = S_VLO(symptr);
			symptr = symaddr(n);
			continue;
		}
		break;
	}
	/* A name declared before in this LOCAL block (its copy, kind %6A %6C %70 %72): warning %63 and a fresh symbol,
	   as for a name defined before (the original links the copy to itself in lastlocal: localdelete never ends). */
	if (localdecl != 0) {
		switch (S_KIND(symptr)) {
		case 0x6A: case 0x6C: case 0x70: case 0x72:
			eolerror(0x63);
			return getsym();
		}
	}
	f = flagsof(n);
	if (f != 0) {
		if (m == 8 && (f & 8) == 0)
			return getsym();
		switch (m) {
		case 0x10: case 0x80: case 0x08:
			symptr = symaddr(n);
			if ((S_ATTR(symptr) & 8) != 0) {
				lastrec->c = nextcomrec();
				if (lastrec->c == 0)
					as_error(0xF2);
				else {
					lastrec = lastrec->c;
					lastrec->a = r;
					lastrec->b = S_VLO(symptr);
					lastrec->c = 0;
				}
				clrsym(r);
				return r;
			}
		}
		eolerror(0x63);
		r = getsym();
	}
	return r;
}

/* Inside LOCAL: a name declared outside is hidden (attr %40) and the token becomes a new symbol of that name. */
static void addlocal(void)
{
	if (localdecl != 0) {
		symptr = symaddr(curid);
		switch (S_KIND(symptr)) {
		case 0x6B: case 0x6F: case 0x71: case 0x6E:
			S_ATTR(symptr) |= 0x40;
			curid = addsymbol(S_LENP(symptr));
			symptr = symaddr(curid);
			tok = 0x79;
			typ = 0x54;
			sflags = S_ATTR(symptr);
			tvalhi = S_VHI(symptr);
			slocation = S_VLO(symptr);
		}
	}
}

/* A list of names to declare (scope m): each is dereferenced and marked; returns the list, linked by vlo in the
   source order (newnames set). Error %64 for a number or string. */
static WORD names(BYTE m)
{
	WORD list = 0, t, r;

	for (;;) {
		if (localdecl != 0)
			addlocal();
		switch (typ) {
		case 0x54: case 0x52: case 0x51:
			if (tok == 0x67 || tok == 0x68) {
				as_error(0x64);
				goto reverse;
			}
			curid = mchecksame(curid, m);
			break;
		default:
			goto reverse;
		}
		symptr = symaddr(curid);
		if (symptr == 0) {
			as_error(0x64);
			break;
		}
		S_SETVLO(symptr, list);
		S_ATTR(symptr) |= 4;
		list = curid;
		advance();
	}
reverse:
	r = 0;
	newnames = TRUE;
	for (;;) {
		if (list == 0)
			break;
		symptr = symaddr(list);
		t = list;
		list = S_VLO(symptr);
		S_SETVLO(symptr, r);
		S_ATTR(symptr) ^= 4;
		r = t;
	}
	return r;
}

/* CONSTANT: name := expression (or a keyword, a register: the name takes its kind and value); error %2C without
   :=, %70 when the value is no constant. */
void constdec(void)
{
	WORD n, v[2] = {0, 0};
	BYTE ok;

	for (;;) {
		iputeols();
		if (typ == 0x50) {
			if (tok != 0x53 || iscond() != 0)
				break;
			directive();
			continue;
		}
		if (isdef(curid) != 0) {
			skip1();
			break;
		}
		n = curid;
		advance();
		if (tok != 0x97) {
			as_error(0x2C);
			break;
		}
		advance();
		if (typ == 0x50) {
			switch (tok) {
			case 0x89: case 0x85: case 0x86: case 0xAA: case 0xCA: case 0x94:
				break;
			default:
				symptr = symaddr(n);
				S_KIND(symptr) = tok;
				S_ATTR(symptr) = sflags;
				S_SETVHI(symptr, tvalhi);
				S_SETVLO(symptr, slocation);
				advance();
				continue;
			}
		}
		symptr = symaddr(n);
		S_KIND(symptr) = 0x66;
		S_ATTR(symptr) = 4;
		ok = constexpr(v);
		symptr = symaddr(n);
		if (ok == 1) {
			S_SETVHI(symptr, v[0]);
			S_SETVLO(symptr, v[1]);
		} else {
			S_ATTR(symptr) = 0;
			as_error(0x70);
		}
	}
}

/* ARRAY [dim dim .. type]: the dimensions (kind %7A, linked; the size of each counted from the right), * for an open
   first dimension (stararray, only where nostars allows it); the type t becomes kind %76 (vhi the element type, vlo
   the dimensions). */
void arraytype(WORD t)
{
	WORD et, cur, nx, dim, prev, p = 0, v[2] = {0, 0};
	BYTE ok;

	if (stararray == 0xFF)
		eolerror(0x42);
	advance();
	if (tok != 0x8B)
		eolerror(0x2B);
	advance();
	cur = 0;
	for (;;) {
		prev = cur;
		ok = constexpr(v);
		if (ok == 0xFF) {
			if (tok == 0x87 && nostars != 0xFF) {
				stararray = TRUE;
				nostars = TRUE;
				advance();
				v[1] = 0;
			} else {
				if (tok == 0x87)
					eolerror(0x3F);
				if (typ == 0x54)
					eolerror(0x32);
				if (cur != 0)
					break;
				v[1] = 0;
				eolerror(0x41);
				if (tok != 0x8C && nexttok != 0x8C)
					advance();
			}
		}
		cur = newsymbol();
		p = symaddr(cur);
		S_KIND(p) = 0x7A;
		S_ATTR(p) = 0;
		S_SETVHI(p, v[1]);
		S_SETVLO(p, prev);
	}
	prev = 0;
	v[1] = 1;
	for (;;) {
		dim = S_VHI(p);
		v[1] = (WORD)(v[1] * dim);
		S_SETVHI(p, v[1]);
		nx = S_VLO(p);
		S_SETVLO(p, prev);
		prev = cur;
		cur = nx;
		if (cur == 0)
			break;
		p = symaddr(cur);
	}
	nostars = TRUE;
	et = typespec();
	advance();
	p = symaddr(t);
	S_KIND(p) = 0x76;
	S_ATTR(p) = 0;
	S_SETVHI(p, et);
	S_SETVLO(p, prev);
	if (tok != 0x8C)
		eolerror(0x2A);
}

/* RECORD [names type ..]: the fields (offsets, aligned when their type needs it) and the size; the type t becomes
   kind %7E, %77 when a field needs an even address. */
void recordec(WORD t)
{
	WORD n, first, sz, cur, et, old, nx, off, last, p;
	BYTE nalign;

	if (stararray == 0xFF)
		eolerror(0x42);
	advance();
	if (tok != 0x8B)
		eolerror(0x2B);
	advance();
	off = 0;
	first = names(0);
	cur = first;
	last = 0;
	nalign = 0;
	nostars = TRUE;
	for (;;) {
		if (cur == 0)
			break;
		et = typespec();
		advance();
		sz = getsize(et, 0);
		for (;;) {
			if (cur == 0)
				break;
			if (needalign(et) != 0) {
				nalign += 1;
				off = alignpc(off, et);
			}
			n = newsymbol();
			p = symaddr(n);
			S_KIND(p) = 0x7B;
			S_ATTR(p) = 0;
			S_SETVHI(p, et);
			S_SETVLO(p, off);
			off = (WORD)(off + sz);
			p = symaddr(cur);
			nx = S_VLO(p);
			if (localdecl == 0xFF) {
				old = cur;
				cur = newsymbol();
				p = symaddr(old);
				S_ATTR(p) = 0;
				S_KIND(p) = 0x6A;
				S_SETVHI(p, lastlocal);
				S_SETVLO(p, cur);
				lastlocal = old;
			}
			p = symaddr(cur);
			S_KIND(p) = 0x69;
			S_ATTR(p) = 4;
			last = cur;
			cur = nx;
			S_SETVHI(p, n);
		}
		cur = names(0);
		p = symaddr(last);
		S_SETVLO(p, cur);
	}
	p = symaddr(t);
	S_KIND(p) = 0x77;
	if (nalign == 0)
		S_KIND(p) = 0x7E;
	else if ((off & 1) != 0)
		off += 1;
	S_ATTR(p) = 0;
	S_SETVHI(p, off);
	S_SETVLO(p, first);
	if (tok != 0x8C)
		eolerror(0x2A);
}

/* The initial value of a variable of type t from the source (initmode): BYTE, WORD, LONG, a type name, an array or
   record in [ .. ] (emptybrks when ] comes early). */
void initvar(WORD t)
{
	WORD p;
	BYTE br = 0;

	switch (t) {
	case 0x73: initb(); return;
	case 0x74: allocword(); return;
	case 0x75: alloclong(); return;
	}
	p = symaddr(t);
	if (S_KIND(p) == 0x78) {
		initvar(S_VLO(p));
		return;
	}
	switch (S_KIND(p)) {
	case 0x76: case 0x77: case 0x7E:
		if (tok == 0x8B) {
			br = TRUE;
			advance();
		}
		if (tok == 0x8C)
			emptybrks = TRUE;
		if (S_KIND(p) == 0x76)
			initarr(t);
		else
			recordinit(t);
		if (tok != 0x8C && br == 0xFF)
			eolerror(0x2A);
		else if (tok == 0x8C) {
			if (emptybrks == 0xFF)
				emptybrks = 0;
			if (br != 0)
				advance();
		}
		break;
	default:
		as_error(0xFF);
	}
}

/* The label in front of a data declaration (lastlabelid, aliases followed) is moved to lc. */
void setlab(void)
{
	WORD p;

	if (lastlabelid != 0) {
		p = symaddr(lastlabelid);
		for (;;) {
			if (S_KIND(p) == 0x6B) {
				S_SETVLO(p, lc);
				S_GRP(p) = sectab[sc].g;
				break;
			}
			p = symaddr(S_VLO(p));
		}
	}
}

/* Declares the names of list with the type t: EXTERNAL (scope 8) only the size; else the address in the current
   section (the address record once per declaration), the scope bits, a copy for a LOCAL name (lastlocal); then the
   initial values. */
static void idalloc(WORD list, WORD t)
{
	BYTE k, first = 0, f1v, kind;
	WORD n2, f2v, n, f4v, cur, p;

	lastrec = &recs[0];
	for (;;) {
		if (lastrec->a == list)
			first = TRUE;
		p = symaddr(list);
		if (p == 0)
			break;
		cur = list;
		list = S_VLO(p);
		n = cur;
		k = findtype(t);
		switch (k) {
		case 0x76: case 0x77: case 0x7E:
			n = newsymbol();
			p = symaddr(cur);
			S_KIND(p) = k == 0x76 ? 0x6F : 0x71;
			S_ATTR(p) = 0;
			S_SETVHI(p, t);
			S_SETVLO(p, n);
			p = symaddr(n);
			S_ATTR(p) = 0;
		}
		p = symaddr(n);
		S_KIND(p) = 0x6B;
		if (sflag == 8) {
			S_ATTR(p) = (BYTE)((S_ATTR(p) & (BYTE)~(0x10 | 0x80)) | sflag | 4);
			S_SETVLO(p, getsize(t, 0));
			if (first == 0xFF) {
				if (S_VLO(p) < lastrec->b)
					S_SETVLO(p, lastrec->b);
				first = 0;
				if (lastrec->c != 0)
					lastrec = lastrec->c;
			}
			if (initmode != 1) {
				eolerror(0x52);
				skip1();
			}
		} else {
			lc = alignpc(lc, t);
			if (newnames == 0xFF && sflag != 8) {
				outpc();
				newnames = 0;
				if (lastlabelid != 0)
					setlab();
			}
			p = symaddr(n);
			S_SETVLO(p, lc);
			S_SETVHI(p, sc);
			S_GRP(p) = sectab[sc].g;
			(void)isdef(n);
			S_ATTR(p) = (BYTE)((S_ATTR(p) & (BYTE)~(8 | 0x10 | 0x80)) | 4 | sflag | locmode);
			if (localdecl == 0xFF) {
				p = symaddr(cur);
				kind = S_KIND(p);
				f2v = S_VHI(p);
				f4v = S_VLO(p);
				f1v = S_ATTR(p);
				n2 = newsymbol();
				p = symaddr(n2);
				S_KIND(p) = kind;
				S_SETVHI(p, f2v);
				S_SETVLO(p, f4v);
				S_ATTR(p) = f1v;
				p = symaddr(cur);
				switch (kind) {
				case 0x6F: S_KIND(p) = 0x70; break;
				case 0x71: S_KIND(p) = 0x72; break;
				default: S_KIND(p) = 0x6C;
				}
				S_SETVLO(p, n2);
				S_ATTR(p) = 0;
				S_SETVHI(p, lastlocal);
				lastlocal = cur;
			}
			initvar(t);
		}
	}
}

/* type [:= init]: the kind of the initialisation (initmode 1 none, 2 a list [..], 3 one expression for all, 4 a
   string), then idalloc. Error %40 for an open array without init. */
static void vardecl(WORD list)
{
	WORD t = typespec();

	advance();
	if (tok == 0x97) {
		if (nexttok == 0x68 && (stararray == 0xFF || tokbuf[0] > 4)) {
			initmode = 4;
			idalloc(list, t);
		} else {
			advance();
			if (tok == 0x8B) {
				initmode = 2;
				switch (t) {
				case 0x73: case 0x74: case 0x75:
					advance();
					idalloc(list, t);
					if (tok == 0x8C)
						advance();
					break;
				default:
					idalloc(list, t);
				}
			} else {
				initmode = 3;
				if (initexpr() == 0)
					eolerror(0x70);
				else
					idalloc(list, t);
			}
		}
	} else {
		initmode = 1;
		if (stararray == 0xFF)
			as_error(0x40);
		idalloc(list, t);
	}
	stararray = 0;
	nostars = 0;
}

/* Error %63 when deflabfound is set (never set in pass 1). */
static void checklabdef(void)
{
	if (deflabfound == 0xFF)
		as_error(0x63);
}

/* name PROCEDURE: EXTERNAL only marks it; else curprocid, LOCAL and the directives up to ENTRY, the label of the
   procedure at lc (made even), its lines up to END (the jumps decided first when the section has more than %AF open
   jumps), the local names made visible again. Warning %46 when it cannot be a procedure here. */
static void procdef(WORD n)
{
	symptr = symaddr(n);
	if (symptr == 0 || S_VLO(symptr) != 0 || (curprocid != 0 && sflag != 8)) {
		eolerror(0x46);
		advance();
		return;
	}
	(void)isdef(n);
	if (sflag == 8) {
		S_KIND(symptr) = 0x6B;
		S_ATTR(symptr) = (BYTE)((S_ATTR(symptr) & (BYTE)~(0x10 | 0x80)) | 8 | 4);
		S_SETVLO(symptr, 0);
		advance();
		return;
	}
	curprocid = n;
	advance();
	for (;;) {
		locals();
		if (tok == 0xA8)
			break;
		if (tok == 0xB6) {
			datasect(0);
			advance();
			break;
		}
		if (tok == 0x53) {
			directive();
			continue;
		}
		eolerror(0x46);
		curprocid = 0;
		skip1();
		return;
	}
	for (;;) {
		if (tok != 0x53)
			break;
		directive();
	}
	lc = alignpc(lc, 0x74);
	outpc();
	symptr = symaddr(n);
	if ((S_ATTR(symptr) & 4) == 0) {
		S_KIND(symptr) = 0x6B;
		S_ATTR(symptr) = (BYTE)((S_ATTR(symptr) & (BYTE)~(0x10 | 8 | 0x80)) | sflag | 4 | (locmode & 1));
		S_SETVHI(symptr, sc);
		S_SETVLO(symptr, lc);
		S_GRP(symptr) = sectab[sc].g;
	}
	if (sectab[sc].g > 0xAF)
		jumpopt(sc);
	for (;;) {
		if (tok == 0xA8 || tok == 0x7D)
			break;
		line();
	}
	curprocid = 0;
	if (tok == 0xA8) {
		iputeols();
		outpc();
		advance();
		if (typ == 0x52 || typ == 0x54) {
			if (n != curid)
				as_error(4);
		} else
			as_error(0x48);
	} else {
		as_error(0x5A);
		skip1();
	}
	datasect(1);
	localdelete();
	advance();
}

/* name LABEL: labels declared for the scope (an external declared again keeps its old value), a LOCAL copy for a
   local one. */
void labeldec(WORD list)
{
	WORD p, cur, n;
	BYTE f1v;

	lastrec = &recs[0];
	for (;;) {
		p = symaddr(list);
		if (p == 0)
			break;
		cur = list;
		list = S_VLO(p);
		if (lastrec->a == cur) {
			S_SETVLO(p, lastrec->b);
			if (lastrec->c != 0)
				lastrec = lastrec->c;
		} else
			S_SETVLO(p, 0);
		if (isdef(cur) == 0xFF)
			continue;
		S_ATTR(p) = (BYTE)((S_ATTR(p) & (BYTE)~(8 | 0x10 | 0x80)) | sflag | locmode);
		S_KIND(p) = 0x6B;
		if (localdecl == 0xFF) {
			p = symaddr(cur);
			f1v = S_ATTR(p);
			n = newsymbol();
			p = symaddr(n);
			S_KIND(p) = 0x6B;
			S_ATTR(p) = f1v;
			p = symaddr(cur);
			S_KIND(p) = 0x6C;
			S_ATTR(p) = 0;
			S_SETVLO(p, n);
			S_SETVHI(p, lastlocal);
			lastlocal = cur;
		}
	}
}

/* The declarations of a GLOBAL, EXTERNAL or INTERNAL block: data lines, directives, labels, name lists with a type
   (vardecl), LABEL (labeldec) or PROCEDURE (procdef). */
void decls(void)
{
	WORD n;

	for (;;) {
		switch (tok) {
		case 0x52:
			datastmt();
			lastlabelid = 0;
			break;
		case 0x53:
			if (iscond() == 0xFF)
				return;
			directive();
			lastlabelid = 0;
			break;
		default:
			if (nexttok == 0x91) {
				deflabel();
				labelscan();
				break;
			}
			iputeols();
			n = names(sflag);
			nrecs = 0;
			lastrec = &recs[0];
			switch (tok) {
			case 0xB3: case 0xD5: case 0xBA: case 0xB4: case 0xAC:
				if (n == 0) {
					if (localdecl != 0)
						return;
					n = getsym();
					vardecl(n);
					freesym(n);
				} else {
					checklabdef();
					vardecl(n);
				}
				break;
			case 0x78:
				if (n == 0) {
					eolerror(0x63);
					advance();
				} else {
					checklabdef();
					vardecl(n);
				}
				break;
			case 0xD2:
				if (n == 0)
					return;
				labeldec(n);
				advance();
				break;
			case 0xC3:
				if (n == 0)
					return;
				if (localdecl != 0) {
					eolerror(0x3C);
					return;
				}
				checklabdef();
				procdef(n);
				break;
			default:
				if (n == 0)
					return;
				eolerror(0x3C);
			}
			lastlabelid = 0;
		}
	}
}
