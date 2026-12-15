sp1 MODULE
TYPE
  PB ^BYTE
  R RECORD [a BYTE b WORD p ^BYTE]
EXTERNAL
  outside_name PROCEDURE (WORD PB) RETURNS (WORD)
  shared ARRAY [4 WORD]
  subr PROCEDURE
GLOBAL
  text ARRAY [* BYTE] := 'hello%R'
  tp PB := #text[2]
  names ARRAY [3 PB] := [#'in' #'out' NIL]
  odd BYTE := 7
  lv LONG := 70
  rec ARRAY [2 R] := [[1 2 #text[0]] [3 4 #odd]]
INTERNAL
  hidden WORD := 9
  area ARRAY [40 BYTE]
  sp ^WORD := #shared[1]

  pick PROCEDURE (w WORD) RETURNS (v WORD)
  ENTRY
    IF w
    CASE 1 4 THEN v := shared[w]
    CASE 2 THEN v := hidden
    CASE 1000 THEN v := rec[1].b
    ELSE v := SIZEOF R
    FI
  END pick

GLOBAL
  a_long_procedure_name PROCEDURE (b BYTE l LONG) RETURNS (v WORD)
  LOCAL
    i WORD
  ENTRY
    i := 0
    DO
      IF i = 3 THEN EXIT FI
      area[i + 5] := text[i]
      shared[2] += pick(i)
      i += 1
    OD
    IF b
    CASE 'a' THEN lv := l
    CASE 'b' THEN lv := l * 3
    FI
    IF l
    CASE 1 2 THEN hidden := 1
    CASE 70 THEN hidden := 2
    FI
    v := outside_name(hidden, #area[3])
    subr
  END a_long_procedure_name
END sp1
