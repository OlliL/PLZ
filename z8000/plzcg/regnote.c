/*
 * regnote.c: RegNote.p (PLZ/SYS): which register holds which variable
 */
#include "plzcg.h"

static RN rnotes[16]; /* what a register holds: a variable by tag and offset */
RN notes;
static RN lastnote;
static RN freenote;

void initnotes(void)
{
	BYTE k;

	clearnote();
	notes.next = NULL;
	lastnote.next = &notes;
	freenote.next = rnotes;
	for (k = 0; k != 0x0F; k++)
		rnotes[k].next = &rnotes[(BYTE)(k + 1)];
	rnotes[0x0F].next = NULL;
}

/* None free: the oldest. */
static void dropnote(void)
{
	RN *n;

	if (freenote.next == NULL) {
		n = notes.next;
		notes.next = n->next;
		if (notes.next == NULL)
			lastnote.next = &notes;
		n->next = freenote.next;
		freenote.next = n;
	}
}

static void addnote(WORD reg, BYTE tag, WORD off)
{
	RN *n;

	n = freenote.next;
	freenote.next = n->next;
	lastnote.next->next = n;
	lastnote.next = n;
	n->next = NULL;
	n->reg = reg;
	n->tag = tag;
	n->off = off;
}

static void delnote(RN *n, RN *before)
{
	before->next = n->next;
	if (before->next == NULL)
		lastnote.next = before;
	n->next = freenote.next;
	freenote.next = n;
}

static void copynote(WORD reg, WORD src)
{
	RN *n;

	n = notes.next;
	while (n != NULL) {
		if (n->reg == src) {
			if (freenote.next == NULL)
				break;
			addnote(reg, n->tag, n->off);
		}
		n = n->next;
	}
}

static BYTE isreg(DESC *o)
{
	if (dmode(o) == MREG)
		return 1;
	else
		return 0;
}

/* A variable without anything added. */
BYTE isvar(DESC *o)
{
	BYTE yes, tag, atag;
	WORD reg;

	yes = 0;
	switch (dmode(o)) {
	case MDA:
		tag = dtag(o);
		atag = datag(o);
		if ((tag == TDATA || tag == TEXT) && atag == TNONE)
			yes = 1;
		break;
	case MX:
		tag = dtag(o);
		atag = datag(o);
		reg = dindex(o);
		if (tag == TFRAME && atag == TNONE && reg == regfpo)
			yes = 1;
		break;
	case MBA:
		tag = dtag(o);
		atag = datag(o);
		reg = dbase(o);
		if (tag == TFRAME && atag == TNONE && reg == regfp)
			yes = 1;
		break;
	}
	return yes;
}

void forgetall(void)
{
	initnotes();
}

void remember(WORD reg, DESC *o)
{
	if (isvar(o) == 1) {
		dropnote();
		addnote(reg, dtag(o), doff(o));
		notereg(reg);
	} else if (isreg(o) == 1) {
		copynote(reg, dreg(o));
		notereg(reg);
		notereg(dreg(o));
	}
}

void forgetreg(WORD reg)
{
	RN *n, *before;

	n = notes.next;
	before = &notes;
	while (n != NULL) {
		if (sharebits(n->reg, reg) == 1) {
			delnote(n, before);
			n = before;
		}
		before = n;
		n = n->next;
	}
	unnote(reg);
}

/* A store: not a simple variable, all are forgotten. */
void forgetvar(DESC *o)
{
	RN *n, *before;

	if (isvar(o) == 0) {
		forgetall();
	} else {
		n = notes.next;
		before = &notes;
		clearnote();
		while (n != NULL) {
			if (dtag(o) == n->tag && doff(o) == n->off) {
				delnote(n, before);
				n = before;
			} else {
				notereg(n->reg);
			}
			before = n;
			n = n->next;
		}
	}
}
