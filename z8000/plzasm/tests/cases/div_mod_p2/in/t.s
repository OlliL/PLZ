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
  ldl rr4,#(0 MOD -5)
  ldl rr4,#(0 MOD %FFFFFFFF)
  ldl rr4,#(0 MOD %FFFFFFFE)
  ldl rr4,#(0 MOD %80000000)
  ldl rr4,#(0 MOD %80000001)
  ldl rr4,#(0 MOD KN)
  ldl rr4,#(0 MOD 3)
  ldl rr4,#(0 MOD 0)
  ldl rr4,#(1 MOD -5)
  ldl rr4,#(1 MOD %FFFFFFFF)
  ldl rr4,#(1 MOD %FFFFFFFE)
  ldl rr4,#(1 MOD %80000000)
  ldl rr4,#(1 MOD %80000001)
  ldl rr4,#(1 MOD KN)
  ldl rr4,#(1 MOD 3)
  ldl rr4,#(1 MOD 0)
  ldl rr4,#(5 MOD -5)
  ldl rr4,#(5 MOD %FFFFFFFF)
  ldl rr4,#(5 MOD %FFFFFFFE)
  ldl rr4,#(5 MOD %80000000)
  ldl rr4,#(5 MOD %80000001)
  ldl rr4,#(5 MOD KN)
  ldl rr4,#(5 MOD 3)
  ldl rr4,#(5 MOD 0)
  ldl rr4,#(-5 MOD -5)
  ldl rr4,#(-5 MOD %FFFFFFFF)
  ldl rr4,#(-5 MOD %FFFFFFFE)
  ldl rr4,#(-5 MOD %80000000)
  ldl rr4,#(-5 MOD %80000001)
  ldl rr4,#(-5 MOD KN)
  ldl rr4,#(-5 MOD 3)
  ldl rr4,#(-5 MOD 0)
  ldl rr4,#(%7FFFFFFF MOD -5)
  ldl rr4,#(%7FFFFFFF MOD %FFFFFFFF)
  ldl rr4,#(%7FFFFFFF MOD %FFFFFFFE)
  ldl rr4,#(%7FFFFFFF MOD %80000000)
  ldl rr4,#(%7FFFFFFF MOD %80000001)
  ldl rr4,#(%7FFFFFFF MOD KN)
  ldl rr4,#(%7FFFFFFF MOD 3)
  ldl rr4,#(%7FFFFFFF MOD 0)
  ldl rr4,#(%80000000 MOD -5)
  ldl rr4,#(%80000000 MOD %FFFFFFFF)
  ldl rr4,#(%80000000 MOD %FFFFFFFE)
  ldl rr4,#(%80000000 MOD %80000000)
  ldl rr4,#(%80000000 MOD %80000001)
  ldl rr4,#(%80000000 MOD KN)
  ldl rr4,#(%80000000 MOD 3)
  ldl rr4,#(%80000000 MOD 0)
  ldl rr4,#(%FFFFFFFE MOD -5)
  ldl rr4,#(%FFFFFFFE MOD %FFFFFFFF)
  ldl rr4,#(%FFFFFFFE MOD %FFFFFFFE)
  ldl rr4,#(%FFFFFFFE MOD %80000000)
  ldl rr4,#(%FFFFFFFE MOD %80000001)
  ldl rr4,#(%FFFFFFFE MOD KN)
  ldl rr4,#(%FFFFFFFE MOD 3)
  ldl rr4,#(%FFFFFFFE MOD 0)
  ldl rr4,#(%FFFFFFFF MOD -5)
  ldl rr4,#(%FFFFFFFF MOD %FFFFFFFF)
  ldl rr4,#(%FFFFFFFF MOD %FFFFFFFE)
  ldl rr4,#(%FFFFFFFF MOD %80000000)
  ldl rr4,#(%FFFFFFFF MOD %80000001)
  ldl rr4,#(%FFFFFFFF MOD KN)
  ldl rr4,#(%FFFFFFFF MOD 3)
  ldl rr4,#(%FFFFFFFF MOD 0)
  ldl rr4,#(K MOD -5)
  ldl rr4,#(K MOD %FFFFFFFF)
  ldl rr4,#(K MOD %FFFFFFFE)
  ldl rr4,#(K MOD %80000000)
  ldl rr4,#(K MOD %80000001)
  ldl rr4,#(K MOD KN)
  ldl rr4,#(K MOD 3)
  ldl rr4,#(K MOD 0)
fwd:
  ret
END tproc
END t
