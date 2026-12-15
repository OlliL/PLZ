/*
 * lastmod.c: P.LASTMOD.p (PLZ/SYS): the buffers for the code (data only)
 */
#include "plzsys.h"

BYTE *codeptr; /* the next place in codebuf; afterwards (P.PARD5.p, P.PARD6.p) in the list of initial values */
BYTE *casestk; /* the stack of the CASE values, from the end of codebuf down */
BYTE lhsbuf[101]; /* the code of the left side of an assignment */
BYTE codearea[1 + 1000 + 1]; /* codebuf: the code of a procedure from 1, or the list of initial values; codeend behind it */
