# z8000/plzcg: plzcgz8000

The code generator of PLZ/SYS for the Z8000: the Z code of `plzsys` (sys) into a Zilog object for the Z8002 or the Z8001.

Its output is that of plzcg 2.3, the code generator of ZEUS in the version of WEGA (P8000): for the same Z code it writes
the same object and the same listing.

## Command line

    plzcgz8000 [-o file] [-s] [-l] [-t] [-v] file[.z]

| Option | |
|---|---|
| `-o file` | the object into this file instead of `t.out` |
| `-s` | shared code, only for the segmented Z8001: the variables on the stack are addressed through the stack pointer, so several programs with stacks of their own can use the module; larger and slower |
| `-l` | a listing of the instructions into `file.l`: `P` an address in the code, `L` on the stack, `G` in the data, `E` an external name |
| `-t` | the trees of the statements, before and after each step, into `file.l` |
| `-v` | the version, what is being done, the sizes |

The processor is the one the Z code was made for (option `-t` of plzsys); Z code for the Z80 is error 130.

The head of the listing has the date; when SOURCE_DATE_EPOCH is in the environment, that time (UTC).

An error ends the program with `plzcg: error abort N`, a short explanation and the exit status 1; the object file is empty
then. Most numbers mean that a table is full: the statement or the procedure is too large and has to be divided.

The object has the format of Zilog's tools (`zobj`), as that of `plzasmz8000 -z`. `plzld` does not yet read all of its
records; on WEGA `uimage` makes an object for `ld` of it.

## The code

The calling conventions are those of C and PLZ/ASM on ZEUS and WEGA: the parameters in r7, r6, ... r2 (a LONG in an even
pair), the rest on the stack; the results in r2, r3, ...; r8 to r13 are kept, r14 is the frame pointer (Z8001: rr12), r15
the stack pointer (rr14). A name of another module begins with `_`.

## Source

The C code is ported from the reconstructed sources of the P8000 project (github.com/OlliL/P8000, `WEGA/src/cmd/plz/cg`,
byte-identical to the originals): first translated by a program of that project (`WEGA/host/tools/plz2c.py`), then worked
on by hand. One C file per module of the original, of the same name in small letters. The three passes, programs of their
own in the original (plzcg, plzcg2, plzcg3), are one program here:

| Pass | Files | |
|---|---|---|
| | cgmain, driver, flags, datecode, moan, memmanager, iolevel1 to iolevel3, closefiles | shared by all |
| 1 | openfiles, procheader, procdatsec, processpet | options and files; the head and the data of the Z code into the object |
| 2 | processcod, identify, parse, mimic, zcodestora, zcodefilte | the Z code of a statement to a tree |
| | expand, augment, retype, size, optim, order | the tree changed |
| | eval, loadstore, binop, multiply, shift, multiple, conversion, memoryops, cases, jumps, procs, inparm, outparm, formtab | the tree to instructions |
| | desc, descconst, spec, specconst, coerce, regmap, regnote, displace, ... | where a value is, where it is wanted, how it gets there; the registers |
| 3 | phasetwo, readsymcod, inst, peepoptim, pred, fixups, casetables | the instructions of a procedure, improved; jumps; the tables of CASE |
| | format, machcode1 to machcode3, opndcount, createinst, objectcode, update, stmtfixups, list | machine code, object, listing |

The rules of the port are those of plzsys (sys/README.md). The records of the trees and instructions are blocks of their
own; their size is counted as in the original, so error 5 comes at the same program (memmanager.c).

## Bugs of the original fixed here

| Bug of the original | Fixed |
|---|---|
| after an error the object file should be emptied, but the procedure that does it is empty | it is emptied |
| the names of the operators `sll` and `srl` are missing in the listing of `-t` (what lies behind the table is printed) | added |
| `-o` without a name behind it is accepted, the object goes to a file that is removed | error 3 |
| the command line is cut at 100 characters | no limit |
| the messages are read from /usr/lib/plzcg.errs | they are in the program |

## Tests

`make check` runs the cases of tests/cases (tests/README.md).
