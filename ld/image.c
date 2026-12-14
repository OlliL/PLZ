/*
 * image.c: the outputs of plzld beside the load module (not in the original ld): the memory image of the program for
 * EPROMs and other loaders. After the load module is written without an error, it is read back and written as
 *
 *   -F bin       the bytes of the image (strip -h of WEGA gives the same for a program in one piece)
 *   -F ihex      Intel-Hex: data records of 16 bytes, the end record
 *
 * with the address of each byte from the segment table (the code at sg_coff * 256 with SG_OCODE, else 0; the data at
 * sg_doff * 256 with SG_ODATA, else behind the code; with separate I and D (-i) the data in a space of their own):
 *
 *   -W lo:hi     the window of addresses lo to hi (both included; C numbers: 0x.. hex); without it the image goes
 *                from its lowest to its highest byte
 *   -P byte      the fill byte of the addresses no section writes (default 0xFF, the erased EPROM)
 *   -Z size[:n]  split: n lanes (address mod n: with n 2 the even and the odd bytes of a 16-bit bus), each in parts of
 *                size bytes; the files NAME.PART (n 1) or NAME.PART.LANE, the addresses of a part from 0
 *   -D           the data space of a program with separate I and D instead of its code
 *
 * Only the load modules of the non-segmented Z8000 and of the 8-bit processors (one entry in the segment table).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include "ld.h"
#include "proto.h"

#define SPACE 0x10000L	/* the address space of a non-segmented program */

static int fmt;		/* 0 the load module, 1 bin, 2 ihex */
static int win;		/* -W given */
static unsigned long winlo, winhi;
static int fill = 0xFF;
static unsigned long zsize;	/* -Z: the size of a part, 0 none */
static unsigned long zlanes = 1;
static int dspace;	/* -D */

/* a number of the command line (C syntax); -1 when it is none */
static long num(const char *s, const char **end)
{
	char *e;
	unsigned long v;

	if (*s < '0' || *s > '9')
		return -1;
	v = strtoul(s, &e, 0);
	if (end)
		*end = e;
	else if (*e)
		return -1;
	return v > 0x7FFFFFFFUL ? -1 : (long)v;
}

static void bad(const char *what, const char *arg)
{
	fprintf(stderr, "%s: %s: bad argument %s\n", pname, what, arg);
	exit(4);
}

/* image_opt: an option of the image (F, W, P, Z with arg; D without); 1 when c is one of them */
int image_opt(int c, const char *arg)
{
	const char *e;
	long a, b = 0;

	switch (c) {
	case 'F':
		if (!strcmp(arg, "bin"))
			fmt = 1;
		else if (!strcmp(arg, "ihex"))
			fmt = 2;
		else if (!strcmp(arg, "aout"))
			fmt = 0;
		else
			bad("-F", arg);
		return 1;
	case 'W':
		a = num(arg, &e);
		if (a < 0 || *e != ':' || (b = num(e + 1, 0)) < a || b >= SPACE)
			bad("-W", arg);
		win = 1;
		winlo = a;
		winhi = b;
		return 1;
	case 'P':
		if ((a = num(arg, 0)) < 0 || a > 0xFF)
			bad("-P", arg);
		fill = (int)a;
		return 1;
	case 'Z':
		a = num(arg, &e);
		b = 1;
		if (a <= 0 || (*e && (*e != ':' || (b = num(e + 1, 0)) <= 0)))
			bad("-Z", arg);
		zsize = a;
		zlanes = b;
		return 1;
	case 'D':
		dspace = 1;
		return 1;
	}
	return 0;
}

/* image_wanted: 1 when the output is not the load module (-r cannot be combined with it) */
int image_wanted(void)
{
	return fmt != 0;
}

static unsigned w16(const uint8_t *p) { return (unsigned)p[0] << 8 | p[1]; }

static int fail(const char *name, const char *msg)
{
	fprintf(stderr, "%s: %s: %s\n", pname, name, msg);
	return 1;
}

static int put(FILE *f, const uint8_t *b, unsigned long n, unsigned long addr, int hex, const uint8_t *def)
{
	unsigned long i, k, m;
	unsigned sum;

	if (!hex)
		return fwrite(b, 1, n, f) != n;
	for (i = 0; i < n; i += m) {
		if (def && !def[i]) {
			m = 1;
			continue;
		}
		for (m = 0; m < 16 && i + m < n && (!def || def[i + m]); m++)
			;
		sum = (unsigned)(m + ((addr + i) >> 8 & 0xFF) + ((addr + i) & 0xFF));
		fprintf(f, ":%02lX%04lX00", m, (addr + i) & 0xFFFF);
		for (k = 0; k < m; k++) {
			fprintf(f, "%02X", b[i + k]);
			sum += b[i + k];
		}
		fprintf(f, "%02X\n", -sum & 0xFF);
	}
	fprintf(f, ":00000001FF\n");
	return ferror(f);
}

