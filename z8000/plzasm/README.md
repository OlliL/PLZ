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

- values in `uint8_t`, `uint16_t`, `uint32_t` (BYTE, WORD, LONG), never in `char` or `int`; no undefined behaviour
  (shifts by 0 and by 32 or more as the original does them);
- output written byte by byte, big-endian, whatever the host;
- the limits of the original kept (symbol table, line length, nesting), with its messages and error numbers;
- the quirks of the original kept.

State: not started.
