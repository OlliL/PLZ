# ld: plzld, the loader

`plzld` binds the objects of `plzasmz8000` and `plzcgz8000` (and of other tools writing the same formats) into a
program: a load module (s.out), the plain memory image, Intel-Hex, or the parts of EPROMs. It reads the non-segmented
Z8000 objects in both formats, mixed as they come, and archives of them:

- s.out (magic E707, with separate code and data E711);
- the Zilog format (`plzasmz8000 -z`, `plzcgz8000`): its sections go by the end of their names (`_p` code, `_b` bss, any other
  data) into the areas of the program, in the order of the sections; zobj.c describes the records. What `$ABS`
  puts at absolute addresses stays there (in the code space, or for a data section with `-i` in the data space),
  relocated like the rest; it must not meet the program or another absolute part. Only the image formats (`-F bin`,
  `-F ihex`) can hold it.

    plzld -o prog crt0.o prog.o -L lib -l c              # a load module
    plzld -i -e start -o prog crt0.o a.t.out b.t.out     # PLZ/SYS modules as plzcgz8000 writes them
    plzld -F bin -o MON16 p.init.o p.term.o ...          # the image, from the lowest address the program writes
    plzld -F bin -W 0:0x3fff -Z 4096:2 -o MON16 ...      # 4 EPROMs of 4 KiB: MON16.0.0 MON16.0.1 MON16.1.0 MON16.1.1

## Command line

    plzld [-o file] [-e sym|addr] [-u sym] [-t addr] [-d addr] [-b addr] [-i] [-s]
          [-F aout|bin|ihex] [-W lo:hi] [-P byte] [-Z size[:lanes]] [-D] [-m map]
          [-L dir] [-l name] file ...

Numbers are written as in C (`0x4000`, `16384`). Files and `-l` are loaded in the order of the command line; the
other options may stand anywhere.

| Option | Meaning |
|---|---|
| `-o file` | the output (default `a.out`, `a.bin` with `-F bin`, `a.hex` with `-F ihex`) |
| `-e sym\|addr` | the entry point (default: the start of the code) |
| `-u sym` | enter sym as undefined, to take it from an archive |
| `-t addr` | the address of the code (default 0) |
| `-d addr` | the address of the data (default: behind the code; 0 with `-i`) |
| `-b addr` | the address of the bss (default: behind the data) |
| `-i` | separate code and data spaces (magic E711) |
| `-s` | no symbols in the load module |
| `-F aout\|bin\|ihex` | the format of the output (default `aout`) |
| `-W lo:hi` | the window lo to hi (both included) of the image; bytes outside are left out with a warning, addresses inside that nothing writes get the fill byte |
| `-P byte` | the fill byte (default `0xff`, the erased EPROM) |
| `-Z size[:lanes]` | split the image into files of size bytes; with n lanes the address mod n chooses the file (2: the even and the odd bytes of a 16-bit bus): `NAME.PART.LANE`, else `NAME.PART`; the Intel-Hex addresses start at 0 in each file |
| `-D` | the image of the data space (with `-i`) instead of the code space |
| `-m map` | write a map: the areas, the objects with their addresses, the symbols by address and by name |
| `-L dir` | a directory for `-l` (searched in the order given) |
| `-l name` | the archive `libname.a` from the `-L` directories |

## The link

- The code of all objects in the order of the command line, then their data, then their bss, then the commons (an
  undefined symbol with a size: the largest size of all objects); every part starts on an even address.
- `_etext`, `_edata` and `_end` are defined when a program uses them: the end of the code, of the data, of the bss.
- An archive gives the members that define a symbol undefined at that point; it is read again until no member is
  taken, so the order of its members does not matter. A common does not take a member. Members that are no objects
  (`__.SYMDEF`) are skipped.
- The two formats give the same program for the same source, with two differences in the symbols: s.out lists
  every external the source declares, the Zilog format only those it uses; an external variable has its size in
  s.out (so it is a common when nothing defines it) and none in the Zilog format (it must be defined).
- Errors: a symbol defined twice, an undefined symbol (with the object that uses it first), overlapping areas, a
  relocation of another object format. plzld then writes no output and exits with status 1. A program beyond
  64 KiB is an error too.

## The formats

- `aout`: the load module (s.out): header, segment table, image, the defined global symbols. An address set by
  `-t`, `-d` or `-b` goes into the segment table and must be a multiple of 0x100.
- `bin`: the bytes from the lowest to the highest address the program writes (or the window), gaps filled with
  the fill byte.
- `ihex`: Intel-Hex, data records of 16 bytes and the end record; without `-W` and `-Z` only the bytes the program
  writes.

## Not supported yet

- segmented objects (Z8001) and 8-bit objects (Z8, Z80);
- in the Zilog format: the high or low byte of an address and the records of segmented objects;
- a relocatable output (an object made from objects).

## Tests

`make check` runs plzld on every case of tests/ and compares the result; the format: tests/README.md.
