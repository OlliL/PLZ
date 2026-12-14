/*
 * types.c: types.p of /bin/as (PLZ/SYS), the overlay of pass 1: types (findtype, findbasetype, typespec, TYPE).
 * The type numbers %73 BYTE, %74 WORD, %75 LONG; any other type is a symbol (%76 array, %77 %7E record, %78 a type
 * name).
 */
#include "pass1.h"

/* The kind of the type t (%73 BYTE, %74 WORD, %75 LONG; type names followed). */
BYTE findtype(WORD t)
{
	WORD p;

	switch (t) {
	case 0x73: case 0x74: case 0x75:
		return (BYTE)t;
	}
	p = symaddr(t);
	if (S_KIND(p) != 0x78)
		return S_KIND(p);
	return findtype(S_VLO(p));
}

/* The scalar kind under the type t: an array its element type, a record %73, %77 kept; error %FF for anything
   else. UNSET: after that error the result is a byte of the stack frame never written (here 0). */
BYTE findbasetype(WORD t)
{
	WORD p;

	switch (t) {
	case 0x73: case 0x74: case 0x75:
		return (BYTE)t;
	}
	p = symaddr(t);
	switch (S_KIND(p)) {
	case 0x78: return findbasetype(S_VLO(p));
	case 0x77: return 0x77;
	case 0x7E: return 0x73;
	case 0x76: return findbasetype(S_VHI(p));
	}
	as_error(0xFF);
	return 0;
}

/* A type: BYTE (%73), WORD (%74), LONG (%75), ARRAY, RECORD, a type name; warning %3C for anything else. */
WORD typespec(void)
{
	WORD t = 0x73, n;

	switch (typ) {
	case 0x50:
		switch (tok) {
		case 0xAC: t = 0x73; break;
		case 0xB3: t = 0x74; break;
		case 0xD5: t = 0x75; break;
		case 0xB4:
			n = newsymbol();
			t = n;
			arraytype(n);
			break;
		case 0xBA:
			n = newsymbol();
			t = n;
			recordec(n);
			break;
		default:
			eolerror(0x3C);
		}
		break;
	case 0x53:
		if (tok == 0x78)
			t = curid;
		break;
	default:
		eolerror(0x3C);
	}
	return t;
}

/* TYPE: name type .. (kind %78: vhi the size, vlo the type). */
void typedecls(void)
{
	WORD n, et, sz;

	nostars = TRUE;
	for (;;) {
		if (typ != 0x54) {
			if (tok == 0x53 && iscond() == 0) {
				directive();
				continue;
			}
			if (tok == 0x97) {
				eolerror(0x52);
				advance();
			}
			nostars = 0;
			break;
		}
		n = curid;
		advance();
		et = typespec();
		sz = getsize(et, 0);
		symptr = symaddr(n);
		S_KIND(symptr) = 0x78;
		S_ATTR(symptr) = 4;
		S_SETVHI(symptr, sz);
		S_SETVLO(symptr, et);
		advance();
	}
}
