/*
 * seg.c: programs of segmented objects (Z8001): the layout, the relocation and the load module (s.out: E607, E611).
 *
 * The layout is that of the WEGA loader sld, with its options -i, -M, -R, -Ms and -z. An entry of the segment table of
 * an object is a block; its code, data and bss each go into a segment of their own choice: 0 (with -i the data and bss
 * 1), or what -M says. The code of all blocks is placed first, then the data, then the bss; the data of a segment
 * follow its code, the bss its data. A segment takes 0xFFFE bytes; what does not fit goes into the next one, which
 * gets the lowest free number. The last area of a segment is filled up to a multiple of 0x100 (one that ends there
 * already gets 0x100 more, as with sld), at most to 0xFFFE. The commons are collected into bss blocks.
 *
 * The number of a segment as the options give it (a slot) has three chains of blocks (code, data, bss); an output
 * segment (struct oseg) is an entry of the segment table of the load module: two of them can have the same number, when
 * -M gives its areas addresses that overlap (an overlay).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

#define NSEG 128
#define SEGMAX 0xFFFEUL		/* the bytes of a segment */
#define STACK 127		/* -z */

/* an output segment */
struct oseg {
	int seg;			/* its number; -1: not numbered yet */
	unsigned long size[NAREA];
	unsigned long origin[NAREA];
	unsigned atr;			/* 1 code, 2 data, 4 bss, 8 the stack; 0x10, 0x20, 0x40: the area has an address */
	uint8_t *image;			/* code, then data */
};

/* a block: an entry of the segment table of an object, or commons (o 0) */
struct blk {
	struct obj *o;
	unsigned long size[NAREA], origin[NAREA];
	int want[NAREA];		/* the slot */
	struct oseg *sg[NAREA];
	unsigned long off[NAREA];	/* where the area starts in that of its segment */
	int next[NAREA];		/* the chain of the slot, -1: the end */
};

static struct blk *blks;
static int nblk, capblk;
static struct oseg *segs[2 * NSEG + 2];	/* the table, in the order of the numbers after the layout */
static int nsegs;

enum { FREE, USED, SPILL, MOVED, RESERVED, STACKSEG, STACKONLY };	/* the state of a slot */
static struct slot {
	int head[NAREA];		/* the first block of each chain, or -1 */
	int behind;			/* a block whose code segment still takes the first data or bss, or -1 */
	int state;
} slots[NSEG];

/* the options */
static int zflag, nres, nmopt, maxseg, maxall = -1, stkseg = -1;	/* maxall: the highest -MSEG */
static int usedopt;			/* the option that needs segmented objects */
static int allseg = -1, curseg[NAREA] = { -1, -1, -1 };	/* -M: for the files that follow */
static int reserved[NSEG], stacks[NSEG], nstack;
static char secflg[NSEG][4];		/* [0] all, [1 + area]: t, b, 0 */
static unsigned long secorg[NSEG][4];
static int overlay;
static const char *const areaname[] = { "all", "code", "data", "bss" };
struct mfile { const char *name; int seg[NAREA]; struct mfile *next; };
static struct mfile *mfiles;

/* a segment number of the command line, decimal */
int seg_number(const char *opt, const char *s, const char **rest)
{
	char *e;
	unsigned long v = NSEG;

	if (*s < '0' || *s > '9' || (v = strtoul(s, &e, 10)) >= NSEG || (rest == 0 && *e))
		fatal("%s: bad segment number (0 to 127)", opt);
	if (rest)
		*rest = e;
	return (int)v;
}

void seg_reserve(const char *arg)
{
	usedopt = 'R';
	if (nres == NSEG)
		fatal("-R: too many");
	reserved[nres++] = seg_number("-R", arg, 0);
}

void seg_stack127(void)
{
	usedopt = 'z';
	zflag = 1;
}

/* -e SEG:ADDR */
long seg_entry(const char *arg)
{
	const char *p;
	char *e;
	long k = seg_number("-e", arg, &p);
	unsigned long v;

	usedopt = 'e';
	v = strtoul(p + 1, &e, 0);
	if (*p != ':' || p[1] < '0' || p[1] > '9' || *e || v > 0xFFFF)
		fatal("-e: bad address %s", arg);
	return k << 24 | (long)v;
}

static const char *leaf(const char *s)
{
	const char *p = strrchr(s, '/');

	return p ? p + 1 : s;
}

