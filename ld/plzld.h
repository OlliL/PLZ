/*
 * plzld.h: the loader of the PLZ tools. See README.md for the command line and the formats.
 */
#ifndef PLZLD_H
#define PLZLD_H

#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/* the areas of a program, in the order of the address space */
enum { TEXT, DATA, BSS, NAREA };

/* a symbol as the objects declare it (s.out: struct s_nlist) */
#define S_UNDF	0x00
#define S_ABS	0x01
#define S_CODE	0x02
#define S_DATA	0x03
#define S_BSS	0x04
#define S_TYPE	0x1F
#define S_EXT	0x20

struct sym;	/* a global symbol (link.c) */
/* bytes at an absolute address ($ABS of the Zilog format) */
struct absblk {
	int area;			/* TEXT or DATA: the address space (DATA: the data space with -i) */
	unsigned long addr, n, cap;	/* the address, the number of bytes, the room */
	uint8_t *img;
	unsigned *rel;			/* per byte: the relocation word of the word that starts there, or 0 */
	struct absblk *next;
};

/* an entry of the segment table of a segmented object: its code, data and bss go into segments of their own choice */
struct ent {
	unsigned long size[NAREA];	/* even */
	unsigned long origin[NAREA];	/* where they start in the offsets the object uses for them */
	unsigned long image[2];		/* where the code and the data start in the image of the object */
};

/* an object: one file or one member of an archive */
struct obj {
	char *name;			/* the file, or "archive(member)" */
	int sep;			/* separate code and data (E711): its data addresses start at 0 */
	unsigned long size[NAREA];	/* the sizes of its areas, even */
	unsigned long origin[NAREA];	/* where its areas start in its own addresses */
	unsigned long base[NAREA];	/* where they start in the program (link.c) */
	uint8_t *image;			/* code then data (size[TEXT] + size[DATA] bytes) */
	uint8_t *reloc;			/* a relocation word per word of image */
	int seg;			/* a segmented object (Z8001): nent, ent; not size, origin, base */
	int nent;
	struct ent *ent;
	int allseg, want[NAREA];	/* the segments of -M for it, or -1 (seg.c) */
	int first;			/* the block of its entry 0 (seg.c) */
	unsigned long imsize;		/* the bytes of image */
	int nslot;			/* the entries of its symbol table (a long name takes several) */
	struct sym **slot;		/* per entry: its global symbol, or 0 (link.c) */
	struct absblk *abs;		/* its bytes at absolute addresses */
	struct osym *osyms;		/* its symbols */
	int nosym;
	struct obj *next;
};

/* a symbol of an object */
struct osym {
	char *name;
	int type;			/* S_* with S_EXT */
	unsigned long value;		/* in the object's own addresses; of an undefined one: its size (a common) */
	int slot;			/* the entry of the symbol table it starts at */
	int ent;			/* segmented: the entry of the segment table; the value is the offset in the segment */
};

/* a global symbol */
struct sym {
	char *name;
	int type;			/* S_UNDF, S_ABS, S_CODE, S_DATA, S_BSS */
	unsigned long value;		/* the address in the program (after layout), or the size of a common */
	int ent;			/* segmented: the entry of the segment table in def */
	int common;			/* undefined with a size in every object so far */
	struct obj *def;		/* the object that defines it */
	struct obj *ref;		/* the first object that refers to it */
	struct sym *hnext;
	struct sym *next;		/* in the order they were entered */
};

/* main.c */
extern const char *prog;
void fatal(const char *fmt, ...);
void warn(const char *fmt, ...);
void *xmalloc(size_t n);
char *xstrdup(const char *s);

/* input.c */
struct obj *read_obj(const char *name, const uint8_t *data, unsigned long size);
int is_archive(const uint8_t *data, unsigned long size);
int load_archive(const char *name, const uint8_t *data, unsigned long size);
uint8_t *read_file(const char *name, unsigned long *size);

/* zobj.c */
int is_zobj(const uint8_t *data, unsigned long size);
struct obj *read_zobj(const char *name, const uint8_t *data, unsigned long size);
/* link.c */
extern int nerr;			/* the errors so far that forbid an output */
extern struct obj *objs;
#define SEGMENTED (objs && objs->seg)	/* a program of segmented objects */
extern struct sym *syms;
struct sym *lookup(const char *name, int enter);
extern const char *infile;		/* the file that is loaded */
void add_obj(struct obj *o);
int wants(const struct obj *o);
void link_program(void);
extern unsigned long start[NAREA];	/* where the areas start; -1 when not given */
extern unsigned long end[NAREA];	/* the end of each area (after layout) */
extern int separate;			/* -i */
extern int shortnames;			/* -Ns: 8 characters of a name count */
extern struct sym *entrysym;		/* -e NAME */
extern long entryaddr;			/* -e ADDRESS, or -1 */
extern uint8_t *space[2];		/* the bytes of the code space and of the data space (-i), 64 KiB each */
extern uint8_t *defined[2];		/* per byte: written by the program */

/* seg.c */
void seg_reserve(const char *arg);
void seg_stack127(void);
long seg_entry(const char *arg);
int seg_memory(int argc, char **argv, int i);
void seg_choose(struct obj *o, const char *file);
void seg_unused(void);
void link_segmented(void);
int write_segments(FILE *f, unsigned long nsym);
int seg_number(const char *opt, const char *s, const char **rest);
int seg_image(uint8_t *mem, uint8_t *def, int seg);
void seg_map(FILE *f);

/* output.c */
struct outopt {
	int fmt;			/* 0 the load module, 1 bin, 2 ihex */
	int nosyms;			/* -s */
	int win;
	unsigned long lo, hi;		/* -W */
	int fill;			/* -P */
	unsigned long zsize, zlanes;	/* -Z */
	int dspace;			/* -D */
	int seg;			/* -S, or -1: all segments */
	const char *map;		/* -m */
};
int write_output(const char *name, const struct outopt *o);
int write_map(const char *name);

#endif
