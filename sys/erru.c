/*
 * erru.c: P.ERRU.p (PLZ/SYS): the errors: of the current line and the line before they are kept in lists sorted by
 * their position and printed below the line (puterrs)
 */
#include "plzsys.h"

static BYTE iserr; /* the current line has errors, warnings */
static BYTE iswarn;
BYTE iserrp; /* the line before */
BYTE iswarnp;
WORD nerrors;
WORD nwarnings;
BYTE newline; /* the scanner has passed the end of the line before the current token */
static BYTE errbufs[4][31]; /* the number of entries, then the entries from 1 */
static BYTE *poscur = errbufs[0]; /* the positions and numbers of the errors of the current line */
static BYTE *posprev = errbufs[1]; /* of the line before */
static BYTE *numcur = errbufs[2];
static BYTE *numprev = errbufs[3];
static BYTE blank = ' ';
static BYTE tabchar = 9;
static BYTE caret = '^';
static BYTE crchar = 0x0D;
static BYTE txerror[] = "***error(S)  ";
static BYTE txwarn[] = "***warning(S)  ";

/* The errors of the current line become those of the line before. */
void nexterrs(void)
{
	BYTE *p, *q;

	iserrp = iserr;
	iswarnp = iswarn;
	iserr = 0;
	iswarn = 0;
	p = posprev;
	posprev = poscur;
	poscur = p;
	q = numprev;
	numprev = numcur;
	numcur = q;
	poscur[0] = 0;
}

/* Error err at the position pos into the sorted lists poss, nums (one at a position, 30 a line); warnings are
   the numbers to 9. Numbers from 241 (errors of the compiler itself) only when there is no other error. */
static void adderr(BYTE err, BYTE *nums, BYTE *errp, BYTE *warnp, BYTE pos, BYTE *poss)
{
	BYTE tmp, n, i;

	if ((err < 241 || nerrors <= 0) && poss[0] < 0x1E) {
		n = poss[0];
		for (i = 1; i <= n; i++) {
			if (poss[i] == pos)
				return;
			if (poss[i] > pos) {
				tmp = poss[i];
				poss[i] = pos;
				pos = tmp;
				tmp = nums[i];
				nums[i] = err;
				err = tmp;
			}
		}
		poss[0]++;
		poss[i] = pos;
		nums[i] = err;
		if (err > 9) {
			nerrors++;
			*errp = 1;
		} else {
			nwarnings++;
			*warnp = 1;
		}
	}
}

/* An error at the current token. */
void error(BYTE err)
{
	adderr(err, numcur, &iserr, &iswarn, tokpos, poscur);
}

/* An error at the token before (on the line before when a line end lies between). */
void errorp(BYTE err)
{
	if (newline == 0)
		adderr(err, numcur, &iserr, &iswarn, prevpos, poscur);
	else
		adderr(err, numprev, &iserrp, &iswarnp, prevpos, posprev);
}

/* The line of the carets, the line with the numbers. */
void puterrs(BYTE lu)
{
	BYTE i, col, n, len, buf[4];

	n = posprev[0];
	i = 1;
	col = 0;
	while (i <= n) {
		while (posprev[i] > col) {
			if (line[col] == 9)
				put(lu, &tabchar, 1);
			else
				put(lu, &blank, 1);
			col++;
		}
		put(lu, &caret, 1);
		col++;
		i++;
	}
	put(lu, &crchar, 1);
	if (iserrp == 1)
		put(lu, txerror, 0x0D);
	if (iswarnp == 1)
		put(lu, txwarn, 0x0F);
	for (i = 1; i <= n; i++) {
		numtext(numprev[i], buf, 0x0A, 4, &len);
		put(lu, buf, 4);
	}
	put(lu, &crchar, 1);
}
