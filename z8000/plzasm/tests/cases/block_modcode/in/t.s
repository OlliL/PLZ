t MODULE
GLOBAL
  wv WORD
$CODE
lab1: ld r5,#1
  jp lab1
  ld r5,wv
$SECTION cs
  nop
$CODE
  nop
$DATA
  w2 WORD := 3
$CODE
  ret
$DATA
GLOBAL
pp1 PROCEDURE
ENTRY
  call lab1
  ret
END pp1
END t