/* -M at argv[i]: [t|d|b|s]SEG[:t ADDR | :b ADDR] [+ FILE ... +]; returns the last word of the option */
int seg_memory(int argc, char **argv, int i)
{
	const char *opt = argv[i], *p = opt + 2, *rest;
	char *e;
	int kind = 0, v, a;
	struct mfile *m;

	usedopt = 'M';
	if (*p == 't' || *p == 'd' || *p == 'b')
		kind = *p == 't' ? 1 : *p == 'd' ? 2 : 3;
	else if (*p == 's')
		kind = 4;
	if (kind)
		p++;
	v = seg_number(opt, p, &rest);
	p = rest;
	nmopt += kind ? 2 : 1;
	if (v > maxseg)
		maxseg = v;
	if (*p == ':') {
		if (kind == 4)
			fatal("%s: no address for the stack", opt);
		p++;
		if (*p != 't' && *p != 'b')
			fatal("%s: t (top) or b (bottom) expected behind the colon", opt);
		if (secflg[v][kind])
			fatal("%s: the address is already given", opt);
		secflg[v][kind] = *p++;
		if (*p == 0) {
			if (++i >= argc)
				fatal("%s: address missing", opt);
			p = argv[i];
		}
		secorg[v][kind] = strtoul(p, &e, 0);
		if (*p < '0' || *p > '9' || *e || secorg[v][kind] > 0xFFFF)
			fatal("%s: bad address %s", opt, p);
	} else if (*p)
		fatal("%s: bad option", opt);
	if (i + 1 < argc && argv[i + 1][0] == '+') {
		if (kind == 4)
			fatal("%s: no files for the stack", opt);
		for (i += 2; i < argc && argv[i][0] != '+'; i++) {
			for (m = mfiles; m && strcmp(m->name, leaf(argv[i])); m = m->next)
				;
			if (!m) {
				m = xmalloc(sizeof *m);
				m->name = leaf(argv[i]);
				m->seg[TEXT] = m->seg[DATA] = m->seg[BSS] = -1;
				m->next = mfiles;
				mfiles = m;
			}
			for (a = 0; a < NAREA; a++)
				if (kind == 0 || kind == a + 1)
					m->seg[a] = v;
		}
		if (i >= argc)
			fatal("%s: no closing + behind the files", opt);
		return i;
	}
	if (kind == 4) {
		if (nstack == NSEG)
			fatal("-Ms: too many");
		stacks[nstack++] = v;
	} else if (kind)
		curseg[kind - 1] = v;
	else {
		allseg = v;
		if (v > maxall)
			maxall = v;
		curseg[TEXT] = curseg[DATA] = curseg[BSS] = -1;
	}
	return i;
}

/* the segments of the options for o, a file or a member of an archive; file: its name */
void seg_choose(struct obj *o, const char *file)
{
	int a;
	struct mfile *m;

	for (a = 0; a < NAREA; a++) {
		o->allseg = allseg;
		o->want[a] = curseg[a];
	}
	for (m = mfiles; m; m = m->next)
		if (!strcmp(m->name, leaf(file)))
			for (a = 0; a < NAREA; a++)
				if (m->seg[a] >= 0)
					o->want[a] = m->seg[a];
}

/* the options without segmented objects */
void seg_unused(void)
{
	if (usedopt)
		fatal("-%c: only for segmented objects", usedopt);
}

static struct blk *newblk(void)
{
	struct blk *b;

	if (nblk == capblk) {
		capblk = capblk ? 2 * capblk : 256;
		blks = realloc(blks, (size_t)capblk * sizeof *blks);
		if (!blks)
			fatal("out of memory");
	}
	b = &blks[nblk++];
	memset(b, 0, sizeof *b);
	b->next[TEXT] = b->next[DATA] = b->next[BSS] = -1;
	return b;
}

static struct oseg *newseg(void)
{
	struct oseg *s;

	if (nsegs == (int)(sizeof segs / sizeof segs[0]))
		fatal("too many segments");
	s = xmalloc(sizeof *s);
	memset(s, 0, sizeof *s);
	s->seg = -1;
	return s;
}

static unsigned long segsize(const struct oseg *s) { return s->size[TEXT] + s->size[DATA] + s->size[BSS]; }

/* 1 when the slot has no block (one that only remembers its code segment has some) */
static int empty(const struct slot *s) { return s->head[TEXT] < 0 && s->head[DATA] < 0 && s->head[BSS] < 0 && s->behind < 0; }

