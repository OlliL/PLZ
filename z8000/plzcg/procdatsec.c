/*
 * procdatsec.c: ProcDatSec.p (PLZ/SYS): the files; the data section of the Z code copied into the object file
 */
#include "plzcg.h"

static LNK *lastglob;
static LTAB *lasttab;

void openall(BYTE *line)
{

	optlist = 0;
	opttree = 0;
	optshare = 0;
	optverb = 0;
	optdebug = 0;
	cmdptr = line;
	nameptr = namebuf;
	skipblanks();
	options();
	if (files[4] == NULL)
		fatal(1);
	if (hasz(files[4]) == 0)
		setext(files[4], extz);
	openin(LUZ, files[4]);
	opentmp(LUTMP);
	if (files[5] == NULL) {
		files[5] = nameptr;
		copyname(nameout, nameptr, &nameptr);
	} else {
		setext(files[5], noext);
	}
	openupd(LUOBJ, files[5]);
	if (optlist == 1 || opttree == 1) {
		if (files[8] == NULL) {
			files[8] = nameptr;
			copyname(files[4], nameptr, &nameptr);
			setext(files[8], extl);
		}
		openout(LULST, files[8]);
	}
	if (optdebug == 1) {
		if (files[0x0A] == NULL) {
			files[0x0A] = nameptr;
			copyname(files[4], nameptr, &nameptr);
			setext(files[0x0A], extd);
		}
		openout(LUDBG, files[0x0A]);
	}
}

static void addglob(void)
{
	LNK *p;

	p = alloc(sizeof *p, 4, adrsize);
	p->pos = where() - 4;
	p->next = NULL;
	if (globprocs == NULL)
		globprocs = p;
	else
		lastglob->next = p;
	lastglob = p;
}

/* A table of statement numbers: the addresses come in pass 3. */
static void addlines(BYTE n)
{
	LTAB *p;
	BYTE k;

	p = alloc(sizeof *p, n * 4 + 6, adrsize);
	p->pos = where();
	p->next = NULL;
	p->n = n;
	for (k = 0; k != n; k++) {
		p->tab[k].val = getzw();
		p->tab[k].adr = getzw();
		putow(0);
		putow(0);
	}
	if (linetabs == NULL)
		linetabs = p;
	else
		lasttab->next = p;
	lasttab = p;
}

void procdata(void)
{
	BYTE b, n, len;
	WORD kind, x;

	globprocs = NULL;
	linetabs = NULL;
	for (;;) {
		switch (copyb()) {
		case RSW:
			b = copyb();
			goto out;
		case RNREP:
			n = copyb();
			switch (copyb()) {
			case RBYTE:
				break;
			case RWORD:
				n += n;
				break;
			case RLONG:
				n *= 4;
				break;
			default:
				fatal(120);
				break;
			}
			while (n != 0) {
				b = copyb();
				n--;
			}
			break;
		case RBYTE: case 0x40:
			b = copyb();
			break;
		case RWORD: case 0x10: case ROFFS: case REXT:
			copyw();
			break;
		case RLONG:
			copyw();
			copyw();
			break;
		case 0x43: case 0x44:
			break;
		case RREL:
			b = copyb();
			copyw();
			break;
		case RMISC:
			len = copyb();
			copyn(len);
			break;
		case RCASE:
			len = copyb();
			copyw();
			copyw();
			b = copyb();
			if (b == 0x52 || b == 0x62)
				addlines((BYTE)(len - 5) / 4);
			else
				copyn(len - 5);
			break;
		case RLINE:
			len = copyb();
			copyw();
			copyw();
			b = copyb();
			if (b == 0) {
				x = getzw();
				if (x == 0x2F)
					x = 0x2E;
				putow(x);
				copyn(len - 7);
			} else if (b == 1) {
				x = getzw();
				if (newz == 1) {
					if ((x & 0x8000) != 0)
						x &= 0xBFFF;
				} else {
					if (x == 0x2C)
						x = 0x2B;
					if (x > 0x37)
						x = 0;
				}
				putow(x);
				copyn(len - 7);
			} else {
				copyn(len - 5);
			}
			break;
		case RGLOB:
			len = copyb();
			kind = copyw();
			if (kind == 1)
				addglob();
			copyw();
			b = copyb();
			x = getzw();
			if (newz == 1) {
				if ((x & 0x8000) != 0)
					x &= 0xBFFF;
			} else {
				if (x == 0x2C)
					x = 0x2B;
				if (x > 0x37)
					x = 0;
			}
			putow(x);
			copyn(len - 7);
			break;
		default:
			fatal(121);
			break;
		}
	}
out:
	;
}
