# PLZ

Cross tools for PLZ, the Programming Language Zilog, to build programs for Zilog processors on a present-day POSIX
system (tested on Linux with gcc and clang).

PLZ is the language family Zilog used for its microprocessors around 1980:

- **PLZ/ASM**, a structured assembly language: the machine instructions plus declarations, data types, records and
  arrays, IF/CASE, DO/OD loops, procedures and modules;
- **PLZ/SYS**, a systems programming language (a compiler front end and a code generator per processor).

The tools are written in plain C99 and build with gcc and clang alike. The assembler takes the language and the
object formats of Zilog's PLZ tools; the loader turns its objects into load modules, memory images, Intel-Hex or
EPROM parts.

## The tools

| Program | Directory | What it is |
|---|---|---|
| `plzasmz8000` | `z8000/plzasm` | the PLZ/ASM assembler for the Z8000 (Z8001, Z8002): s.out objects, segmented or not, or Zilog objects with `-z` |
| `plzld` | `ld` | the loader: binds the objects of the non-segmented Z8000 (s.out or the Zilog format) into a load module, a memory image, Intel-Hex or EPROM parts |

Planned: PLZ/SYS for the Z8000, then the tools for other Zilog processors (Z8, Z80). A program for one processor
carries its name, so the tools for several processors can be installed side by side; a tool for every processor
(the loader) has none.

## The languages

- [doc/plz.md](doc/plz.md): the kernel the members share: lexical rules, modules and declaration classes, constants,
  types, variables and initial values, procedures, IF, CASE, DO, EXIT, REPEAT.
- [doc/plzasm.md](doc/plzasm.md): PLZ/ASM for the Z8000: statements, operands, expressions, sections and directives,
  the instructions.
- doc/plzsys.md (to come): PLZ/SYS.

German versions beside them: [doc/plz.de.md](doc/plz.de.md), [doc/plzasm.de.md](doc/plzasm.de.md).

## Building

You need a C99 compiler, make and a POSIX system.

    make                 # every tool (with cc)
    make CC=clang        # or another compiler
    make check           # every tool against its test cases
    make clean

## Using

    z8000/plzasm/plzasmz8000 prog.s -l          # prog.s -> a.out, the listing prog.l
    z8000/plzasm/plzasmz8000 prog.s -u -o prog.o
    ld/plzld -o prog a.o b.o                    # binds a.o and b.o into the load module prog
    ld/plzld -F ihex -o prog.hex a.o b.o        # the same as Intel-Hex

The README of each tool lists its options; doc/ describes the languages (above).

## Tests

`make check` runs every tool on the cases in its `tests/cases`: input files and arguments, and the expected
standard output, exit status and output files (the README of the tests of each tool says where they come from). It needs nothing but a shell; the format of a case is
described in the `tests/README.md` of the tool.

## Origin

The assembler is ported from the PLZ/ASM assembler of ZEUS, Zilog's UNIX for the Z8000, in the version of WEGA
(the operating system of the P8000), as the P8000 project reconstructed its source (github.com/OlliL/P8000). It
writes the same objects as that program, so it can also serve to build the PLZ/ASM sources of that system; its
README lists the bugs it fixes. The loader is written for this repository.

## Layout

One directory per processor family, one per tool below it; a tool for every processor at the top:

```
z8000/plzasm/   PLZ/ASM for the Z8000
ld/             the loader
```

What the tools share across processors (the PLZ language: scanner, expressions, declarations, structured
statements, symbol table) gets a directory of its own when the tools for a second processor come.
