/*
 * output.c: the outputs of the program: the load module (s.out of the non-segmented Z8000, E707, with separate code
 * and data E711; of segmented objects seg.c writes it), the image (bin), Intel-Hex, split into the parts of EPROMs, and the map.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

#define SPACE 0x10000UL

static void p16(uint8_t *p, unsigned v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
static void p32(uint8_t *p, unsigned long v) { p16(p, (unsigned)(v >> 16)); p16(p + 2, (unsigned)v); }

/* the symbol table of the load module: the defined global symbols, a long name over several entries */
static uint8_t *symtab(unsigned long *n)
{
	struct sym *s;
	unsigned long cap = 1024, len = 0, l, k;
	uint8_t *t = xmalloc(cap), *e;

	for (s = syms; s; s = s->next) {
		if (s->type == 0)
			continue;
		l = strlen(s->name);
		if (l > 126)
			l = 126;
		k = l <= 8 ? 14 : 14 + (l - 7 + 13) / 14 * 14;
		if (len + k > cap) {
			cap = 2 * cap + k;
			t = realloc(t, cap);
			if (t == 0)
				fatal("out of memory");
		}
		e = t + len;
		memset(e, 0, k);
		p32(e, s->value);
		e[4] = (uint8_t)(s->type | S_EXT | (SEGMENTED ? 0x40 : 0));
		e[5] = SEGMENTED ? (uint8_t)(s->value >> 24) : 0;
		if (l <= 8)
			memcpy(e + 6, s->name, l);
		else {
			e[6] = (uint8_t)(0x80 | (l + 1));
			memcpy(e + 7, s->name, l);
		}
		len += k;
	}
	*n = len;
	return t;
}

static int fail(const char *name, const char *msg)
{
	warn("%s: %s", name, msg);
	return 1;
}

/* the load module: header, one segment entry, code, data, symbols */
static int write_aout(const char *name, const struct outopt *o)
{
	uint8_t h[40];
	unsigned long tsize = end[TEXT] - start[TEXT], dsize = end[DATA] - start[DATA], bsize = end[BSS] - start[BSS];
	unsigned long nsym = 0, follows = separate ? 0 : end[TEXT];
	unsigned atr = 7;
	uint8_t *st = 0;
	FILE *f;
	int err;

	if (SEGMENTED) {
		if (!o->nosyms)
			st = symtab(&nsym);
		if (nsym > 0xFFFF)
			return fail(name, "too many symbols for a load module");
		if ((f = fopen(name, "wb")) == 0)
			return fail(name, "cannot create");
		err = write_segments(f, nsym);
		if (nsym)
			fwrite(st, 1, nsym, f);
		err |= ferror(f);
		err |= fclose(f);
		free(st);
		return err ? fail(name, "write error") : 0;
	}
	if ((separate ? tsize > 0xFFFF || dsize > 0xFFFF : tsize + dsize > 0xFFFF) || bsize > 0xFFFF)
		return fail(name, "too large for a load module");
	if (start[TEXT] != 0) {
		if (start[TEXT] & 0xFF)
			return fail(name, "the load module needs the code at a multiple of 0x100");
		atr |= 0x10;
	}
	if (start[DATA] != follows) {
		if (start[DATA] & 0xFF)
			return fail(name, "the load module needs the data at a multiple of 0x100");
		atr |= 0x20;
	}
	if (start[BSS] != end[DATA]) {
		if (start[BSS] & 0xFF)
			return fail(name, "the load module needs the bss at a multiple of 0x100");
		atr |= 0x40;
	}
	if (!o->nosyms)
		st = symtab(&nsym);
	if (nsym > 0xFFFF)
		return fail(name, "too many symbols for a load module");
	memset(h, 0, sizeof h);
	p16(h, separate ? 0xE711 : 0xE707);
	p32(h + 2, tsize + dsize);
	p32(h + 6, bsize);
	p16(h + 10, 16);
	p16(h + 12, (unsigned)nsym);
	p32(h + 14, (unsigned long)entryaddr);
	p16(h + 18, 1);			/* no relocation */
	h[25] = atr & 0x10 ? (uint8_t)(start[TEXT] >> 8) : 0;
	h[26] = atr & 0x20 ? (uint8_t)(start[DATA] >> 8) : 0;
	h[27] = atr & 0x40 ? (uint8_t)(start[BSS] >> 8) : 0;
	p16(h + 28, (unsigned)tsize);
	p16(h + 30, (unsigned)dsize);
	p16(h + 32, (unsigned)bsize);
	p16(h + 34, atr);
	if ((f = fopen(name, "wb")) == 0)
		return fail(name, "cannot create");
	fwrite(h, 1, 40, f);
	fwrite(space[0] + start[TEXT], 1, tsize, f);
	fwrite(space[separate] + start[DATA], 1, dsize, f);
	if (nsym)
		fwrite(st, 1, nsym, f);
	err = ferror(f);
	err |= fclose(f);
	free(st);
	return err ? fail(name, "write error") : 0;
}

