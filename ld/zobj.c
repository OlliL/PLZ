/*
 * zobj.c: the objects of the Zilog format (plzasmz8000 -z, the code generator of PLZ/SYS), non-segmented, read into
 * the same form as an s.out object with separate code and data (input.c): code and data from address 0, the bss
 * behind the data.
 *
 * The format: a stream of records, a tag byte first, the words big endian.
 *
 *   head     2 len size(2) name(len-2)        the module (1: segmented, not supported)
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
 *            'E' w, '#' x                     the word w (0 without 'E') plus the address of external x
 *            3                                the end
 *
 * Values in a bss section are dropped, as plzasmz8000 does for s.out.
 *
 * The other records of the format (the parts of an address: 'F' 'G' 'H' 'I' 'J', '$' '%' '&'; segmented objects)
 * are not supported yet.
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

struct obj *read_zobj(const char *name, const uint8_t *d, unsigned long size)
{
	struct zr z;
	struct obj *o;
	int nsect = 0, area[MAXSECT], cur = -1, k, t, len, nslot = 0, rep, rel, ext;
	unsigned long ssize[MAXSECT], sbase[MAXSECT], pc[MAXSECT], abspc[MAXSECT], at, n, i, v, hi;
	int absmode[MAXSECT];
	unsigned sec, off, op, cnt, vop;
	struct osym *os;

	z.name = name;
	z.d = d;
	z.size = size;
	z.pos = 0;
	if (d[0] == 1)
		fatal("%s: a segmented object (not supported yet)", name);
	z.pos = 2UL + d[1];
	o = xmalloc(sizeof *o);
	memset(o, 0, sizeof *o);
	o->name = xstrdup(name);
	o->sep = 1;
	o->osyms = xmalloc(sizeof *o->osyms * (size / 4 + 1));
	/* the symbols */
	for (;;) {
		t = (int)zb(&z);
		if (t == 0x0C) {
			z.pos += zb(&z);
			continue;
		}
		if (t < 4 || t > 7) {
			z.pos--;
			break;
		}
		len = (int)zb(&z);
		switch (t) {
		case 4:
			if (nsect == MAXSECT)
				bad(&z, "too many sections");
			zb(&z);
			ssize[nsect] = (zw(&z) + 1UL) & ~1UL;
			{
				char *s = zname(&z, len - 3);

				area[nsect] = area_of(s);
				free(s);
			}
			sbase[nsect] = o->size[area[nsect]];
			o->size[area[nsect]] += ssize[nsect];
			pc[nsect] = 0;
			absmode[nsect] = 0;
			nsect++;
			break;
		case 7:
			zw(&z);
			os = &o->osyms[o->nosym++];
			os->name = zname(&z, len - 2);
			os->type = S_EXT | S_UNDF;
			os->value = 0;
			os->slot = nslot++;
			break;
		case 5:
		case 6:
			sec = zw(&z);
			off = zw(&z);
			zb(&z);
			zw(&z);
			os = &o->osyms[o->nosym++];
			os->name = zname(&z, len - 7);
			os->slot = nslot++;
			if (t == 6) {
				os->type = S_EXT | S_ABS;
				os->value = off;
			} else {
				if ((int)sec >= nsect)
					bad(&z, "a global in an unknown section");
				os->type = S_EXT | (area[sec] == TEXT ? S_CODE : area[sec] == DATA ? S_DATA : S_BSS);
				os->value = sbase[sec] + off;
			}
			break;
		default:
			bad(&z, "a symbol record of the segmented format (not supported yet)");
		}
	}
	o->origin[TEXT] = 0;
	o->origin[DATA] = 0;
	o->origin[BSS] = o->size[DATA];
	for (i = 0; i < (unsigned long)o->nosym; i++)
		if ((o->osyms[i].type & S_TYPE) == S_BSS)
			o->osyms[i].value += o->origin[BSS];
	o->nslot = nslot;
	if (nslot > 0x1000)
		fatal("%s: more than 4096 symbols", name);
	n = o->size[TEXT] + o->size[DATA];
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
			z.pos += zb(&z);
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
		case 'E':
			hi = zw(&z);
			ext = 1;
			continue;
		case 'A':
			cnt = zb(&z);
			vop = zb(&z);
			break;
		case ' ': case '!': case '"': case '#':
			cnt = 1;
			vop = op;
			break;
		default:
			bad(&z, (op >= 'F' && op <= 'J') || (op >= '$' && op <= '&') ? "a record not supported yet" :
			    "an unknown record");
			return 0;
		}
		if (cur < 0)
			bad(&z, "no section");
		if ((ext && vop != '#') || (rel >= 0 && vop != '!' && vop != '"'))
			bad(&z, "a record not supported yet");
		/* cnt values of kind vop, each of them rep times */
		{
			unsigned long vals[256][2];
			int nv = 0, j, r;

			for (j = 0; j < (int)cnt; j++) {
				switch (vop) {
				case ' ': vals[j][0] = zb(&z); break;
				case '!': vals[j][0] = zw(&z); break;
				case '"': vals[j][0] = zw(&z); vals[j][1] = zw(&z); break;
				case '#': vals[j][0] = zw(&z); break;
				default: bad(&z, "an unknown record");
				}
				nv++;
			}
			for (r = 0; r < rep; r++)
				for (j = 0; j < nv; j++) {
					unsigned long w = vop == ' ' ? 1 : vop == '"' ? 4 : 2;
					uint8_t b[4];
					unsigned rw = 0;	/* the relocation word of the last word */

					if (vop == ' ')
						b[0] = (uint8_t)vals[j][0];
					else {
						v = vop == '"' ? vals[j][1] : vals[j][0];
						if (vop == '#') {
							k = 0;
							for (i = 0; i < (unsigned long)o->nosym; i++)
								if ((o->osyms[i].type & S_TYPE) == S_UNDF && k++ == (int)v)
									break;
							if (i == (unsigned long)o->nosym)
								bad(&z, "an unknown external");
							rw = (unsigned)o->osyms[i].slot << 4 | 8;
							v = ext ? hi : 0;
						} else if (rel >= 0) {
							v += sbase[rel] + o->origin[area[rel]];
							rw = area[rel] == TEXT ? 2 : area[rel] == DATA ? 4 : 6;
						}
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
					if (w > 1 && (pc[cur] & 1))
						bad(&z, "a word at an odd address");
					at = sbase[cur] + pc[cur] + (area[cur] == DATA ? o->size[TEXT] : 0);
					pc[cur] += w;
					if (area[cur] == BSS)
						continue;	/* a bss section has no bytes: dropped (as in s.out) */
					memcpy(o->image + at, b, w);
					if (w > 1) {
						o->reloc[at + w - 2] = (uint8_t)(rw >> 8);
						o->reloc[at + w - 1] = (uint8_t)rw;
					}
				}
		}
		rep = 1;
		rel = -1;
		ext = 0;
		hi = 0;
	}
	return o;
}