/* the segment for area a (size bytes) of block i in slot k: the first one of the slot with room, or a new one */
static struct oseg *ins_block(int a, unsigned long size, int i, int k)
{
	struct slot *sl = &slots[k];
	struct oseg *s;
	int b, prev = -1, first;

	if (a != TEXT && sl->behind >= 0) {	/* the first data or bss: behind the last code segment */
		s = blks[sl->behind].sg[TEXT];
		sl->behind = -1;
		if (size <= SEGMAX - segsize(s)) {
			sl->head[a] = i;
			return s;
		}
	}
	for (b = sl->head[a]; b >= 0; b = blks[b].next[a]) {
		prev = b;
		s = blks[b].sg[a];
		if (size > SEGMAX - segsize(s))
			continue;
		if (a != BSS)		/* behind the last block in this segment */
			while (blks[prev].next[a] >= 0 && blks[blks[prev].next[a]].sg[a] == s)
				prev = blks[prev].next[a];
		blks[i].next[a] = blks[prev].next[a];
		blks[prev].next[a] = i;
		return s;
	}
	first = prev < 0;
	if (a == BSS)				/* behind data that have room */
		for (b = sl->head[DATA]; b >= 0; b = blks[b].next[DATA]) {
			s = blks[b].sg[DATA];
			if (size <= SEGMAX - segsize(s))
				goto link;
		}
	s = newseg();
	if (a == TEXT)
		sl->behind = i;
link:
	if (first)
		sl->head[a] = i;
	else {
		blks[i].next[a] = blks[prev].next[a];
		blks[prev].next[a] = i;
	}
	return s;
}

/* the lowest number from k on that nothing uses, or -1 */
static int unused(int k)
{
	for (; k < NSEG; k++)
		if (slots[k].state == FREE && empty(&slots[k]))
			return k;
	return -1;
}

/* s gets the number k and its place in the table */
static void number(struct oseg *s, int k)
{
	if (k < 0 || nsegs == (int)(sizeof segs / sizeof segs[0]))
		fatal("no more segments");
	if (slots[k].state == FREE)
		slots[k].state = USED;
	s->seg = k;
	segs[nsegs++] = s;
}

/* s, into which a slot goes on, gets the lowest free number */
static void spill(struct oseg *s)
{
	number(s, unused(0));
	slots[s->seg].state = SPILL;
	if (s->seg > maxseg)
		maxseg = s->seg;
}

/* the bytes that fill an area ending at low up, in a segment of total bytes */
static unsigned long fill(unsigned long low, unsigned long total)
{
	unsigned long d = 0x100 - (low & 0xFF);

	if (total > 0xFF00)
		d -= 2;
	return total + d > SEGMAX ? SEGMAX - total : d;
}

/* the same for a segment that began as an overflow: nothing at a multiple of 0x100 */
static unsigned long fill_spill(unsigned long total)
{
	if (total > 0xFF00)
		total += 2;
	return total & 0xFF ? 0x100 - (total & 0xFF) : 0;
}

static struct oseg *ovl[NAREA];		/* place(): the overlay segment an area was moved to */

/* the addresses of the areas of s, whose number is k (-1: no addresses from -M); returns the area at its end (the one
   to fill up), or -1 */
