/*
 * pard7.c: P.PARD7.p (PLZ/SYS): the type converters of the initial values
 */
#include "plzsys.h"

/* TYPE value. */
BYTE initconv(OBJ **tp, WORD *vp, WORD *offp, BYTE *kindp, BYTE *badp)
{
	BYTE op = 0, kind = 0, bad;
	OBJ *t, *t2;
	WORD v = 0, off = 0;

	t = simpletype();
	if (t == NULL && tok != CARET)
		t = pointertype(9);
	if (t == NULL) {
		error(80);
		bad = 1;
		next();
	} else {
		op = initprim(&t2, &v, &off, &kind, &bad);
		if (bad != 1) {
			if (op == 0x92 || op == 0x93)
				op = 0x93;
			else
				op = KTYPE;
			if (op != 0x93) {
				if (typesize(t) == 1)
					v = (BYTE)v;
			}
		}
	}
	*tp = t;
	*vp = v;
	*offp = off;
	*kindp = kind;
	*badp = bad;
	return op;
}
