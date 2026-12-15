plzsys 0.00                              
   1        ! Jumps.p: /usr/lib/plzcg2 0x7b70..0x7b9c (PLZ/SYS), its data 0x846a..0x84a4: the conditions of the comparisons !
   2        
   3        jumps MODULE
   4        
   5        INTERNAL
   6          sccsid ARRAY [* BYTE] := '@[$]Jumps.p%T1.1 11/05/81 12:13:07 - 87wega3.2c.%00'
   7          cctab ARRAY [10 BYTE] := [6 2 9 1 %0A %0E 3 %0F 7 %0B]  ! the condition codes of ZEQ .. ZUGT !
   8        
   9        GLOBAL
  10        
  11          ccof PROCEDURE (op BYTE) RETURNS (cc BYTE)
  12          ENTRY
  13   1        op -= %24
  14   2        cc := cctab[op]
  15   3      END ccof
  16        
  17        END jumps
