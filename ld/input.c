/*
 * input.c: the files of the command line: objects (s.out of the non-segmented Z8000: E707, and E711 with separate
 * code and data; s.out of the segmented Z8000: E607, E611; the Zilog format: zobj.c) and archives of them (ar: FF65).
 *
 * An object: a header of 24 bytes, a segment table of one entry (16 bytes: the sizes of code, data and bss), the
 * image (code, then data), a relocation word per word of the image, the symbol table (entries of 14 bytes: a long
 * value, the type, a byte, 8 bytes of name; a name of more than 8 characters has 0x80 | its length + 1 in the first
 * byte and goes on over the next entries, 14 bytes each). All numbers are big endian.
 *
 * A segmented object has several entries in its segment table, each with code, data and bss of its own (scc and cas:
 * entry 0 the code, 1 the data, 2 the bss); the image has the code and the data of each in the order of the table. A
 * symbol says its entry in the byte behind the type; its value is the offset in the segment (the upper word, the
 * number of the segment, does not count). In E607 the data of an entry are numbered behind its code, the bss behind the
 * data. Relocation words:
 *
 *   0                     absolute (bits 3 to 1 are 0)
 *   E << 8 | K << 4 | A   an address of entry E, A 3 its code, 5 its data, 7 its bss
 *   N << 4 | 8 + K        an address of the symbol at entry N of the symbol table
 *
 * with K 0 the offset, 1 the segment word of a long address (0x8000 | segment << 8): the next word is its offset and
 * has a relocation word of the same symbol or entry, or none (only the segment is meant); 2 a short address
 * (segment << 8 | offset below 256).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

static unsigned w16(const uint8_t *p) { return (unsigned)p[0] << 8 | p[1]; }
static unsigned long w32(const uint8_t *p) { return (unsigned long)w16(p) << 16 | w16(p + 2); }

uint8_t *read_file(const char *name, unsigned long *size)
{
	FILE *f = fopen(name, "rb");
	uint8_t *d;
	long n = 0;

	if (f == 0)
		return 0;
	if (fseek(f, 0L, SEEK_END) != 0 || (n = ftell(f)) < 0 || fseek(f, 0L, SEEK_SET) != 0)
		fatal("%s: cannot read", name);
	d = xmalloc(n > 0 ? (size_t)n : 1);
	if (fread(d, 1, (size_t)n, f) != (size_t)n)
		fatal("%s: cannot read", name);
	fclose(f);
	*size = (unsigned long)n;
	return d;
}

/* the symbol table of o: entries from p, n bytes */
static void read_syms(struct obj *o, const uint8_t *p, unsigned long n)
{
	int k, cnt, len, i;
	char *nm;

	o->nslot = (int)(n / 14);
	o->osyms = xmalloc(sizeof *o->osyms * (o->nslot + 1));
	o->nosym = 0;
	for (k = 0; k < o->nslot; ) {
		const uint8_t *e = p + 14L * k;
		struct osym *s = &o->osyms[o->nosym++];

		s->type = o->seg ? e[4] & ~0x40 : e[4];	/* 0x40: the sign of the segmented assembler, no meaning here */
		s->value = o->seg && (s->type & S_TYPE) != S_ABS ? w16(e + 2) : w32(e);
		s->ent = o->seg ? e[5] : 0;
		s->slot = k;
		if (e[6] & 0x80) {
			len = (e[6] & 0x7F) - 1;
			cnt = 1 + (len > 7 ? (len - 7 + 13) / 14 : 0);
			if (len < 0 || k + cnt > o->nslot)
				fatal("%s: bad symbol table", o->name);
			nm = xmalloc(len + 1);
			for (i = 0; i < len; i++)
				nm[i] = (char)(i < 7 ? e[7 + i] : e[14 + (i - 7)]);
			nm[len] = 0;
			k += cnt;
		} else {
			nm = xmalloc(9);
			memcpy(nm, e + 6, 8);
			nm[8] = 0;
			k++;
		}
		s->name = nm;
	}
}

/* 1 when the relocation words of a segmented object are of the kinds above; their entries and symbols exist */
static void check_seg_reloc(const struct obj *o)
{
	unsigned long i;
	unsigned r, next;
	int ok, k;

	for (i = 0; i < o->imsize; i += 2) {
		r = w16(o->reloc + i);
		k = r & 8 ? (int)(r & 7) : (int)(r >> 4 & 7);
		if (r & 8)
			ok = k <= 2 && (int)(r >> 4) < o->nslot;
		else if ((r & 0xE) == 0)
			ok = 1;
		else
			ok = (r & 0x81) == 1 && k <= 2 && (int)(r >> 8) < o->nent;
		if (ok && k == 1 && (r & 0xE) != 0) {	/* its offset follows */
			next = i + 2 < o->imsize ? w16(o->reloc + i + 2) : 0;
			ok = (next & 0xE) == 0 || next == (r & 8 ? r - 1 : (r & 0xFF0F));
		}
		if (!ok)
			fatal("%s: relocation 0x%04x at 0x%lx: not of a segmented object", o->name, r, i);
		if (k == 1 && (r & 0xE) != 0)
			i += 2;
	}
}

/* a segmented object (s.out: E607, E611) */
static struct obj *read_seg(const char *name, const uint8_t *d, unsigned long size)
{
	struct obj *o;
	struct osym *s;
	struct ent *e;
	unsigned long imsize = w32(d + 2), segt = w16(d + 10), nsyms = w16(d + 12), a = 0;
	int sep = w16(d) == 0xE611, i, t;

