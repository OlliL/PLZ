/*
 * plzio.h: the types of PLZ and the PLZ I/O package, for the tools ported from PLZ/SYS.
 *
 * BYTE (and SHORT_INTEGER) 8 bits, WORD (INTEGER) 16 bits, LONG (LONG_INTEGER) 32 bits. Arithmetic of PLZ is modulo
 * 2**8, 2**16, 2**32: where the upper bits of a C int would be seen, the code has a cast.
 */
#ifndef PLZIO_H
#define PLZIO_H

#include <stddef.h>
#include <stdint.h>

typedef uint8_t BYTE;
typedef uint16_t WORD;
typedef uint32_t LONG;
typedef int8_t SHORT_INTEGER;
typedef int16_t INTEGER;
typedef int32_t LONG_INTEGER;

/* a WORD as the INTEGER of the Z8000 (two's complement, without the implementation-defined conversion of C) */
static inline INTEGER S16(WORD w)
{
	return (INTEGER)((w & 0x8000) != 0 ? (long)w - 0x10000 : (long)w);
}

#define NLU 16 /* the logical units */

/* the result codes: 0x80 done, 0xC1 a bad mode, 0xC6 an error, 0xC7 not found, 0xC9 the end */
WORD GETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rcp);
WORD PUTSEQ(BYTE lu, const BYTE *buf, WORD n, BYTE *rcp);
WORD BGETSEQ(BYTE lu, BYTE *buf, WORD n, BYTE *rcp);
WORD BPUTSEQ(BYTE lu, const BYTE *buf, WORD n, BYTE *rcp);
BYTE OPEN(BYTE lu, const BYTE *name, BYTE mode);
BYTE OPENTMP(BYTE lu);
BYTE SEEK(BYTE lu, WORD hi, WORD lo, BYTE mode);
BYTE DELETE(BYTE lu, const BYTE *name);
BYTE CLOSE(BYTE lu);
BYTE TRUNC(BYTE lu);

#endif
