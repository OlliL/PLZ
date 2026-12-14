/*
 * cpuasm.c: cpuasm.p of /lib/as2 and /lib/asz2 (PLZ/SYS): small procedures the other modules call, some empty.
 */
#include "pass2.h"

void sectioncheck(void)
{
}

void secwarntest(void)
{
}

void p805c(BYTE a, BYTE b)
{
	(void)a;
	(void)b;
}

/* A byte operand that is not absolute: error %5D, a zero byte. */
void getnonabsolutebyte(WORD q)
{
	(void)q;
	instrerrflg = TRUE;
	saverror(0x5D);
	collectopcode(0, 1);
}

/* When the instruction word is full (bitcount %FF): it goes out (object and listing), a new one begins (0). */
WORD outputcheck(WORD v)
{
	WORD r = v;

	if (bitcount == TRUE) {
		oputldword(0x34, 0, v);
		putlistword(0x34, v);
		bitcount = 0x0F;
		r = 0;
	}
	return r;
}

void outputsec(void)
{
}

/* The most bytes per line of the listing. */
void listinit(void)
{
	initlimit = 0x0F;
}
