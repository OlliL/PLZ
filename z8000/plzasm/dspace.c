/*
 * dspace.c (host, no module of the original): the data space of /bin/as as far as the symbols live in it
 * (plzasm.h): the permanent symbols of pst.s at their address, the area of symstore.s (zeros), the memory of getmem
 * from _end up to %F000 (zeros, as brk gives it).
 */
#include <string.h>
#include "plzasm.h"

uint8_t dmem[0x10000];

void dspace_init(void)
{
	memcpy(DM(PST_BASE), pst_image, sizeof pst_image);
}
