# z8000/plzcg/tests: the cases of `make check`

`make check` (check.sh, a POSIX shell script) runs plzcgz8000 on every case of `cases/` and compares the result with the one
the case expects. It needs nothing but the program and a shell.

## A case

One directory per case, `cases/NAME/`:

| File | Content |
|---|---|
| `args` | the arguments, one per line (without the name of the program) |
| `in/` | the input files: copied into an empty directory, the program runs there |
| `out/` | every file that is new or changed afterwards (the object, the listing) with its expected contents |
| `stdout` | the expected standard output |
| `status` | the expected exit status |

The date in the head of a listing is that of SOURCE_DATE_EPOCH=0 (check.sh sets it). The standard error output must be empty, and no other file may be new or changed.

## Where the cases come from

The Z code files (`t.z`) are what the original compiler, `/usr/bin/plzsys` of WEGA, makes of the modules of the corpus of
the P8000 project (github.com/OlliL/P8000, `WEGA/compare/plzsys`), for the Z8002 and the Z8001. The expected result is
that of the original code generator, `/usr/bin/plzcg` of WEGA (2.3) with its passes, under the Z8000 emulator of the
project; only the date of the listing is replaced.

`cases/OWN` lists the cases whose result is that of this program, with the reason: `abort`, the program gives up (a table
is full); the object file is empty then, while the original leaves the part it has written.

They are written by `WEGA/host/tools/plzsyscases.py cg` of that project.
