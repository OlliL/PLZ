/*
 * objtab.c: P.OBJTAB.p (PLZ/SYS): the objects: types, variables, constants, procedures, fields, labels. A type is
 * an object too: link leads to the type it is made of, typ of the last one to its kind (a basic type has its code
 * BBYTE .. in link)
 */
#include "plzsys.h"

BYTE *strlow; /* the last name, the names grow down */
OBJ *tbyte;
OBJ *tshort;
OBJ *tword;
OBJ *tint;
OBJ *tlong;
OBJ *tlint;
OBJ *tpointer;
OBJ *tarray;
OBJ *trecord;
OBJ *tproc;
OBJ *tconst; /* a constant, fits every number */
OBJ *tlabel;
OBJ *taddr; /* the address of a variable (#v); link its type */
OBJ *tstring; /* the address of a string */
OBJ *tnil;

/* The name into the table. */
BYTE *addname(BYTE *id)
{
	WORD n;

	if (id == NULL) {
		return NULL;
	} else {
		n = *id + 1;
		strlow -= n;
		chktable();
		copy(id, strlow, n);
		return strlow;
	}
}

/* The code of the kind of a type. */
BYTE basetype(OBJ *t)
{
	if (t == NULL || t == BADOBJ) {
		return NOBASE;
	} else {
		while (t->typ != NULL)
			t = t->typ;
		return t->base;
	}
}

/* The last object of a chain of types but the kind. */
OBJ *roottype(OBJ *t)
{
	OBJ *o;

	o = t;
	if (o != NULL && o->typ != NULL) {
		for (;;) {
			t = o->typ;
			if (t->typ == NULL)
				break;
			o = t;
		}
	}
	return o;
}

/* The size of a type; 0 for structures. */
BYTE typesize(OBJ *t)
{
	t = roottype(t);
	if (t == NULL)
		return 0xFF;
	else if (t->typ == NULL)
		return (BYTE)t->val;
	else
		return (BYTE)t->typ->val;
}

/* The names declared from here on belong to the procedure. */
void beginproc1(void)
{
	objproc = objlast + 1;
	strsave = strlow;
}

/* Behind the heading: what follows is dropped at the end (dropnames, endscope). */
void beginlocal(void)
{
	objsave = objlast;
}

/* Drops the objects and names of the procedure. */
void endscope(void)
{
	objlast = objsave;
	objproc = objmod;
	strlow = strsave;
}

/* The parameters of a procedure lose their names. */
void noparms(OBJ *o)
{
	OBJ *p;

	p = o->link;
	while (p != NULL) {
		p->id = NULL;
		p = p->link;
	}
}
