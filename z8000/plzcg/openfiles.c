/*
 * openfiles.c: OpenFiles.p (PLZ/SYS): the command line: options and file names
 */
#include "plzcg.h"

BYTE *cmdptr;
static BYTE casebit = ' '; /* ' ': the extension in small letters */
BYTE *nameptr; /* the next place in namebuf */
BYTE extz[] = ".Z\000";
BYTE nameout[] = "t.out ";
BYTE noext[] = ""; /* no extension: of the object file */
BYTE extl[] = ".L\000";
BYTE extd[] = ".D\000";

static BYTE isend(BYTE c)
{
	switch (c) {
	case ';': case 0x0D: case ' ':
		return 1;
	default:
		return 0;
	}
}

static BYTE isblnk(BYTE c)
{
	if (c == ' ' || c == 9)
		return 1;
	else
		return 0;
}

/* Up to a blank or the end, a blank behind it. */
BYTE *copyname(BYTE *src, BYTE *dst, BYTE **nextp)
{
	BYTE *last, *next, c;

	for (;;) {
		c = *src;
		if (isblnk(c) == 1 || isend(c) == 1)
			break;
		*dst = c;
		src++;
		dst++;
	}
	*dst = 0x20;
	next = dst + 1;
	last = src - 1;
	*nextp = next;
	return last;
}

void skipblanks(void)
{
	while (isblnk(*cmdptr) == 1)
		cmdptr++;
}

static void getname(BYTE lu)
{
	skipblanks();
	if (isend(*cmdptr) == 1)
		fatal(3); /* -o without a name */
	files[lu] = nameptr;
	cmdptr = copyname(cmdptr, nameptr, &nameptr);
}

/* 1: the name ends with .z or .Z. */
BYTE hasz(BYTE *name)
{
	BYTE yes, *p;

	yes = 0;
	for (p = name; *p != 0x20; p++)
		;
	p--;
	if ((*p | 0x20) == 0x7A) {
		p--;
		if (*p == 0x2E)
			yes = 1;
	}
	return yes;
}

/* The extension .z replaced by ext, or ext added; behind a Z in capital letters. */
void setext(BYTE *name, BYTE *ext)
{
	BYTE *p, *ep, c;

	for (p = name; *p != 0x20; p++)
		;
	ep = p;
	p--;
	if (*p == 0x5A)
		casebit = 0;
	if ((*p | 0x20) == 0x7A) {
		p--;
		if (*p == 0x2E)
			nameptr = p;
		else
			nameptr = ep;
	} else {
		nameptr = ep;
	}
	while (*ext != 0) {
		c = *ext;
		if (c != '.')
			c |= casebit;
		*nameptr = c;
		nameptr++;
		ext++;
	}
	*nameptr = 0x20;
	nameptr++;
}

/* -o file, -l, -t, -s, -v, -d; a word without - is the Z code file. */
void options(void)
{
	for (;;) {
		switch (*cmdptr) {
		case 0x0D: case 0x3B:
			goto out;
		case 0x20: case 9:
			break;
		case 0x2D:
			cmdptr++;
			switch (*cmdptr) {
			case 0x6F: case 0x4F:
				cmdptr++;
				getname(5);
				break;
			case 0x6C: case 0x4C:
				optlist = 1;
				break;
			case 0x74: case 0x54:
				opttree = 1;
				break;
			case 0x73: case 0x53:
				optshare = 1;
				break;
			case 0x76: case 0x56:
				optverb = 1;
				break;
			case 0x64: case 0x44:
				optdebug = 1;
				break;
			default:
				fatal(3);
				break;
			}
			break;
		default:
			getname(4);
			break;
		}
		cmdptr++;
	}
out:
	;
}
