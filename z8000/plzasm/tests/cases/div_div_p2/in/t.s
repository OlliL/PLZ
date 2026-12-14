t MODULE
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
  ldl rr4,#(0 / -5)
  ldl rr4,#(0 / %FFFFFFFF)
  ldl rr4,#(0 / %FFFFFFFE)
  ldl rr4,#(0 / %80000000)
  ldl rr4,#(0 / %80000001)
  ldl rr4,#(0 / KN)
  ldl rr4,#(0 / 3)
  ldl rr4,#(0 / 0)
  ldl rr4,#(1 / -5)
  ldl rr4,#(1 / %FFFFFFFF)
  ldl rr4,#(1 / %FFFFFFFE)
  ldl rr4,#(1 / %80000000)
  ldl rr4,#(1 / %80000001)
  ldl rr4,#(1 / KN)
  ldl rr4,#(1 / 3)
  ldl rr4,#(1 / 0)
  ldl rr4,#(5 / -5)
  ldl rr4,#(5 / %FFFFFFFF)
  ldl rr4,#(5 / %FFFFFFFE)
  ldl rr4,#(5 / %80000000)
  ldl rr4,#(5 / %80000001)
  ldl rr4,#(5 / KN)
  ldl rr4,#(5 / 3)
  ldl rr4,#(5 / 0)
  ldl rr4,#(-5 / -5)
  ldl rr4,#(-5 / %FFFFFFFF)
  ldl rr4,#(-5 / %FFFFFFFE)
  ldl rr4,#(-5 / %80000000)
  ldl rr4,#(-5 / %80000001)
  ldl rr4,#(-5 / KN)
  ldl rr4,#(-5 / 3)
  ldl rr4,#(-5 / 0)
  ldl rr4,#(%7FFFFFFF / -5)
  ldl rr4,#(%7FFFFFFF / %FFFFFFFF)
  ldl rr4,#(%7FFFFFFF / %FFFFFFFE)
  ldl rr4,#(%7FFFFFFF / %80000000)
  ldl rr4,#(%7FFFFFFF / %80000001)
  ldl rr4,#(%7FFFFFFF / KN)
  ldl rr4,#(%7FFFFFFF / 3)
  ldl rr4,#(%7FFFFFFF / 0)
  ldl rr4,#(%80000000 / -5)
  ldl rr4,#(%80000000 / %FFFFFFFF)
  ldl rr4,#(%80000000 / %FFFFFFFE)
  ldl rr4,#(%80000000 / %80000000)
  ldl rr4,#(%80000000 / %80000001)
  ldl rr4,#(%80000000 / KN)
  ldl rr4,#(%80000000 / 3)
  ldl rr4,#(%80000000 / 0)
  ldl rr4,#(%FFFFFFFE / -5)
  ldl rr4,#(%FFFFFFFE / %FFFFFFFF)
  ldl rr4,#(%FFFFFFFE / %FFFFFFFE)
  ldl rr4,#(%FFFFFFFE / %80000000)
  ldl rr4,#(%FFFFFFFE / %80000001)
  ldl rr4,#(%FFFFFFFE / KN)
  ldl rr4,#(%FFFFFFFE / 3)
  ldl rr4,#(%FFFFFFFE / 0)
  ldl rr4,#(%FFFFFFFF / -5)
  ldl rr4,#(%FFFFFFFF / %FFFFFFFF)
  ldl rr4,#(%FFFFFFFF / %FFFFFFFE)
  ldl rr4,#(%FFFFFFFF / %80000000)
  ldl rr4,#(%FFFFFFFF / %80000001)
  ldl rr4,#(%FFFFFFFF / KN)
  ldl rr4,#(%FFFFFFFF / 3)
  ldl rr4,#(%FFFFFFFF / 0)
  ldl rr4,#(K / -5)
  ldl rr4,#(K / %FFFFFFFF)
  ldl rr4,#(K / %FFFFFFFE)
  ldl rr4,#(K / %80000000)
  ldl rr4,#(K / %80000001)
  ldl rr4,#(K / KN)
  ldl rr4,#(K / 3)
  ldl rr4,#(K / 0)
fwd:
  ret
END tproc
END t
