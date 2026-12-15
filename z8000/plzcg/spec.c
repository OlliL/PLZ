/*
 * spec.c: Spec.p (PLZ/SYS): the specification of a value: what is wanted (W...), size, the size the register has
 * at least, byter 1: with halves, not0: not R0; the stack depth
 */
#include "plzcg.h"

static SPEC specs[31]; /* the specifications; the list of the free ones starts in element 0 */

void initspec(void)
{
	SPEC *s;

	s = specs;
	for (;;) {
		if (s == &specs[0x1E]) {
			s->next = 0;
			break;
		}
		s->next = (WORD)(s + 1 - specs);
		s++;
	}
}

SPEC *newspec(BYTE want, BYTE size, BYTE min, BYTE byter, BYTE not0)
{
	SPEC *r;

	if (specs[0].next == 0)
		fatal(175);
	r = &specs[specs[0].next];
	specs[0].next = r->next;
	r->want = want;
	r->size = size;
	r->min = min;
	r->byter = byter;
	r->not0 = not0;
	r->reg = 0xFFFF;
	r->off = 0xFFFF;
	r->len = 0xFFFF;
	r->base = 0xFFFF;
	if (size == SBYTE)
		r->byter = 1;
	r->next = 0xFFFF;
	return r;
}

void freespec(SPEC *s)
{
	if (s != NULL && s->next == 0xFFFF) {
		s->next = specs[0].next;
		specs[0].next = (WORD)(s - specs);
	}
}

BYTE swant(SPEC *s)
{
	return s->want;
}

BYTE ssize(SPEC *s)
{
	return s->size;
}

BYTE smin(SPEC *s)
{
	return s->min;
}

BYTE sbyter(SPEC *s)
{
	return s->byter;
}

BYTE snot0(SPEC *s)
{
	return s->not0;
}

void setsreg(SPEC *s, WORD reg)
{
	s->reg = reg;
}

void setsoff(SPEC *s, WORD off)
{
	s->off = off;
}

void setslen(SPEC *s, WORD len)
{
	s->len = len;
}

void setsbase(SPEC *s, WORD base)
{
	s->base = base;
}

WORD sreg(SPEC *s)
{
	return s->reg;
}

WORD soff(SPEC *s)
{
	return s->off;
}

WORD slen(SPEC *s)
{
	return s->len;
}

void initdepth(void)
{
	ndepth = 0;
	depths[0] = 0;
}

WORD depth(void)
{
	return depths[ndepth];
}

void adddepth(INTEGER n)
{
	depths[ndepth] += (WORD)n;
	if (S16(depths[ndepth]) < 0)
		fatal(182);
}

void addouter(WORD n)
{
	depths[(BYTE)(ndepth - 1)] += n;
	if (S16(depths[(BYTE)(ndepth - 1)]) < 0)
		fatal(182);
}

void pushdepth(void)
{
	if (ndepth < 0x13) {
		ndepth++;
		depths[ndepth] = depths[(BYTE)(ndepth - 1)];
	} else {
		fatal(180);
	}
}

void popdepth(void)
{
	if (ndepth > 0)
		ndepth--;
	else
		fatal(181);
}
