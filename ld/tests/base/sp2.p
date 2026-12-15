sp2 MODULE
TYPE
  PB ^BYTE
EXTERNAL
  text ARRAY [8 BYTE]
  odd BYTE
  a_long_procedure_name PROCEDURE (BYTE LONG) RETURNS (WORD)
GLOBAL
  shared ARRAY [4 WORD] := [1 2 ...]
  sink BYTE
  where PB := #text[1]

  outside_name PROCEDURE (w WORD p PB) RETURNS (r WORD)
  ENTRY
    sink := p^ + odd
    text[3] := sink
    where := #text[4]
    r := w + shared[3]
    IF r > 400 THEN r := a_long_procedure_name('b', LONG w) FI
  END outside_name
END sp2
