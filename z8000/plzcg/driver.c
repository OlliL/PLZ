/*
 * driver.c: Driver.u.p and ssmain.s (PLZ/SYS, PLZ/ASM): the arguments of the command line joined to one line
 */
#include <string.h>
#include "plzcg.h"

/* The arguments with blanks between them, CR at the end (the original: at most 100 characters). */
int main(int argc, char **argv)
{
	size_t len = 2;
	char *args;
	int i;

	for (i = 1; i < argc; i++)
		len += strlen(argv[i]) + 1;
	args = malloc(len);
	namebuf = malloc(5 * len + 64); /* the names, at most five, some with an extension added */
	if (args == NULL || namebuf == NULL)
		return 1;
	*args = 0;
	for (i = 1; i < argc; i++) {
		if (i > 1)
			strcat(args, " ");
		strcat(args, argv[i]);
	}
	strcat(args, "\r");
	cgmain((BYTE *)args);
	return 0;
}
