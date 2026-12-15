/*
 * zobj.c: the objects of the Zilog format (plzasmz8000 -z, the code generator of PLZ/SYS), read into the same form as
 * an s.out object (input.c): a non-segmented one with separate code and data, code and data from address 0, the bss
 * behind the data; of a segmented one each section is an entry of the segment table.
 *
 * The format: a stream of records, a tag byte first, the words big endian.
 *
 *   head     2 len size(2) name(len-2)        the module (1: segmented: size(2) 0(2) name(len-4))
 *            0x0C len text(len)               a message (also between the records of the body)
 *   symbols  4 len attr size(2) name(len-3)   a section; numbered from 0 in their order; the end of its name says
 *                                             its area: _p code, _b bss (either case), any other data
 *            7 len 0(2) name(len-2)           an external; numbered from 0 in their order
 *            5 len sec(2) off(2) 0 0(2) name  a global: offset off in section sec
 *            6 len sec(2) val(2) 0 0(2) name  a global constant: the value val
 *   body     0x0F s                           the following goes to section s
 *            0x10 v                           its location counter
 *            0x11 v                           an absolute address ($ABS): the values from here to the next 0x10
 *                                             of this section go to address v on (struct absblk, link.c)
 *            ' ' b, '!' w, '"' w w            a byte, a word, a long
 *            'A' n ' '|'!'|'"' values         n of them
 *            '@' n                            the next value n times
 *            'B' s                            the next word (of a long: its second word) is an offset in section s
 *            'C', 'D'                         the next word is an offset in the data, in the code section
 *            '%' s w                          a word: the address of offset w in section s
 *            'E' w                            w is added to the next word, also to one of 'B', 'C', 'D', '%'
 *            '#' x                            a word: the address of external x
 *            'F', 'G' '!' w                   a byte: the low, the high byte of the word w
 *            5, 7                             symbols, as above: plzcg writes them where the Z code has them
 *            0x0A, 0x0B len text(len)         a name, a line or a type for a debugger: skipped
 *            0x0D s, 0x0E s                   skipped
 *            3                                the end
 *
 * In a segmented object:
 *
 *            '%' s w, '#' x                   two words: the segment word (0x8000 | segment << 8) and the offset
 *            'H'                              the next '%' or '#' is a short address: a word, segment and low byte
 *            'J', 'I' '#' x                   only the segment word, only the offset
 *            '$' s                            the segment word of section s
 *            'H' '$' n                        a byte: the segment number n (a short address written out: `|<<n>>a|`,
 *                                             the byte a follows)
 *            'J' '%' s 0(2)                   the segment word of section s, its offset follows as a value; of the section
 *                                             LOCAL_STACK (plzcg; with -s it has no record, its number is the
 *                                             next one): the stack segment, _stkseg, and the next '!' its offset
 *            'H' 'J' '%' s 0(2)               a byte: the segment of LOCAL_STACK; the byte of the offset follows
 *            'B', 'C', 'D'                    the next word is the offset only
 *
 * plzasm writes '$' and 'H' '$' for `SEG` of a section and for a written number alike; what stands here is what the
 * sources without an error give. Other combinations (bytes of an address: 'H' 'I', 'H' 'J' '#') come only from sources
 * with errors and are refused, as is $ABS.
 *
 * The records of plzcg ('%', 'C', 'D', 5, 7, 0x0A to 0x0E in the body) mean what uimage of WEGA makes of them, the
 * program that turns the objects of plzcg into s.out objects there.
 *
 * Values in a bss section are dropped, as plzasmz8000 does for s.out.
 *
 * Not supported: the low or high byte of an address ('F', 'G' with 'B', 'C', 'D' or '%') and '&' (a table of modules);
 * no tool here writes them.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

#define MAXSECT 256

struct zr {			/* the reading of one object */
	const char *name;
	const uint8_t *d;
	unsigned long size, pos;
};

static void bad(const struct zr *z, const char *what)
{
	fatal("%s: %s (Zilog object, offset 0x%lx)", z->name, what, z->pos);
}

static unsigned zb(struct zr *z)
{
	if (z->pos >= z->size)
		bad(z, "too short");
	return z->d[z->pos++];
}

