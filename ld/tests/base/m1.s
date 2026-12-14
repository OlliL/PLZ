m1 MODULE
EXTERNAL
  subr PROCEDURE
  tab ARRAY [4 WORD]
  cnt WORD
GLOBAL
  gw WORD := 5
  ptr WORD := gw
  lp LONG := 70000
INTERNAL
  msg ARRAY [5 BYTE] := 'hallo'
  odd BYTE := 7
GLOBAL
main PROCEDURE
ENTRY
  ld r0,gw
  ld r1,#msg
  ld r2,tab+4
  ld r3,#tab+6
  inc cnt,#1
  call subr
  call helper
  ret
END main
$SECTION m1x_p
INTERNAL
helper PROCEDURE
ENTRY
  ld r4,#main
  ld buf,r4
  ret
END helper
$SECTION m1b_b
GLOBAL
  buf WORD
  big ARRAY [9 BYTE]
END m1
