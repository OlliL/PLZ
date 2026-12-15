sm6 MODULE
$SEGMENTED
EXTERNAL
  _xd ARRAY [3 WORD]
GLOBAL
shrt PROCEDURE
ENTRY
  ld r1,|_xd+4|
  ld r6,|<<3>>%12|
  ret
END shrt
END sm6
