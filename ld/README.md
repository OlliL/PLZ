# ld: plzld, the loader

`plzld` binds the objects of `plzasmz8000` and `plzcgz8000` (and of other tools writing the same formats) into a
program: a load module (s.out), the plain memory image, Intel-Hex, or the parts of EPROMs. It reads the objects of the
Z8000 in both formats, mixed as they come, and archives of them, non-segmented (Z8002) or segmented (Z8001, see
"Segmented programs"; the objects of one link are all of the same kind):

- s.out (non-segmented: magic E707, with separate code and data E711; segmented: E607, E611);
- the Zilog format (`plzasmz8000 -z`, `plzcgz8000`): its sections go by the end of their names (`_p` code, `_b` bss, any other
  data) into the areas of the program, in the order of the sections; zobj.c describes the records. What `$ABS`
  puts at absolute addresses stays there (in the code space, or for a data section with `-i` in the data space),
  relocated like the rest; it must not meet the program or another absolute part. Only the image formats (`-F bin`,
  `-F ihex`) can hold it. In a segmented object `$ABS` is an error: its record has an offset and no segment.

```
plzld -o prog crt0.o prog.o -L lib -l c              # a load module
plzld -i -e start -o prog crt0.o a.t.out b.t.out     # PLZ/SYS modules as plzcgz8000 writes them
plzld -F bin -o MON16 p.init.o p.term.o ...          # the image, from the lowest address the program writes
plzld -F bin -W 0:0x3fff -Z 4096:2 -o MON16 ...      # 4 EPROMs of 4 KiB: MON16.0.0 MON16.0.1 MON16.1.0 MON16.1.1
plzld -i -z -e start -o prog scrt0.o prog.o -L lib -l c   # a segmented program, the stack in segment 127
plzld -Mt2 -Md3:b0x1000 -F ihex -o rom.hex a.o b.o   # the code in segment 2, the data in segment 3 from 0x1000 on
```

## Command line

    plzld [-o file] [-e sym|addr] [-u sym] [-t addr] [-d addr] [-b addr] [-i] [-s]
          [-F aout|bin|ihex] [-W lo:hi] [-P byte] [-Z size[:lanes]] [-D] [-m map]
          [-L dir] [-l name] [-Ns] file ...
          segmented: [-M[t|d|b]seg[:t|:b addr] [+ file ... +]] [-Msseg] [-Rseg] [-z] [-S seg]

Numbers are written as in C (`0x4000`, `16384`). Files and `-l` are loaded in the order of the command line; the
other options may stand anywhere.

| Option | Meaning |
|---|---|
| `-o file` | the output (default `a.out`, `a.bin` with `-F bin`, `a.hex` with `-F ihex`) |
| `-e sym\|addr` | the entry point (default: the start of the code); of a segmented program also `seg:addr` (`-e 3:0x100`) |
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
| `-l name` | the archive `libname.a` from the `-L` directories; behind a segmented object `slibname.a` |
| `-Ns` | only the first 8 characters of a name count (for objects of tools that cut their names); before the files |

Only for segmented programs (a segment number is decimal, 0 to 127):

| Option | Meaning |
|---|---|
| `-Mseg` | the files behind this option go to segment seg, with `-i` the code to seg and the data and bss to seg + 1 |
| `-Mtseg` `-Mdseg` `-Mbseg` | the same for their code, their data, their bss alone |
| `-M...:b addr` | in addition the lowest address of the area (or of the whole segment) in that segment (no multiple of 0x100: rounded down, with a warning) |
| `-M...:t addr` | the same with the top address: the area ends at addr or below |
| `-M... + file ... +` | only for the files named between the two `+` (the files are given again as usual) |
| `-Msseg` | the number of the stack segment |
| `-z` | the stack segment is 127 |
| `-Rseg` | segment seg is reserved: nothing is placed there |
| `-S seg` | `-F bin`, `-F ihex`: the image of this segment alone |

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

## Segmented programs

- The code of all objects goes to segment 0, data and bss behind it; with `-i` data and bss to segment 1. `-M` gives other
  segments, `-t`, `-d`, `-b` an address in the default ones. The layout is that of `sld`, the loader of WEGA for the
  Z8001, and the options `-M`, `-Ms`, `-R`, `-z` have its syntax.
- The code, data and bss of one object (of one section, if it has several) stay together, at most 0xFFFE bytes each. What
  does not fit into a segment any more goes to another one, which gets the lowest free number.
- The last area of a segment is filled up with zeros to a multiple of 0x100.
- Areas whose addresses overlap (`-Mt2:b0 -Md2:b0`) make an overlay: a warning, and two entries with the same number in
  the segment table (magic E605).
- `_stkseg` is the segment of the stack: the number of `-Ms` or `-z`; else, when the program uses the name, the segment
  of the program if it has only one, or a free one. The PLZ/SYS modules of `plzcgz8000` use it (section `LOCAL_STACK`). `_etext`, `_edata` and `_end` are the ends of the last
  segment with code, data, bss.
- An external used as a short address (`|name|`) must lie below 0x100 in its segment, else it is an error.
- The differences to `sld`: plzld does not mix segmented and non-segmented objects, and it does not have these errors:
  the addresses of `-M` missing in `_etext`, `_edata`, `_end` or these 0 after an overflow; other segment numbers than
  `-M` gives, or 255, after an overflow; a wrong offset in the short address of an external, segment 0 in a short address
  written out (`|<<3>>%12|`).

## The formats

- `aout`: the load module (s.out): header, segment table, image, the defined global symbols. An address set by
  `-t`, `-d` or `-b` goes into the segment table and must be a multiple of 0x100. Of a segmented program: an entry per
  segment, also for reserved segments and the one of the stack (with `-z` a flag in the header instead).
- `bin`: the bytes from the lowest to the highest address the program writes (or the window), gaps filled with
  the fill byte.
- `ihex`: Intel-Hex, data records of 16 bytes and the end record; without `-W` and `-Z` only the bytes the program
  writes; from 64 KiB on with extended linear address records (type 04).
- The images of a segmented program have each byte at segment * 0x10000 + offset (`-W` takes these addresses), with `-S`
  only one segment at its offsets. An overlay has no image.

## Not supported yet

- 8-bit objects (Z8, Z80);
- in the Zilog format: the high or low byte of an address, and `$ABS` in segmented objects;
- a relocatable output (an object made from objects).

## Tests

`make check` runs plzld on every case of tests/ and compares the result; the format: tests/README.md.
