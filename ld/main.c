/*
 * main.c: the command line of plzld (README.md). The files and the libraries are loaded in the order of the
 * command line: an archive gives the members that define a symbol undefined at that point; the other options may
 * stand anywhere.
 */
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plzld.h"

const char *prog = "plzld";

void warn(const char *fmt, ...)
{
	va_list ap;

	fprintf(stderr, "%s: ", prog);
	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
	fputc('\n', stderr);
}

void fatal(const char *fmt, ...)
{
	va_list ap;

	fprintf(stderr, "%s: ", prog);
	va_start(ap, fmt);
	vfprintf(stderr, fmt, ap);
	va_end(ap);
	fputc('\n', stderr);
	exit(1);
}

void *xmalloc(size_t n)
{
	void *p = malloc(n ? n : 1);

	if (p == 0)
		fatal("out of memory");
	return p;
}

char *xstrdup(const char *s)
{
	return strcpy(xmalloc(strlen(s) + 1), s);
}

static void usage(void)
{
	fprintf(stderr, "usage: %s [-o file] [-e sym|addr] [-u sym] [-t addr] [-d addr] [-b addr] [-i] [-s]\n"
	        "       [-F aout|bin|ihex] [-W lo:hi] [-P byte] [-Z size[:lanes]] [-D] [-m map]\n"
	        "       [-L dir] [-l name] [-Ns] file ...\n"
	        "       segmented: [-M[t|d|b]seg[:t|:b addr] [+ file ... +]] [-Msseg] [-Rseg] [-z] [-S seg]\n", prog);
	exit(2);
}

/* a number of the command line (C syntax: 0x.. hex), below limit */
static unsigned long number(const char *opt, const char *s, unsigned long limit, const char **rest)
{
	char *e;
	unsigned long v;

	if (*s < '0' || *s > '9')
		fatal("-%s: bad number %s", opt, s);
	v = strtoul(s, &e, 0);
	if ((rest == 0 && *e) || v >= limit)
		fatal("-%s: bad number %s", opt, s);
	if (rest)
		*rest = e;
	return v;
}

#define IMAGE 0x800000UL	/* the image of 128 segments */

static const char *dirs[64];
static int ndirs;

static void load(const char *name)
{
	unsigned long size;
	uint8_t *d = read_file(name, &size);

	if (d == 0)
		fatal("%s: cannot open", name);
	infile = name;
	if (is_archive(d, size))
		load_archive(name, d, size);
	else
		add_obj(read_obj(name, d, size));
	free(d);
}

static void library(const char *lib)
{
	int i;
	char *p;
	FILE *f;
	const char *seg = SEGMENTED ? "s" : "";	/* libNAME.a, of segmented objects slibNAME.a */

	for (i = 0; i < ndirs; i++) {
		p = xmalloc(strlen(dirs[i]) + strlen(lib) + 9);
		sprintf(p, "%s/%slib%s.a", dirs[i], seg, lib);
		if ((f = fopen(p, "rb")) != 0) {
			fclose(f);
			load(p);
			free(p);
			return;
		}
		free(p);
	}
	fatal("-l%s: %slib%s.a not found (-L)", lib, seg, lib);
}

