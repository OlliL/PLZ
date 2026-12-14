t MODULE
$SEGMENTED
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
GLOBAL
tproc PROCEDURE
ENTRY
back:
  ld r5,#|SEG back|
  ld r5,#|OFFSET back|
  ld r5,#|back|
  ldb rl5,#|SEG back|
  ldb rl5,#|OFFSET back|
  ld r5,#OFFSET back
  ldb rl5,#OFFSET back
  ldl rr4,#|back|
  ld r5,|back|(r3)
  wval OFFSET back
  bval SEG back
  ld r5,#|SEG fwd|
  ld r5,#|OFFSET fwd|
  ld r5,#|fwd|
  ldb rl5,#|SEG fwd|
  ldb rl5,#|OFFSET fwd|
  ld r5,#OFFSET fwd
  ldb rl5,#OFFSET fwd
  ldl rr4,#|fwd|
  ld r5,|fwd|(r3)
  wval OFFSET fwd
  bval SEG fwd
  ld r5,#|SEG xdat|
  ld r5,#|OFFSET xdat|
  ld r5,#|xdat|
  ldb rl5,#|SEG xdat|
  ldb rl5,#|OFFSET xdat|
  ld r5,#OFFSET xdat
  ldb rl5,#OFFSET xdat
  ldl rr4,#|xdat|
  ld r5,|xdat|(r3)
  wval OFFSET xdat
  bval SEG xdat
  ld r5,#|SEG other|
  ld r5,#|OFFSET other|
  ld r5,#|other|
  ldb rl5,#|SEG other|
  ldb rl5,#|OFFSET other|
  ld r5,#OFFSET other
  ldb rl5,#OFFSET other
  ldl rr4,#|other|
  ld r5,|other|(r3)
  wval OFFSET other
  bval SEG other
  ld r5,#|SEG (fwd - back)|
  ld r5,#|OFFSET (fwd - back)|
  ld r5,#|(fwd - back)|
  ldb rl5,#|SEG (fwd - back)|
  ldb rl5,#|OFFSET (fwd - back)|
  ld r5,#OFFSET (fwd - back)
  ldb rl5,#OFFSET (fwd - back)
  ldl rr4,#|(fwd - back)|
  ld r5,|(fwd - back)|(r3)
  wval OFFSET (fwd - back)
  bval SEG (fwd - back)
  ld r5,#|SEG 5|
  ld r5,#|OFFSET 5|
  ld r5,#|5|
  ldb rl5,#|SEG 5|
  ldb rl5,#|OFFSET 5|
  ld r5,#OFFSET 5
  ldb rl5,#OFFSET 5
  ldl rr4,#|5|
  ld r5,|5|(r3)
  wval OFFSET 5
  bval SEG 5
  ld r5,#|SEG %123456|
  ld r5,#|OFFSET %123456|
  ld r5,#|%123456|
  ldb rl5,#|SEG %123456|
  ldb rl5,#|OFFSET %123456|
  ld r5,#OFFSET %123456
  ldb rl5,#OFFSET %123456
  ldl rr4,#|%123456|
  ld r5,|%123456|(r3)
  wval OFFSET %123456
  bval SEG %123456
fwd:
  ret
END tproc
END t