/* bytes as Intel-Hex: data records of 16 bytes (only the defined bytes when def), the end record; from 64 KiB on with
   extended linear address records (04: the upper 16 bits of the addresses that follow) */
static int put_ihex(FILE *f, const uint8_t *b, const uint8_t *def, unsigned long n, unsigned long addr)
{
	unsigned long i, k, m, a, up = 0;
	unsigned sum;

	for (i = 0; i < n; i += m) {
		if (def && !def[i]) {
			m = 1;
			continue;
		}
		a = addr + i;
		if (a >> 16 != up) {
			up = a >> 16;
			fprintf(f, ":02000004%04lX%02lX\n", up, (0UL - (6 + (up >> 8) + (up & 0xFF))) & 0xFF);
		}
		for (m = 1; m < 16 && i + m < n && (!def || def[i + m]) && (a + m) >> 16 == up; m++)
			;
		sum = (unsigned)(m + (a >> 8 & 0xFF) + (a & 0xFF));
		fprintf(f, ":%02lX%04lX00", m, a & 0xFFFF);
		for (k = 0; k < m; k++) {
			fprintf(f, "%02X", b[i + k]);
			sum += b[i + k];
		}
		fprintf(f, "%02X\n", -sum & 0xFF);
	}
	fprintf(f, ":00000001FF\n");
	return ferror(f);
}

/* the image: the code space (or the data space of -D with -i) in the window (or from its lowest to its highest
   byte), the fill byte where nothing is; of segmented objects one segment (-S) or all, 64 KiB each; split by -Z into parts of zsize bytes in zlanes lanes */
static int write_image(const char *name, const struct outopt *o)
{
	int sp = separate && o->dspace ? 1 : 0;
	unsigned long room = SEGMENTED && o->seg < 0 ? 128 * SPACE : SPACE;
	uint8_t *mem = xmalloc(room), *def = xmalloc(room), *part, *pdef;
	unsigned long lo, hi, len, i, n, p, l, k, out, parts, lanes, psize;
	char *nm;
	FILE *f;
	int err = 0;

	if (SEGMENTED) {
		memset(mem, o->fill, room);
		memset(def, 0, room);
		if (seg_image(mem, def, o->seg)) {
			free(mem);
			free(def);
			return fail(name, "an image cannot hold an overlay (two areas at the same address)");
		}
	} else
		for (i = 0; i < room; i++) {
			mem[i] = defined[sp][i] ? space[sp][i] : (uint8_t)o->fill;
			def[i] = defined[sp][i];
		}
	if (o->win) {
		lo = o->lo;
		hi = o->hi;
		for (n = 0, i = 0; i < room; i++)
			if (def[i] && (i < lo || i > hi))
				n++;
		if (n)
			warn("warning, %lu bytes outside the window", n);
		memset(def + lo, 1, hi - lo + 1);
	} else {
		for (lo = 0; lo < room && !def[lo]; lo++)
			;
		if (lo == room) {
			free(mem);
			free(def);
			return fail(name, "the image is empty");
		}
		for (hi = room - 1; !def[hi]; hi--)
			;
		if (o->zsize || o->fmt == 1)
			memset(def + lo, 1, hi - lo + 1);
	}
	len = hi - lo + 1;
	lanes = o->zsize ? o->zlanes : 1;
	if (len % lanes) {
		free(mem);
		free(def);
		return fail(name, "the image is no multiple of the lanes");
	}
	psize = o->zsize ? o->zsize : len;
	parts = (len / lanes + psize - 1) / psize;
	nm = xmalloc(strlen(name) + 48);
	part = xmalloc(len);
	pdef = xmalloc(len);
	for (p = 0; p < parts && !err; p++)
		for (l = 0; l < lanes && !err; l++) {
			out = 0;
			for (k = 0; k < psize; k++) {
				i = (p * psize + k) * lanes + l;
				if (i >= len)
					break;
				part[out] = mem[lo + i];
				pdef[out++] = def[lo + i];
			}
			if (!o->zsize)
				strcpy(nm, name);
			else if (lanes == 1)
				sprintf(nm, "%s.%lu", name, p);
			else
				sprintf(nm, "%s.%lu.%lu", name, p, l);
			if ((f = fopen(nm, o->fmt == 2 ? "w" : "wb")) == 0) {
				err = fail(nm, "cannot create");
				break;
			}
			if (o->fmt == 2)
				err = put_ihex(f, part, o->zsize || o->win ? 0 : pdef, out, o->zsize ? 0 : lo);
			else
				err = fwrite(part, 1, out, f) != out;
			if (fclose(f) || err)
				err = fail(nm, "write error");
		}
	free(nm);
	free(part);
	free(pdef);
	free(mem);
	free(def);
	return err;
}