	if (segt == 0 || segt % 16 != 0)
		fatal("%s: bad segment table", name);
	if (w16(d + 18) & 1)
		fatal("%s: has no relocation (a load module, or stripped)", name);
	if (24 + segt + 2 * imsize + nsyms > size)
		fatal("%s: too short", name);
	o = xmalloc(sizeof *o);
	memset(o, 0, sizeof *o);
	o->name = xstrdup(name);
	o->seg = 1;
	o->sep = sep;
	o->nent = (int)(segt / 16);
	o->ent = xmalloc(sizeof *o->ent * (size_t)o->nent);
	for (i = 0; i < o->nent; i++) {
		const uint8_t *p = d + 24 + 16L * i;

		e = &o->ent[i];
		if (p[11] & 0xF8)
			fatal("%s: an area with an address", name);
		for (t = 0; t < NAREA; t++)
			e->size[t] = w16(p + 4 + 2 * t);
		if ((e->size[TEXT] | e->size[DATA]) & 1)
			fatal("%s: an area of an odd size", name);
		e->size[BSS] = (e->size[BSS] + 1) & ~1UL;
		e->origin[TEXT] = 0;
		e->origin[DATA] = sep ? 0 : e->size[TEXT];
		e->origin[BSS] = sep ? 0 : e->size[TEXT] + e->size[DATA];
		e->image[0] = a;
		a += e->size[TEXT];
		e->image[1] = a;
		a += e->size[DATA];
	}
	if (a != imsize)
		fatal("%s: the segment table does not fit the image", name);
	o->imsize = imsize;
	o->image = xmalloc(imsize + 1);
	memcpy(o->image, d + 24 + segt, imsize);
	o->reloc = xmalloc(imsize + 1);
	memcpy(o->reloc, d + 24 + segt + imsize, imsize);
	read_syms(o, d + 24 + segt + 2 * imsize, nsyms);
	for (i = 0; i < o->nosym; i++) {
		s = &o->osyms[i];
		t = s->type & S_TYPE;
		if ((s->type & S_EXT) && (t == S_CODE || t == S_DATA || t == S_BSS) && s->ent >= o->nent)
			fatal("%s: %s: in an unknown segment", name, s->name);
	}
	check_seg_reloc(o);
	return o;
}

/* an object from data (size bytes); name for the messages */
struct obj *read_obj(const char *name, const uint8_t *d, unsigned long size)
{
	struct obj *o;
	unsigned magic, segt, flag, nsyms;
	unsigned long imsize, code, data, bss;

	if (is_zobj(d, size))
		return read_zobj(name, d, size);
	if (size < 40)
		fatal("%s: not an object", name);
	magic = w16(d);
	if (magic == 0xE607 || magic == 0xE611)
		return read_seg(name, d, size);
	if (magic == 0xE605)
		fatal("%s: not an object", name);
	if (magic == 0xE507 || magic == 0xE511 || magic == 0xE505)
		fatal("%s: an 8-bit object (not supported yet)", name);
	if (magic != 0xE707 && magic != 0xE711)
		fatal("%s: not an object", name);
	imsize = w32(d + 2);
	segt = w16(d + 10);
	nsyms = w16(d + 12);
	flag = w16(d + 18);
	code = w16(d + 24 + 4);
	data = w16(d + 24 + 6);
	bss = w16(d + 24 + 8);
	if (segt != 16 || code + data != imsize)
		fatal("%s: not an object of one segment", name);
	if (flag & 1)
		fatal("%s: has no relocation (a load module, or stripped)", name);
	if (24 + segt + 2 * imsize + nsyms > size)
		fatal("%s: too short", name);
	if ((code | data) & 1)
		fatal("%s: an area of an odd size", name);
	o = xmalloc(sizeof *o);
	memset(o, 0, sizeof *o);
	o->name = xstrdup(name);
	o->sep = magic == 0xE711;
	o->size[TEXT] = code;
	o->size[DATA] = data;
	o->size[BSS] = (bss + 1) & ~1UL;
	o->origin[TEXT] = 0;
	o->origin[DATA] = o->sep ? 0 : code;
	o->origin[BSS] = o->origin[DATA] + data;
	o->image = xmalloc(imsize + 1);
	memcpy(o->image, d + 24 + segt, imsize);
	o->reloc = xmalloc(imsize + 1);
	memcpy(o->reloc, d + 24 + segt + imsize, imsize);
	read_syms(o, d + 24 + segt + 2 * imsize, nsyms);
	return o;
}

int is_archive(const uint8_t *d, unsigned long size)
{
	return size >= 2 && d[0] == 0xFF && d[1] == 0x65;
}

/* the members of the archive (data, size bytes) that define a symbol still undefined, in passes over the archive
   until one takes none; returns the number taken */
int load_archive(const char *name, const uint8_t *d, unsigned long size)
{
	unsigned long p, msize;
	int taken = 0, more = 1;
	char mname[15], *full;
	struct obj *o;

	while (more) {
		more = 0;
		for (p = 2; p + 26 <= size; p += 26 + ((msize + 1) & ~1UL)) {
			memcpy(mname, d + p, 14);
			mname[14] = 0;
			msize = w32(d + p + 22);
			if (p + 26 + msize > size)
				fatal("%s: bad archive", name);
			if (!strcmp(mname, "__.SYMDEF") || msize < 2 || (d[p + 26] != 0xE7 && d[p + 26] != 0xE6 && !is_zobj(d + p + 26, msize)))
				continue;	/* the table of contents, or no object (a text of the archive) */
			full = xmalloc(strlen(name) + strlen(mname) + 3);
			sprintf(full, "%s(%s)", name, mname);
			o = read_obj(full, d + p + 26, msize);
			free(full);
			if (wants(o)) {
				add_obj(o);
				taken++;
				more = 1;
			}
		}
	}
	return taken;
}
