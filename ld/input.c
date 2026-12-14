/*
 * input.c: the files of the command line: objects (s.out of the non-segmented Z8000: E707, and E711 with separate
 * code and data; the Zilog format: zobj.c) and archives of them (ar: FF65).
 *
 * An object: a header of 24 bytes, a segment table of one entry (16 bytes: the sizes of code, data and bss), the
 * image (code, then data), a relocation word per word of the image, the symbol table (entries of 14 bytes: a long
 * value, the type, a byte, 8 bytes of name; a name of more than 8 characters has 0x80 | its length + 1 in the first
 * byte and goes on over the next entries, 14 bytes each). All numbers are big endian.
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

		s->value = w32(e);
		s->type = e[4];
		s->slot = k;
		if (e[6] & 0x80) {
			len = (e[6] & 0x7F) - 1;
			cnt = 1 + (len > 7 ? (len - 7 + 13) / 14 : 0);
			if (k + cnt > o->nslot)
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
	if (magic == 0xE607 || magic == 0xE611 || magic == 0xE605)
		fatal("%s: a segmented object (not supported yet)", name);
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
			if (!strcmp(mname, "__.SYMDEF") || msize < 2 || (d[p + 26] != 0xE7 && !is_zobj(d + p + 26, msize)))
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
