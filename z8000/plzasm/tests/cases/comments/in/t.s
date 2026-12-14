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
  ! a comment !
  ld r5,#1 ! after !
  ld ! between ! r5,#2
  ld r5,! in ! #3
  ! over
  lines !
  ld r5,#'!' ! a string with ! !
  ld r5,#4 // to the end
  // alone
  ld r5,#5 / 2 // with a division
  !!
  ! ! nop
  ld r5,#6 !! nop
  ld r5,#7 ! // ! nop
  ld r5,#8 // ! nop
  ret
END tproc
END t
