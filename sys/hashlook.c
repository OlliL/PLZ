/*
 * hashlook.c: P.HASHLOOK.p (PLZ/SYS): the search of names: the names of the module by a hash table, those of a
 * procedure one by one from the last
 */
#include "plzsys.h"

#define NHASH 1024

OBJ *objfirst; /* the first object of the table */
OBJ *objlast; /* the last one */
OBJ *objmod; /* the first one behind the types of the language */
OBJ *objproc; /* the first one of the procedure; = objmod outside of procedures */
static OBJ *lastres; /* the result of the last search (find), NIL: nothing */
static OBJ *lastobj; /* objlast and */
static OBJ *lastlow; /* the lower bound at the last search */
/* the numbers of the objects + 1, 0: free */
static WORD hashtab[NHASH];
static WORD nhash;
static WORD nsyms;
static WORD ncoll;
static WORD nlook;
static WORD ncompare;
static BYTE txstat1[] = "LOOKUPS, HASHLOOKUPS, SYMBOLCOUNT, COLLISIONS/";
static BYTE txstat2[] = ", LOCAL_STRING_COMPARES:\r/";
static BYTE txhash[] = "\rHASH TABLE:\r/";

/* Copies n bytes from p to q. */
void copy(const BYTE *p, BYTE *q, WORD n)
{
	while (n != 0) {
		*q = *p;
		n--;
		q++;
		p++;
	}
}

/* Ends the program with status 1. */
void quit(void)
{
	exit(1);
}

/* The hash value of a name: the product of three characters and the length. */
static WORD hash(BYTE *id)
{
	WORD n;
	BYTE *p, *q;

	n = id == NULL ? 0 : *id;
	if (n == 0) {
		return 0;
	} else {
		p = id + n / 2;
		q = id + n;
		id++;
		return ((LONG)((LONG)*id * *p) * *q + n) & 0x3FF;
	}
}

/* The object of a name in hashtab, or NIL and the free place h. */
static OBJ *hashfind(BYTE *id, WORD *hp)
{
	OBJ *o;
	WORD h, n;

	nhash++;
	h = hash(id);
	for (n = 0;; n++) {
		if (n == NHASH) { /* full: the original searches without end */
			errorp(228);
			endline();
			endline();
			giveup();
		}
		if (hashtab[h] == 0) {
			o = NULL;
			break;
		}
		o = refobj(hashtab[h]);
		if (same(id, o->id, 0) == 1)
			break;
		ncoll++;
		h++;
		if (h >= NHASH)
			h = 0;
	}
	*hp = h;
	return o;
}

/* Error 231 and the end when objects and names meet. */
void chktable(void)
{
	if (tabspace(strlow, objlast + 1) <= 1) {
		errorp(231);
		endline();
		endline();
		giveup();
	}
}

/* A new object; loc 0: its name goes into hashtab (244 when it is there). */
OBJ *newobj(BYTE *id, BYTE loc)
{
	OBJ *o, *old;
	WORD h;

	objlast++;
	chktable();
	objlast->id = addname(id);
	objlast->typ = NULL;
	objlast->val = 0xFFFF;
	objlast->kind = 0xFF;
	objlast->link = NULL;
	o = objlast;
	if (loc == 0) {
		old = hashfind(id, &h);
		if (old != NULL) {
			error(244);
		} else {
			nsyms++;
			hashtab[h] = objref(o);
			if (nsyms >= 0x400)
				error(228);
		}
	}
	return o;
}

/* The object of the current identifier, not below low; a second search of the same token takes the result of the
   first. */
static OBJ *find(OBJ *low)
{
	OBJ *o;
	WORD h;

	nlook++;
	o = NULL;
	if (cached == 1 && lastobj == objlast) {
		if (lastres == NULL) {
			if (lastlow <= low) {
				return o;
			}
		} else {
			if (low <= lastres)
				o = lastres;
			return o;
		}
	}
	if (objproc > objmod) {
		o = objlast;
		for (;;) {
			if (o < objproc) {
				o = NULL;
				break;
			}
			ncompare++;
			if (o->kind != ODIM && same(ident, o->id, 0) == 1 && o->kind != OFIELD)
				break;
			o--;
		}
	}
	if (o == NULL && low == objmod)
		o = hashfind(ident, &h);
	lastres = o;
	lastlow = low;
	lastobj = objlast;
	cached = 1;
	return o;
}

/* The object of the current identifier, NIL when it is not declared. */
OBJ *lookup(void)
{
	return find(objmod);
}

/* A new object for the current identifier; err 99: declared already, else %FF. */
OBJ *declare(BYTE *errp)
{
	OBJ *o;
	BYTE err;

	o = find(objproc);
	if (o != NULL) {
		err = 99;
	} else {
		err = 255;
		if (objproc == objmod)
			o = newobj(ident, 0);
		else
			o = newobj(ident, 1);
		lastres = o;
		lastobj = objlast;
	}
	*errp = err;
	return o;
}

/* Prints the numbers of the searches and the use of hashtab (-s). */
void hashstat(BYTE lu)
{
	BYTE wid;
	WORD i, stop;

	wid = numwid;
	numwid = 7;
	puttext(lu, txstat1);
	puttext(lu, txstat2);
	putdec(lu, nlook);
	putdec(lu, nhash);
	putdec(lu, nsyms);
	putdec(lu, ncoll);
	putdec(lu, ncompare);
	puttext(lu, txhash);
	i = 0;
	while (i < 0x400) {
		stop = i + 0x40;
		if (stop > 0x400)
			stop = 0x400 + 1;
		putdec(lu, i);
		putchr(lu, 0x20);
		while (i < stop) {
			if (hashtab[i] == 0)
				putchr(lu, 0x2E);
			else
				putchr(lu, 0x2A);
			i++;
		}
		putchr(lu, 0x0D);
	}
	numwid = wid;
}