static int place(struct oseg *s, int k)
{
	struct { int pred; unsigned long lo, size, hi; } ar[4];
	unsigned long r, org;
	char none[4] = { 0, 0, 0, 0 }, *flg = k < 0 ? none : secflg[k], saved;
	int i, j, last = -1;

	ovl[DATA] = ovl[BSS] = 0;
	memset(ar, 0, sizeof ar);
	ar[1].pred = separate ? 4 : 0;	/* 4: none */
	ar[2].pred = separate ? 0 : 1;
	ar[3].pred = s->size[DATA] ? 2 : 1;
	for (i = 0; i < NAREA; i++)
		ar[i + 1].size = s->size[i];
	saved = flg[0];
	if (saved) {
		for (i = separate ? 2 : 1; i < 4; i++)
			if (flg[i]) {
				warn("segment %d: the address of the whole segment, that of the %s is ignored", k, areaname[i]);
				flg[i] = 0;
			}
		ar[0].pred = 4;
		ar[1].pred = 0;
		ar[2].pred = 1;
		ar[0].size = segsize(s);
		last = s->size[BSS] ? BSS : s->size[DATA] ? DATA : TEXT;
	}
	for (j = saved ? 0 : 1; j < 4; j++) {
		r = ar[j].pred < 4 ? ar[ar[j].pred].hi : 0;
		org = flg[j] ? secorg[k][j] : 0;
		if (flg[j] && (org & 0xFF))
			warn("segment %d: the address of the %s is rounded down to 0x%lx", k, areaname[j], org & 0xFF00);
		if (flg[j] == 't') {
			if (ar[j].size > org) {
				warn("segment %d: the top address of the %s is too low", k, areaname[j]);
				nerr++;
				org = ar[j].size + 0xFF;
			}
			org &= 0xFF00;
			r = org > ar[j].size ? (org - ar[j].size) & 0xFF00 : 0;
			ar[j].size = (ar[j].size + 0xFF) & 0x1FF00;
		} else if (flg[j] == 'b')
			r = org & 0xFF00;
		if (j == 0) {
			ar[0].hi = r;		/* only where the areas start */
			continue;
		}
		ar[j].hi = r + ar[j].size;
		if (ar[j].size && ar[j].hi > 0x10000) {
			warn("segment %d: the %s (0x%lx bytes from 0x%lx) goes beyond 64 KiB", k, areaname[j], ar[j].size, r);
			nerr++;
		}
		for (i = 1; i < j; i++)
			if (r < ar[i].hi && ar[j].hi > ar[i].lo && !ovl[j - 1]) {
				warn("segment %d: the %s and the %s overlap: an overlay", k, areaname[i], areaname[j]);
				ovl[j - 1] = newseg();
				ovl[j - 1]->size[j - 1] = s->size[j - 1];
				ovl[j - 1]->atr = 1U << (j - 1);
				s->size[j - 1] = 0;
				s->atr &= ~(1U << (j - 1));
				ar[j].hi = 0;
				if (j == 2)
					ar[3].pred = 1;
				overlay = 1;
			}
		ar[j].lo = r;
	}
	s->origin[TEXT] = ar[1].lo;
	(ovl[DATA] ? ovl[DATA] : s)->origin[DATA] = ar[2].lo;
	(ovl[BSS] ? ovl[BSS] : s)->origin[BSS] = ar[3].lo;
	if (saved)
		flg[ar[1].size ? 1 : ar[2].size ? 2 : 3] = 1;
	if (flg[1])
		s->atr |= 0x10;
	if (flg[2])
		(ovl[DATA] ? ovl[DATA] : s)->atr |= 0x20;
	if (ovl[BSS]) {
		ovl[BSS]->atr |= 0x40;
		if (!flg[3])
			ovl[BSS]->origin[BSS] = (s->size[DATA] + s->origin[DATA] + 0xFF) & 0xFF00;
	} else if (flg[3])
		s->atr |= 0x40;
	if (!saved && !ovl[DATA] && !ovl[BSS]) {
		last = TEXT;
		if (ar[2].hi > ar[1].hi)
			last = DATA;
		if (ar[3].hi > ar[last + 1].hi)
			last = BSS;
	}
	return last;
}

static void reserve(int k)
{
	if (k > maxseg)
		maxseg = k;
	if (slots[k].state == STACKSEG) {
		warn("the stack segment %d is reserved (-R): it moves", k);
		stkseg = -1;
	}
	slots[k].state = RESERVED;
}

static void set_stack(int k)
{
	if (k > maxseg)
		maxseg = k;
	if (stkseg >= 0)
		slots[stkseg].state = FREE;
	if (slots[k].state == RESERVED) {
		warn("the stack segment %d is reserved (-R): it moves", k);
		stkseg = -1;
	} else {
		slots[k].state = STACKSEG;
		stkseg = k;
	}
}

static struct oseg *last[NAREA];	/* the last segment of each area: _etext, _edata, _end */

/* the chains of slot k become segments: the first one gets the number k, data or bss that do not fit behind the area
   before them the next free one, where a chain goes on the lowest free one; returns the number of those of the second
   kind */
