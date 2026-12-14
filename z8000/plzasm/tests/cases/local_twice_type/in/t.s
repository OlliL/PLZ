pm MODULE
GLOBAL
 x_q WORD
INTERNAL
 x_p PROCEDURE
 LOCAL
  x_g WORD
  x_g ARRAY [2 BYTE]
 ENTRY
  ld r1,x_g
 END x_p
 x_s PROCEDURE
 LOCAL
  x_g BYTE
 ENTRY
  ldb rl1,x_g
 END x_s
END pm
