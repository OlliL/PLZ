# z8000/plzasm: plzasmz8000

The PLZ/ASM assembler for the Z8000 (Z8001 segmented, Z8002 non-segmented): a source file into an s.out object (the
input of `plzld`) or, with `-z`, a Zilog object; on request a listing and the intermediate file.

Its language and its output are those of plzasm 1.6, the PLZ/ASM assembler of ZEUS in the version of WEGA (P8000):
for the same source it writes the same object, listing and messages, except where a bug of that program is fixed
(below). This keeps it usable as a cross assembler for the PLZ/ASM sources of that system.

## Command line

The source file first, then the options (described in WEGA Dienstprogramme Band A, part 5, for plzasm 1.6).

    plzasmz8000 file.s [-d string] [-f] [-i] [-l] [-o file] [-p] [-r] [-u] [-v] [-z] [-^]

## Source

The C code is ported from the reconstructed sources of the P8000 project (`WEGA/src/cmd/plz/asm`, byte-identical to the originals);
the modules keep the names of the original modules (those of u8as, the U881 assembler built by Zilog from the same
sources), the procedures their names. The overlays of the original (pass 1 in `/bin/as`, pass 2 in `/lib/as2`,
`/lib/asz2` and their data files) become one program; the intermediate file between the passes is kept, since it is
part of the output (`-i`).

Rules of the port:

- one C file per module of the original, of the same name (zdriver.c for zdriver.p, ...); every procedure keeps its
  name and its header comment; INTERNAL is static. A GLOBAL name that is a name of the C library gets `as_` in front
  (as_puts, as_getc, as_fopen, as_abort, as_ldiv); a PLZ procedure with RETURNS of two values returns the first and
  writes the second through a pointer (put, GETSEQ: the count, the result code);
- the data space: the symbols of the original live in its 64 KiB data space and are named by word addresses (the
  indices go to the intermediate file); `dmem` (dspace.c) is that space with the original addresses: the permanent
  symbols of pst.s at 0x0404, the area of symstore.s at 0x1ce0, the memory of getmem from _end (0x7106) to %F000.
  A record there is a WORD address (symaddr), read and written by `dget`/`dput` (big-endian); all other data are
  ordinary C objects;
- the data-only modules of the original (pst.s: the permanent symbols, tables.s: the instruction tables, version.s:
  the version and the head of the listing) are C arrays of their bytes with the address of each name: pst.c/.h,
  tables.c/.h, version.c/.h (generated from the reconstructed sources of the P8000 project; their head says by what);
- the host parts: smain.c (main), dspace.c, soverlay.c (pass 2 follows pass 1 in one process; the loader of the
  overlay files and its errors are gone), outdispatch.c (sout.c for a.out and zobj.c for -z are both linked in, as
  /lib/as2 and /lib/asz2 of the original; ovfflag chooses); format.c is the table of format.p;
- the records of pass 2 (REC: offsetpart, x5f7e) live in dmem too, the code reads symbols through the same pointers;

- values in `uint8_t`, `uint16_t`, `uint32_t` (BYTE, WORD, LONG), never in `char` or `int`; no undefined behaviour
  (the shifts of an expression are logical over 32 bits: a count of 32 or more gives 0);
- output written byte by byte, big-endian, whatever the host;
- the limits of the original kept (symbol table, line length, nesting), with its messages and error numbers;
- the behaviour of the original kept, its bugs fixed (below): a fix is code of its own, there is no switch back to the
  bug.

## Bugs of the original fixed here

Each fix is code of its own, without a switch back; the tests expect the fixed result. The P8000 project builds its
copy of the original with the same fixes.

