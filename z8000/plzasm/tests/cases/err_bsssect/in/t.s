t MODULE
CONSTANT
  K := 7
TYPE
  REC RECORD [a b BYTE w WORD]
EXTERNAL
  ext WORD
GLOBAL
  wv WORD
  arr ARRAY [4 WORD]
  arr2 ARRAY [2 3 BYTE]
  rec REC
GLOBAL
tproc PROCEDURE
ENTRY
  $SECTION d_b
  nop
  wval 1
  bval 1
  $SECTION d_B
  lval 1
  ld r5,#1
  ret
END tproc
END t
