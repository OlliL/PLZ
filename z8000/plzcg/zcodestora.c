/*
 * zcodestora.c: ZcodeStora.p (PLZ/SYS): the nodes of the trees
 */
#include "plzcg.h"

/* What the original reads through NIL, the start of its data; the passes ask for sons that are not there. */
static NODE nonode = {
	.op = 0, .sub = 0, .size = 0x40, .tag = 0x5B, .sign = 0x24, .first = 0x5D, .val = 0x6F76, .val2 = 0x726C,
	.reg = 0x6179, .off = 0x312E, .depth = 0x73, .len = 0x312E, .flags = 0x31, .nsons = 0
};
#define N(p) ((p) == NULL ? &nonode : (p))

void initzc(void)
{
	zcount = 0;
	zleft = 0;
}

WORD zcpos(void)
{
	return zcount;
}

/* From element k of templates; its sons come from the stack. */
NODE *newnode(BYTE k, WORD val, WORD val2)
{
	NODE *p;

	p = alloc(sizeof *p, 0, SLONG);
	p->adr = lastadr;
	p->op = templates[k][5];
	p->sub = templates[k][6];
	p->size = templates[k][2];
	p->tag = templates[k][3];
	p->sign = templates[k][4];
	p->first = 0xFF;
	p->val = val;
	p->val2 = val2;
	p->nsons = 0;
	p->off = 0xFFFF;
	p->flags = 0;
	p->parent = NULL;
	linksons(p);
	alloc(0, p->nsons * 2 + 22, SNONE); /* its size is known only now */
	return p;
}

/* The sons stand backwards. */
void addson(NODE *p, NODE *son)
{
	p->sons[p->nsons] = son;
	son->parent = p;
	p->nsons++;
}

BYTE nodeop(NODE *p)
{
	return N(p)->op;
}

BYTE nodesub(NODE *p)
{
	return N(p)->sub;
}

BYTE nodesize(NODE *p)
{
	return N(p)->size;
}

BYTE nodetag(NODE *p)
{
	return N(p)->tag;
}

BYTE nodesign(NODE *p)
{
	return N(p)->sign;
}

BYTE nodefirst(NODE *p)
{
	return N(p)->first;
}

WORD nodeval(NODE *p)
{
	return N(p)->val;
}

WORD nodeval2(NODE *p)
{
	return N(p)->val2;
}

/* From 0, in the order of the Z code. */
NODE *son(NODE *p, BYTE k)
{
	k = N(p)->nsons - k - 1;
	if ((SHORT_INTEGER)k < 0)
		return NULL;
	else
		return p->sons[k];
}

WORD nodereg(NODE *p)
{
	return N(p)->reg;
}

WORD nodeoff(NODE *p)
{
	return N(p)->off;
}

BYTE nodedepth(NODE *p)
{
	return N(p)->depth;
}

WORD nodelen(NODE *p)
{
	return N(p)->len;
}

BYTE nodesons(NODE *p)
{
	return N(p)->nsons;
}

BYTE nodeflags(NODE *p)
{
	return N(p)->flags;
}

NODE *parent(NODE *p)
{
	return N(p)->parent;
}

void setsub(NODE *p, BYTE op)
{
	p->sub = op;
}

void setnsize(NODE *p, BYTE size)
{
	p->size = size;
}

void setfirst(NODE *p, BYTE first)
{
	p->first = first;
}

void setnval(NODE *p, WORD val)
{
	p->val = val;
}

void setnval2(NODE *p, WORD val)
{
	p->val2 = val;
}

void setson(NODE *p, BYTE k, NODE *q)
{
	k = N(p)->nsons - k - 1;
	if ((SHORT_INTEGER)k >= 0)
		p->sons[k] = q;
}

void setnreg(NODE *p, WORD reg)
{
	p->reg = reg;
}

void setnoff(NODE *p, WORD off)
{
	p->off = off;
}

void setndepth(NODE *p, BYTE depth)
{
	p->depth = depth;
}

void setnlen(NODE *p, WORD len)
{
	p->len = len;
}

void addflag(NODE *p, BYTE flag)
{
	p->flags |= flag;
}
