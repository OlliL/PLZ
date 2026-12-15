plzsys 0.00                              
   1        ! P.GENP0.p: /usr/bin/plzsys 0x1452..0x1604 (PLZ/SYS), its data 0x019e..0x0228: store_opc, through which every Z code
   2          goes; the last three codes are remembered for the changes of P.GENP2.p to P.GENP4.p (backup takes the last one
   3          back). The names pc, file, uflpos, prev_jp, pjqp, lin, stmt0 and stmt_num are those of the trace texts !
   4        
   5        genp0 MODULE
   6        
   7        TYPE
   8          PB ^BYTE
   9        
  10        EXTERNAL
  11          addline PROCEDURE (WORD WORD)
  12          putz PROCEDURE (BYTE)
  13          tracegen PROCEDURE (PB)
  14          fillufl PROCEDURE
  15          fillchain PROCEDURE (WORD WORD)
  16          empty3 PROCEDURE
  17          delstmt PROCEDURE (WORD WORD)
  18          trace PROCEDURE (BYTE)
  19          trace6 PROCEDURE (PB WORD WORD WORD PB WORD)
  20          stmt_num WORD
  21          leftptr PB
  22          leftcnt WORD
  23          debug BYTE
  24          codeptr PB
  25        
  26        INTERNAL
  27          sccsid ARRAY [* BYTE] := '@[$]P.GENP0.p%T1.1 11/05/81 10:14:34 - 87wega3.2c.%00'
  28        
  29        GLOBAL
  30          opc1 BYTE  ! the last code, the one before, the third last !
  31          opc2 BYTE
  32          opc3 BYTE
  33          rand1 WORD  ! their operands !
  34          rand2 WORD
  35          rand3 WORD
  36          pc1 WORD  ! their positions in the code !
  37          pc2 WORD
  38          pc3 WORD
  39          ptr1 PB  ! their places in the buffer !
  40          ptr2 PB
  41          ptr3 PB
  42          stmt0 WORD  ! the number of the statement whose first code comes (%FFFF none) !
  43          lin0 WORD  ! its line !
  44          pc WORD
  45          leftpc WORD  ! as pc in lhsbuf !
  46          file BYTE := 1  ! 1: code goes into codebuf, 0: into lhsbuf !
  47          stmt1 WORD  ! the statements that start with the last three codes !
  48          stmt2 WORD
  49          stmt3 WORD
  50          lin1 WORD
  51          lin2 WORD
  52          lin3 WORD
  53          uflpos BYTE  ! the last label has a chain of jumps not yet filled in and is the code 1, 2 or 3 (0: none) !
  54          prev_jp BYTE  ! 1 behind a jump: no code is stored !
  55          warned BYTE  ! 1: code behind a jump not yet reported !
  56        
  57        INTERNAL
  58          txstore ARRAY [* BYTE] := 'STORE_OPC: OPC, RAND:/'
  59          txenter ARRAY [* BYTE] := 'Entering STORE_OPC/'
  60        
  61        GLOBAL
  62        
  63          ! Stores a code with its operand for the memory of the last codes; the operand bytes are put by the caller. A label
  64            (%37) with a chain of jumps waits (uflpos) until three codes follow. !
  65          store_opc PROCEDURE (opc BYTE, rand WORD)
  66          ENTRY
  67   1        trace(%F8)
  68   2        empty3
  69   3        trace6(#txstore[0], WORD opc, rand, 0, NIL, 0)
  70   4        tracegen(#txenter[0])
  71   5        IF prev_jp = 1 ANDIF opc <> %37 THEN
  72   6          IF stmt0 <> %FFFF THEN
  73   7            delstmt(stmt0, lin0)
  74   8            stmt_num := stmt0
  75   9            stmt0 := %FFFF
  76              FI
  77            ELSE
  78  10          IF uflpos = 3 THEN
  79  11            fillchain(rand3, pc3)
  80  12            uflpos := 0
  81              ELSE
  82  13            IF uflpos > 0 THEN uflpos += 1 FI
  83              FI
  84  15          IF stmt3 <> %FFFF THEN addline(stmt3, pc3) FI
  85  17          ptr3 := ptr2
  86  18          ptr2 := ptr1
  87  19          pc3 := pc2
  88  20          pc2 := pc1
  89  21          IF file = 1 THEN
  90  22            ptr1 := codeptr
  91  23            pc1 := pc
  92              ELSE
  93  24            ptr1 := leftptr
  94  25            pc1 := leftpc
  95  26            leftcnt += 1
  96              FI
  97  27          opc3 := opc2
  98  28          opc2 := opc1
  99  29          opc1 := opc
 100  30          rand3 := rand2
 101  31          rand2 := rand1
 102  32          rand1 := rand
 103  33          IF debug = 1 THEN
 104  34            stmt3 := stmt2
 105  35            stmt2 := stmt1
 106  36            lin3 := lin2
 107  37            lin2 := lin1
 108  38            IF file = 0 ORIF opc1 = %37 THEN
 109  39              stmt1 := %FFFF
 110                ELSE
 111  40              stmt1 := stmt0
 112  41              stmt0 := %FFFF
 113  42              lin1 := lin0
 114                FI
 115              FI
 116  43          putz(opc)
 117  44          IF opc = %37 ANDIF rand <> 0 THEN
 118  45            fillufl
 119  46            uflpos := 1
 120              FI
 121            FI
 122  47      END store_opc
 123        
 124        END genp0
