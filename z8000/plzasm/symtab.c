/*
 * symtab.c: symtab.p of /bin/as (PLZ/SYS), the overlay of pass 1: the symbol table. The names hash into hashtab
 * (2039 words, open addressing, rehash steps on by 47, 0 ends a search, 1 marks a freed slot); a record is 8 bytes
 * and the name, in words from nextpos up to symtab_top, then in the symchunk the memory of achunk gives (newblk,
 * grow, borrowsym). A name is counted: its length byte (bit 7 a flag), then the characters.
 */
#include "pass1.h"

/* The first block of symchunk not in use (lim = %FFFF); gets its memory (achunk) when it has none. 5 when all are
   used. */
BYTE newblk(void)
{
	BYTE n = 0;

	for (;;) {
		if (symchunk[n].lim == 0xFFFF)
			break;
		n += 1;
	}
	if (n != 5 && symchunk[n].x == 0)
		symchunk[n].tab = achunk(&symchunk[n].x);
	return n;
}

/* Moves the symbol space into the next block: the old one ends at nextpos, symtab_top becomes the end of the new one.
   FALSE when there is no more memory. */
BYTE grow(void)
{
	BYTE ok = 0;
	BYTE n = newblk();

	if (n != 5 && symchunk[n].x != 0) {
		symchunk[n].lim = 0x7FFF;
		if (n == 0)
			stb0index = nextpos;
		else
			symchunk[n - 1].lim = nextpos;
		symtab_top = (WORD)((WORD)(symchunk[n].x - 3 * 8) / 2 + nextpos);
		ok = TRUE;
	}
	return ok;
}

/* Room for size bytes: the rest of the symbol space when it is large enough, else a new block. Returns the address
   (dmem) and its length in *len (0: too small). */
WORD borrowsym(WORD size, WORD *len)
{
	WORD p;
	BYTE n;

	*len = (WORD)((WORD)(symtab_top - nextpos) * 2);
	if (*len > size)
		p = symaddr(nextpos);
	else {
		n = newblk();
		p = symchunk[n].tab;
		*len = symchunk[n].x;
		if (*len < size)
			*len = 0;
	}
	return p;
}

/* The hash of a counted name: the length byte and the characters, each upper case minus %DA, put alternately into
   the low and the high byte of a word w (the other byte kept), w summed after each; modulo 2039. */
WORD hashname(BYTE *s)
{
	BYTE n = (BYTE)((*s & 0x7F) + 1);
	WORD sum = 0;
	BYTE c;
	BYTE hi = 0, lo = 0;
	int high = 1; /* p = #w: the high byte (big-endian) */

	for (;;) {
		c = (BYTE)((*s & 0x5F) - 0xDA);
		if (!high)
			high = 1;
		else
			high = 0;
		if (high)
			hi = c;
		else
			lo = c;
		sum = (WORD)(sum + (WORD)(hi << 8 | lo));
		n -= 1;
		if (n == 0)
			break;
		s++;
	}
	return (WORD)(sum % 0x07F7);
}

/* The next slot of an open-addressing search: (h + 47) modulo 2039. */
WORD rehash(WORD a, WORD b)
{
	(void)b;
	return (WORD)((WORD)(a + 0x2F) % 0x07F7);
}

/* Returns 0 (not called in pass 1). */
WORD nohash(WORD x)
{
	(void)x;
	return 0;
}

/* Enters the counted name s into the symbol space at nextpos with the hash slot h; error %E7 and symovf when the
   space is full. Returns its index. */
WORD insert(BYTE *s, WORD h)
{
	WORD r = nextpos;
	BYTE len = *s & 0x7F;
	WORD nx = (WORD)((len + 8 + 1) / 2 + nextpos);
	WORD p;

	if (nx >= symtab_top && grow() == 0) {
		as_error(0xE7);
		symovf();
	} else {
		hashtab[h] = nextpos;
		p = symaddr(nextpos);
		nextpos = nx;
		copy(s, S_LENP(p), (WORD)(len + 1));
	}
	return r;
}

/* Whether the symbol n has the counted name s: a hidden symbol (attr %40) does not match while sameflag is set; a
   permanent symbol (below lastpsym) matches a name in lower case too (not one in mixed case). */
WORD same(BYTE *s, WORD n)
{
	BYTE i, len, c;
	BYTE *q;

	symptr = symaddr(n);
	if (sameflag == 0xFF && (S_ATTR(symptr) & 0x40) != 0)
		return 0;
	q = S_LENP(symptr);
	len = *s & 0x7F;
	if ((*q & 0x7F) != len)
		return 0;
	s++;
	q++;
	i = 1;
	c = *s;
	if (c == 0x24 && *q == c) {
		s++;
		q++;
		c = *s;
		i += 1;
	}
	if (n < lastpsym && c >= 0x61 && c <= 0x7A) {
		for (;;) {
			c = *s;
			if (c >= 0x41 && c <= 0x5A)
				return 0;
			if (c >= 0x61 && c <= 0x7A)
				c &= 0xDF;
			if (*q != c)
				return 0;
			if (len <= i)
				return 1;
			i += 1;
			s++;
			q++;
		}
	}
	for (;;) {
		if (*s != *q)
			return 0;
		if (len <= i)
			return 1;
		i += 1;
		s++;
		q++;
	}
}

/* Searches the counted name s in hashtab: returns 1 when found, the slot in *h; else the slot to enter it (a freed
   one first); errors %F1, %E7 when the hashtab is full. */
WORD find(BYTE *s, WORD *h)
{
	WORD h0, fre = 0xFFFF;

	*h = hashname(s);
	h0 = *h;
	for (;;) {
		switch (hashtab[*h]) {
		case 0:
			if (fre != 0xFFFF)
				*h = fre;
			return 0;
		case 1:
			if (fre == 0xFFFF)
				fre = *h;
			break;
		default:
			if (same(s, hashtab[*h]) == 1)
				return 1;
		}
		*h = rehash(*h, 0);
		if (*h == h0)
			break;
	}
	if (fre != 0xFFFF)
		*h = fre;
	else {
		as_error(0xF1);
		as_error(0xE7);
		symovf();
	}
	return 0;
}

/* The index of the symbol named s; a new one is entered as undefined (kind %79). */
WORD addsymbol(BYTE *s)
{
	WORD h, r;

	if (find(s, &h) != 1) {
		r = insert(s, h);
		cursym = symaddr(r);
		S_KIND(cursym) = 0x79;
		S_ATTR(cursym) = 0;
		S_SETVHI(cursym, 0);
		S_SETVLO(cursym, 0);
		S_GRP(cursym) = 0;
	} else
		r = hashtab[h];
	return r;
}

/* A symbol without name at nextpos (a label of the assembler; len 0); returns its index. */
WORD newsymbol(void)
{
	WORD r = nextpos;
	WORD nx = (WORD)((8 + 1) / 2 + nextpos);

	if (nx >= symtab_top && grow() == 0) {
		as_error(0xE7);
		symovf();
	} else {
		nextpos = nx;
		symptr = symaddr(r);
		S_LEN(symptr) = 0;
		S_GRP(symptr) = 0;
	}
	return r;
}
