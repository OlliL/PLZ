/*
 * processcod.c: ProcessCod.p (PLZ/SYS): the second pass: tree by tree from the Z code to the temporary file
 */
#include "plzcg.h"

WORD outlen;
WORD nout;
BYTE newcall;

void pass2(void)
{
	NODE *p, *q;
	BYTE parms, last;

	clearops();
	initzc();
	putstart();
	initdepth();
	initregs();
	initnotes();
	initspec();
	initdesc();
	initconst();
	initstmt();
	parms = 0;
	last = 0;
	setshort();
	for (;;) {
		if (parms == 0)
			putstmt(zcpos());
		p = readtree(&parms, &last);
		if (last == 1)
			break;
		if (parms != 1) {
			if (opttree == 1)
				dumptree(p);
			q = expand(p);
			if (q != NULL)
				p = q;
			if (opttree == 1)
				dumptree(p);
			retype(p, SVOID);
			if (opttree == 1)
				dumptree(p);
			p = optimize(p);
			if (opttree == 1)
				dumptree(p);
			order(p);
			if (opttree == 1)
				dumptree(p);
			newcall = 1;
			outlen = outparams(p, &nout);
			pushregs();
			eval(p, NULL);
			popregs();
			if (optverb == 1)
				putch(LUTTY, '+');
			resetmem();
		}
	}
	putend();
}
