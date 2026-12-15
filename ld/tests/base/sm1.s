sm1 MODULE
$SEGMENTED
EXTERNAL
  subr PROCEDURE
  tab ARRAY [4 WORD]
  cnt WORD
GLOBAL
  gw WORD := 5
  ptr LONG := gw
  far LONG := tab+2
INTERNAL
  msg ARRAY [5 BYTE] := 'hallo'
  odd BYTE := 7
GLOBAL
main PROCEDURE
ENTRY
  ld r0,gw
  ld r0,|gw|
  ldl rr2,#msg
  ld r1,tab+4
  ld r4,#SEG gw
  ld r5,#OFFSET msg
  ld r4,#SEG tab
  ld r5,#OFFSET tab+6
  ld r6,<<3>>%1234
  inc cnt,#1
  WVAL OFFSET gw
  call subr
  call helper
  jp main
  ret
END main
$SECTION sm1x_p
INTERNAL
helper PROCEDURE
ENTRY
  ldl rr4,#main
  ldl buf,rr4
  ret
END helper
$SECTION sm1b_b
GLOBAL
  buf LONG
  big ARRAY [9 BYTE]
END sm1
