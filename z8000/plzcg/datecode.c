/*
 * datecode.c: DateCode.p (PLZ/SYS) and plzcg.errs: the version, the messages
 */
#include "plzcg.h"

BYTE version[] = "U8000 PLZ Code Generator 2.3\r";

/* the codes of a message, 0 at the end; the original reads them from /usr/lib/plzcg.errs */
static const struct {
	BYTE codes[20];
	const char *text;
} messages[] = {
	{ { 1 }, "(input file not specified)" },
	{ { 2, 3 }, "(invalid command line option)" },
	{ { 4 }, "(command line too long)" },
	{ { 20 }, "(zcode file not found)" },
	{ { 5 }, "(procedure too large or statement too long)" },
	{ { 6 }, "(unable to allocate dynamic memory)" },
	{ { 7, 8, 9, 10, 13, 85, 120, 121, 131, 133, 134, 160, 161, 195, 196, 197, 198 },
	  "(unexpected value in zcode file)" },
	{ { 25, 43, 56, 70, 151, 175 }, "(expression involves too many operations)" },
	{ { 90 }, "(procedure contains too many labels)" },
	{ { 91 }, "(procedure contains too many jumps)" },
	{ { 40 }, "(procedure contains too many select statements)" },
	{ { 130 }, "(zcode file not compiled for z8000)" },
	{ { 132 }, "(zcode file produced by incompatable compiler)" },
	{ { 135 }, "(shared option invalid for nonsegmented module)" },
	{ { 180 }, "(textual procedure call nesting too deep)" }
};

const char *message(BYTE code)
{
	size_t i, k;

	for (i = 0; i < sizeof messages / sizeof messages[0]; i++)
		for (k = 0; messages[i].codes[k] != 0; k++)
			if (messages[i].codes[k] == code)
				return messages[i].text;
	return "(internal error)";
}
