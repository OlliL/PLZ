/*
 * processpet.c: ProcessPET.p (PLZ/SYS): the table of the procedures
 */
#include "plzcg.h"

void procpet(void)
{
	BYTE k;

	if (hasprocs == 0) {
		procs = NULL;
		nprocs = 0;
	} else {
		getzb();
		nprocs = getzb();
		getzb();
		procs = alloc((nprocs + 1) * sizeof *procs, nprocs * 4, SLONG);
		for (k = 0; k < nprocs; k++) {
			procs[k].val = getzw();
			procs[k].adr = 0xFFFF;
		}
	}
}