int write_output(const char *name, const struct outopt *o)
{
	struct obj *ob;

	if (o->fmt == 0)
		for (ob = objs; ob; ob = ob->next)
			if (ob->abs)
				return fail(ob->name, "bytes at absolute addresses ($ABS) need -F bin or -F ihex");
	return o->fmt == 0 ? write_aout(name, o) : write_image(name, o);
}

static int byaddr(const void *a, const void *b)
{
	const struct sym *x = *(struct sym *const *)a, *y = *(struct sym *const *)b;

	return x->value < y->value ? -1 : x->value > y->value ? 1 : strcmp(x->name, y->name);
}

static int byname(const void *a, const void *b)
{
	return strcmp((*(struct sym *const *)a)->name, (*(struct sym *const *)b)->name);
}

/* the areas of a non-segmented program and of its objects */
static void map_areas(FILE *f)
{
	struct obj *o;

	fprintf(f, "AREA  START  END    SIZE\n");
	fprintf(f, "code  %04lX   %04lX   %04lX\n", start[TEXT], end[TEXT], end[TEXT] - start[TEXT]);
	fprintf(f, "data  %04lX   %04lX   %04lX%s\n", start[DATA], end[DATA], end[DATA] - start[DATA],
	        separate ? "   (data space)" : "");
	fprintf(f, "bss   %04lX   %04lX   %04lX%s\n", start[BSS], end[BSS], end[BSS] - start[BSS],
	        separate ? "   (data space)" : "");
	fprintf(f, "entry %04lX\n\nOBJECT                          CODE       DATA       BSS\n", (unsigned long)entryaddr);
	for (o = objs; o; o = o->next) {
		struct absblk *k;

		fprintf(f, "%-30s  %04lX %04lX  %04lX %04lX  %04lX %04lX\n", o->name, o->base[TEXT], o->size[TEXT],
		        o->base[DATA], o->size[DATA], o->base[BSS], o->size[BSS]);
		for (k = o->abs; k; k = k->next)
			fprintf(f, "  absolute %04lX %04lX%s\n", k->addr, k->n,
			        k->area == DATA && separate ? "   (data space)" : "");
	}
}

/* the map: the areas, each object with the addresses of its areas, the global symbols by address and by name */
int write_map(const char *name)
{
	static const char *const tn[] = { "undef", "abs", "code", "data", "bss" };
	FILE *f = fopen(name, "w");
	struct sym *s, **v;
	size_t n = 0, i;
	int pass;

	if (f == 0)
		return fail(name, "cannot create");
	if (SEGMENTED)
		seg_map(f);
	else
		map_areas(f);
	for (s = syms; s; s = s->next)
		n++;
	v = xmalloc(sizeof *v * (n + 1));
	for (n = 0, s = syms; s; s = s->next)
		v[n++] = s;
	for (pass = 0; pass < 2; pass++) {
		qsort(v, n, sizeof *v, pass ? byname : byaddr);
		fprintf(f, "\nSYMBOLS BY %s\n", pass ? "NAME" : "ADDRESS");
		for (i = 0; i < n; i++) {
			if (!SEGMENTED)
				fprintf(f, "%04lX", v[i]->value);
			else if (v[i]->type == S_ABS)
				fprintf(f, "%08lX", v[i]->value);
			else
				fprintf(f, "%3d:%04lX", (int)(v[i]->value >> 24), v[i]->value & 0xFFFF);
			fprintf(f, "  %-5s  %-32s %s%s\n", tn[v[i]->type & 7], v[i]->name,
			        v[i]->def ? v[i]->def->name : "", v[i]->common ? "(common)" : "");
		}
	}
	free(v);
	if (fclose(f))
		return fail(name, "write error");
	return 0;
}
