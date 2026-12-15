/*
 * update.c: Update.p (PLZ/SYS): what the object file gets at its end: addresses of procedures, statement tables,
 * sizes
 */
#include "plzcg.h"


void initstmts(void)
{
	curtab = linetabs;
	curline = 0;
}

void putglobs(void)
{
	BYTE rec[6];
	LNK *p;
	WORD k, adr;

	p = globprocs;
	while (p != NULL) {
		luseek(LUOBJ, 0, p->pos, 0);
		getbuf(LUOBJ, rec, 6);
		k = rec[4] * 0x100 + rec[5];
		if (nprocs < k || k == 0)
			fatal(190);
		adr = procs[k - 1].adr;
		rec[5] = (BYTE)adr;
		rec[4] = (BYTE)(adr / 0x100);
		luseek(LUOBJ, 0, p->pos, 0);
		putbuf(LUOBJ, rec, 6);
		p = p->next;
	}
}

void putlines(void)
{
	LTAB *p;
	BYTE k, rec[4];

	p = linetabs;
	while (p != NULL) {
		luseek(LUOBJ, 0, p->pos, 0);
		for (k = 0; k < p->n; k++) {
			rec[0] = p->tab[k].val >> 8;
			rec[1] = (BYTE)p->tab[k].val;
			rec[2] = p->tab[k].adr >> 8;
			rec[3] = (BYTE)p->tab[k].adr;
			putbuf(LUOBJ, rec, 4);
		}
		p = p->next;
	}
}

WORD putsizes(WORD code, WORD data)
{
	BYTE rec[5];

	luseek(LUOBJ, 0, datapos, 0);
	getbuf(LUOBJ, rec, 5);
	rec[4] = (BYTE)data;
	rec[3] = (BYTE)(data / 0x100);
	luseek(LUOBJ, 0, datapos, 0);
	putbuf(LUOBJ, rec, 5);
	luseek(LUOBJ, 0, codepos, 0);
	getbuf(LUOBJ, rec, 5);
	rec[4] = (BYTE)code;
	rec[3] = (BYTE)(code / 0x100);
	luseek(LUOBJ, 0, codepos, 0);
	putbuf(LUOBJ, rec, 5);
	if (segment == 1)
		luseek(LUOBJ, 0, 4, 0);
	else
		luseek(LUOBJ, 0, 2, 0);
	rec[0] = (BYTE)((WORD)(data + code) >> 8);
	rec[1] = (BYTE)(data + code);
	putbuf(LUOBJ, rec, 2);
	return data;
}