/* Over a text with its length in front. */
static void skip(struct zr *z)
{
	unsigned n = zb(z);

	z->pos += n;
}

static unsigned zw(struct zr *z)
{
	unsigned h = zb(z);

	return h << 8 | zb(z);
}

static char *zname(struct zr *z, int len)
{
	char *s;

	if (len < 0 || z->pos + (unsigned long)len > z->size)
		bad(z, "bad record");
	s = xmalloc((size_t)len + 1);
	memcpy(s, z->d + z->pos, (size_t)len);
	s[len] = 0;
	z->pos += (unsigned long)len;
	return s;
}

int is_zobj(const uint8_t *d, unsigned long size)
{
	unsigned long n;

	if (size < 4 || (d[0] != 1 && d[0] != 2))
		return 0;
	n = 2UL + d[1];
	return n < size && d[n] == 0x0C;
}

static int area_of(const char *s)
{
	size_t n = strlen(s);

	if (n >= 2 && s[n - 2] == '_') {
		if ((s[n - 1] | 0x20) == 'p')
			return TEXT;
		if ((s[n - 1] | 0x20) == 'b')
			return BSS;
	}
	return DATA;
}

/* w bytes b at the absolute address a of area ar of o; rw the relocation word of the last two of them */
static void abs_put(struct obj *o, int ar, unsigned long a, const uint8_t *b, unsigned long w, unsigned rw)
{
	struct absblk *k = o->abs, **kp;

	for (kp = &o->abs; *kp; kp = &(*kp)->next)
		k = *kp;
	if (!o->abs || k->area != ar || k->addr + k->n != a) {
		k = xmalloc(sizeof *k);
		memset(k, 0, sizeof *k);
		k->area = ar;
		k->addr = a;
		*kp = k;
	}
	if (k->n + w > k->cap) {
		k->cap = (k->n + w) * 2 + 64;
		k->img = realloc(k->img, k->cap);
		k->rel = realloc(k->rel, sizeof *k->rel * k->cap);
		if (!k->img || !k->rel)
			fatal("out of memory");
	}
	memcpy(k->img + k->n, b, w);
	memset(k->rel + k->n, 0, sizeof *k->rel * w);
	if (w > 1)
		k->rel[k->n + w - 2] = rw;
	k->n += w;
}

/* A symbol: 5 a global, 6 a global constant, 7 an external; of a global in a bss section the offset in the area */
static void symbol(struct zr *z, struct obj *o, int t, int nsect, const int *area, const unsigned long *sbase)
{
	struct osym *os;
	unsigned sec, off;
	int len = (int)zb(z);

	os = &o->osyms[o->nosym++];
	os->slot = o->nslot++;
	os->ent = 0;
	if (o->nslot > 0x1000)
		fatal("%s: more than 4096 symbols", z->name);
	if (t == 7) {
		zw(z);
		os->name = zname(z, len - 2);
		os->type = S_EXT | S_UNDF;
		os->value = 0;
		return;
	}
	sec = zw(z);
	off = zw(z);
	zb(z);
	zw(z);
	os->name = zname(z, len - 7);
	if (t == 6) {
		os->type = S_EXT | S_ABS;
		os->value = o->seg ? (unsigned long)(sec & 0xFF) << 24 | off : off;
		return;
	}
	if ((int)sec >= nsect)
		bad(z, "a global in an unknown section");
	os->type = S_EXT | (area[sec] == TEXT ? S_CODE : area[sec] == DATA ? S_DATA : S_BSS);
	os->ent = o->seg ? (int)sec : 0;
	os->value = o->seg ? off : sbase[sec] + off + o->origin[area[sec]];
}

/* the only section of an area that 'C' and 'D' mean */
static int section_of(struct zr *z, int ar, int nsect, const int *area)
{
	int i;

	for (i = 0; i < nsect; i++)
		if (area[i] == ar)
			return i;
	bad(z, "no such section");
	return 0;
}

/* the entry of the symbol table of external x */
static int extern_slot(struct zr *z, const struct obj *o, unsigned long x)
{
	int i;

	for (i = 0; i < o->nosym; i++)
		if ((o->osyms[i].type & S_TYPE) == S_UNDF && o->osyms[i].ent >= 0 && x-- == 0)
			return o->osyms[i].slot;
	bad(z, "an unknown external");
	return 0;
}

