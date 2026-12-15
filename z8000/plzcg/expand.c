/*
 * expand.c: Expand.p (PLZ/SYS): operators without code of their own as others
 */
#include "plzcg.h"

static NODE *expand1(NODE *p)
{
	NODE *r = NULL;
	BYTE k = 0;

	switch (nodeop(p)) {
	case ZIXA:
		pushval(son(p, 0));
		pushval(son(p, 1));
		newnode(0, nodeval(p), 0);
		newnode(0x60, 0, 0);
		r = newnode(0x98, 0, 0);
		break;
	case ZLDFLD:
		pushval(son(p, 0));
		newnode(0, nodeval(p), 0);
		newnode(0x98, 0, 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x0C;
			break;
		case SBYTE:
			k = 0x0D;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZSTFLD:
		pushval(son(p, 0));
		pushval(son(p, 1));
		newnode(0, nodeval(p), 0);
		newnode(0x98, 0, 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x1C;
			break;
		case SBYTE:
			k = 0x1D;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZLDX:
		pushval(son(p, 0));
		pushval(son(p, 1));
		if (nodesize(p) == SWORD)
			newnode(0x99, 1, 0);
		newnode(0x98, 0, 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x0C;
			break;
		case SBYTE:
			k = 0x0D;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZSTX:
		pushval(son(p, 0));
		pushval(son(p, 1));
		pushval(son(p, 2));
		if (nodesize(p) == SWORD)
			newnode(0x99, 1, 0);
		newnode(0x98, 0, 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x1C;
			break;
		case SBYTE:
			k = 0x1D;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZST:
		pushval(son(p, 0));
		switch (nodetag(p)) {
		case TDATA:
			k = 0x23;
			break;
		case TEXT:
			k = 0x24;
			break;
		case TFRAME:
			k = 0x25;
			break;
		}
		newnode(k, nodeval(p), 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x1C;
			break;
		case SBYTE:
			k = 0x1D;
			break;
		case SLONG:
			k = 0x1E;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZINC:
		pushval(son(p, 0));
		switch (nodesub(p)) {
		case ZINC:
			newnode(0, nodeval(p) + 0, 0);
			break;
		case ZDEC:
			newnode(0, 0 - nodeval(p), 0);
			break;
		}
		r = newnode(0xA8, 0, 0);
		break;
	}
	clearops();
	return r;
}

static NODE *expand2(NODE *p)
{
	NODE *r = NULL;
	BYTE k = 0;

	switch (nodeop(p)) {
	case ZINCM:
		newnode(0, 1, 0);
		switch (nodetag(p)) {
		case TDATA:
			k = 0x23;
			break;
		case TEXT:
			k = 0x24;
			break;
		case TFRAME:
			k = 0x25;
			break;
		}
		newnode(k, nodeval(p), 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x39;
			break;
		case SBYTE:
			k = 0x3A;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZDECM:
		newnode(0, 1, 0);
		switch (nodetag(p)) {
		case TDATA:
			k = 0x23;
			break;
		case TEXT:
			k = 0x24;
			break;
		case TFRAME:
			k = 0x25;
			break;
		}
		newnode(k, nodeval(p), 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x3B;
			break;
		case SBYTE:
			k = 0x3C;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZCLRM:
		newnode(0, 0, 0);
		switch (nodetag(p)) {
		case TDATA:
			k = 0x23;
			break;
		case TEXT:
			k = 0x24;
			break;
		case TFRAME:
			k = 0x25;
			break;
		}
		newnode(k, nodeval(p), 0);
		switch (nodesize(p)) {
		case SWORD:
			k = 0x1C;
			break;
		case SBYTE:
			k = 0x1D;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	}
	clearops();
	return r;
}

/* ZLDM, ZSTM, ZMOV of 1, 2 or 4 bytes: simple loads and stores. */
static NODE *expand3(NODE *p)
{
	NODE *r = NULL;
	BYTE k = 0;

	switch (nodeop(p)) {
	case ZLDM:
		pushval(son(p, 0));
		switch (nodeval(p)) {
		case 1:
			k = 0x0D;
			break;
		case 2:
			k = 0x0C;
			break;
		case 4:
			k = 0x0E;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZSTM:
		pushval(son(p, 0));
		pushval(son(p, 1));
		switch (nodeval(p)) {
		case 1:
			k = 0x1D;
			break;
		case 2:
			k = 0x1C;
			break;
		case 4:
			k = 0x1E;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	case ZMOV:
		pushval(son(p, 0));
		switch (nodeval(p)) {
		case 1:
			k = 0x0D;
			break;
		case 2:
			k = 0x0C;
			break;
		case 4:
			k = 0x0E;
			break;
		}
		newnode(k, 0, 0);
		pushval(son(p, 1));
		switch (nodeval(p)) {
		case 1:
			k = 0x1D;
			break;
		case 2:
			k = 0x1C;
			break;
		case 4:
			k = 0x1E;
			break;
		}
		r = newnode(k, 0, 0);
		break;
	}
	clearops();
	return r;
}

static NODE *expand4(NODE *p)
{
	NODE *r = NULL;
	BYTE k = 0;

	switch (nodeop(p)) {
	case ZJMV:
		pushval(son(p, 0));
		pushval(son(p, 1));
		switch (nodesub(p)) {
		case ZEQ:
			switch (nodeval2(p)) {
			case 1:
				k = 0x9D;
				break;
			case 2:
				k = 0x9E;
				break;
			case 4:
				k = 0x9F;
				break;
			}
			break;
		case ZNE:
			switch (nodeval2(p)) {
			case 1:
				k = 0xA0;
				break;
			case 2:
				k = 0xA1;
				break;
			case 4:
				k = 0xA2;
				break;
			}
			break;
		}
		r = newnode(k, nodeval(p), 0);
		break;
	case ZJM:
		pushval(son(p, 0));
		switch (nodeval2(p)) {
		case 1:
			k = 0x0D;
			break;
		case 2:
			k = 0x0C;
			break;
		case 4:
			k = 0x0E;
			break;
		}
		newnode(k, 0, 0);
		pushval(son(p, 1));
		newnode(k, 0, 0);
		switch (nodesub(p)) {
		case ZEQ:
			switch (nodeval2(p)) {
			case 1:
				k = 0x9D;
				break;
			case 2:
				k = 0x9E;
				break;
			case 4:
				k = 0x9F;
				break;
			}
			break;
		case ZNE:
			switch (nodeval2(p)) {
			case 1:
				k = 0xA0;
				break;
			case 2:
				k = 0xA1;
				break;
			case 4:
				k = 0xA2;
				break;
			}
			break;
		}
		r = newnode(k, nodeval(p), 0);
		break;
	}
	clearops();
	return r;
}

NODE *expand(NODE *p)
{
	BYTE k;

	for (k = 0; son(p, k) != NULL; k++)
		setson(p, k, expand(son(p, k)));
	switch (nodeop(p)) {
	case ZLDFLD: case ZLDX: case ZST: case ZSTFLD: case ZSTX: case ZIXA: case ZINC:
		return expand1(p);
	case ZCLRM: case ZINCM: case ZDECM:
		return expand2(p);
	case ZLDM: case ZSTM: case ZMOV:
		switch (nodeval(p)) {
		case 1: case 2: case 4:
			return expand3(p);
		default:
			return p;
		}
	case ZJM: case ZJMV:
		switch (nodeval2(p)) {
		case 1: case 2: case 4:
			return expand4(p);
		default:
			return p;
		}
	default:
		return p;
	}
}

DESC *order4(NODE *p, DESC *o1, SPEC *s1, DESC *o2, SPEC *s2, SPEC **t1p, DESC **r2p, SPEC **t2p)
{
	DESC *r1, *r2;
	SPEC *t1, *t2;

	if (nodefirst(p) == 1) {
		r1 = o1;
		r2 = o2;
		t1 = s1;
		t2 = s2;
	} else {
		r1 = o2;
		r2 = o1;
		t1 = s2;
		t2 = s1;
	}
	*t1p = t1;
	*r2p = r2;
	*t2p = t2;
	return r1;
}

SPEC *orderspec(NODE *p, SPEC *s1, SPEC *s2, SPEC **t2p)
{
	SPEC *t1, *t2;

	if (nodefirst(p) == 1) {
		t1 = s1;
		t2 = s2;
	} else {
		t1 = s2;
		t2 = s1;
	}
	*t2p = t2;
	return t1;
}

DESC *orderdesc(NODE *p, DESC *o1, DESC *o2, DESC **r2p)
{
	DESC *r1, *r2;

	if (nodefirst(p) == 1) {
		r1 = o1;
		r2 = o2;
	} else {
		r1 = o2;
		r2 = o1;
	}
	*r2p = r2;
	return r1;
}

SPEC *orderspc2(NODE *p, SPEC *s1, SPEC *s2, SPEC **t2p)
{
	SPEC *t1, *t2;

	if (nodefirst(p) == 1) {
		t1 = s1;
		t2 = s2;
	} else {
		t1 = s2;
		t2 = s1;
	}
	*t2p = t2;
	return t1;
}
