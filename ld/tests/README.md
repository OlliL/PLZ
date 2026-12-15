# ld/tests: the cases of `make check`

`make check` (check.sh, a POSIX shell script) runs plzld on every case of `cases/` and compares the result with the
one the case expects. It needs nothing but the program and a shell.

## The files

| Path | Content |
|---|---|
| `base/` | the input of every case: objects (`*.o` s.out, `*.z` the Zilog format), archives (`*.a`), the C and PLZ/ASM sources of the objects; copied into an empty directory, the program runs there |
| `cases/NAME/args` | the arguments, one per line (without the name of the program) |
| `cases/NAME/out/` | every file that is new or changed afterwards (the output, `t` in most cases) with its expected contents |
| `cases/NAME/stdout` | the expected standard output |
| `cases/NAME/stderr` | the expected standard error; missing: it must be empty |
| `cases/NAME/status` | the expected exit status (a decimal number and a new line) |

After the run every file of the directory must be in `out/` with the same contents, or in `base/` unchanged; a file
of `out/` that is missing, or any other file, is a difference.

## Where the expected results come from

Not from plzld: a link of the cases is made by an independent loader of the same objects (`ld` of WEGA, for segmented objects `sld`, under a Z8000
emulator, in the P8000 project, github.com/OlliL/P8000, `WEGA/host/tools/plzldcases.py`). Its load module is
reduced to what plzld writes (the code and data without padding, only the defined global symbols); the image
cases (`-F`, `-W`, `-P`, `-Z`, `-D`) apply a model of those options to that load module. The cases `z*` give plzld
the objects of the Zilog format and the original ld the s.out objects of the same sources (`zm*`: both formats
mixed). The cases `err_*` have hand-written messages, the cases `zabs_*` (`$ABS`, which no original links)
hand-written files, checked against the listing of the module; the maps (`map_abs`, `smap`) and the short addresses sld
gets wrong (`ssh_*`) are checked by reading, too.

The segmented cases: `sc_*`, `so_*`, `sl_*`, `sg_*`, `sabs_*`, `spsec_*`, `sbig_*` objects of C and assembler, `sz*` PLZ/ASM,
`sp_*`, `spm_*`, `sps_*` PLZ/SYS. They avoid the links where `sld` has an error (ld/README.md, "Segmented programs").
