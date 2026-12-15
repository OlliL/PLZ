plzsys 0.00                              
   1        ! P.TRACEU.p: /usr/bin/plzsys 0x7404..0x7422 (PLZ/SYS), its data 0x7dae..0x7de2: the trace, taken out !
   2        
   3        traceu MODULE
   4        
   5        INTERNAL
   6          sccsid ARRAY [* BYTE] := '@[$]P.TRACEU.p%T1.1 11/05/81 10:41:21 - 87wega3.2c.%00'
   7        
   8        GLOBAL
   9          lutrace BYTE := 2
  10        
  11        GLOBAL
  12        
  13          ! Empty; the procedures of the parser call it with their number. !
  14          trace PROCEDURE (n BYTE)
  15          ENTRY
  16   1      END trace
  17        
  18        INTERNAL
  19        
  20          ! Empty, not used. !
  21          trace2 PROCEDURE (a WORD, b WORD)
  22          ENTRY
  23   1      END trace2
  24        
  25        END traceu
