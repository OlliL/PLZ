# sys/tests: the cases of `make check`

`make check` (check.sh, a POSIX shell script) runs plzsys on every case of `cases/` and compares the result with the one
the case expects. It needs nothing but the program and a shell.

## A case

One directory per case, `cases/NAME/`:

| File | Content |
|---|---|
| `args` | the arguments, one per line (without the name of the program) |
| `in/` | the input files: copied into an empty directory, the program runs there |
| `out/` | every file that is new or changed afterwards (the Z code, the listing, the errors) with its expected contents |
| `stdout` | the expected standard output |
| `status` | the expected exit status |

The standard error output must be empty, and no other file may be new or changed.

## Where the cases come from

The modules are those of the corpus of the P8000 project (github.com/OlliL/P8000, `WEGA/compare/plzsys`): generated ones
for every operator and type, the statements, declarations, errors and limits, and the PLZ/SYS sources of that project.
The expected result is that of the original program, `/usr/bin/plzsys` of WEGA (plzsys 4.2), under the Z8000 emulator of
the project. Where this program gives another result on purpose (../README.md, "Bugs of the original fixed here"), the
expected result is its own; `cases/OWN` lists these cases with the reason:

- `column`: the module has errors. The original reports only the first one of a line and puts its mark into column 255.
  The tool that writes the cases checks that the exit status and the first wrong line are the same and that every line
  with an error in the original has one here;
- `plus`: a `+` before a variable;
- `select`: IF with CASE and an array as the selector.

They are written by `WEGA/host/tools/plzsyscases.py sys` of that project.
