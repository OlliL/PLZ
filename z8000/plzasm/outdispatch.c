/*
 * outdispatch.c (host): the output procedures of pass 2. The original has two overlays of pass 2, /lib/as2 with
 * sout (a.out) and /lib/asz2 with zobj (-z), and loads one of them; here both are linked in and ovfflag chooses.
 */
#include "pass2.h"

#define OUT(f, args) (ovfflag ? zobj_##f args : sout_##f args)

void oputldbyte(BYTE op, BYTE s, BYTE c) { OUT(oputldbyte, (op, s, c)); }
void oputldword(BYTE op, BYTE s, WORD w) { OUT(oputldword, (op, s, w)); }
void oputexref(BYTE op, WORD hi, WORD lo) { OUT(oputexref, (op, hi, lo)); }
void oputldlong(BYTE op, BYTE s, WORD a, WORD b) { OUT(oputldlong, (op, s, a, b)); }
void oputsaddr(BYTE k, BYTE s, WORD v) { OUT(oputsaddr, (k, s, v)); }
void oputrep(BYTE n) { OUT(oputrep, (n)); }
void oputbegsec(BYTE s) { OUT(oputbegsec, (s)); }
void oputlocnt(BYTE k, WORD v) { OUT(oputlocnt, (k, v)); }
void oputmess(void) { OUT(oputmess, ()); }
void oputsyms(void) { OUT(oputsyms, ()); }
void oputmod(void) { OUT(oputmod, ()); }
void oputendmod(void) { OUT(oputendmod, ()); }
void inip2f(void) { OUT(inip2f, ()); }