/* the external _stkseg, the stack segment, not counted with the others; returns its entry of the symbol table */
static int stack_symbol(struct obj *o)
{
	struct osym *os = &o->osyms[o->nosym++];

	os->slot = o->nslot++;
	os->name = xstrdup("_stkseg");
	os->type = S_EXT | S_UNDF;
	os->value = 0;
	os->ent = -1;
	return os->slot;
}

struct obj *read_zobj(const char *name, const uint8_t *d, unsigned long size)
{
	struct zr z;
	struct obj *o;
	int nsect = 0, area[MAXSECT], cur = -1, k, t, len, rep, rel, ext;
	unsigned long ssize[MAXSECT], sbase[MAXSECT], pc[MAXSECT], abspc[MAXSECT], at, n, i, v, hi;
	int absmode[MAXSECT];
	int shortadr = 0, segpart = 0, offpart = 0;	/* 'H', 'J', 'I' */
	int stack = -1, stkslot = 0, stkword = 0;	/* the section LOCAL_STACK, _stkseg; its segment word was the last */
	unsigned long ibase[MAXSECT];		/* where its bytes start in the image */
	unsigned op, cnt, vop;
	char *sname;

	z.name = name;
	z.d = d;
	z.size = size;
	z.pos = 0;
	z.pos = 2UL + d[1];
	o = xmalloc(sizeof *o);
	memset(o, 0, sizeof *o);
	o->name = xstrdup(name);
	o->sep = 1;
	o->seg = d[0] == 1;
	o->osyms = xmalloc(sizeof *o->osyms * (size / 4 + 1));
	/* the symbols */
	for (;;) {
		t = (int)zb(&z);
		if (t == 0x0C) {
			skip(&z);
			continue;
		}
		if (t < 4 || t > 7) {
			z.pos--;
			break;
		}
		if (t != 4) {
			symbol(&z, o, t, nsect, area, sbase);
			continue;
		}
		if (nsect == MAXSECT)
			bad(&z, "too many sections");
		len = (int)zb(&z);
		zb(&z);
		ssize[nsect] = (zw(&z) + 1UL) & ~1UL;
		sname = zname(&z, len - 3);
		area[nsect] = area_of(sname);
		if (o->seg && !strcmp(sname, "LOCAL_STACK")) {
			if (stack >= 0 || ssize[nsect])
				bad(&z, "a bad section LOCAL_STACK");
			stack = nsect;
			stkslot = stack_symbol(o);
		}
		free(sname);
		sbase[nsect] = o->size[area[nsect]];
		o->size[area[nsect]] += ssize[nsect];
		pc[nsect] = 0;
		absmode[nsect] = 0;
		nsect++;
	}
	o->origin[TEXT] = 0;
	o->origin[DATA] = 0;
	o->origin[BSS] = o->seg ? 0 : o->size[DATA];
	for (i = 0; i < (unsigned long)o->nosym; i++)
		if ((o->osyms[i].type & S_TYPE) == S_BSS)
			o->osyms[i].value += o->origin[BSS];
	n = o->size[TEXT] + o->size[DATA];
	for (k = 0; k < nsect; k++)
		ibase[k] = sbase[k] + (area[k] == DATA ? o->size[TEXT] : 0);
	o->imsize = n;
	if (o->seg) {
		o->nent = nsect;
		o->ent = xmalloc(sizeof *o->ent * (size_t)(nsect + 1));
		memset(o->ent, 0, sizeof *o->ent * (size_t)(nsect + 1));
		for (k = 0; k < nsect; k++) {
			o->ent[k].size[area[k]] = ssize[k];
			if (area[k] != BSS)
				o->ent[k].image[area[k]] = ibase[k];
		}
	}
	o->image = xmalloc(n + 1);
	memset(o->image, 0, n + 1);
	o->reloc = xmalloc(n + 1);
	memset(o->reloc, 0, n + 1);
	/* the body */
	rep = 1;
	rel = -1;
	ext = 0;
	hi = 0;
	for (;;) {
		op = zb(&z);
		if (op == 3)
			break;
		switch (op) {
		case 0x0C:
			skip(&z);
			continue;
		case 0x0F:
			cur = (int)zb(&z);
			if (cur >= nsect)
				bad(&z, "an unknown section");
			continue;
		case 0x10:
			if (cur < 0)
				bad(&z, "no section");
			pc[cur] = zw(&z);
			absmode[cur] = 0;
			continue;
		case 0x11:
			if (cur < 0)
				bad(&z, "no section");
			if (o->seg)
				bad(&z, "$ABS in a segmented object is not supported");
			abspc[cur] = zw(&z);
			absmode[cur] = 1;
			continue;
		case '@':
			rep = (int)zb(&z);
			continue;
		case 'B':
			rel = (int)zb(&z);
			if (rel >= nsect)
				bad(&z, "an unknown section");
			continue;
		case 'C':
		case 'D':
			rel = section_of(&z, op == 'C' ? DATA : TEXT, nsect, area);
			continue;
		case 'E':
			hi = zw(&z);
			ext = 1;
			continue;
		case 5:
		case 7:
			symbol(&z, o, (int)op, nsect, area, sbase);
			continue;
		case 0x0A:
		case 0x0B:
			skip(&z);
			continue;
		case 0x0D:
		case 0x0E:
			zb(&z);
			continue;
		case 'H':
		case 'I':
		case 'J':
			if (!o->seg)
				bad(&z, "a record of a segmented object");
			*(op == 'H' ? &shortadr : op == 'I' ? &offpart : &segpart) = 1;
			continue;
		case '$':
			if (!o->seg)
				bad(&z, "a record of a segmented object");
			if (segpart || offpart || ext || rel >= 0)
				bad(&z, "a record not supported yet");
			rel = (int)zb(&z);
			cnt = 1;
			vop = op;
			if (shortadr ? rel > 127 : rel >= nsect)
				bad(&z, "an unknown section");
			break;
		case '%':
			rel = (int)zb(&z);
			if (rel == nsect && segpart && stack < 0) {	/* plzcg -s: not declared */
				stack = nsect;
				stkslot = stack_symbol(o);
			}
			if (rel >= nsect && rel != stack)
				bad(&z, "an unknown section");
			cnt = 1;
			vop = o->seg ? op : '!';
			break;
		case 'F':
		case 'G':
			if (rel >= 0 || ext || zb(&z) != '!')
				bad(&z, "a record not supported yet");
			cnt = 1;
			vop = op;
			break;
		case 'A':
			cnt = zb(&z);
			vop = zb(&z);
			if (vop == '%' || vop == '$')
				bad(&z, "an unknown record");
			break;
		case ' ': case '!': case '"': case '#':
			cnt = 1;
			vop = op;
			break;
		default:
			bad(&z, op == '&' ? "a record not supported yet" : "an unknown record");
			return 0;
		}
		if (cur < 0)
			bad(&z, "no section");
		if ((ext && (op == 'A' || (vop != '#' && vop != '!' && vop != '%'))) ||
		    (rel >= 0 && vop != '!' && vop != '"' && vop != '%' && vop != '$') ||
		    (shortadr && (offpart || (vop != '%' && vop != '$' && vop != '#') || (segpart && rel != stack))) ||
		    (offpart && (segpart || vop != '#')) || (segpart && vop != '%' && vop != '#') ||
		    (vop == '%' && rel == stack && !segpart))
			bad(&z, "a record not supported yet");
		/* cnt values of kind vop, each of them rep times */
		{
			unsigned long vals[256][2];
			int nv = 0, j, r;

			for (j = 0; j < (int)cnt; j++) {
				switch (vop) {
				case ' ': vals[j][0] = zb(&z); break;
				case '!': vals[j][0] = zw(&z); break;
				case 'F': vals[j][0] = zw(&z) & 0xFF; break;
				case 'G': vals[j][0] = zw(&z) >> 8; break;
				case '"': vals[j][0] = zw(&z); vals[j][1] = zw(&z); break;
				case '#': case '%': vals[j][0] = zw(&z); break;
				case '$': vals[j][0] = shortadr ? (unsigned)rel : 0; break;
				default: bad(&z, "an unknown record");
				}
				nv++;
			}
			for (r = 0; r < rep; r++)
				for (j = 0; j < nv; j++) {
					unsigned long w = vop == ' ' || vop == 'F' || vop == 'G' ? 1 : vop == '"' ? 4 : 2;
					uint8_t b[4];
					unsigned rw = 0, rh = 0;	/* the relocation words of the last and of the first word */

					if (vop == '$' && shortadr)	/* a segment number */
						w = 1;
					if (w == 1)
						b[0] = (uint8_t)vals[j][0];
					else if (o->seg && (vop == '#' || vop == '%' || vop == '$')) {	/* an address */
						if (vop == '#' || rel == stack)
							rw = (unsigned)(rel == stack && vop != '#' ? stkslot : extern_slot(&z, o, vals[j][0])) << 4 | 8;
						else
							rw = (unsigned)rel << 8 | ((unsigned)area[rel] + 1) << 1 | 1;
						v = (vop == '%' ? vals[j][0] : 0) + hi;
						if (segpart && v)
							bad(&z, "an offset in a segment word");
						if (shortadr) {
							rw |= vop == '#' || rel == stack ? 2 : 0x20;
							if (v > 0xFF)
								bad(&z, "a short address beyond 0xff");
							if (segpart)
								w = 1;	/* the next byte is the offset */
						} else if (segpart || vop == '$') {
							rw |= vop == '#' || rel == stack ? 1 : 0x10;
							v = 0x8000;
						} else if (!offpart) {
							w = 4;
							rh = rw | (vop == '#' ? 1 : 0x10);
							b[0] = 0x80;
							b[1] = 0;
						}
						b[w == 1 ? 0 : w - 2] = (uint8_t)(v >> 8);
						if (w > 1)
							b[w - 1] = (uint8_t)v;
					} else {
						v = vop == '"' ? vals[j][1] : vals[j][0];
						if (vop == '#') {
							rw = (unsigned)extern_slot(&z, o, v) << 4 | 8;
							v = ext ? hi : 0;
						} else if (rel >= 0 && o->seg) {
							v += hi;
							rw = (unsigned)rel << 8 | ((unsigned)area[rel] + 1) << 1 | 1;
						} else if (rel >= 0) {
							v += hi + sbase[rel] + o->origin[area[rel]];
							rw = area[rel] == TEXT ? 2 : area[rel] == DATA ? 4 : 6;
						} else
							v += hi;
						if (stkword && vop == '!')	/* behind the segment word of the stack */
							rw = (unsigned)stkslot << 4 | 8;
						if (vop == '"') {
							b[0] = (uint8_t)(vals[j][0] >> 8);
							b[1] = (uint8_t)vals[j][0];
						}
						b[w - 2] = (uint8_t)(v >> 8);
						b[w - 1] = (uint8_t)v;
					}
					if (absmode[cur]) {
						if (area[cur] != BSS)
							abs_put(o, area[cur], abspc[cur], b, w, rw);
						abspc[cur] += w;
						continue;
					}
					if (pc[cur] + w > ssize[cur])
						bad(&z, "beyond the end of its section");
					if ((w > 1 || rw) && (pc[cur] & 1))
						bad(&z, "a word at an odd address");
					at = ibase[cur] + pc[cur];
					pc[cur] += w;
					if (area[cur] == BSS)
						continue;	/* a bss section has no bytes: dropped (as in s.out) */
					memcpy(o->image + at, b, w);
					if (w > 1 || rw) {
						unsigned long ra = w > 1 ? at + w - 2 : at;

						o->reloc[ra] = (uint8_t)(rw >> 8);
						o->reloc[ra + 1] = (uint8_t)rw;
					}
					if (w == 4) {
						o->reloc[at] = (uint8_t)(rh >> 8);
						o->reloc[at + 1] = (uint8_t)rh;
					}
				}
		}
		stkword = vop == '%' && rel == stack && !shortadr;
		rep = 1;
		rel = -1;
		ext = 0;
		hi = 0;
		shortadr = segpart = offpart = 0;
	}
	return o;
}
