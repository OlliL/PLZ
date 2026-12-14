/*
 * unixio.c: unixio.s of /bin/as (PLZ/ASM): BGETSEQ and BPUTSEQ, the bytes of a unit without translation (bstream),
 * Exit; the logical units LuTable (unit 1 standard input, 2 and 3 standard output).
 */
#include <stdlib.h>
#include <unistd.h>
#include "plzasm.h"

WORD LuTable[16] = {0xFFFF, 0, 1, 1, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF,
		    0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF};

/* read or write of n bytes: the count, RCODE %80, %C9 for fewer bytes than asked, %C6 an error (count 0) */
static WORD bstream(int wr, BYTE lu, BYTE *buf, WORD n, BYTE *rc)
{
	int fd = (INTEGER)LuTable[lu & 0xFF];
	WORD r0 = (WORD)(wr ? write(fd, buf, n) : read(fd, buf, n));

	*rc = 0x80;
	if (r0 != n) {
		if (r0 == 0xFFFF) {
			r0 = 0;
			*rc = 0xC6;
		} else
			*rc = 0xC9;
	}
	return r0;
}

WORD BGETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc)
{
	return bstream(0, lu, buf, n, rc);
}

WORD BPUTSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rc)
{
	return bstream(1, lu, buf, n, rc);
}

void Exit(BYTE code)
{
	exit(code);
}