int main(int argc, char **argv)
{
	struct outopt o;
	const char *out = 0, *arg, *rest;
	int i, nfiles = 0;
	char c;

	memset(&o, 0, sizeof o);
	o.fill = 0xFF;
	o.zlanes = 1;
	o.seg = -1;
	if (argc < 2)
		usage();
	for (i = 1; i < argc; i++) {
		if (argv[i][0] != '-' || argv[i][1] == 0) {
			load(argv[i]);
			nfiles++;
			continue;
		}
		c = argv[i][1];
		if (!strcmp(argv[i], "-Ns")) {
			if (syms)
				fatal("-Ns: give it before the files and the names");
			shortnames = 1;
			continue;
		}
		if (c == 'M') {
			i = seg_memory(argc, argv, i);
			continue;
		}
		if (strchr("oeutdbFWPZmLRS", c) || (c == 'l' && argv[i][2] == 0)) {
			if (argv[i][2])
				arg = argv[i] + 2;
			else if (++i < argc)
				arg = argv[i];
			else
				fatal("-%c: argument missing", c);
		} else if (c == 'l')
			arg = argv[i] + 2;
		else {
			if (argv[i][2])
				fatal("%s: unknown option", argv[i]);
			arg = 0;
		}
		switch (c) {
		case 'o': out = arg; break;
		case 'e':
			if (*arg >= '0' && *arg <= '9' && strchr(arg, ':'))
				entryaddr = seg_entry(arg);
			else if (*arg >= '0' && *arg <= '9')
				entryaddr = (long)number("e", arg, 0x10000, 0);
			else
				entrysym = lookup(arg, 1);
			break;
		case 'u': lookup(arg, 1); break;
		case 't': start[TEXT] = number("t", arg, 0x10000, 0); break;
		case 'd': start[DATA] = number("d", arg, 0x10000, 0); break;
		case 'b': start[BSS] = number("b", arg, 0x10000, 0); break;
		case 'i': separate = 1; break;
		case 's': o.nosyms = 1; break;
		case 'R': seg_reserve(arg); break;
		case 'z': seg_stack127(); break;
		case 'S': o.seg = seg_number("-S", arg, 0); break;
		case 'F':
			if (!strcmp(arg, "aout"))
				o.fmt = 0;
			else if (!strcmp(arg, "bin"))
				o.fmt = 1;
			else if (!strcmp(arg, "ihex"))
				o.fmt = 2;
			else
				fatal("-F: unknown format %s (aout, bin, ihex)", arg);
			break;
		case 'W':
			o.lo = number("W", arg, IMAGE, &rest);
			if (*rest != ':')
				fatal("-W: lo:hi expected, not %s", arg);
			o.hi = number("W", rest + 1, IMAGE, 0);
			if (o.hi < o.lo)
				fatal("-W: %s: the end before the start", arg);
			o.win = 1;
			break;
		case 'P': o.fill = (int)number("P", arg, 0x100, 0); break;
		case 'Z':
			o.zsize = number("Z", arg, IMAGE + 1, &rest);
			if (*rest == ':')
				o.zlanes = number("Z", rest + 1, IMAGE + 1, 0);
			else if (*rest)
				fatal("-Z: size[:lanes] expected, not %s", arg);
			if (o.zsize == 0 || o.zlanes == 0)
				fatal("-Z: %s: a size and lanes of 1 or more", arg);
			break;
		case 'D': o.dspace = 1; break;
		case 'm': o.map = arg; break;
		case 'L':
			if (ndirs == (int)(sizeof dirs / sizeof dirs[0]))
				fatal("-L: too many directories");
			dirs[ndirs++] = arg;
			break;
		case 'l': library(arg); nfiles++; break;
		default: fatal("-%c: unknown option", c);
		}
	}
	if (nfiles == 0)
		usage();
	if (SEGMENTED) {
		if (o.dspace)
			fatal("-D: only for non-segmented objects (-S gives the image of one segment)");
	} else if (o.seg >= 0)
		fatal("-S: only for segmented objects");
	if (!SEGMENTED || o.seg >= 0) {	/* an image of 64 KiB */
		if (o.hi >= 0x10000)
			fatal("-W: the window goes beyond 64 KiB");
		if (o.zsize > 0x10000 || o.zlanes > 0x10000)
			fatal("-Z: more than 64 KiB");
	}
	link_program();
	if (!out)
		out = o.fmt == 1 ? "a.bin" : o.fmt == 2 ? "a.hex" : "a.out";
	if (o.map && write_map(o.map))
		return 1;
	return write_output(out, &o) ? 1 : 0;
}
