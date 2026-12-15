/*
 * pard2.c: P.PARD2.p (PLZ/SYS): the module and its classes of declarations, constant expressions (factor, term)
 */
#include "plzsys.h"

BYTE declclass; /* the class: OGLOBAL, OINTERN, OEXTERN, OTYPE, OCONST */

/* A number, a string of at most two characters, a constant name, SIZEOF. */
BYTE constprim(WORD *vp)
{
	BYTE t, k;
	WORD v;
	OBJ *o;

	t = NUMBER;
	v = tokval;
	switch (tok) {
	case NUMBER:
		next();
		break;
	case STRTOK:
		if (*ident > 2)
			error(121);
		next();
		break;
	case IDENT:
		o = lookup();
		if (o != NULL) {
			if (o->kind == OCONST) {
				v = o->val;
				next();
			} else {
				t = NONE;
			}
		} else {
			error(50);
			next();
		}
		break;
	case KSIZEOF:
		next();
		o = addrconst(1, &v, &v, &k);
		v = o->link == NULL ? 0 : o->link->val;
		if (v == 0xFFFF)
			errorp(101);
		break;
	default:
		t = NONE;
		break;
	}
	*vp = v;
	return t;
}

/* With unary operators and parentheses. */
static BYTE constfactor(WORD *vp)
{
	BYTE t, op;
	WORD v;

	switch (tok) {
	case PLUS: case MINUS: case KNOT: case KABS:
		op = tok;
		next();
		t = constfactor(&v);
		if (t == NONE)
			errorp(112);
		switch (op) {
		case PLUS:
			break;
		case MINUS:
			v = -v;
			break;
		case KNOT:
			v = ~v;
			break;
		case KABS:
			v = (WORD)abs(S16(v));
			break;
		}
		break;
	default:
		if (tok == LPAR) {
			next();
			t = constexpr(&v);
			if (t == NONE)
				errorp(112);
			if (tok != RPAR)
				errorp(40);
			next();
		} else {
			t = constprim(&v);
		}
		break;
	}
	*vp = v;
	return t;
}

/* With * / AND MOD. */
BYTE constterm(WORD *vp)
{
	BYTE t, op;
	WORD v, w;

	t = constfactor(&v);
	if (t != NONE) {
		for (;;) {
			op = mulop();
			if (op == NONE)
				break;
			t = constfactor(&w);
			if (t != NONE) {
				switch (op) {
				case STAR:
					v = (LONG)v * w;
					break;
				case SLASH:
					if (w != 0) /* v / 0 is v, v MOD 0 is 0 */
						v /= w;
					break;
				case KAND:
					v &= w;
					break;
				case KMOD:
					v = w == 0 ? 0 : v % w;
					break;
				}
			} else {
				errorp(112);
			}
		}
	}
	*vp = v;
	return t;
}

/* The declarations of a CONSTANT class. */
static void constdecls(void)
{
	OBJ *o;
	BYTE t, err;
	WORD v;

	while (tok == IDENT) {
		o = declare(&err);
		if (err != 255) {
			error(err);
			o = NULL;
		}
		next();
		if (tok != ASSIGN)
			error(44);
		else
			next();
		t = constexpr(&v);
		if (t == NONE) {
			error(80);
		} else if (o != NULL) {
			o->val = v;
			o->kind = OCONST;
			dbgsym(o);
		}
	}
}

/* One class of declarations. */
static void declare1(void)
{
	switch (tok) {
	case KEXTERN:
		next();
		declclass = OEXTERN;
		vardecls();
		break;
	case KGLOBAL:
		next();
		declclass = OGLOBAL;
		vardecls();
		break;
	case KINTERN:
		next();
		declclass = OINTERN;
		vardecls();
		break;
	case KCONST:
		next();
		declclass = OCONST;
		constdecls();
		break;
	case KTYPE:
		next();
		declclass = OTYPE;
		typedecls();
		break;
	default:
		error(62);
		skipdecl();
		break;
	}
}

/* The module: NAME MODULE declarations END NAME. */
void compmod(void)
{
	BYTE *id = starid;

	next();
	if (tok != IDENT) {
		error(61);
		skipdecl();
	} else {
		id = addname(ident);
		puthead();
		next();
		if (tok == KMODULE) {
			next();
		} else {
			error(61);
			skipdecl();
		}
	}
	while (tok != KEND)
		declare1();
	next();
	if (tok == IDENT) {
		if (same(ident, id, 0) == 0)
			error(5);
	} else {
		error(61);
	}
	next();
	if (tok != EOFTOK) {
		error(198);
		do {
			next();
		} while (tok != EOFTOK);
	}
	endline();
	endmodule();
	chkfree();
}

/* The bytes to the next multiple of align. */
WORD padding(WORD pos, BYTE align)
{
	WORD r;

	if (align == 1) {
		r = 0;
	} else {
		r = align - pos % align;
		if (align == r)
			r = 0;
	}
	return r;
}
