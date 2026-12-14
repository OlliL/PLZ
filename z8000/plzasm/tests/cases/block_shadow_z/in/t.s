t MODULE
CONSTANT
  kc := 5
GLOBAL
  gw WORD
  ga ARRAY [2 WORD]
q1 PROCEDURE
ENTRY
  ret
END q1
pp1 PROCEDURE
LOCAL
  gw BYTE
  q1 WORD
  ga LONG
  kc WORD
  pp1 WORD
ENTRY
  ld r5,gw
  ld r5,q1
  ldl rr4,ga
  ld r5,kc
  ret
END pp1
pp2 PROCEDURE
ENTRY
  ld r5,gw
  call q1
  ret
END pp2
END t