static int place_slot(int k)
{
	struct slot *sl = &slots[k];
	struct oseg *s, *was, *moved[NAREA];
	unsigned long d;
	int a, i, nx, end, more = 0, ovseg = k, own = 0, n;

	for (a = TEXT; a < NAREA && sl->head[a] < 0; a++)
		;
	end = place(blks[sl->head[a]].sg[a], k);
	moved[TEXT] = 0;
	moved[DATA] = ovl[DATA];
	moved[BSS] = ovl[BSS];
	for (a = TEXT; a < NAREA; a++) {
		if (sl->head[a] < 0)
			continue;
		i = sl->head[a];
		was = s = blks[i].sg[a];
		if (moved[a])
			blks[i].sg[a] = s = moved[a];
		last[a] = s;
		if (s->seg < 0) {
			if (moved[a])
				number(s, ovseg);
			else if (!own) {
				number(s, k);
				own = 1;
			} else {
				n = unused(k + 1);
				number(s, n < 0 ? unused(0) : n);
				more++;
			}
		}
		d = 0;
		if (secflg[s->seg][a + 1] == 't')
			d = fill(s->size[a], segsize(s));
		else if (end == a)
			d = fill(s->origin[a] + s->size[a], segsize(s));
		s->size[a] += d;
		if (s->seg == stkseg)
			s->atr |= 8;
		for (; (nx = blks[i].next[a]) >= 0; i = nx) {
			if (blks[nx].sg[a] == was) {
				blks[nx].sg[a] = s;
				continue;
			}
			if (secflg[k][a + 1])
				fatal("segment %d: the %s does not fit behind its address", k, areaname[a + 1]);
			s = was = blks[nx].sg[a];
			last[a] = s;
			if (a == BSS) {
				if (s->seg < 0) {
					s->origin[BSS] = s->origin[DATA] + s->size[DATA];
					spill(s);
					s->size[a] += fill_spill(segsize(s));
				}
				continue;
			}
			end = place(s, -1);
			spill(s);
			if (a == TEXT)
				moved[DATA] = ovl[DATA];
			moved[BSS] = ovl[BSS];
			ovseg = s->seg;
			if (end >= 0)
				s->size[end] += fill_spill(segsize(s));
			if (end > a)		/* the next areas start in this segment: it is filled up */
				end = -1;
		}
	}
	return more;
}

static void lay_out(void)
{
	struct oseg *s;
	struct blk *b;
	int a, i, j, k, n = 0, max;

	for (a = 0; a < NAREA; a++)
		for (i = 0; i < nblk; i++) {
			b = &blks[i];
			if (!b->size[a])
				continue;
			s = ins_block(a, b->size[a], i, b->want[a]);
			b->sg[a] = s;
			b->off[a] = s->size[a];
			s->size[a] += b->size[a];
			s->atr |= 1U << a;
		}
	for (k = 0; k < NSEG; k++)
		slots[k].behind = -1;
	if (stkseg >= 0 && empty(&slots[stkseg]))
		slots[stkseg].state = STACKONLY;
	/* the reserved segments and a stack segment without contents: entries without areas; their blocks move */
	max = maxseg;
	for (k = 0; k <= max; k++) {
		if (slots[k].state != RESERVED && slots[k].state != STACKONLY)
			continue;
		if (!(zflag && k == STACK)) {
			s = newseg();
			s->atr = slots[k].state == STACKONLY ? 8 : 4;
			s->seg = k;
			segs[nsegs++] = s;
		}
		if (empty(&slots[k]))
			continue;
		j = unused(0);
		if (j < 0)
			fatal("no more segments");
		warn("segment %d is reserved (-R): its contents go to segment %d", k, j);
		slots[j] = slots[k];
		slots[j].state = MOVED;
		for (a = 0; a < NAREA; a++)
			slots[k].head[a] = -1;
		if (j > maxseg)
			maxseg = j;
	}
	max = maxseg;
	for (k = 0; k <= max; k++) {
		i = slots[k].state;
		if (!empty(&slots[k]) && i != SPILL && i != USED && i != RESERVED && i != STACKONLY)
			n += place_slot(k);
	}
	if (stkseg == -1) {			/* as sld: a number is left out for each of the second kind */
		s = newseg();
		maxseg++;
		s->atr = 8;
		n = unused(max + 1 + n);
		number(s, n < 0 ? unused(0) : n);
		stkseg = s->seg;
	}
	for (i = 1; i < nsegs; i++)		/* in the order of the numbers */
		for (j = i; j > 0 && segs[j - 1]->seg > segs[j]->seg; j--) {
			s = segs[j];
			segs[j] = segs[j - 1];
			segs[j - 1] = s;
		}
}

