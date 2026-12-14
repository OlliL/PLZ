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
CONSTANT
GLOBAL
  dA WORD
  dB ARRAY [3 WORD]
GLOBAL
tproc PROCEDURE
ENTRY
back:
  $IF fwd - back $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#fwd - back
  $IF back - fwd $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#back - fwd
  $IF dA - back $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#dA - back
  $IF fwd $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#fwd
  $IF back $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#back
  $IF dB - dA $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#dB - dA
  $IF dZ - dA $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#dZ - dA
  $IF xdat $THEN
  nop
  $ELSE
  ld r0,r0
  $FI
  ld r5,#xdat
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
