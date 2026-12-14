# ld: plzld, the loader

`plzld` is `ld` of WEGA (`/bin/ld`, the loader for non-segmented programs): it binds objects and archives of the
PLZ and C tools into a load module (a.out of WEGA/ZEUS) or, with `-r`, into a new object. It takes the objects of the
non-segmented Z8000 (`plzasmz8000` without `-z`, magic E707/E711) and of the 8-bit processors (E507/E511: the Z8 and
the Z80 of the cross tools of WEGA), not a mix of both. For the same input it writes the same file and the same
messages as the original.

## Command line

The options of the original (`-o`, `-r`, `-d`, `-i`, `-s`, `-x`, `-X`, `-e`, `-u`, `-l`, `-b`/`-bt`/`-bd`/`-bb`,
`-t`, `-N`, `-S`, `-v`, ...: the manual of WEGA, ld(1)). The messages name the program `ld`, as the original is
called. An absolute name that does not exist on the host (`/lib/crt0.o`) and the libraries of `-lX` (`/lib/libX.a`,
`/usr/lib/libX.a`, `/z/bin/lib/libX.a`; `.8` for the 8-bit objects) are looked up below `$PLZLD_ROOT`, the file
tree of the target system, when it is set.

    PLZLD_ROOT=/path/to/wega/root plzld -o prog /lib/crt0.o prog.o -lc
    plzld -o MON16 p.init.o p.term.o ...        # a program without the files of the system

## Source

Ported from the loader of the P8000 project (github.com/OlliL/P8000: `WEGA/src/cmd/ld`, reconstructed from the
binary of WEGA, and its build for the host, `WEGA/host/ld`): ld.c, symbols.c, copyname.c, printname.c with the
names and the order of the original. The variables of numbers that the original keeps in a `char` are `signed char`
(the `char` of the Z8000 compiler is signed): the result does not depend on the `char` of the host (tested with
`-fsigned-char` and `-funsigned-char`).

## Tests

`make check` runs plzld on every case of tests/cases and compares the result; the format: tests/README.md.

## Open

- the segmented loaders of WEGA (`sld`, `gld`);
- outputs for EPROMs and other loaders: the image of the program alone (as `strip -h`), a window of addresses with a
  fill byte, the image split by EPROM (even and odd bytes, the size of the EPROM), Intel-Hex;
- the objects of the Zilog format (`plzasmz8000 -z`, the assemblers of UDOS) as input.