/* the address of offset v of area a of block b: segment << 24 | offset */
static unsigned long address(const struct blk *b, int a, unsigned long v)
{
	struct oseg *s = b->sg[a];

	if (!s)				/* an empty area */
		return (unsigned long)b->want[a] << 24 | ((v - b->origin[a]) & 0xFFFF);
	return (unsigned long)s->seg << 24 | ((v - b->origin[a] + b->off[a] + s->origin[a]) & 0xFFFF);
}

static int area(int type) { return type == S_CODE ? TEXT : type == S_DATA ? DATA : BSS; }

static void define(const char *name, int type, int a)
{
	struct sym *s = lookup(name, 0);

	if (s && s->type == S_UNDF && s->value == 0) {
		s->type = type;
		s->def = 0;
		s->value = 0;
		if (a < 0)
			s->value = (unsigned long)(stkseg < 0 ? maxseg : stkseg) << 24;
		else if (last[a])
			s->value = (unsigned long)last[a]->seg << 24 | ((last[a]->origin[a] + last[a]->size[a]) & 0xFFFF);
	}
}

static void commons(void)
{
	struct sym *s;
	struct blk *b = 0;
	unsigned long n;

	for (s = syms; s; s = s->next) {
		if (s->type != S_UNDF || s->value == 0)
			continue;
		n = (s->value + 1) & ~1UL;
		if (n > SEGMAX) {
			warn("%s: a common of 0x%lx bytes does not fit into a segment", s->name, s->value);
			nerr++;
			continue;
		}
		if (!b || b->size[BSS] + n > SEGMAX) {
			b = newblk();
			b->want[BSS] = curseg[BSS] >= 0 ? curseg[BSS] : allseg >= 0 ? allseg + separate : separate;
		}
		s->type = S_BSS;
		s->common = 1;
		s->ent = nblk - 1;
		s->value = b->size[BSS];
		b->size[BSS] += n;
	}
}

static unsigned w16(const uint8_t *p) { return (unsigned)p[0] << 8 | p[1]; }
static void p16(uint8_t *p, unsigned long v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }

/* the code or data of block b, relocated, into its segment (input.c says what the relocation words are) */
static void relocate(const struct blk *b, int a, unsigned long at)
{
	const struct obj *o = b->o;
	uint8_t *to;
	unsigned long i, v;
	unsigned w, r;
	int k;
	struct sym *s;

	if (!b->size[a])
		return;
	to = b->sg[a]->image + (a == DATA ? b->sg[a]->size[TEXT] : 0) + b->off[a];
	for (i = 0; i < b->size[a]; i += 2) {
		w = w16(o->image + at + i);
		r = w16(o->reloc + at + i);
		if ((r & 0xE) == 0) {
			p16(to + i, w);
			continue;
		}
		k = r & 8 ? (int)(r & 7) : (int)(r >> 4 & 7);
		if (r & 8) {
			s = o->slot[r >> 4];
			if (!s) {
				warn("%s: relocation 0x%04x at 0x%lx: no global symbol", o->name, r, at + i);
				nerr++;
				continue;
			}
			v = (s->value & ~0xFFFFUL) | ((s->value + (k == 1 ? 0 : k == 2 ? w & 0xFF : w)) & 0xFFFF);
		} else
			v = address(&blks[o->first + (int)(r >> 8)], (int)(r >> 1 & 7) - 1, k == 1 ? 0 : k == 2 ? w & 0xFF : w);
		if (k == 0)
			p16(to + i, v);
		else if (k == 1)
			p16(to + i, (w & 0x8000) | (v >> 16 & 0xFF00));
		else {
			if (v & 0xFF00) {
				warn("%s: a short address at 0x%lx reaches 0x%lx (only up to 0xff)", o->name, at + i, v & 0xFFFF);
				nerr++;
			}
			p16(to + i, (v >> 16 & 0x7F00) | (v & 0xFF));
		}
	}
}

static void stop(void)
{
	if (nerr)
		fatal("%d error%s, no output", nerr, nerr > 1 ? "s" : "");
}

