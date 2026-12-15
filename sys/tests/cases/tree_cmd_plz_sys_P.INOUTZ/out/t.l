plzsys 0.00                              
   1        ! P.INOUTZ.p: /usr/bin/plzsys 0x589c..0x59a2 (PLZ/SYS), its data 0x7150..0x7184: the statement numbers of the listing
   2          !
   3        
   4        inoutz MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8        
   9        EXTERNAL
  10          stmtnext WORD
  11          stmtline WORD
  12          lineno WORD
  13        
  14        INTERNAL
  15          sccsid ARRAY [* BYTE] := '@[$]P.INOUTZ.p%T1.1 11/05/81 10:37:51 - 87wega3.2c.%00'
  16        
  17        GLOBAL
  18        
  19          ! n stars. !
  20          stars PROCEDURE (p PB, n BYTE) RETURNS (q PB)
  21          LOCAL
  22            i BYTE
  23          ENTRY
  24   1        q := p
  25   2        i := 1
  26            DO
  27   3          IF i > n THEN EXIT FI
  28   4          q^ := %2A
  29   5          q := INC q
  30   6          i += 1
  31            OD
  32   7      END stars
  33        
  34          ! Statement n starts in line ln. !
  35          addstmt PROCEDURE (n WORD, ln WORD)
  36          ENTRY
  37   1        n := n AND %7FFF
  38   2        IF ln = lineno THEN
  39   3          IF stmtnext > n THEN stmtnext := n FI
  40            ELSE
  41   5          IF lineno - 1 = ln ANDIF stmtline > n THEN stmtline := n FI
  42            FI
  43   7      END addstmt
  44        
  45          ! It does not. !
  46          delstmt PROCEDURE (n WORD, ln WORD)
  47          ENTRY
  48   1        n := n AND %7FFF
  49   2        IF ln = lineno THEN
  50   3          IF n = stmtnext THEN stmtnext := %FFFF FI
  51            ELSE
  52   5          IF lineno - 1 = ln ANDIF n = stmtline THEN stmtline := %FFFF FI
  53            FI
  54   7      END delstmt
  55        
  56        END inoutz
