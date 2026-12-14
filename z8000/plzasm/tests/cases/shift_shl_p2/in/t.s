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
  ldl rr4,#(5 SHL 0)
  ldl rr4,#(5 SHL 1)
  ldl rr4,#(5 SHL 2)
  ldl rr4,#(5 SHL 30)
  ldl rr4,#(5 SHL 31)
  ldl rr4,#(5 SHL 32)
  ldl rr4,#(5 SHL 33)
  ldl rr4,#(5 SHL 40)
  ldl rr4,#(5 SHL -1)
  ldl rr4,#(5 SHL -31)
  ldl rr4,#(5 SHL -32)
  ldl rr4,#(5 SHL %FFFFFFFF)
  ldl rr4,#(5 SHL 'A')
  ldl rr4,#(-5 SHL 0)
  ldl rr4,#(-5 SHL 1)
  ldl rr4,#(-5 SHL 2)
  ldl rr4,#(-5 SHL 30)
  ldl rr4,#(-5 SHL 31)
  ldl rr4,#(-5 SHL 32)
  ldl rr4,#(-5 SHL 33)
  ldl rr4,#(-5 SHL 40)
  ldl rr4,#(-5 SHL -1)
  ldl rr4,#(-5 SHL -31)
  ldl rr4,#(-5 SHL -32)
  ldl rr4,#(-5 SHL %FFFFFFFF)
  ldl rr4,#(-5 SHL 'A')
  ldl rr4,#(%80000001 SHL 0)
  ldl rr4,#(%80000001 SHL 1)
  ldl rr4,#(%80000001 SHL 2)
  ldl rr4,#(%80000001 SHL 30)
  ldl rr4,#(%80000001 SHL 31)
  ldl rr4,#(%80000001 SHL 32)
  ldl rr4,#(%80000001 SHL 33)
  ldl rr4,#(%80000001 SHL 40)
  ldl rr4,#(%80000001 SHL -1)
  ldl rr4,#(%80000001 SHL -31)
  ldl rr4,#(%80000001 SHL -32)
  ldl rr4,#(%80000001 SHL %FFFFFFFF)
  ldl rr4,#(%80000001 SHL 'A')
  ldl rr4,#(%7FFFFFFF SHL 0)
  ldl rr4,#(%7FFFFFFF SHL 1)
  ldl rr4,#(%7FFFFFFF SHL 2)
  ldl rr4,#(%7FFFFFFF SHL 30)
  ldl rr4,#(%7FFFFFFF SHL 31)
  ldl rr4,#(%7FFFFFFF SHL 32)
  ldl rr4,#(%7FFFFFFF SHL 33)
  ldl rr4,#(%7FFFFFFF SHL 40)
  ldl rr4,#(%7FFFFFFF SHL -1)
  ldl rr4,#(%7FFFFFFF SHL -31)
  ldl rr4,#(%7FFFFFFF SHL -32)
  ldl rr4,#(%7FFFFFFF SHL %FFFFFFFF)
  ldl rr4,#(%7FFFFFFF SHL 'A')
  ldl rr4,#(0 SHL 0)
  ldl rr4,#(0 SHL 1)
  ldl rr4,#(0 SHL 2)
  ldl rr4,#(0 SHL 30)
  ldl rr4,#(0 SHL 31)
  ldl rr4,#(0 SHL 32)
  ldl rr4,#(0 SHL 33)
  ldl rr4,#(0 SHL 40)
  ldl rr4,#(0 SHL -1)
  ldl rr4,#(0 SHL -31)
  ldl rr4,#(0 SHL -32)
  ldl rr4,#(0 SHL %FFFFFFFF)
  ldl rr4,#(0 SHL 'A')
fwd:
  ret
END tproc
END t
