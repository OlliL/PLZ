/*
 * parp5.c: P.PARP5.p (PLZ/SYS): variables with their selectors, the factors and relations of expressions
 */
#include "plzsys.h"

/* [...], .field, ^ behind a variable: mode 0 SIZEOF, 1 an address in an initial value (the offset is computed),
   2 code. */
WORD selectors(OBJ *t, BYTE mode, OBJ **t2p)
{
	WORD off, n, v, w;
	OBJ *t2, *dimen, *d, *ti;
	BYTE k, b, var;

	t2 = t;
	off = 0;
	for (;;) {
		b = basetype(t2);
		if (tok == LBRACK) {
			if (b != BARRAY) {
				error(103);
				skipto(RBRACK);
				next();
			} else {
				next();
				dimen = t2->link;
				t2 = dimen->typ;
				n = t2->val;
				d = dimen;
				for (;;) {
					d = d->link;
					if (d == NULL)
						break;
					n = (LONG)d->val * n;
				}
				for (;;) {
					if (mode == 0 || mode == 1) {
						k = constexpr(&v);
						if (k == NONE) {
							error(114);
							if (tok != RBRACK)
								next();
						} else {
							if (dimen->val < v)
								errorp(122);
							off += (LONG)v * n;
						}
					} else {
						ti = expr(tword, &w, &w, &w);
						if (ti == NULL || ti == BADOBJ) {
							error(114);
							if (tok != RBRACK)
								next();
						} else {
							switch (basetype(ti)) {
							case BWORD: case BINT: case BCONST:
								break;
							case BBYTE:
								convert(tbyte, tword);
								break;
							case BSHORT:
								convert(tshort, tint);
								break;
							default:
								errorp(154);
								break;
							}
						}
						mulindex(n);
					}
					dimen = dimen->link;
					if (dimen == NULL)
						break;
					if (dimen->val != 0) /* 0: a wrong bound, reported */
						n /= dimen->val;
				}
				if (tok != RBRACK)
					error(42);
				else
					next();
			}
		} else if (tok == DOT) {
			next();
			if (b != BRECORD) {
				errorp(104);
				next();
			} else {
				t2 = findfield(t2);
				if (t2 == NULL) {
					error(102);
					if (tok == IDENT)
						next();
				} else {
					if (mode == 0 || mode == 1)
						off += t2->val;
					else
						addoffset(t2->val);
					t2 = t2->typ;
					next();
				}
			}
		} else if (tok == CARET) {
			next();
			if (b != BPTR) {
				errorp(105);
			} else {
				t2 = t2->link;
				if (t2 == NULL || t2->kind != OTYPE)
					var = 1;
				else
					var = 0;
				switch (mode) {
				case 0:
					if (var == 1)
						errorp(101);
					break;
				case 2:
					if (var == 1)
						errorp(100);
					load((BYTE)tpointer->val);
					break;
				default:
					errorp(101);
					break;
				}
			}
		} else {
			break;
		}
	}
	*t2p = t2;
	return off;
}

/* A variable: its address as code. */
static OBJ *variable(OBJ *o)
{
	OBJ *t = BADOBJ;
	BYTE b;

	next();
	switch (o->kind) {
	case OEXTERN: case OINTERN: case OGLOBAL: case OPARM: case ORESULT: case OLOCAL:
		break;
	default:
		errorp(100);
		return t;
	}
	useextern(o);
	varaddr(o);
	b = basetype(o);
	if (b >= BBYTE && b <= BRECORD)
		selectors(o->typ, 2, &t);
	else
		errorp(100);
	if (basetype(t) == BPTR && (t->link == NULL || t->link->kind != OTYPE))
		errorp(100);
	return t;
}

/* What may stand before :=: a variable, or f()^ . */
OBJ *leftside(OBJ *o)
{
	OBJ *t;

	if (o->typ == tproc) {
		t = call(o, 1);
		if (basetype(t) == BPTR) {
			t = t->link;
			if (tok != CARET)
				errorp(45);
			else
				next();
		} else {
			errorp(159);
		}
		selectors(t, 2, &t);
	} else {
		t = variable(o);
	}
	return t;
}

