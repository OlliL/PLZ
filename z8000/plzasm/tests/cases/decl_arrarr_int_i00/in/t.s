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
  var1 ARRAY [2 ARRAY [3 BYTE]] := [[1 2 3] [4 5 6]]
GLOBAL
tproc PROCEDURE
ENTRY
glab:
  ldb rl5,var1[1][2]
  ret
END tproc
END t
