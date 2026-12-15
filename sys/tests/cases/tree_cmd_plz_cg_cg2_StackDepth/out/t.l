plzsys 0.00                              
   1        ! StackDepth.p: /usr/lib/plzcg2 0xf2ae..0xf356 (PLZ/SYS), its data 0xa1a2..0xa202: the statement numbers !
   2        
   3        stackdepth MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          ISTMT := %2D
   8        
   9        TYPE
  10          PAIR RECORD [val WORD adr WORD]
  11          PTAB ARRAY [64 PAIR]
  12          PLTAB ^LTAB
  13          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  14          PDESC ^DESC
  15          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  16        
  17        EXTERNAL
  18          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  19          setval PROCEDURE (PDESC WORD)
  20          linetabs PLTAB
  21          dconst DESC
  22          stmttab PLTAB
  23          stmtno BYTE
  24        
  25        INTERNAL
  26          sccsid ARRAY [* BYTE] := '@[$]StackDepth.p%T1.1 11/05/81 12:32:45 - 87wega3.2c.%00'
  27        
  28        GLOBAL
  29          depths ARRAY [20 WORD]  ! the bytes on the stack behind the frame, by the nesting of the calls !
  30          ndepth BYTE
  31        
  32        GLOBAL
  33        
  34          putstmt PROCEDURE (pos WORD)
  35          ENTRY
  36   1        IF stmttab <> NIL THEN
  37   2          IF stmttab^.n <= stmtno THEN
  38   3            stmttab := stmttab^.next
  39   4            stmtno := 0
  40   5            IF stmttab = NIL THEN RETURN FI
  41              FI
  42   6          IF stmttab^.tab[stmtno].val = pos THEN
  43   7            setval(#dconst, pos)
  44   8            gen2(ISTMT, SNONE, #dconst, NIL)
  45   9            stmtno += 1
  46              FI
  47            FI
  48  10      END putstmt
  49        
  50          initstmt PROCEDURE
  51          ENTRY
  52   1        stmttab := linetabs
  53   2        stmtno := 0
  54   3      END initstmt
  55        
  56        END stackdepth
