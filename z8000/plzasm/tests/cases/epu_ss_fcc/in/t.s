t MODULE
$SEGMENTED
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
  jp feq,back
  jr feq,back
  ret feq
  tcc feq,r4
  IF feq THEN
  nop
  FI
  call feq,back
  calr feq,back
  jp feq,@r4
  jp fneu,back
  jr fneu,back
  ret fneu
  tcc fneu,r4
  IF fneu THEN
  nop
  FI
  call fneu,back
  calr fneu,back
  jp fneu,@r4
  jp flt,back
  jr flt,back
  ret flt
  tcc flt,r4
  IF flt THEN
  nop
  FI
  call flt,back
  calr flt,back
  jp flt,@r4
  jp fle,back
  jr fle,back
  ret fle
  tcc fle,r4
  IF fle THEN
  nop
  FI
  call fle,back
  calr fle,back
  jp fle,@r4
  jp fgt,back
  jr fgt,back
  ret fgt
  tcc fgt,r4
  IF fgt THEN
  nop
  FI
  call fgt,back
  calr fgt,back
  jp fgt,@r4
  jp fge,back
  jr fge,back
  ret fge
  tcc fge,r4
  IF fge THEN
  nop
  FI
  call fge,back
  calr fge,back
  jp fge,@r4
  jp flu,back
  jr flu,back
  ret flu
  tcc flu,r4
  IF flu THEN
  nop
  FI
  call flu,back
  calr flu,back
  jp flu,@r4
  jp fleu,back
  jr fleu,back
  ret fleu
  tcc fleu,r4
  IF fleu THEN
  nop
  FI
  call fleu,back
  calr fleu,back
  jp fleu,@r4
  jp fgu,back
  jr fgu,back
  ret fgu
  tcc fgu,r4
  IF fgu THEN
  nop
  FI
  call fgu,back
  calr fgu,back
  jp fgu,@r4
  jp fgeu,back
  jr fgeu,back
  ret fgeu
  tcc fgeu,r4
  IF fgeu THEN
  nop
  FI
  call fgeu,back
  calr fgeu,back
  jp fgeu,@r4
  jp ford,back
  jr ford,back
  ret ford
  tcc ford,r4
  IF ford THEN
  nop
  FI
  call ford,back
  calr ford,back
  jp ford,@r4
  jp fun,back
  jr fun,back
  ret fun
  tcc fun,r4
  IF fun THEN
  nop
  FI
  call fun,back
  calr fun,back
  jp fun,@r4
  jp FEQ,back
  jr FEQ,back
  ret FEQ
  tcc FEQ,r4
  IF FEQ THEN
  nop
  FI
  call FEQ,back
  calr FEQ,back
  jp FEQ,@r4
  jp nz,back
  jr nz,back
  ret nz
  tcc nz,r4
  IF nz THEN
  nop
  FI
  call nz,back
  calr nz,back
  jp nz,@r4
fwd:
  ret
END tproc
END t
