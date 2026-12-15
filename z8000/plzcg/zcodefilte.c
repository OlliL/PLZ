/*
 * zcodefilte.c: ZcodeFilte.p (PLZ/SYS): the bytes of the Z code without the records around them
 */
#include "plzcg.h"

BYTE zleft; /* the bytes left in the record RNREP */
static BYTE ztype;
WORD zcount; /* the place in the Z code */

BYTE zcbyte(void)
{
	BYTE b;

	if (zleft > 0) {
		b = getzb();
		zcount++;
		zleft--;
	} else {
		for (;;) {
			switch (getzb()) {
			case 0:
				break;
			case RENTER:
				fatal(195);
				break;
			case RNREP:
				zleft = getzb();
				ztype = getzb();
				if (zleft != 0) {
					b = getzb();
					zcount++;
					zleft--;
					goto out;
				}
				break;
			case RBYTE:
				b = getzb();
				zcount++;
				goto out;
			default:
				fatal(196);
				break;
			}
		}
	out:
		;
	}
	return b;
}

/* kind: a byte of the Z code or another record. */
BYTE zcnext(BYTE *bp, BYTE *np)
{
	BYTE kind, b = 0, n = 0;

	kind = EINSTR;
	if (zleft > 0) {
		b = getzb();
		zcount++;
		zleft--;
	} else {
		for (;;) {
			switch (getzb()) {
			case 0:
				break;
			case RENTER:
				kind = EEND;
				goto out;
			case RNREP:
				zleft = getzb();
				ztype = getzb();
				if (zleft != 0) {
					b = getzb();
					zcount++;
					zleft--;
					goto out;
				}
				break;
			case RBYTE:
				b = getzb();
				zcount++;
				goto out;
			case RMOD:
				switch (getzb()) {
				case 0:
					break;
				case 1: case RENTER:
					kind = ESTMT;
					b = getzb();
					goto out;
				case 2:
					kind = EPARMS;
					b = getzb();
					n = getzb();
					goto out;
				default:
					fatal(198);
					break;
				}
				break;
			default:
				fatal(197);
				break;
			}
		}
	out:
		;
	}
	*bp = b;
	*np = n;
	return kind;
}
