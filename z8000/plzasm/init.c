/*
 * init.c: init.p of /bin/as (PLZ/SYS), the overlay of pass 1: the symbol table and the sections at the start
 * (symidx, init: the permanent names into the hash; sections).
 */
#include "pass1.h"

#define STACK SYMSTORE /* stack of the sources: symstore.s */

/* The symbol index of an address (the inverse of symaddr). */
WORD symidx(WORD p)
{
	return (WORD)((WORD)(p - A_wtab + 1) / 2);
}

/* Enters the permanent symbols (pst.s) into the hashtab and gives the predefined ones their values (the instructions:
   vlo the first optab entry, counted on by their number of forms in vhi; vhi 0 takes the values of the one before);
   lastpsym, nextpos. Without -f the entering stops at the first symbol of the floating point unit (kind ^). */
void init(void)
{
	WORD i, v, slot, h;
	WORD a = 0, b = 0; /* unset in the original until the first instruction with forms (the first has some) */

	cpbid = symidx(A_sCPB);
	cplid = symidx(A_sCPL);
	cpwid = symidx(A_sCP);
	progsectid = symidx(A_symhead);
	regsectid = symidx(A_symhead + 1);
	datasectid = symidx(A_symhead + 2);
	symtab_top = (WORD)(symidx(A_symfree + 382) - (8 + 1) / 2);
	ptval = &tvalhi;
	pnval = &nextsection;
	i = 0;
	for (;;) {
		if (i == 2039)
			break;
		hashtab[i] = 0;
		i += 1;
	}
	i = 0;
	for (;;) {
		if (i >= 15)
			break;
		sectab[i].a = 0xFFFF;
		sectab[i].c = 0;
		sectab[i].b = 0;
		sectab[i].f = 0;
		sectab[i].d = 0;
		sectab[i].e = 0;
		i += 1;
	}
	v = 1;
	nextpos = symidx(A_permsym);
	curid = nextpos;
	for (;;) {
		dummy1();
		cursym = symaddr(curid);
		if (S_KIND(cursym) == '|')
			break;
		h = find(S_LENP(cursym), &slot);
		if (h == 1) {
			as_error(TRUE);
			break;
		}
		if (S_KIND(cursym) == 0x51 || S_KIND(cursym) == 0x83 || S_KIND(cursym) == '^') {
			if (S_KIND(cursym) == '^' && fflag == 0)
				break;
			if (S_VHI(cursym) == 0) {
				S_SETVLO(cursym, a);
				S_SETVHI(cursym, b);
			} else {
				S_SETVLO(cursym, v);
				b = S_VHI(cursym);
				a = v;
				v = (WORD)(v + S_VHI(cursym));
			}
		}
		hashtab[slot] = curid;
		curid = (WORD)(curid + ((S_LEN(cursym) & 0x7F) + 8 + 1) / 2);
	}
	lastpsym = curid;
	nextpos = curid;
	pwtab = A_wtab;
	dput(pwtab, curid);
	/* IF UNIX = 0: the sections of the other systems (not under UNIX) */
	nextch();
	gettok();
	advance();
}

/* The two predefined sections, named after the module (the current token): name_P (code, section 0) and name_D
   (data, section 1); the end of the symbol space (symtab_top) in the stack area.
   buf has 128 bytes in the original: a module name of 126 or 127 characters writes one or two bytes behind it (into
   the other locals); here buf is larger and the count byte, 128 or 129, has bit 7 set (a name of 0 or 1 character
   for the symbol table, bit 7 its flag). */
void sections(void)
{
	BYTE buf[130];
	BYTE *p;
	BYTE n, c;

	symptr = symaddr(curid);
	copy(S_LENP(symptr), &buf[0], (WORD)(S_LEN(symptr) + 1));
	if (buf[1] >= 'a' && buf[1] <= 'z')
		c = 0x20;
	else
		c = 0;
	p = &buf[0];
	buf[0] += 2;
	n = buf[0];
	buf[(BYTE)(n - 1)] = '_';
	buf[n] = (BYTE)(c + 'P');
	curid = addsymbol(p);
	symptr = symaddr(curid);
	S_ATTR(symptr) = 4;
	S_SETVHI(symptr, 0);
	sectab[0].a = curid;
	sectab[0].e = 0;
	buf[n] = (BYTE)(c + 'D');
	curid = addsymbol(p);
	symptr = symaddr(curid);
	S_ATTR(symptr) = 4;
	S_SETVHI(symptr, 1);
	sectab[1].a = curid;
	sectab[1].e = 1;
	curid = modid;
	symtab_top = (WORD)(symidx(STACK + 6430) - (8 + 1) / 2);
}
