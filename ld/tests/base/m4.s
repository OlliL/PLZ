m4 MODULE
EXTERNAL
  _lv LONG
  _tp WORD
GLOBAL
_subr PROCEDURE
ENTRY
  ldl rr2,_lv
  ld r4,_tp
  ret
END _subr
GLOBAL
  back WORD := _subr
END m4
