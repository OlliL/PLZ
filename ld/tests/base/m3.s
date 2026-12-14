m3 MODULE
EXTERNAL
  gw WORD
  tab ARRAY [4 WORD]
  subr PROCEDURE
GLOBAL
vec PROCEDURE
ENTRY
  $ABS %200
  ld r2,gw
  ld r3,tab+2
  call subr
  call m3go
  jr vec
  $REL
END vec
GLOBAL
m3go PROCEDURE
ENTRY
  call vec
  ret
END m3go
END m3
