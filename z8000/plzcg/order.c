/*
 * order.c: Order.p (PLZ/SYS): the side that comes first
 */
#include "plzcg.h"

BYTE revcmp2[] = "$&%(')+*-,"; /* the comparison with its sides exchanged */

/* cost: 0 constant, 1 variable, 2 operator, 3 call; the dearer side first. */
BYTE order(NODE *p)
{
	BYTE cost = 0, k, c1, c2, swapped;
	NODE *q;

	switch (nodeop(p)) {
	case ZLDC: case ZLDA:
		cost = 0;
		break;
	case ZLD:
		cost = 1;
		break;
	case ZUOP: case ZINC: case ZCNV: case ZSHIFT: case ZSJP: case ZKCUF:
		cost = order(son(p, 0));
		if (cost != 3)
			cost = 2;
		break;
	case ZBIN:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c2 == 3 || c1 < c2) {
			swapped = 1;
			cost = c2;
			c2 = c1;
			c1 = cost;
			swapsons(p);
		} else {
			swapped = 0;
			cost = c1;
		}
		if (cost != 3)
			cost = 2;
		switch (nodesub(p)) {
		case ZSUB: case ZDIV: case ZMOD: case ZDISP:
			if (swapped == 1)
				setfirst(p, 0);
			else
				setfirst(p, 1);
			break;
		default:
			if (c2 == 3)
				setfirst(p, 0);
			else
				setfirst(p, 1);
			break;
		}
		break;
	case ZCJP:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c1 < c2) {
			cost = c2;
			c2 = c1;
			c1 = cost;
			swapsons(p);
			revcomp(p);
		} else {
			cost = c1;
		}
		if (c2 == 3) {
			setfirst(p, 0);
			revcomp(p);
		} else {
			setfirst(p, 1);
		}
		cost = 0xFF;
		break;
	case ZLDI: case ZLDM:
		cost = order(son(p, 0));
		switch (cost) {
		case 0:
			cost = 1;
			break;
		case 1:
			cost = 2;
			break;
		}
		break;
	case ZSTI: case ZIAS:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c1 < c2) {
			swapsons(p);
			switch (nodefirst(p)) {
			case 1:
				setfirst(p, 0);
				break;
			case 0: case 0xFF:
				setfirst(p, 1);
				break;
			}
		} else if (nodefirst(p) == 0xFF) {
			setfirst(p, 0);
		}
		cost = 3;
		break;
	case ZCALL: case ZRTNTYP:
		k = 0;
		for (;;) {
			q = son(p, k);
			if (q == NULL)
				break;
			cost = order(q);
			k++;
		}
		cost = 3;
		break;
	case ZJMP: case ZMST: case ZENT: case ZRET: case ZNOP: case ZLABEL: case ZCASE:
		cost = 0xFF;
		break;
	case ZJMV: case ZJM:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c1 < c2)
			swapsons(p);
		cost = 0xFF;
		break;
	case ZMOV:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c1 < c2) {
			swapsons(p);
			setfirst(p, 1);
		} else {
			setfirst(p, 0);
		}
		cost = 0xFF;
		break;
	case ZSTM:
		c1 = order(son(p, 0));
		c2 = order(son(p, 1));
		if (c1 < c2) {
			swapsons(p);
			setfirst(p, 1);
		} else {
			setfirst(p, 0);
		}
		cost = 0xFF;
		break;
	}
	return cost;
}
