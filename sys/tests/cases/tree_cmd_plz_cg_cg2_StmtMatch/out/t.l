plzsys 0.00                              
   1        ! StmtMatch.p: /usr/lib/plzcg2 0xf356..0xf356 (PLZ/SYS), its data 0xa202..0xa23a. !
   2        
   3        stmtmatch MODULE
   4        
   5        TYPE
   6          PAIR RECORD [val WORD adr WORD]
   7          PTAB ARRAY [64 PAIR]
   8          PLTAB ^LTAB
   9          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  10        
  11        INTERNAL
  12          sccsid ARRAY [* BYTE] := '@[$]StmtMatch.p%T1.1 11/05/81 14:35:51 - 87wega3.2c.%00'
  13        
  14        GLOBAL
  15          stmttab PLTAB
  16          stmtno BYTE
  17        
  18        END stmtmatch
