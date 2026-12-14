/*
 * soverlay.c: soverlay.s (PLZ/ASM) and the loader dsasov.c of /bin/as. The original reads the data of pass 2
 * (/lib/as2d or /lib/asz2d with -z) into its data space from ovbase (0x59f4) on and replaces its code by /lib/as2 or
 * /lib/asz2, which starts at _main again (smain.s, zdriver.p); the data below 0x59f4 (cpu.p and the resident
 * modules) and the memory of getmem stay. Here pass 2 is linked in: its data are C objects of their own, initialised
 * at the start of the program, untouched by pass 1; overlay only does what the new start does to the resident data.
 *
 * The names of the overlay files come from the table ovfiles of dsasov.c, which lies at 0x0002 of the data space
 * (dmem, dspace.c): pass 1 can overwrite it through the symbol NIL. sasov here takes the names from there as the
 * original does: the files of the WEGA root are taken to be there and right; any other name fails as the original
 * fails on it (measured: execve of a wrong code file name gives errno 5, the messages, exit status 99).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include "plzasm.h"

void zdriver_reenter(void);

WORD overror = 0;

static const char *dstr(WORD a) { return (const char *)DM(a); } /* a string of the data space (NUL ended) */

static int named(WORD a, const char *s)
{
	size_t n = strlen(s);

	return (WORD)(a + n) >= a && memcmp(DM(a), s, n + 1) == 0;
}

/* the output of printf of the loader (its stdio buffer is written at exit) */
static void say(const char *s)
{
	size_t n = strlen(s);

	if (write(1, s, n) != (ssize_t)n)
		return;
}

/* sasov(base, zflag) of dsasov.c: 0 when pass 2 is loaded; else the messages, the error (1..3) returned, exit 99
   for the others */
static WORD sasov(WORD zflag)
{
	WORD codefile = dget((WORD)(0x0002 + 2 * (zflag ? 1 : 0)));
	WORD datafile = dget((WORD)(0x0002 + 2 * (zflag ? 3 : 2)));
	WORD err = 1;
	const char *msg = "";
	char buf[160];

	if (named(datafile, "/lib/as2d") || named(datafile, "/lib/asz2d")) {
		err = 0; /* opened, its header and segment table read, the data read to base */
		if (named(codefile, "/lib/as2") || named(codefile, "/lib/asz2"))
			return 0; /* execve: pass 2 runs */
		err = 6;
		say("errno: 5\n");
	}
	switch (err) {
	case 1: msg = "File not found"; break;
	case 2: case 4: msg = "Read error"; break;
	case 3: case 5: msg = "Invalid overlay file format"; break;
	case 6: msg = "I-space overlay error"; break;
	}
	/* errors 1 to 5 are those of the data file (the original names the code file for every error) */
	snprintf(buf, sizeof buf, "Overlay file: %.*s\n%s\n", 64, dstr(err < 6 ? datafile : codefile), msg);
	say(buf);
	if (err < 4)
		return err;
	exit(99);
}

/* The call of the overlay loader (sasov); its result in overror. When the loader returns an error the original goes
   on with the empty p2main of the overlay of pass 1 and returns from main: exit with r2, which still holds the error
   (a guess from the code: nothing between sets r2). */
void overlay(void)
{
	overror = sasov(ovfflag);
	if (overror != 0)
		exit(overror);
	zdriver_reenter();
}
