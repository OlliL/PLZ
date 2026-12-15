/*
 * link.c: the symbols, the layout and the relocation.
 *
 * The objects are placed in the order they were loaded: the code of all of them from the start of the code, then the
 * data of all, then the bss of all and the commons (an undefined symbol with a size in every object: its largest).
 * The relocation word of each word of an object (s.out of the non-segmented Z8000):
 *   0           absolute
 *   2, 4, 6     an address of the object's code, data, bss: moved by where that area of the object is placed
 *   N << 4 | 8  the value of the symbol at entry N of the object's symbol table is added
 * Other kinds (bit 0: segmented; the kinds 1 to 7 of an external word) are not those of these objects.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

struct obj *objs;
static struct obj **objtail = &objs;
struct sym *syms;
static struct sym **symtail = &syms;
static struct sym *hash[1024];

unsigned long start[NAREA] = { (unsigned long)-1, (unsigned long)-1, (unsigned long)-1 };
unsigned long end[NAREA];
int separate;
int shortnames;
struct sym *entrysym;
long entryaddr = -1;
uint8_t *space[2];
uint8_t *defined[2];

#define SPACE 0x10000UL

static unsigned hashof(const char *s)
{
	unsigned h = 0;
	const char *e = shortnames && strlen(s) > 8 ? s + 8 : s + strlen(s);

	while (s < e)
		h = h * 31 + (unsigned char)*s++;
	return h % 1024;
}

struct sym *lookup(const char *name, int enter)
{
	struct sym *s;
	unsigned h = hashof(name);

	for (s = hash[h]; s; s = s->hnext)
		if (shortnames ? !strncmp(s->name, name, 8) : !strcmp(s->name, name))
			return s;
	if (!enter)
		return 0;
	s = xmalloc(sizeof *s);
	memset(s, 0, sizeof *s);
	s->name = xstrdup(name);
	s->hnext = hash[h];
	hash[h] = s;
	*symtail = s;
	symtail = &s->next;
	return s;
}

/* 1 when o defines a symbol that is undefined (not a common) */
int wants(const struct obj *o)
{
	int i;
	struct sym *s;

	for (i = 0; i < o->nosym; i++)
		if ((o->osyms[i].type & S_EXT) && (o->osyms[i].type & S_TYPE) != S_UNDF &&
		    (s = lookup(o->osyms[i].name, 0)) != 0 && s->type == S_UNDF && s->value == 0)
			return 1;
	return 0;
}

int nerr;
const char *infile;

/* o is part of the program: its global symbols into the table */
void add_obj(struct obj *o)
{
	int i, t;
	struct osym *os;
	struct sym *s;

	if (objs && objs->seg != o->seg)
		fatal("%s: a %ssegmented object, but %s is %ssegmented", o->name, o->seg ? "" : "non-", objs->name,
		    objs->seg ? "" : "non-");
	seg_choose(o, infile);
	*objtail = o;
	objtail = &o->next;
	o->slot = xmalloc(sizeof *o->slot * (o->nslot + 1));
	memset(o->slot, 0, sizeof *o->slot * (o->nslot + 1));
	for (i = 0; i < o->nosym; i++) {
		os = &o->osyms[i];
		if (!(os->type & S_EXT))
			continue;
		t = os->type & S_TYPE;
		s = lookup(os->name, 1);
		o->slot[os->slot] = s;
		if (t == S_UNDF) {
			if (!s->ref)
				s->ref = o;
			if (s->type == S_UNDF && os->value > s->value)
				s->value = os->value;	/* a common: the largest size */
		} else if (t == S_ABS || t == S_CODE || t == S_DATA || t == S_BSS) {
			if (s->type != S_UNDF) {
				warn("%s: defined in %s and in %s", s->name, s->def->name, o->name);
				nerr++;
				continue;
			}
			s->type = t;
			s->value = os->value;
			s->ent = os->ent;
			s->def = o;
		}
	}
}

static unsigned long even(unsigned long v) { return (v + 1) & ~1UL; }