/* image_out: the load module name written again as the image of -F (with -W, -P, -Z, -D); 0 when done */
int image_out(char *name)
{
	FILE *f;
	long size;
	uint8_t *d, *mem, *def, *part, *pdef;
	unsigned magic, segt, code, data, atr;
	unsigned long caddr, daddr, lo, hi, i, n, lanes, parts, p, l, out, k, len;
	int sep, err = 0;
	char *nm;

	if ((f = fopen(name, "rb")) == 0)
		return fail(name, "cannot open");
	fseek(f, 0L, SEEK_END);
	size = ftell(f);
	rewind(f);
	d = malloc(size > 0 ? size : 1);
	if (d == 0 || fread(d, 1, size, f) != (size_t)size) {
		fclose(f);
		free(d);
		return fail(name, "cannot read");
	}
	fclose(f);
	magic = size >= 40 ? w16(d) : 0;
	if (magic != 0xE707 && magic != 0xE711 && magic != 0xE705 && magic != 0xE507 && magic != 0xE511 && magic != 0xE505)
		return fail(name, "no load module");
	segt = w16(d + 10);
	code = w16(d + 24 + 4);
	data = w16(d + 24 + 6);
	atr = w16(d + 24 + 10);
	if (segt != 16 || 24L + segt + code + data > size)
		return fail(name, "no load module");
	sep = magic == 0xE711 || magic == 0xE511;
	caddr = atr & 0x10 ? (unsigned long)d[24 + 1] << 8 : 0;
	daddr = atr & 0x20 ? (unsigned long)d[24 + 2] << 8 : sep ? 0 : caddr + code;
	mem = malloc(SPACE);
	def = calloc(SPACE, 1);
	if (mem == 0 || def == 0)
		return fail(name, "out of memory");
	memset(mem, fill, SPACE);
	if (!sep || !dspace) {
		if (caddr + code > SPACE)
			return fail(name, "code beyond 64K");
		memcpy(mem + caddr, d + 24 + segt, code);
		memset(def + caddr, 1, code);
	}
	if (!sep || dspace) {
		if (daddr + data > SPACE)
			return fail(name, "data beyond 64K");
		memcpy(mem + daddr, d + 24 + segt + code, data);
		memset(def + daddr, 1, data);
	}
	if (win) {
		lo = winlo;
		hi = winhi;
		for (n = 0, i = 0; i < SPACE; i++)
			if (def[i] && (i < lo || i > hi))
				n++;
		if (n)
			fprintf(stderr, "%s: warning, %lu bytes outside the window\n", pname, n);
		memset(def + lo, 1, hi - lo + 1);	/* the window is written whole: the fill byte in its gaps */
	} else {
		for (lo = 0; lo < SPACE && !def[lo]; lo++)
			;
		if (lo == SPACE)
			return fail(name, "empty image");
		for (hi = SPACE - 1; !def[hi]; hi--)
			;
		if (zsize || fmt == 1)
			memset(def + lo, 1, hi - lo + 1);	/* bin and the parts are contiguous: the fill byte in the gaps */
	}
	len = hi - lo + 1;
	lanes = zsize ? zlanes : 1;
	parts = zsize ? (len / lanes + zsize - 1) / zsize : 1;
	if (zsize && len % lanes)
		return fail(name, "the image is no multiple of the lanes");
	nm = malloc(strlen(name) + 48);
	part = malloc(len);
	pdef = malloc(len);
	if (nm == 0 || part == 0 || pdef == 0)
		return fail(name, "out of memory");
	if (zsize)
		unlink(name);
	for (p = 0; p < parts && !err; p++)
		for (l = 0; l < lanes && !err; l++) {
			out = 0;
			for (k = 0; k < (zsize ? zsize : len); k++) {
				i = (p * (zsize ? zsize : len) + k) * lanes + l;	/* the offset in the window */
				if (i >= len)
					break;
				part[out] = mem[lo + i];
				pdef[out++] = def[lo + i];
			}
			if (!zsize)
				strcpy(nm, name);
			else if (lanes == 1)
				sprintf(nm, "%s.%lu", name, p);
			else
				sprintf(nm, "%s.%lu.%lu", name, p, l);
			if ((f = fopen(nm, fmt == 2 ? "w" : "wb")) == 0) {
				err = fail(nm, "cannot create");
				break;
			}
			if (put(f, part, out, zsize ? 0 : lo, fmt == 2, fmt == 2 && !zsize && !win ? pdef : 0) | fclose(f))
				err = fail(nm, "write error");
		}
	free(nm);
	free(part);
	free(pdef);
	free(mem);
	free(def);
	free(d);
	return err;
}
