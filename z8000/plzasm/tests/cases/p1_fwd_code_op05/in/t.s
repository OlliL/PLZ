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
  ld r5,#(fwd SHL 1)
  ld r5,#(fwd SHL 5)
  ld r5,#(fwd2 SHL 1)
  ld r5,#(fwd2 SHL 5)
  ld r5,#((fwd + 2) SHL 1)
  ld r5,#((fwd + 2) SHL 5)
  ld r5,#((2 + fwd2) SHL 1)
  ld r5,#((2 + fwd2) SHL 5)
  ld r5,#((fwd - 2) SHL 1)
  ld r5,#((fwd - 2) SHL 5)
  ld r5,#((fwd - fwd2) SHL 1)
  ld r5,#((fwd - fwd2) SHL 5)
  ld r5,#((fwd2 + 2 - fwd) SHL 1)
  ld r5,#((fwd2 + 2 - fwd) SHL 5)
  ld r5,#(3 SHL 1)
  ld r5,#(3 SHL 5)
  ld r5,#(xdat SHL 1)
  ld r5,#(xdat SHL 5)
  ld r5,#((xdat + 1) SHL 1)
  ld r5,#((xdat + 1) SHL 5)
  ld r5,#(back SHL 1)
  ld r5,#(back SHL 5)
  ld r5,#((back + 2) SHL 1)
  ld r5,#((back + 2) SHL 5)
  fwd2: nop
fwd:
  ret
END tproc
END t