void link_segmented(void)
{
	struct obj *o;
	struct sym *s;
	struct blk *b;
	struct oseg *g;
	int i, a, k;

	for (a = 0; a < NAREA; a++)
		if (start[a] != (unsigned long)-1) {
			if (nmopt)
				fatal("-%c with -M (give the address with -M: SEG:b)", "tdb"[a]);
			k = a == TEXT ? 0 : separate;
			secflg[k][a + 1] = 'b';
			secorg[k][a + 1] = start[a];
		}
	for (i = 0; i < NSEG; i++)
		slots[i].head[TEXT] = slots[i].head[DATA] = slots[i].head[BSS] = slots[i].behind = -1;
	if (separate && maxseg == 0)
		maxseg = 1;
	if (maxall >= 0 && maxall + separate > maxseg)
		maxseg = maxall + separate;
	for (i = 0; i < nres; i++)
		reserve(reserved[i]);
	if (zflag)
		set_stack(STACK);
	if (zflag && nstack)
		fatal("-Ms with -z");
	for (i = 0; i < nstack; i++)
		set_stack(stacks[i]);
	for (o = objs; o; o = o->next) {
		o->first = nblk;
		for (i = 0; i < o->nent; i++) {
			b = newblk();
			b->o = o;
			for (a = 0; a < NAREA; a++) {
				b->size[a] = o->ent[i].size[a];
				b->origin[a] = o->ent[i].origin[a];
				b->want[a] = o->want[a] >= 0 ? o->want[a] : (o->allseg >= 0 ? o->allseg : 0) + (a == TEXT ? 0 : separate);
				if (b->want[a] >= NSEG || (zflag && b->want[a] == STACK))
					fatal("%s: segment %d is not free for it", o->name, b->want[a]);
			}
		}
	}
	for (s = syms; s; s = s->next)
		if (s->type == S_UNDF && s->value == 0 && strcmp(s->name, "_etext") && strcmp(s->name, "_edata") &&
		    strcmp(s->name, "_end") && strcmp(s->name, "_stkseg")) {
			warn("undefined: %s (first used in %s)", s->name, s->ref ? s->ref->name : "the command line");
			nerr++;
		}
	/* a stack segment: that of the options; without: a new one when the program asks for it and has no place left in
	   the only segment it uses (-i, -M, -R); -3: the highest one */
	if (!lookup("_stkseg", 0)) {
		if (stkseg >= 0)
			warn("the program does not use _stkseg, the number of the stack segment");
		else
			stkseg = -2;
	} else if (!nres && !separate && stkseg == -1 && nmopt < 2 && !zflag)
		stkseg = -3;
	commons();
	stop();
	lay_out();
	define("_etext", S_CODE, TEXT);
	define("_edata", S_DATA, DATA);
	define("_end", S_BSS, BSS);
	define("_stkseg", S_ABS, -1);
	for (s = syms; s; s = s->next) {
		if (s->type != S_CODE && s->type != S_DATA && s->type != S_BSS)
			continue;
		if (s->common)
			s->value = address(&blks[s->ent], BSS, s->value);
		else if (s->def)
			s->value = address(&blks[s->def->first + s->ent], area(s->type), s->value);
	}
	stop();
	for (i = 0; i < nsegs; i++) {
		g = segs[i];
		g->image = xmalloc(g->size[TEXT] + g->size[DATA]);
		memset(g->image, 0, g->size[TEXT] + g->size[DATA]);
	}
	for (i = 0; i < nblk; i++)
		if (blks[i].o) {
			k = i - blks[i].o->first;
			relocate(&blks[i], TEXT, blks[i].o->ent[k].image[0]);
			relocate(&blks[i], DATA, blks[i].o->ent[k].image[1]);
		}
	stop();
	if (entrysym) {
		if (entrysym->type == S_UNDF)
			fatal("the entry %s is undefined", entrysym->name);
		entryaddr = (long)entrysym->value;
	} else if (entryaddr < 0) {
		entryaddr = 0;
		for (i = 0; i < nsegs; i++)
			if (segs[i]->size[TEXT]) {
				entryaddr = (long)((unsigned long)segs[i]->seg << 24 | segs[i]->origin[TEXT]);
				break;
			}
	}
}