| Bug of the original | Fixed |
|---|---|
| `'%` or a wrong escape at the end of a line loops forever (error %E6 without end; scanner, gettok) | the string goes on with the next line |
| error %EC (236) of a full instruction buffer is never given: putb and putc2 compare the byte noerror as a word | given |
| a byte of %80 or more in the source takes its class from the data behind the 128 entries of cls | an invalid character (error 15 in a line) |
| field returns an unset word of the stack frame after error %66 (%FE7A in a listing) | the offset 0 |
| p5398 lists a long after an error of p4ca2 with an unset mark (one blank) | the mark of a plain value (two blanks) |
| SIZEOF of a label or procedure: error 101 and the index of the symbol as the value | error 101 and the value 0 |
| listdecword writes the fifth digit of a statement number from 10000 on outside its buffer | the last four digits listed, nothing written outside (10000 is listed "0000" as before) |
| p4ca2 selects a short segmented address of a word value by the kind, not by the part: only its last branch is reached | selected by the part |
| a read error of the source calls diskeror without the code of the fatal error | the code of a read (2) |
| `$SECTION` with a number writes the new section into the symbol NIL, over the table of the overlay loader | error 99, nothing written |
| PUTSEQ does not advance in its source: a record of more than 256 bytes repeats its first 256 | it advances |
| a word of more than 68 characters in a command line error is written with one byte more (an empty line before "Assembler abort") | 68 characters at most |
| the shifts: a count of 0 gives 0 in pass 1; a long count runs bit by bit (%FFFFFFFF: hours); 31 meets the wrong division below; SHR by 32 or more leaves x unchanged | logical over 32 bits: x for 0, 0 for 32 or more, at once |
| the LONG division by 2^31 or more (plzcg jumps into the middle of an instruction): a / b is a for a < b | the quotient 1 or 0, the rest a - b or a; a / 0 = a and a MOD 0 = 0 kept |
| `IF reg` whose first line is no CASE jumps to a label never made: its address from unset memory, error 50 | the labels made as for a CASE: the jump goes to the end of the IF |
| the overlay loader names the code file (/lib/as2) also when the data file (/lib/as2d) is missing or wrong | the file that failed (here only reached through a bad name in the table of the loader) |
| getmem gives the whole data space up to %F000 at its first call (its test is the wrong way round): the stack keeps 4 KiB, IF .. CASE nested 20 deep or very long tokens end in "Memory fault" | blocks of %2000 as needed (this program has no such stack limit anyway) |
| a name declared again in a LOCAL block: in a later declaration (`LOCAL x BYTE  x WORD`) pass 1 never ends (the copy of the block is linked to itself); in one declaration, or a field name declared already, error 99 and one error 255 per name at the END of the procedure | error 99 only |

Measured on the way (the original under the Z8000 emulator):

- the symbol NIL (index 0) is address 0 of the data space: the original wrote a record there with `$SECTION` and a
  number (fixed above), over the table ovfiles of the overlay loader, and reads there after other errors: dmem
  holds these bytes (dspace.c, soverlay.c);
- plzcg compiles an INTEGER divided by 2 as `sra`, rounded down (the distance of a jump, ofile.c: half);
- the command line of zdriver.p is cut at 100 characters, the name of the program counted: this program counts it
  as `as`, the name the original is called by;
- DIVL by 0 leaves the registers as they are: a / 0 is a, a MOD 0 is 0 (kept, longmath.c).

## As a cross assembler

The PLZ/ASM sources of the P8000 project (227 modules of its tree, assembled with and without -z in the tests: the
cases tree_*; with -f where its Makefiles use it, after cpp -P where the source has #ifdef) give the object of the
original: none of the fixes above changes them, and the bugs the original keeps
(below) do not occur in them.

Kept as the original does it: a relative operand out of its range is no error (its distance is cut to the field);
a / 0 is a and a MOD 0 is 0; the listing numbers statements in four digits (10000 is listed "0000"); the command line
is cut at 100 characters.

## Tests

`make check` runs plzasmz8000 on every case of tests/cases and compares stdout, the exit status and the files
afterwards; the format of a case: tests/README.md.

## State

| Part | State |
|---|---|
| the resident part: zdriver, plzio, unixio, sstpage, soverlay, fio, cmdline, cmdio, longmath, cpu, main, the data of version, pst, tables | ported; the command line and its errors as the original (missing source, bad option, long names, -d, -o, -v) |
| pass 1 (p1main .. end.one) | ported; the intermediate file (-i) of 1694 of the 1707 cases of the corpus (without the -z variants) byte-identical (2026-12-14) |
| pass 2 (p2main .. end.two, a.out and zobj) | ported |
| the whole program | 2026-12-14: `make check` 4058 of 4058 cases (gcc and clang): the result of the original with its bugs fixed (above) |
