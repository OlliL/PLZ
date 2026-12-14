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
EXTERNAL
  var1 var2 var3 ARRAY [3 LONG]
GLOBAL
tproc PROCEDURE
ENTRY
glab:
  ldl rr4,var3[1]
  ret
END tproc
END t
