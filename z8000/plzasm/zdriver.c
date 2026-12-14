/*
 * zdriver.c: zdriver.p of /bin/as (PLZ/SYS), pmain: the arguments joined into one line (blanks between them, CR at
 * the end, at most 100 characters), handed to asmain without the name of the program.
 */
#include "plzasm.h"

static BYTE cmdbuf[101]; /* cmdline of the original (a procedure of cmdline.c has that name here) */

/* The main program: the arguments joined by blanks into one command line ended by CR (100 characters at most),
   asmain with the part behind the program name. */
void pmain(WORD argc, char **argv)
{
	WORD i = 0;
	BYTE *p;
	BYTE n = 0, s = 0;

	for (;;) {
		if (i == 1)
			s = n;
		if (i >= argc)
			break;
		p = i == 0 ? (BYTE *)"as" : (BYTE *)argv[i];
		if (i >= 1) {
			cmdbuf[n] = ' ';
			n += 1;
		}
		for (;;) {
			if (*p == 0)
				break;
			if (n >= 100)
				goto loop_end;
			cmdbuf[n] = *p;
			n += 1;
			p++;
		}
		i += 1;
	}
loop_end:
	cmdbuf[n] = CR;
	asmain(&cmdbuf[s]);
}

/* What the start of the overlay of pass 2 does to this module: pmain once more without arguments (smain.s clears
   them), cmdline[0] := CR; asmain then goes on with pass 2 (soverlay.c). */
void zdriver_reenter(void)
{
	cmdbuf[0] = CR;
}
