/*
 * soverlay.c: soverlay.s (PLZ/ASM) and the loader dsasov.c of /bin/as. The original reads the data of pass 2
 * (/lib/as2d or /lib/asz2d with -z) into its data space from ovbase (0x59f4) on and replaces its code by /lib/as2 or
 * /lib/asz2, which starts at _main again (smain.s, zdriver.p); the data below 0x59f4 (cpu.p and the resident
 * modules) and the memory of getmem stay. Here pass 2 is linked in: its data are C objects of their own, initialised
 * at the start of the program, untouched by pass 1; overlay only does what the new start does to the resident
 * data. The errors of the loader (a missing or broken overlay file) cannot happen.
 */
#include "plzasm.h"

void zdriver_reenter(void);

WORD overror = 0;

/* The call of the overlay loader (sasov); its result in overror. */
void overlay(void)
{
	overror = 0;
	zdriver_reenter();
}
