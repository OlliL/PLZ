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
  var1 var2 var3 RECORD [x WORD y ARRAY [2 WORD]]
GLOBAL
tproc PROCEDURE
ENTRY
glab:
  ld r5,var3.y[1]
  ret
END tproc
END t
