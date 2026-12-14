# z8000/plzasm/tests: the cases of `make check`

`make check` (check.sh, a POSIX shell script) runs plzasmz8000 on every case of `cases/` and compares the result with
the one the case expects. It needs nothing but the program and a shell.

## A case

One directory per case, `cases/NAME/`:

| File | Content |
|---|---|
| `args` | the arguments, one per line (without the name of the program), e.g. `-u`, `-l`, `-o`, `t.o`, `t.s` |
| `in/` | the input files: copied into an empty directory, the program runs there |
| `out/` | every file that is new or changed afterwards (the object, the listing, ...) with its expected contents |
| `stdout` | the expected standard output |
| `status` | the expected exit status (a decimal number and a new line) |

The standard error output must be empty. After the run every file of the directory must be in `out/` with the same
contents, or in `in/` unchanged; a file of `out/` that is missing, or any other file, is a difference.

`cases/SKIPPED` lists cases that were left out and why (one line each: the name, a colon, the reason).

## Where the cases come from

The expected results are those of the original program, `/bin/as` of WEGA (plzasm 1.6), on the cases of the corpus
of the P8000 project (github.com/OlliL/P8000, `WEGA/compare/as`), run under its Z8000 emulator, with the bugs of the original
that this program fixes taken out (the `fixed:` lines of those cases: the result the fixed program gives, made from
the original's result; ../README.md, "Bugs of the original fixed here"); they are written by a tool of that project
(`WEGA/host/tools/plzcases.py`). A case may as well be written by hand: a directory as above. Written by hand: `local_twice_*` (a LOCAL name declared
again in a later declaration: the original never ends there, so the corpus has no result of it; the expected result
is that of the shipped build of the P8000 project, which gives the same).
