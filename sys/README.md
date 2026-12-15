# sys: plzsys

The PLZ/SYS compiler: a source file into Z code, the code of a stack machine, which a code generator turns into machine
code (`z8000/plzcg` for the Z8000). The language is described in doc/plz.md and doc/plzsys.md.

Its language and its output are those of plzsys 4.2, the PLZ/SYS compiler of ZEUS in the version of WEGA (P8000): for the
same source it writes the same Z code and the same listing, except where a bug of that program is fixed (below).

## Command line

    plzsys [-l] [-e] [-v] [-s] [-x] [-nd] [-nc] [-o file] [-t target] file[.p]

The options and the file in any order; an option may be written in capitals too. `.p` is added to the name when it is
missing. A name cannot contain a blank or a `;`.

| Option | |
|---|---|
| `-l` | a listing into `file.l`: the number of the line, the number of its first statement in the procedure, the line; the errors |
| `-e` | the errors into `file.e`; the file is removed when there are none |
| `-o file` | the Z code into this file instead of `file.z`; `-o /dev/null` for none |
| `-t u8000ns` | for the Z8002 and the non-segmented Z8001 (default) |
| `-t u8000s` | for the segmented Z8001: pointers of 4 bytes |
| `-t u80` | for the Z80: no LONG, no structures as values |
| `-nd` | no names, types and statement numbers for a debugger in the Z code |
| `-nc` | no names of constants in it |
| `-v` | the version; at the end the number of errors, the sizes of data and Z code, how full the table of names was |
| `-s` | how the table of names was used, into the listing and to the standard output |
| `-x` | a trace of the Z code |

The errors go to the standard output: the line, a `^` under each wrong place, the numbers (doc/plzsys.md, appendix A).
The exit status is 0 without errors (there may be warnings, numbers up to 9), 1 with errors. With errors the Z code file is
left empty.

## Source

The C code is ported from the reconstructed sources of the P8000 project (github.com/OlliL/P8000, `WEGA/src/cmd/plz/sys`,
byte-identical to the original). It was first translated by a program of that project (`WEGA/host/tools/plz2c.py`) and
then worked on by hand. One C file per module of the original, named after it: P.GENP2.p is genp2.c, P.PARD1.p pard1.c.

| Files | |
|---|---|
| driver, mainu | the command line, the files, the end |
| inoutu, inoutz, erru | source, listing, errors |
| scan, scanz | the tokens |
| firstmod, hashlook, objtab, objtabz | the table of the names, the types |
| pard1 to pard7 | declarations: the module, constants, types, variables, initial values |
| parp1 to parp5 | procedures, statements, expressions |
| gend1, gend2, genp0 to genp6 | the Z code |
| flags, lastmod, versionu, otdump | the target, the buffers, the version, numbers as text |

It is a compiler of one pass: parser and code generation run together. An expression returns its type; constants and
addresses are first stored as codes of their own, and the code that uses them takes them back (`backup`) and stores one
code with the address or the result. The code of a procedure stays in `codebuf` and goes to a temporary file at its end,
the data go to the Z code file at once; `finish` appends the one to the other and fills in the sizes. The left side of an
assignment is kept in `lhsbuf` while the right side is compiled.

Rules of the port:

- BYTE, WORD and LONG are unsigned types of 8, 16 and 32 bits (plzio/plzio.h); where the upper bits of a C int would be
  seen there is a cast. Words are written with the high byte first, whatever the host.
- The results of a procedure after the first one are written through pointers.
- The table of the names holds C structures; the space is counted as in the original (firstmod.c), so it is full at the same
  program. The other limits are those of the original as well (doc/plzsys.md, chapter 10).
- The calls of empty procedures (a trace that Zilog had taken out) and what is never used are left out.

The files are read and written by the PLZ I/O package (plzio), which plzcg shares.

## Bugs of the original fixed here

| Bug of the original | Fixed |
|---|---|
| the scanner reads the column of a character as a BYTE, but it is a WORD (the high byte is 0): every `^` stands in column 255, and only the first error of a line is kept, because the others seem to be at the same place | the right column, all errors of a line |
| a module with more than 1024 names at its level is compiled without end | error 228 and the end |
| the values of a CASE share a buffer with the code: too many overwrite the code of the procedure, or other memory | error 232 |
| `+` before a variable gives a code that plzcg does not know (its error 26) | no code |
| IF with CASE and an array or record as the selector is accepted (error 28 of plzcg) | error 113 |
| after an error the Z code file should be emptied, but the procedure that does it is empty | it is emptied |
| no source named: "i/o error source file" | "no file name" |
| a wrong list of initial values for `ARRAY [* ...]` may be read without end | it ends |
| after an error values that were never set, and what lies at address 0, are used as types and addresses | defined values; the messages after the first error of a statement may differ from the original's |
| the command line is cut at 100 characters, a file name at 68 | no limit |

## Tests

`make check` runs the cases of tests/cases (tests/README.md).
