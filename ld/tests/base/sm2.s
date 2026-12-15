sm2 MODULE
$SEGMENTED
EXTERNAL
  gw WORD
  buf LONG
GLOBAL
  tab ARRAY [4 WORD] := [1 2 3 4]
  cnt WORD := 0
GLOBAL
subr PROCEDURE
ENTRY
  ld r5,gw
  ldl rr6,buf
  ld tab,r5
  ret
END subr
GLOBAL
  back LONG := subr
END sm2