/* the load module but for its symbols (nsym bytes of them follow) */
int write_segments(FILE *f, unsigned long nsym)
{
	uint8_t h[24];
	unsigned long n[NAREA] = { 0, 0, 0 }, v;
	int i, a;

	for (i = 0; i < nsegs; i++)
		for (a = 0; a < NAREA; a++)
			n[a] += segs[i]->size[a];
	memset(h, 0, sizeof h);
	p16(h, overlay ? 0xE605 : separate ? 0xE611 : 0xE607);
	v = n[TEXT] + n[DATA];
	p16(h + 2, v >> 16);
	p16(h + 4, v);
	p16(h + 6, n[BSS] >> 16);
	p16(h + 8, n[BSS]);
	p16(h + 10, (unsigned long)nsegs * 16);
	p16(h + 12, nsym);
	p16(h + 14, (unsigned long)entryaddr >> 16);
	p16(h + 16, (unsigned long)entryaddr);
	p16(h + 18, zflag ? 0x21 : 1);	/* no relocation; the stack segment is 127 */
	fwrite(h, 1, 24, f);
	for (i = 0; i < nsegs; i++) {
		memset(h, 0, 16);
		h[0] = (uint8_t)segs[i]->seg;
		for (a = 0; a < NAREA; a++) {
			if (segs[i]->atr & (0x10U << a))
				h[1 + a] = (uint8_t)(segs[i]->origin[a] >> 8);
			p16(h + 4 + 2 * a, segs[i]->size[a]);
		}
		p16(h + 10, segs[i]->atr);
		fwrite(h, 1, 16, f);
	}
	for (i = 0; i < nsegs; i++)
		fwrite(segs[i]->image, 1, segs[i]->size[TEXT] + segs[i]->size[DATA], f);
	return ferror(f);
}

/* the code and data of segment k at their offsets, of all segments (k -1) at segment * 0x10000 + offset; 1 when two
   bytes meet (an overlay) */
int seg_image(uint8_t *mem, uint8_t *def, int k)
{
	const struct oseg *s;
	const uint8_t *p;
	unsigned long at, j;
	int i, a;

	for (i = 0; i < nsegs; i++) {
		s = segs[i];
		if (k >= 0 && s->seg != k)
			continue;
		p = s->image;
		for (a = TEXT; a <= DATA; a++) {
			at = (k < 0 ? (unsigned long)s->seg << 16 : 0) + s->origin[a];
			for (j = 0; j < s->size[a]; j++) {
				if (def[at + j])
					return 1;
				def[at + j] = 1;
				mem[at + j] = *p++;
			}
		}
	}
	return 0;
}

static unsigned long blksize(const struct blk *b) { return b->size[TEXT] + b->size[DATA] + b->size[BSS]; }

/* the map: the segments with their areas, the entry, and the areas of each object */
void seg_map(FILE *f)
{
	static const char *const an[] = { "code", "data", "bss" };
	const struct oseg *s;
	const struct blk *b;
	unsigned long v;
	int i, a, n;

	fprintf(f, "SEG  AREA  START  END    SIZE\n");
	for (i = 0; i < nsegs; i++) {
		s = segs[i];
		for (n = 0, a = 0; a < NAREA; a++)
			if (s->size[a]) {
				fprintf(f, "%3d  %-4s  %04lX   %04lX   %04lX%s\n", s->seg, an[a], s->origin[a],
				        s->origin[a] + s->size[a], s->size[a], n++ == 0 && (s->atr & 8) ? "   (stack)" : "");
			}
		if (n == 0)
			fprintf(f, "%3d  %s\n", s->seg, s->atr & 8 ? "stack" : "reserved");
	}
	if (zflag)
		fprintf(f, "%3d  stack\n", STACK);
	fprintf(f, "entry %d:%04lX\n\n", (int)(entryaddr >> 24), (unsigned long)entryaddr & 0xFFFF);
	fprintf(f, "OBJECT                          CODE           DATA           BSS\n");
	for (i = 0; i < nblk; i++) {
		b = &blks[i];
		if (!blksize(b) && b->o) {		/* an empty entry: only when the object has no other */
			for (n = 0; n < b->o->nent && !blksize(&blks[b->o->first + n]); n++)
				;
			if (n < b->o->nent || i != b->o->first)
				continue;
		}
		fprintf(f, "%-30s", b->o ? b->o->name : "(commons)");
		for (a = 0; a < NAREA; a++)
			if (b->size[a]) {
				v = address(b, a, b->origin[a]);
				fprintf(f, "  %3d:%04lX %04lX", (int)(v >> 24), v & 0xFFFF, b->size[a]);
			} else if (a < BSS)
				fprintf(f, "    -          ");
			else
				fprintf(f, "    -");
		fputc('\n', f);
	}
}
