m2 MODULE
EXTERNAL
  gw WORD
  buf WORD
GLOBAL
  tab ARRAY [4 WORD] := [1 2 3 4]
  cnt WORD := 0
GLOBAL
subr PROCEDURE
ENTRY
  ld r5,gw
  ld r6,buf
  ld tab,r5
  ret
END subr
GLOBAL
  back WORD := subr
END m2
