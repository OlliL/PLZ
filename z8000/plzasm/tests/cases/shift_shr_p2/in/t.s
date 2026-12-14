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
  ldl rr4,#(5 SHR 0)
  ldl rr4,#(5 SHR 1)
  ldl rr4,#(5 SHR 2)
  ldl rr4,#(5 SHR 30)
  ldl rr4,#(5 SHR 31)
  ldl rr4,#(5 SHR 32)
  ldl rr4,#(5 SHR 33)
  ldl rr4,#(5 SHR 40)
  ldl rr4,#(5 SHR -1)
  ldl rr4,#(5 SHR -31)
  ldl rr4,#(5 SHR -32)
  ldl rr4,#(5 SHR %FFFFFFFF)
  ldl rr4,#(5 SHR 'A')
  ldl rr4,#(-5 SHR 0)
  ldl rr4,#(-5 SHR 1)
  ldl rr4,#(-5 SHR 2)
  ldl rr4,#(-5 SHR 30)
  ldl rr4,#(-5 SHR 31)
  ldl rr4,#(-5 SHR 32)
  ldl rr4,#(-5 SHR 33)
  ldl rr4,#(-5 SHR 40)
  ldl rr4,#(-5 SHR -1)
  ldl rr4,#(-5 SHR -31)
  ldl rr4,#(-5 SHR -32)
  ldl rr4,#(-5 SHR %FFFFFFFF)
  ldl rr4,#(-5 SHR 'A')
  ldl rr4,#(%80000001 SHR 0)
  ldl rr4,#(%80000001 SHR 1)
  ldl rr4,#(%80000001 SHR 2)
  ldl rr4,#(%80000001 SHR 30)
  ldl rr4,#(%80000001 SHR 31)
  ldl rr4,#(%80000001 SHR 32)
  ldl rr4,#(%80000001 SHR 33)
  ldl rr4,#(%80000001 SHR 40)
  ldl rr4,#(%80000001 SHR -1)
  ldl rr4,#(%80000001 SHR -31)
  ldl rr4,#(%80000001 SHR -32)
  ldl rr4,#(%80000001 SHR %FFFFFFFF)
  ldl rr4,#(%80000001 SHR 'A')
  ldl rr4,#(%7FFFFFFF SHR 0)
  ldl rr4,#(%7FFFFFFF SHR 1)
  ldl rr4,#(%7FFFFFFF SHR 2)
  ldl rr4,#(%7FFFFFFF SHR 30)
  ldl rr4,#(%7FFFFFFF SHR 31)
  ldl rr4,#(%7FFFFFFF SHR 32)
  ldl rr4,#(%7FFFFFFF SHR 33)
  ldl rr4,#(%7FFFFFFF SHR 40)
  ldl rr4,#(%7FFFFFFF SHR -1)
  ldl rr4,#(%7FFFFFFF SHR -31)
  ldl rr4,#(%7FFFFFFF SHR -32)
  ldl rr4,#(%7FFFFFFF SHR %FFFFFFFF)
  ldl rr4,#(%7FFFFFFF SHR 'A')
  ldl rr4,#(0 SHR 0)
  ldl rr4,#(0 SHR 1)
  ldl rr4,#(0 SHR 2)
  ldl rr4,#(0 SHR 30)
  ldl rr4,#(0 SHR 31)
  ldl rr4,#(0 SHR 32)
  ldl rr4,#(0 SHR 33)
  ldl rr4,#(0 SHR 40)
  ldl rr4,#(0 SHR -1)
  ldl rr4,#(0 SHR -31)
  ldl rr4,#(0 SHR -32)
  ldl rr4,#(0 SHR %FFFFFFFF)
  ldl rr4,#(0 SHR 'A')
fwd:
  ret
END tproc
END t
