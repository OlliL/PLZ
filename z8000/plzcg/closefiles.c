/*
 * closefiles.c: CloseFiles.p (PLZ/SYS): the names of the files, their end
 */
#include "plzcg.h"

static BYTE errfile[] = "(ErrorMessageFile) ";
BYTE *files[11] = { NULL, NULL, NULL, NULL, NULL, NULL, NULL, errfile }; /* the file names by the logical unit (end
    with a blank or 0) */
WORD datasize; /* the sizes of the data and of the code from their RSECT records */
WORD codesize;
BYTE *namebuf; /* the file names made by openall */

void closeall(void)
{
	closelu(LUZ);
	closelu(LUOBJ);
	closelu(LULST);
	closelu(LUTMP);
	files[4] = NULL;
	files[5] = NULL;
	files[8] = NULL;
	files[6] = NULL;
}
