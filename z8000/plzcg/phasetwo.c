/*
 * phasetwo.c: PhaseTwo.p (PLZ/SYS): the third pass: procedure by procedure from the temporary file to the object
 * file
 */
#include "plzcg.h"

static INST *first;
static INST *chain;
BYTE curproc;
static WORD procadr;
static BYTE tproc3[] = "Outputting procedure\000\000";

WORD pass3(WORD *datap)
{
	WORD code, data;

	code = 0;
	data = datasize;
	flush(LUTMP);
	lurewind(LUTMP);
	curproc = gettb();
	if (optlist == 1)
		lsthead();
	if (optverb == 1)
		putch(LUTTY, 0x0D);
	if (nprocs > 0 && optverb == 1)
		putstr(LUTTY, tproc3);
	initstmts();
	for (curproc = 0; curproc < nprocs; curproc++) {
		if (optverb == 1) {
			putch(LUTTY, ' ');
			putdec(LUTTY, curproc);
		}
		initfix();
		initcases();
		procadr = code;
		procs[curproc].adr = procadr;
		resetmem();
		first = newinst(INOP, SNONE);
		chain = readproc();
		if (chain == NULL)
			break;
		linkinst(first, chain);
		peephole(nextinst(first));
		code = collect(nextinst(first), code);
		code -= fixjumps();
		data = gencases(data);
		if (optlist == 1) {
			lstpname(curproc);
			lstproc(nextinst(first), procadr);
		}
		stmtadrs(nextinst(first), procadr);
		putcode(nextinst(first));
		puttables();
	}
	if (optlist == 1)
		lstend();
	flush(LULST);
	putob(RENTER);
	flush(LUOBJ);
	putglobs();
	putlines();
	data = putsizes(code, data);
	if (nprocs > 0 && optverb == 1)
		putch(LUTTY, 0x0D);
	*datap = data;
	return code;
}