static void place(const char *what, int sp, unsigned long lo, unsigned long size)
{
	if (lo + size > SPACE) {
		warn("the %s (0x%lx bytes from 0x%lx) goes beyond 64 KiB", what, size, lo);
		nerr++;
	}
	(void)sp;
}

/* the address of a symbol of o in o's own addresses, in the program */
static unsigned long moved(const struct obj *o, int type, unsigned long v)
{
	switch (type) {
	case S_CODE: return v - o->origin[TEXT] + o->base[TEXT];
	case S_DATA: return v - o->origin[DATA] + o->base[DATA];
	case S_BSS: return v - o->origin[BSS] + o->base[BSS];
	}
	return v;
}

static void define_end(const char *name, int type, unsigned long v)
{
	struct sym *s = lookup(name, 0);

	if (s && s->type == S_UNDF && s->value == 0) {
		s->type = type;
		s->value = v;
		s->def = 0;
	}
}

static int overlap(unsigned long a, unsigned long an, unsigned long b, unsigned long bn)
{
	return an && bn && a < b + bn && b < a + an;
}

/* the word *w of o at off with the relocation word r; 0 (an error counted) when r is of no non-segmented object */
static int relocate(struct obj *o, unsigned long *w, unsigned long r, unsigned long off)
{
	struct sym *s;

	if (r & 8) {
		if ((r & 7) != 0 || (s = (r >> 4) < (unsigned long)o->nslot ? o->slot[r >> 4] : 0) == 0) {
			warn("%s: relocation 0x%04lx at 0x%lx: not of a non-segmented object", o->name, r, off);
			nerr++;
			return 0;
		}
		*w += s->value;
	} else if (r & 0xFFF1) {
		warn("%s: relocation 0x%04lx at 0x%lx: not of a non-segmented object", o->name, r, off);
		nerr++;
		return 0;
	} else if (r == 2)
		*w += o->base[TEXT] - o->origin[TEXT];
	else if (r == 4)
		*w += o->base[DATA] - o->origin[DATA];
	else if (r == 6)
		*w += o->base[BSS] - o->origin[BSS];
	*w &= 0xFFFF;
	return 1;
}

/* the bytes of o at absolute addresses ($ABS): relocated into their address space; an error where they leave it,
   meet an area of the program or bytes already there */
static void place_abs(struct obj *o)
{
	struct absblk *k;
	unsigned long i, w, lo, hi;
	int sp, a, clash;

	for (k = o->abs; k; k = k->next) {
		sp = k->area == DATA ? separate : 0;
		lo = k->addr;
		hi = k->addr + k->n;
		if (hi > SPACE) {
			warn("%s: absolute 0x%lx..0x%lx goes beyond 64 KiB", o->name, lo, hi - 1);
			nerr++;
			continue;
		}
		clash = 0;
		for (a = TEXT; a < NAREA; a++)
			if ((a == TEXT ? 0 : separate) == sp && overlap(lo, hi - lo, start[a], end[a] - start[a]))
				clash = 1;
		for (i = lo; i < hi; i++)
			if (defined[sp][i])
				clash = 1;
		if (clash) {
			warn("%s: absolute 0x%lx..0x%lx overlaps the program", o->name, lo, hi - 1);
			nerr++;
			continue;
		}
		for (i = 0; i < k->n; i++) {
			space[sp][lo + i] = k->img[i];
			defined[sp][lo + i] = 1;
		}
		for (i = 0; i + 1 < k->n; i++)
			if (k->rel[i]) {
				w = (unsigned long)k->img[i] << 8 | k->img[i + 1];
				if (relocate(o, &w, k->rel[i], lo + i)) {
					space[sp][lo + i] = (uint8_t)(w >> 8);
					space[sp][lo + i + 1] = (uint8_t)w;
				}
			}
	}
}

