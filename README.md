# PLZ

PLZ (Programming Language Zilog) for the host, written in C99: it builds with gcc and clang and behaves the same with
both. PLZ is the family of Zilog languages of the late 1970s and early 1980s:

- PLZ/ASM, the structured assembly language of the Zilog processors (assembler instructions plus declarations, data
  types, IF, CASE, DO/OD, procedures, modules);
- PLZ/SYS, the systems programming language (a compiler front end, a code generator per processor).

The programs reproduce the tools of WEGA, the UNIX of the P8000 (a copy of Zilog's ZEUS): given the same input they
write the same object file, listing, messages and exit status as the originals. Their sources are the reconstructed
sources of those tools (the P8000 project, `WEGA/src/cmd/plz`), ported module by module, procedure by procedure; the
names of modules and procedures are kept so that each piece of C can be traced back to its original.

## Layout

One directory per processor family, one per tool below it:

```
z8000/plzasm/   PLZ/ASM for the Z8000 (Z8001, Z8002): plzasmz8000, the WEGA /bin/as (plzasm 1.6)
```

Planned: PLZ/SYS for the Z8000, then other processors (Z8, Z80). What the tools share across processors (the PLZ
language part: scanner, expressions, declarations, structured statements, symbol table) moves to a directory of its
own when the second processor comes; until then it is kept apart by file inside `z8000/plzasm`.

Each program carries the name of its processor (`plzasmz8000`, later e.g. `plzasmz8`), so the programs for several
processors can be installed side by side.

## Building

    make                 # every tool, with cc
    make CC=gcc          # or CC=clang
    make check           # every tool against the expected results of its tests
    make clean

## Testing

`make check` runs each tool on the cases of its `tests/cases` (input files, arguments, the expected standard output,
exit status and output files) and needs nothing but a shell: no emulator, no WEGA. The cases are made from the corpus
of the P8000 project by `tests/mkcases.py`, which runs the original WEGA tool under the Z8000 emulator.

The acceptance test is the corpus of the P8000 project (`WEGA/compare/as`): the original WEGA tools under the Z8000
emulator against the programs of this repository on every case, comparing object, listing, intermediate file, stdout,
stderr and exit status.
