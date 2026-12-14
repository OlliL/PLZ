/*
 * p2vars.c: p2vars.p of /lib/as2 and /lib/asz2 (PLZ/SYS, data only): the global data of pass 2. offsetpart (10
 * records REC) lies in dmem (pass2.h).
 */
#include "pass2.h"

BYTE objbuffer[128];      /* the object buffer (unit 6) */
BYTE currentsection = 1;
BYTE currentarea = 1;
WORD secwarn;
WORD objcount;            /* bytes in objbuffer */
BYTE errorbuffer[20];     /* the errors of the current line */
WORD errpcbuffer[20];     /* their second values (always zero) */
BYTE errcount;
BYTE instrerrflg;         /* an error in the current instruction */
BYTE errflg;              /* errors to list behind the line */
BYTE experr;
BYTE endseg;              /* the end (record 3) met in scantag */
BYTE endofile;            /* readfile at the end */
WORD locntr;              /* the location counter of the listing */
BYTE list[4] = {0xFF, 0, 0, 0x4F};
BYTE initcount;           /* the bytes listed on the current line */
BYTE initlimit;           /* the most per line (listinit, $TTY) */
WORD x5ae6;
BYTE listcol;             /* the column of the listing */
BYTE x5ae9;
BYTE newline = TRUE;      /* a new source line is due */
BYTE x5aeb;
WORD stmtnum = 1;         /* the number of the next source line */
BYTE stmtcol = 0x13;      /* the column of the statement number */
BYTE bitcount = 0x0F;     /* the next free bit of the instruction word (%FF: full) */
BYTE sequencecount = 1;
BYTE ttyflag;             /* $TTY */
BYTE listflag = TRUE;     /* $LISTON */
BYTE bexflag;             /* $BEX: the bytes of a line on one line only */
BYTE onelineflag;
BYTE onelncount;
BYTE pageflag;            /* $PAGE */
BYTE repflag;             /* a repeat (%40) to list */
BYTE lastline;            /* the length of the line in plineb */
BYTE readiline;           /* every source line is read (-l, -p) */
BYTE operandtype[6];      /* the kinds of the operands */
