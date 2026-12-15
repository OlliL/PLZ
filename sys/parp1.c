/*
 * parp1.c: P.PARP1.p (PLZ/SYS): the procedures: heading, locals, body
 */
#include "plzsys.h"

WORD localsize; /* the frame: the offsets of the locals; the parameters are below them */
static WORD parmsize;
static OBJ *parmlast;
static BYTE tabrec = 'A';
static BYTE tabrec2 = '!';
static BYTE nin;
static BYTE nout;
static WORD procadr[61]; /* from 1: the start of the procedures, then (putproctab) the distance from the
    table */
static BYTE nprocs[2]; /* a word */
WORD proctabsize;

/* Writes the table of the procedures. */
void putproctab(void)
{
	BYTE i;

	for (i = 1; i <= nprocs[0]; i++)
		procadr[i] = procadr[i] + (BYTE)(nprocs[0] - i) * 2;
	if (nprocs[0] > 0) {
		if (machine != U80) {
			put(luz, &tabrec, 1);
			put(luz, nprocs, 1);
			put(luz, &tabrec2, 1);
		}
		proctabsize = nprocs[0] * 2;
		for (i = 1; i <= nprocs[0]; i++)
			putword(luz, procadr[i]);
	}
}

/* The names of a declaration into the list. */
void idlist(BYTE loc)
{
	OBJ *o;
	BYTE err;

	clearids();
	while (tok == IDENT) {
		o = lookup();
		if (o != NULL) {
			if (o->kind == OTYPE)
				break;
			o = declare(&err);
			if (err != 255) {
				error(err);
				o = newobj(NULL, loc);
			}
		} else {
			o = newobj(ident, loc);
			err = 255;
		}
		addid(o);
		next();
	}
}

/* LOCAL declarations. */
static void locals(void)
{
	OBJ *t;

	while (tok == KLOCAL) {
		next();
		while (tok == IDENT) {
			idlist(1);
			t = gettype(OLOCAL);
			if (t != NULL) {
				allocate(t, OLOCAL);
			} else {
				errorp(60);
				if (tok != KLOCAL && tok != KENTRY)
					next();
			}
		}
	}
}

/* The names of the list become parameters or results. */
static OBJ *setparms(OBJ *t, BYTE kind, OBJ **lastp)
{
	OBJ *first, *last = NULL, *o;
	WORD n;

	o = takeid();
	first = o;
	while (o != NULL) {
		o->typ = t;
		o->kind = kind;
		last = o;
		o = takeid();
		last->link = o;
		if (kind == OPARM) {
			n = t->val;
			parmsize += (n & 1) + n;
		}
	}
	*lastp = last;
	return first;
}

/* ( names type ... ): the parameters or results. */
static void parmlist(BYTE kind)
{
	OBJ *t;

	if (tok == LPAR)
		next();
	else
		error(41);
	for (;;) {
		if (tok == RPAR) {
			next();
			break;
		}
		idlist(1);
		if (idcount == 0) {
			if (declclass == OEXTERN) {
				t = newobj(NULL, 1);
				addid(t);
			} else {
				errorp(73);
				skipto(RPAR);
				parmlast->link = NULL;
				continue;
			}
		}
		t = gettype(kind);
		if (t == NULL || (noext != 0 && typesize(t) == 0)) {
			errorp(74);
			skipto(RPAR);
			parmlast->link = NULL;
		} else {
			parmlast->link = setparms(t, kind, &t);
			parmlast = t;
		}
	}
}

/* A procedure: the heading; unless it is EXTERNAL the locals, the statements, the records of its parameters. */
void procdecl(void)
{
	OBJ *o, *p;
	WORD offin, offout, n, nerr, size, off;
	BYTE base;

	if (idcount > 1)
		errorp(70);
	if (idcount < 1) {
		errorp(250);
		skipdecl();
	} else {
		beginproc1();
		next();
		o = takeid();
		o->typ = tproc;
		o->kind = declclass;
		parmlast = o;
		parmsize = 0;
		if (tok == LPAR)
			parmlist(OPARM);
		if (tok == KRETURNS) {
			next();
			parmlist(ORESULT);
		}
		beginlocal();
		if (declclass != OEXTERN) {
			initgen();
			retjumps = 0;
			localsize = 0;
			stmt_num = 1;
			nprocs[0]++;
			o->val = nprocs[0];
			if (nprocs[0] > 0x3C) {
				if (0x3C + 1 == nprocs[0])
					errorp(239);
			} else {
				procadr[nprocs[0]] = codesize;
			}
			dbgsym(o);
			locals();
			localsize += padding(localsize, evenalign);
			offout = parmsize + localsize;
			offin = offout;
			p = o;
			nout = 0;
			nin = 0;
			for (;;) {
				p = p->link;
				if (p == NULL)
					break;
				n = p->typ->val;
				n += n & 1;
				if (p->kind == OPARM) {
					offin -= n;
					p->val = offin;
					nin++;
				} else {
					p->val = offout;
					offout += n;
					nout++;
				}
				if (bytelow == 0 && typesize(p) == 1)
					p->val++;
				dbgsym(p);
			}
			if (machine != U80)
				putparmcnt(nin, nout);
			p = o;
			for (;;) {
				p = p->link;
				if (p == NULL)
					break;
				if (p->kind == ORESULT) {
					base = basetype(p);
					size = p->typ->val;
					off = p->val;
					if (machine != U80)
						putparm(7, base, size, off);
				}
			}
			p = o;
			for (;;) {
				p = p->link;
				if (p == NULL)
					break;
				if (p->kind == OPARM) {
					base = basetype(p);
					size = p->typ->val;
					off = p->val;
					if (machine != U80)
						putparm(4, base, size, off);
				}
			}
			beginproc(localsize);
			if (tok != KEND) {
				if (tok == KENTRY)
					next();
				else
					error(71);
				while (tok != KEND) {
					nerr = nerrors;
					statement();
					if (clearlongs() == 0 && nerrors == nerr)
						errorp(246);
				}
			}
			setlabel(retjumps);
			newstmt(0x8000);
			endproc(localsize + parmsize);
			endgen();
			next();
			if (tok == IDENT) {
				if (same(ident, o->id, 0) != 1)
					errorp(4);
				next();
			} else {
				errorp(72);
			}
			if (overflow(codesize, pc) == 1)
				errorp(238);
			codesize += pc;
			chkfree();
		}
		endscope();
		noparms(o);
	}
}
