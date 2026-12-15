m MODULE
EXTERNAL
  f3 PROCEDURE RETURNS (WORD BYTE LONG)
  f1 PROCEDURE (WORD)
GLOBAL
  w v WORD
  b BYTE
  l j LONG
  p PROCEDURE
  ENTRY
    l := (((((((((1 + 2) + 3) + 4) + 5) + l) + 6) + 7) + 8) + 9)
  END p
END m
