t MODULE
CONSTANT
  K := 7
TYPE
  REC RECORD [a b BYTE w WORD]
EXTERNAL
  ext WORD
GLOBAL
  wv WORD
  arr ARRAY [4 WORD]
  arr2 ARRAY [2 3 BYTE]
  rec REC
CONSTANT
  c9 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))
GLOBAL
  a9 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))) WORD]
CONSTANT
  c10 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))))
GLOBAL
  a10 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))) WORD]
CONSTANT
  c11 := 1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1)))))))))))
GLOBAL
  a11 ARRAY [1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1+(1))))))))))) WORD]
GLOBAL
tproc PROCEDURE
ENTRY

  ret
END tproc
END t