/* A constant, variable, call, #v, NIL, type converter, ( ... ), unary operator. */
OBJ *factor(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t, *o, *t2;
	WORD jtrue, jfalse, last, v;
	BYTE op, k, size;

	t = NULL;
	jtrue = 0;
	jfalse = 0;
	last = 0;
	op = unaryop();
	if (op != NONE) {
		t = factor(want, &jtrue, &jfalse, &last);
		t = unary(op, t, want);
	} else {
		k = constprim(&v);
		if (k != NONE) {
			t = tconst;
			putconst(0, v, want);
		} else {
			switch (tok) {
			case KNIL:
				next();
				putconst(0, 0, tpointer);
				t = tnil;
				break;
			case NUMSGN:
				next();
				switch (tok) {
				case IDENT:
					o = lookup();
					if (o != NULL) {
						t = leftside(o);
						if (t == NULL) {
							error(101);
						} else {
							taddr->link = t;
							t = taddr;
						}
					} else {
						error(50);
						next();
					}
					break;
				case STRTOK:
					dataadr(datasize);
					putstring();
					t = tstring;
					break;
				default:
					error(101);
					next();
					break;
				}
				break;
			case LPAR:
				next();
				t = orcond(want, &jtrue, &jfalse, &last);
				if (tok != RPAR)
					errorp(40);
				else
					next();
				break;
			case KWORD: case KBYTE: case KSINT: case KINTEGER: case KLONG: case KLINT:
				t = simpletype();
				fixlongs(t);
				t2 = factor(tconst, &jtrue, &jfalse, &last);
				fixlongs(t2);
				convert(t2, t);
				break;
			case IDENT:
				o = lookup();
				if (o != NULL) {
					if (o->kind == OTYPE) {
						next();
						t = o;
						fixlongs(t);
						t2 = factor(tconst, &jtrue, &jfalse, &last);
						fixlongs(t2);
						convert(t2, t);
					} else {
						if (o->typ == tproc) {
							t = call(o, 1);
							if (tok == CARET) {
								next();
								if (basetype(t) == BPTR) {
									selectors(t->link, 2, &t);
								} else {
									errorp(105);
									selectors(t, 2, &t);
								}
							} else {
								if (basetype(t) != BSHORT) {
									*jtruep = jtrue;
									*jfalsep = jfalse;
									*lastp = last;
									return t;
								}
								extshort();
								*jtruep = jtrue;
								*jfalsep = jfalse;
								*lastp = last;
								return t;
							}
						} else {
							t = variable(o);
						}
						size = typesize(t);
						if (size != 0)
							load(size);
						else if (noext == 0)
							loadstruct(t->val);
						else
							errorp(100);
						if (basetype(t) == BSHORT)
							extshort();
					}
				} else {
					t = NULL;
					errorp(50);
					next();
				}
				break;
			default:
				t = NULL;
				break;
			}
		}
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}

/* expr [ relop expr ]: numbers and pointers, = and <> of structures. */
OBJ *relation(OBJ *want, WORD *jtruep, WORD *jfalsep, WORD *lastp)
{
	OBJ *t, *t2;
	WORD jtrue, jfalse, last, w;
	BYTE op, sgn, size, *a1, *a2, *b1, *b2, s1, s2;

	t = expr(want, &jtrue, &jfalse, &last);
	if (t != NULL && t != BADOBJ) {
		op = relop();
		if (op != NONE) {
			if (machine == U8000S && basetype(t) == BPTR)
				segcmp();
			s1 = isstruct(&a1, &a2);
			t2 = expr(t, &w, &w, &w);
			if (compatible(t, t2) == 0)
				errorp(162);
			if (t == tconst)
				t = t2;
			switch (basetype(t)) {
			case BINT: case BSHORT: case BLINT:
				sgn = 1;
				break;
			case BPTR:
				if (machine == U8000S)
					segcmp();
				sgn = 0;
				break;
			default:
				sgn = 0;
				break;
			}
			size = typesize(t);
			if (size == 0) {
				if (noext == 0) {
					if (op == EQ || op == NE) {
						s2 = isstruct(&b1, &b2);
						if (s1 == 1 && s2 == 1) {
							dropcode(a1, a2);
							dropcode(b1, b2);
						} else {
							s1 = 0xFE;
						}
						last = structjump(op, s1, t->val);
					} else {
						errorp(164);
					}
				} else {
					errorp(161);
				}
			} else {
				last = reljump(op, sgn, size);
			}
			fixlongs(t);
			t = BADOBJ;
		}
	}
	*jtruep = jtrue;
	*jfalsep = jfalse;
	*lastp = last;
	return t;
}
