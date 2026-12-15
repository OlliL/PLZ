/*
 * specconst.c: Spec.Const.p (PLZ/SYS): specifications used everywhere
 */
#include "plzcg.h"

SPEC sindex = { 0, 3, 3, 0, 1, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 }; /* an index: a word register, not R0 */
SPEC spush = { 6, 0, 3, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
SPEC slong = { 0, 7, 0, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
SPEC sword = { 0, 3, 0, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
SPEC sbyte = { 0, 1, 3, 1, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
SPEC sregparm = { 8, 0, 0, 1, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
SPEC sstkparm = { 9, 0, 0, 0, 0, 0xFFFF, 0xFFFF, 0xFFFF, 0xFFFF, 0 };
