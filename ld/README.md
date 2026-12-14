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

## The image (not in the original)

With `-F` the output is not the load module but the memory image of the program, for EPROMs and other loaders. The
program is bound as without it; then the load module is written again (ld/image.c):

| Option | Meaning |
|---|---|
| `-F bin` | the bytes of the image (`strip -h` of WEGA gives the same for a program in one piece) |
| `-F ihex` | Intel-Hex: data records of 16 bytes, the end record; without `-W` only the bytes the program has |
| `-W lo:hi` | the window of addresses lo to hi, both included (C numbers: `0x3fff`); a byte outside it is left out (a warning counts them), an address no section writes gets the fill byte |
| `-P byte` | the fill byte (default `0xff`, the erased EPROM) |
| `-Z size[:n]` | split into parts of size bytes: with n lanes (the address mod n; 2: the even and the odd bytes of a 16-bit bus) the files `NAME.PART.LANE`, else `NAME.PART`; the addresses of Intel-Hex start at 0 in each part |
| `-D` | the data space of a program with separate I and D (`-i`) instead of its code |

The address of each byte comes from the segment table: the code at the address of `-b`/`-bt` (else 0), the data at
the one of `-bd` (else behind the code; with `-i` at 0 of the data space). `-F` cannot be combined with `-r`.

    plzld -F bin -W 0:0x3fff -Z 4096:2 -o MON16 p.init.o ...   # 4 EPROMs of 4 KiB: MON16.0.0 MON16.0.1 MON16.1.0 MON16.1.1

## Source

Ported from the loader of the P8000 project (github.com/OlliL/P8000: `WEGA/src/cmd/ld`, reconstructed from the
binary of WEGA, and its build for the host, `WEGA/host/ld`): ld.c, symbols.c, copyname.c, printname.c with the
names and the order of the original. The variables of numbers that the original keeps in a `char` are `signed char`
(the `char` of the Z8000 compiler is signed): the result does not depend on the `char` of the host (tested with
`-fsigned-char` and `-funsigned-char`).

## Tests

`make check` runs plzld on every case of tests/cases and compares the result; the format: tests/README.md. The cases
img_* of the image have their expected files from a model of the options (not from plzld) applied to the load module
of the original ld.

## Open

- the segmented loaders of WEGA (`sld`, `gld`);
- the objects of the Zilog format (`plzasmz8000 -z`, the assemblers of UDOS) as input;
- the image of the 8-bit objects: the order of the bytes of their words in the load module is not yet checked
  against a program of the 8-bit cross tools.