void link_program(void)
{
	struct obj *o;
	struct sym *s;
	unsigned long a, i, off, w, r, n;
	int sp;
	uint8_t *img;

	if (objs && objs->seg) {
		link_segmented();
		return;
	}
	seg_unused();
	/* the layout */
	a = start[TEXT] != (unsigned long)-1 ? start[TEXT] : 0;
	for (o = objs; o; o = o->next) {
		o->base[TEXT] = a;
		a += o->size[TEXT];
	}
	end[TEXT] = a;
	if (start[TEXT] == (unsigned long)-1)
		start[TEXT] = 0;
	a = start[DATA] != (unsigned long)-1 ? start[DATA] : separate ? 0 : end[TEXT];
	start[DATA] = a;
	for (o = objs; o; o = o->next) {
		o->base[DATA] = a;
		a += o->size[DATA];
	}
	end[DATA] = a;
	a = start[BSS] != (unsigned long)-1 ? start[BSS] : end[DATA];
	start[BSS] = a;
	for (o = objs; o; o = o->next) {
		o->base[BSS] = a;
		a += o->size[BSS];
	}
	for (s = syms; s; s = s->next)	/* the commons behind the bss of the objects */
		if (s->type == S_UNDF && s->value) {
			n = even(s->value);
			s->type = S_BSS;
			s->value = a;
			s->common = 1;
			a += n;
		}
	end[BSS] = a;
	place("code", 0, start[TEXT], end[TEXT] - start[TEXT]);
	place("data", separate, start[DATA], end[DATA] - start[DATA]);
	place("bss", separate, start[BSS], end[BSS] - start[BSS]);
	if (!separate && overlap(start[TEXT], end[TEXT] - start[TEXT], start[DATA], end[DATA] - start[DATA])) {
		warn("the code and the data overlap");
		nerr++;
	}
	if (!separate && overlap(start[TEXT], end[TEXT] - start[TEXT], start[BSS], end[BSS] - start[BSS])) {
		warn("the code and the bss overlap");
		nerr++;
	}
	if (overlap(start[DATA], end[DATA] - start[DATA], start[BSS], end[BSS] - start[BSS])) {
		warn("the data and the bss overlap");
		nerr++;
	}
	define_end("_etext", S_CODE, end[TEXT]);
	define_end("_edata", S_DATA, end[DATA]);
	define_end("_end", S_BSS, end[BSS]);
	/* the values of the symbols */
	for (s = syms; s; s = s->next) {
		if (s->def)
			s->value = moved(s->def, s->type, s->value);
		else if (s->type == S_UNDF) {
			warn("undefined: %s (first used in %s)", s->name, s->ref ? s->ref->name : "the command line");
			nerr++;
		}
	}
	if (nerr)
		fatal("%d error%s, no output", nerr, nerr > 1 ? "s" : "");
	/* the relocation, into the address spaces */
	for (sp = 0; sp < 2; sp++) {
		space[sp] = xmalloc(SPACE);
		defined[sp] = xmalloc(SPACE);
		memset(space[sp], 0, SPACE);
		memset(defined[sp], 0, SPACE);
	}
	for (o = objs; o; o = o->next) {
		img = o->image;
		for (off = 0; off < o->size[TEXT] + o->size[DATA]; off += 2) {
			w = (unsigned long)img[off] << 8 | img[off + 1];
			r = (unsigned long)o->reloc[off] << 8 | o->reloc[off + 1];
			if (!relocate(o, &w, r, off))
				continue;
			if (off < o->size[TEXT]) {
				sp = 0;
				i = o->base[TEXT] + off;
			} else {
				sp = separate;
				i = o->base[DATA] + (off - o->size[TEXT]);
			}
			space[sp][i] = (uint8_t)(w >> 8);
			space[sp][i + 1] = (uint8_t)w;
			defined[sp][i] = defined[sp][i + 1] = 1;
		}
	}
	for (o = objs; o; o = o->next)
		place_abs(o);
	if (nerr)
		fatal("%d error%s, no output", nerr, nerr > 1 ? "s" : "");
	if (entrysym) {
		if (entrysym->type == S_UNDF)
			fatal("the entry %s is undefined", entrysym->name);
		entryaddr = (long)entrysym->value;
	} else if (entryaddr < 0)
		entryaddr = (long)start[TEXT];
}
