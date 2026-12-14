# z8000/plzasm: plzasmz8000

PLZ/ASM for the Z8000: the assembler of WEGA, `/bin/as` (plzasm 1.6) with its pass 2 (`/lib/as2` for a.out, `/lib/asz2`
for zobj), as one host program.

## Command line

As the original (WEGA Dienstprogramme Band A, part 5): the source file first, then the options.

    plzasmz8000 file.s [-d string] [-f] [-i] [-l] [-o file] [-p] [-r] [-u] [-v] [-z] [-^]

## Source

Ported from the reconstructed sources of the P8000 project (`WEGA/src/cmd/plz/asm`, byte-identical to the originals);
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
  (shifts by 0 and by 32 or more as the original does them);
- output written byte by byte, big-endian, whatever the host;
- the limits of the original kept (symbol table, line length, nesting), with its messages and error numbers;
- the quirks of the original kept.

Measured on the way (the original under the Z8000 emulator):

- the symbol NIL (index 0) is address 0 of the data space: pass 1 reads and writes a record there after some errors
  ($SECTION with a number), over the table ovfiles of the overlay loader; its names then fail ("Overlay file: ...
  I-space overlay error", status 99), and -z reads other values: dmem holds these bytes (dspace.c, soverlay.c);
- plzcg compiles an INTEGER divided by 2 as `sra`, rounded down (the distance of a jump, ofile.c: half);
- the command line of zdriver.p is cut at 100 characters, the name of the program counted: this program counts it
  as `as`, the name the original is called by;
- getmem gives the whole rest up to %F000 at the first call (%7EFA bytes from _end; its test is the wrong way round);
- the LONG division of plzcg (ldiv, lmod, lshr) for a divisor of 2^31 or more jumps into the middle of an
  instruction: a / b is a for a < b; a / 0 is a, a MOD 0 is 0 (longmath.c).

## Tests

`make check` runs plzasmz8000 on every case of tests/cases and compares stdout, the exit status and the files
afterwards; the format of a case: tests/README.md.

## Open

- **The stack of the original.** getmem takes the data space up to %F000, so the stack of /bin/as has the 4 KiB
  above it: a deep recursion (IF .. CASE nested 20 deep, an expression in 60 parentheses) ends in "Memory fault"
  (status 139) there. This program does not count its stack yet (the corpus: stmt_*_nestcase_*, err_longtok*).
- **UNSET results.** A few procedures of the original return a value they never set after an error: a word of
  their stack frame left by an earlier call (field after error %66 gives %FE7A: the cases err_paren*, the only ones
  of the corpus that differ). Marked UNSET in the sources; here 0 or the value the caller had.
- **Endless loops of the original** are endless here too: `'%` at the end of a line (escape: the CR is taken
  again and again, error %E6 written forever; the corpus case err_strings).

## State

| Part | State |
|---|---|
| the resident part: zdriver, plzio, unixio, sstpage, soverlay, fio, cmdline, cmdio, longmath, cpu, main, the data of version, pst, tables | ported; the command line and its errors as the original (missing source, bad option, long names, -d, -o, -v) |
| pass 1 (p1main .. end.one) | ported; the intermediate file (-i) of 1694 of the 1707 cases of the corpus (without the -z variants) byte-identical (2026-12-14); open: below |
| pass 2 (p2main .. end.two, a.out and zobj) | ported |
| the whole program | 2026-12-14: every case of the corpus compare/as (3269 with the -z variants, the state of that day) gives the object, the listing, stdout, stderr and the status of the original, but the stack overflows and the endless loop (Open) |
