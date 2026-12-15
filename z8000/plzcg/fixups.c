/*
 * fixups.c: Fixups.p (PLZ/SYS): labels and jumps: JR where it reaches, else JP
 */
#include "plzcg.h"

static LABT labels[51]; /* address, number, the long jumps in front of it */
static FIXT jumps[51]; /* the jumps: address, label, 1 when JR reaches, the bytes saved up to here */
static WORD nlabels;
static WORD njumps;

void initfix(void)
{
	nlabels = 1;
	njumps = 1;
	jumps[0].saved = 0;
}

static void addlabel(WORD adr, WORD lab)
{
	if (nlabels > 0x32)
		fatal(90);
	labels[nlabels].adr = adr;
	labels[nlabels].lab = lab;
	labels[nlabels].jumps = njumps - 1;
	nlabels++;
}

static void addjp(WORD adr, WORD lab, INST *i)
{
	if (njumps > 0x32)
		fatal(91);
	jumps[njumps].adr = adr;
	jumps[njumps].lab = lab;
	jumps[njumps].isshort = 0;
	jumps[njumps].saved = 0;
	jumps[njumps].inst = i;
	njumps++;
}

static WORD findlabel(WORD lab)
{
	WORD r;

	r = 1;
	for (;;) {
		if (r == nlabels)
			fatal(92);
		if (labels[r].lab == lab)
			break;
		r++;
	}
	return r;
}

/* The numbers of the labels replaced by their places in the table. */
static void setlabels(void)
{
	WORD k;

	for (k = 1; k != njumps; k++)
		jumps[k].lab = findlabel(jumps[k].lab);
}

WORD labadr(WORD lab)
{
	return labels[findlabel(lab)].adr;
}

static WORD distance(WORD k)
{
	return labels[jumps[k].lab].adr - jumps[k].adr;
}

/* Counts the bytes saved; a jump not short at first stays long. */
static void shorten(void)
{
	WORD k, d;

	for (k = 1; k != njumps; k++) {
		d = distance(k);
		if (S16(d) >= -0xFE && S16(d) <= 0x100) {
			jumps[k].isshort = 1;
			jumps[k].saved = jumps[k - 1].saved + adrlen;
		} else {
			jumps[k].saved = jumps[k - 1].saved;
		}
	}
}

static void movejumps(void)
{
	WORD k;

	for (k = 1; k != njumps; k++)
		jumps[k].adr -= jumps[k - 1].saved;
}

static void movelabels(void)
{
	WORD k;

	for (k = 1; k != nlabels; k++)
		labels[k].adr -= jumps[labels[k].jumps].saved;
}

static void patchjumps(void)
{
	WORD k;
	INST *i, *jr;
	REGO *o;

	for (k = 1; k != njumps; k++) {
		i = jumps[k].inst;
		if (jumps[k].isshort == 1) {
			jr = newinst(IJR, SNONE);
			setlen(jr, 2);
			o = newopnd(MRA);
			setopabs((ADRO *)o, TABS, (WORD)((S16(distance(k) - 2) / 2) & 0xFF));
			setopnd(jr, 2, (OPND *)o);
			setopnd(jr, 1, operand(i, 1));
			replace(i, jr);
		} else {
			setlen(i, adrlen + 2);
			o = newopnd(MDA);
			setoprel((ADRO *)o, TPROG, labels[jumps[k].lab].adr);
			setopnd(i, 2, (OPND *)o);
		}
	}
}

WORD fixjumps(void)
{
	setlabels();
	shorten();
	movejumps();
	movelabels();
	patchjumps();
	return jumps[njumps - 1].saved;
}

/* Two runs: the tables of CASE; addresses, labels, jumps, the targets of calls. */
WORD collect(INST *i, WORD start)
{
	WORD adr, n, n2;
	INST *p, *lab = NULL;
	OPND *o;
	BYTE ptag;

	p = i;
	while (p != NULL) {
		switch (instop(p)) {
		case ISJP:
			addjump(p);
			break;
		case ICASE:
			o = operand(lab, 1);
			opabs((ADRO *)o, &n);
			addtable(p, n);
			break;
		case ILABEL:
			lab = p;
			break;
		}
		p = nextinst(p);
	}
	p = i;
	adr = start;
	while (p != NULL) {
		switch (instop(p)) {
		case ILABEL:
			o = operand(p, 1);
			opabs((ADRO *)o, &n);
			addlabel(adr, n);
			break;
		case IJP:
			o = operand(p, 2);
			if (opkind((ADRO *)o) == MLAB) {
				opabs((ADRO *)o, &n);
				addjp(adr, n, p);
			}
			break;
		case ICALL:
			o = operand(p, 1);
			ptag = oprel((ADRO *)o, &n2);
			if (ptag == TDATA) {
				n2 = procs[n2 - 1].adr;
				setoprel((ADRO *)o, TPROG, n2);
			}
			break;
		}
		adr += instlen(p);
		p = nextinst(p);
	}
	return adr;
}

/* An instruction that cannot be coded: the text, then error 150. */
void badform(BYTE *text)
{
	putch(LULST, 0x0D);
	putstr(LUTTY, text);
	putch(LULST, 0x0D);
	fatal(150);
}
