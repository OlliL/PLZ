sp3 MODULE
GLOBAL
  total WORD
  far PROCEDURE (p ^WORD) RETURNS (r WORD)
  ENTRY
    r := p^
  END far
  sum PROCEDURE (a WORD p ^WORD) RETURNS (r WORD)
  LOCAL
    x ARRAY [4 WORD]
    i WORD
  ENTRY
    i := 0
    DO
      IF i = 4 THEN EXIT FI
      x[i] := a + i
      i += 1
    OD
    p^ := x[2]
    r := far(#x[1]) + total
  END sum
END sp3
