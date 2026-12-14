# ld/tests: the cases of `make check`

`make check` (check.sh, a POSIX shell script) runs plzld on every case of `cases/` and compares the result with the
one the case expects. It needs nothing but the program and a shell.

## The files

| Path | Content |
|---|---|
| `base/` | the input of every case: objects (`*.o`), archives (`*.a`, some with a table of contents `__.SYMDEF`), their C sources; copied into an empty directory, the program runs there |
| `root/` | the file tree of the target system the cases name: `/lib/crt0.o`, `/lib/libc.a` (the library of `-lc`); plzld finds an absolute name that does not exist on the host below `$PLZLD_ROOT`, check.sh sets it to a copy of `root/` |
| `cases/NAME/args` | the arguments, one per line (without the name of the program) |
| `cases/NAME/out/` | every file that is new or changed afterwards (the output, `t` in most cases) with its expected contents |
| `cases/NAME/stdout` | the expected standard output |
| `cases/NAME/stderr` | the expected standard error (the messages of the loader); missing: it must be empty |
| `cases/NAME/status` | the expected exit status (a decimal number and a new line) |

After the run every file of the directory must be in `out/` with the same contents, or in `base/` unchanged; a file
of `out/` that is missing, or any other file, is a difference. Every file of `base/` and `root/` gets the time
1980-01-01 00:00 before the run: the loader compares the time of an archive with the one in its table of contents.

## Where the cases come from

The expected results are those of the original program, `/bin/ld` of WEGA, on the cases of the corpus of the P8000
project (github.com/OlliL/P8000, `WEGA/compare/ld`: fixed command lines and random ones), run under its Z8000
emulator; `base/` was made there by the original tools (cc, ar, ranlib), `root/` holds files of the WEGA system.
They are written by a tool of that project (`WEGA/host/tools/plzldcases.py`). The cases `img_*` test the image of
plzld (`-F`, `-W`, `-P`, `-Z`, `-D`), which the original does not have: their expected files are made by a model of
those options in that tool from the load module the original wrote, not by plzld.
