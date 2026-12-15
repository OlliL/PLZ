/*
 * casetables.c: CaseTables.p (PLZ/SYS): the tables of CASE: the code that searches them (CPIR) and their data,
 * behind the data of the module
 */
#include "plzcg.h"

static CTAB cases[10]; /* the open tables: the jump (ISJP), its table (ICASE), the label of ELSE */
static BYTE ncases;

void initcases(void)
{
	ncases = 1;
}

/* A jump through a table (ISJP). */
void addjump(INST *i)
{
	OPND *o;

	if (ncases > 9)
		fatal(40);
	cases[ncases].jump = i;
	o = operand(i, 4);
	cases[ncases].other = opabsval((ADRO *)o);
	ncases++;
}

/* Its table: the length of the search is known now. */
void addtable(INST *i, WORD lab)
{
	BYTE k, len = 0;
	OPND *o;
	WORD n;

	k = 1;
	for (;;) {
		if (k >= ncases)
			fatal(41);
		if (cases[k].other == lab)
			break;
		k++;
	}
	cases[k].table = i;
	switch (instsize(i)) {
	case SBYTE: case SWORD:
		len = 2 * adrlen + 0x10;
		break;
	case SLONG:
		len = adrlen + 0x12;
		break;
	}
	o = operand(i, 1);
	opabs((ADRO *)o, &n);
	if (n > 0x0E)
		len += 2;
	setlen(cases[k].jump, len);
}

/* LDA values; LD count; CPIR; SLA count; LD address; JP @. */
static INST *search(BYTE size, BYTE reg, BYTE radr, BYTE rcnt, BYTE n, WORD vals, WORD adrs)
{
	INST *r, *i1, *i2;

	r = instrda(ILDA, SNONE, radr, vals);
	i1 = r;
	if (n < 0x10)
		i2 = instri(ILDK, SWORD, rcnt, n);
	else
		i2 = instri(ILD, SWORD, rcnt, n);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instcpir(ICPIR, size, reg, radr, rcnt, 6);
	linkinst(i1, i2);
	i1 = i2;
	if (segment == 1)
		i2 = instri(ISLA, SWORD, rcnt, 2);
	else
		i2 = instri(ISLA, SWORD, rcnt, 1);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instrdx(ILD, adrsize, radr, adrs, rcnt);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instjp(IJP, SNONE, 8, radr);
	linkinst(i1, i2);
	return r;
}

/* Long values: a loop with CPL, JR and DJNZ. */
static INST *searchl(BYTE size, BYTE reg, BYTE radr, BYTE rcnt, BYTE n, WORD vals)
{
	INST *r, *i1, *i2;
	BYTE ra2;
	WORD step;

	(void)size;
	if (segment == 1) {
		ra2 = radr + 1;
		step = 8;
	} else {
		ra2 = radr;
		step = 6;
	}
	r = instrda(ILDA, SNONE, radr, vals - step);
	i1 = r;
	if (n < 0x10)
		i2 = instri(ILDK, SWORD, rcnt, n);
	else
		i2 = instri(ILD, SWORD, rcnt, n);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instri(IINC, SWORD, ra2, step);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instrir(ICP, SLONG, reg, radr);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instjr(IJR, SNONE, 6, 1);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instrra(IDJNZ, SNONE, rcnt, 4);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instri(IINC, SWORD, ra2, 4);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instrir(ILD, adrsize, radr, radr);
	linkinst(i1, i2);
	i1 = i2;
	i2 = instjp(IJP, SNONE, 8, radr);
	linkinst(i1, i2);
	return r;
}

/* data: the place of the tables; r: behind them. */
WORD gencases(WORD data)
{
	WORD r, vals, adrs, n, last;
	BYTE k, rval, radr, rcnt, size;
	INST *i;
	OPND *o;

	r = data;
	for (k = 1; k != ncases; k++) {
		i = cases[k].table;
		o = operand(i, 1);
		opabs((ADRO *)o, &last);
		n = last + 1;
		i = cases[k].jump;
		size = instsize(i);
		o = operand(i, 1);
		rval = opreg((REGO *)o);
		o = operand(i, 2);
		radr = opreg((REGO *)o);
		o = operand(i, 3);
		rcnt = opreg((REGO *)o);
		vals = r;
		switch (size) {
		case SBYTE:
			if ((n & 1) == 1)
				r += n + 1;
			else
				r += n;
			break;
		case SWORD:
			r += n * 2;
			break;
		case SLONG:
			r += n * 4;
			break;
		}
		adrs = r;
		r += (LONG)adrlen * n;
		switch (size) {
		case SWORD: case SBYTE:
			i = search(size, rval, radr, rcnt, (BYTE)n, vals, adrs);
			break;
		case SLONG:
			i = searchl(size, rval, radr, rcnt, (BYTE)n, vals);
			break;
		}
		setlens(i);
		replace(cases[k].jump, i);
	}
	return r;
}

/* The values backwards, then the addresses. */
static void tableb(BW *p, WORD n, WORD lab)
{
	BYTE k;

	putob(RNREP);
	if ((n & 1) == 1)
		putob((BYTE)n + 1);
	else
		putob((BYTE)n + 2);
	putob(RBYTE);
	for (k = (BYTE)n; k != 0; k--) {
		putob(p->val);
		p++;
	}
	putob(0);
	if ((n & 1) != 1)
		putob(0);
	putob(RREL);
	putob(1);
	putow(labadr(lab));
	for (k = (BYTE)n; k != 0; k--) {
		p--;
		putob(RREL);
		putob(1);
		putow(labadr(p->lab));
	}
}

static void tablew(PAIR *p, WORD n, WORD lab)
{
	BYTE k;

	putob(RNREP);
	putob((BYTE)n + 1);
	putob(RWORD);
	for (k = (BYTE)n; k != 0; k--) {
		putow(p->val);
		p++;
	}
	putow(0);
	putob(RREL);
	putob(1);
	putow(labadr(lab));
	for (k = (BYTE)n; k != 0; k--) {
		p--;
		putob(RREL);
		putob(1);
		putow(labadr(p->adr));
	}
}

static void tablel(TRIP *p, WORD n, WORD lab)
{
	while (n != 0) {
		putob(RLONG);
		putow(p->hi);
		putow(p->lo);
		putob(RREL);
		putob(1);
		putow(labadr(p->lab));
		p++;
		n--;
	}
	putob(RLONG);
	putow(0);
	putow(0);
	putob(RREL);
	putob(1);
	putow(labadr(lab));
}

void puttables(void)
{
	BYTE k;
	INST *i;
	OPND *o1, *o2;
	WORD n;

	k = 1;
	putob(RSW);
	putob(0);
	while (k != ncases) {
		i = cases[k].table;
		o1 = operand(i, 1);
		o2 = operand(i, 2);
		opabs((ADRO *)o1, &n);
		switch (instsize(i)) {
		case SBYTE:
			tableb(tableof((BW *)o2), n, cases[k].other);
			break;
		case SWORD:
			tablew((PAIR *)tableof((BW *)o2), n, cases[k].other);
			break;
		case SLONG:
			tablel((TRIP *)tableof((BW *)o2), n, cases[k].other);
			break;
		}
		k++;
	}
	putob(RSW);
	putob(1);
}
