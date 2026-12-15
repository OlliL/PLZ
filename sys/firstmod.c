/*
 * firstmod.c: P.firstmod.p (PLZ/SYS): the object table and the characters of the names
 *
 * In the original both share one array of 24000 bytes: the objects (10 bytes each) from the start up, the names from
 * the end down. Here they have arrays of their own; the sizes are still counted as there, so the table is full at the
 * same program (tabspace).
 */
#include "plzsys.h"

#define TABSIZE 24000
#define OBJSIZE 10

static OBJ objtab[TABSIZE / OBJSIZE + 2];
static BYTE names[256 + TABSIZE]; /* the first 256: a name that no longer fits, before it is reported */
OBJ badobj; /* what stands for a wrong expression that has been reported (BADOBJ) */
BYTE starid[1]; /* the name of the dimension of an ARRAY [* ...] (STARDIM) */

/* The bounds of the table. */
void settab(void)
{
	objfirst = objtab;
	strlow = names + sizeof names;
}

/* The bytes between the objects and the names; negative when they meet. */
int tabspace(BYTE *str, OBJ *end)
{
	return (int)(str - (names + 256)) - (int)(end - objtab) * OBJSIZE;
}

/* The number of an object, from 0. */
WORD objnum(OBJ *o)
{
	return (WORD)(o - objtab);
}

/* An object as a word for the list of the initial values, 0: NIL; and back. */
WORD objref(OBJ *o)
{
	return o == NULL ? 0 : (WORD)(objnum(o) + 1);
}

OBJ *refobj(WORD ref)
{
	return ref == 0 ? NULL : &objtab[ref - 1];
}
