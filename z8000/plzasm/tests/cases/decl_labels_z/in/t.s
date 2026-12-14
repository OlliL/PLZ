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
  l1 l2 LABEL
GLOBAL
tproc PROCEDURE
ENTRY
glab:
  jp l1
l1:
  jr l2
l2:
  ret
END tproc
END t
