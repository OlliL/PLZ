/*
 * memmanager.c: MemManager.p, AddrMath.p, sysinter.p (PLZ/SYS): the memory of the records: taken in order, given back
 * as a whole (markmem, resetmem)
 *
 * The original has a heap of 20000 bytes. The records are larger here, so each is a block of its own; the bytes of
 * the original are counted, and error 5 comes at the same program.
 */
#include "plzcg.h"

#define HEAPSIZE 20000
#define HEAPADR 0x1115 /* an odd address, so the first record that has to be even begins behind a byte */

typedef struct BLOCK BLOCK;
struct BLOCK {
	BLOCK *prev;
	long double rec[]; /* the record (a type of the strictest alignment) */
};

PAIR *procs; /* the procedures: number in the Z code (val) and address (adr, pass 3) */
BYTE nprocs;
static BLOCK *last;
static BLOCK *marklast;
static long used;
WORD lastadr; /* the address of the last record in the original (the names of the nodes in the listing, -t) */
static long markused;

/* A record of size bytes, n in the original; mask SWORD, SLONG: at an even address there. */
void *alloc(size_t size, WORD n, BYTE mask)
{
	BLOCK *b;

	if ((mask == SWORD || mask == SLONG) && ((HEAPADR + used) & 1) != 0)
		used++;
	lastadr = (WORD)(HEAPADR + used);
	used += n;
	b = used > HEAPSIZE ? NULL : calloc(1, sizeof *b + size);
	if (b == NULL) {
		fatal(5);
		exit(1); /* not reached */
	}
	b->prev = last;
	last = b;
	return b->rec;
}

void markmem(void)
{
	marklast = last;
	markused = used;
}

/* Everything taken since markmem is free. */
void resetmem(void)
{
	while (last != marklast) {
		BLOCK *b = last;

		last = b->prev;
		free(b);
	}
	used = markused;
}
