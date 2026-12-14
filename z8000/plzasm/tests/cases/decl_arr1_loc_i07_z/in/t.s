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
GLOBAL
tproc PROCEDURE
LOCAL
  var1 ARRAY [4 WORD] := [K KN KC glab]
ENTRY
glab:
  ld r5,var1[2]
  ret
END tproc
END t
