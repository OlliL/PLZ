/*
 * procheader.c: ProcHeader.p (PLZ/SYS): the head of the Z code and of the object file
 */
#include "plzcg.h"

static BYTE tstack[] = "LOCAL_STACK";

static WORD getsect(void)
{
	WORD size;
	BYTE n;

	if (copyb() != RSECT)
		fatal(134);
	n = copyb() - 3;
	copyb();
	size = copyw();
	while (n != 0) {
		copyb();
		n--;
	}
	return size;
}

/* The section LOCAL_STACK, segmented and not shared. */
static void putstack(void)
{
	if (segment != 0 && optshare != 1) {
		putob(RSECT);
		putob(0x0E);
		putob(0);
		putow(0);
		puton(tstack, RCASE);
	}
}

void prochdr(void)
{
	BYTE kind, n, b, vers;

	kind = copyb();
	n = copyb();
	switch (kind) {
	case 1:
		segment = 1;
		getzw();
		getzw();
		putow(0);
		putow(0);
		n -= 4;
		break;
	case 2:
		if (optshare == 1)
			fatal(135);
		segment = 0;
		getzw();
		putow(0);
		n -= 2;
		break;
	default:
		fatal(130);
		break;
	}
	setproc(segment);
	modhead = alloc(n, n, SNONE);
	getzn(modhead, n);
	puton(modhead, n);
	if (copyb() != RMOD)
		fatal(131);
	n = getzb();
	b = getzb();
	vers = getzb();
	switch (vers) {
	case 0:
		newz = 0;
		n++;
		break;
	case 1:
		newz = 1;
		break;
	default:
		fatal(132);
		break;
	}
	putob(n);
	putob(0);
	putob(1);
	hasprocs = copyw();
	modbyte = copyb();
	b = copyb();
	if (newz == 1) {
		b = copyb();
		if (b != 1)
			fatal(132);
	} else {
		putob(0);
	}
	datapos = where();
	datasize = getsect();
	codepos = where();
	codesize = getsect();
	putstack();
	copyw();
	if (copyb() != RSW || copyb() != 0)
		fatal(133);
}
