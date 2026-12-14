# PLZ

Cross tools for PLZ, the Programming Language Zilog, to build programs for Zilog processors on a present-day POSIX
system (tested on Linux with gcc and clang).

PLZ is the language family Zilog used for its microprocessors around 1980:

- **PLZ/ASM**, a structured assembly language: the machine instructions plus declarations, data types, records and
  arrays, IF/CASE, DO/OD loops, procedures and modules;
- **PLZ/SYS**, a systems programming language (a compiler front end and a code generator per processor).

The tools here are faithful reimplementations of the PLZ tools of ZEUS, Zilog's UNIX for the Z8000, in the version
of WEGA, the operating system of the P8000 computer. For the same input they write the same object file, listing,
messages and exit status as the original programs, except where a bug of the original is fixed (the README of
each tool lists them). They are written in plain C99 and build with gcc and clang alike.

## The tools

| Program | Directory | What it is |
|---|---|---|
| `plzasmz8000` | `z8000/plzasm` | the PLZ/ASM assembler for the Z8000 (Z8001, Z8002), `as` of WEGA (plzasm 1.6): a.out objects of WEGA/ZEUS, segmented or not, or zobj with `-z` |
| `plzld` | `ld` | the loader, `ld` of WEGA: binds the objects of the non-segmented Z8000 and of the 8-bit processors into a load module |

Planned: PLZ/SYS for the Z8000, then the tools for other Zilog processors (Z8, Z80). A program for one processor
carries its name, so the tools for several processors can be installed side by side; a tool for every processor
(the loader) has none.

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

The command line, the options and the source language are those of the original; the README of each tool lists the
options, the Zilog manuals describe the language (Z8000 PLZ/ASM Assembly Language Programming Manual).

## Tests

`make check` runs every tool on the cases in its `tests/cases`: input files and arguments, and the standard output,
exit status and output files the original program gave for them. It needs nothing but a shell; the format of a case is
described in the `tests/README.md` of the tool.

## Origin

The tools are ported from the sources of the WEGA programs as the P8000 project reconstructed them
(github.com/OlliL/P8000), byte-identical to the original binaries, module by module and procedure by procedure.
The names of the modules and procedures are kept, so every part of the C code can be traced to its original. The
README of each tool says which bugs of the original it fixes.

## Layout

One directory per processor family, one per tool below it; a tool for every processor at the top:

```
z8000/plzasm/   PLZ/ASM for the Z8000
ld/             the loader
```

What the tools share across processors (the PLZ language: scanner, expressions, declarations, structured
statements, symbol table) gets a directory of its own when the tools for a second processor come.
