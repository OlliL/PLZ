t MODULE
CONSTANT
  K := 7
  KC := 'A'
  KN := -3
TYPE
  TW WORD
  TB BYTE
  REC RECORD [a b BYTE w WORD l LONG]
  ARR ARRAY [4 WORD]
GLOBAL
  other WORD
  glab LABEL
INTERNAL
  var1 ARRAY [3 REC] := [[1 2 3 4] [5 6 7 8] [9 10 11 12]]
GLOBAL
tproc PROCEDURE
ENTRY
glab:
  ld r5,var1[1].w
  ret
END tproc
END t
