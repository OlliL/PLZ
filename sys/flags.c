/*
 * flags.c: P.FLAGS.8K.p (PLZ/SYS): the flags of the target machine and of the options
 */
#include "plzsys.h"

static BYTE txtarget[] = "U8000NS";
BYTE *target = txtarget; /* the name of the target machine (-t) for the head of the listing */
WORD targetlen = 7;
BYTE machine = 2; /* U80, U8000S (segmented), U8000NS */
BYTE evenalign = 2; /* the alignment of words: 1 none, 2 even addresses */
BYTE bytelow; /* 1: a byte on the stack lies at the lower address of its word */
BYTE noext; /* %FF for the U80: no LONG, no structures as values */
BYTE debug = 1; /* 0 with -nd: no names, types and line numbers for the debugger */
BYTE debugcon = 1; /* 0 with -nc: no constants for the debugger */
BYTE tracing; /* 1 with -x: the Z code is traced */
BYTE dumping; /* not 0: the object table is printed; never set */
