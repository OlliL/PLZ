plzsys 0.00                              
   1        ! StmtFixups.p: /usr/lib/plzcg3 0x7d7a..0x7e44 (PLZ/SYS), its data 0x73c6..0x7400: the addresses of the statements !
   2        
   3        stmtfixups MODULE
   4        
   5        CONSTANT
   6          ISTMT := %2D
   7        
   8        TYPE
   9          PAIR RECORD [val WORD adr WORD]
  10          PTAB ARRAY [64 PAIR]
  11          PLTAB ^LTAB
  12          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  13          PINST ^INST
  14          POPND ^OPND
  15          OPND RECORD [kind BYTE]
  16          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  17        
  18        EXTERNAL
  19          instop PROCEDURE (PINST) RETURNS (BYTE)
  20          instlen PROCEDURE (PINST) RETURNS (BYTE)
  21          nextinst PROCEDURE (PINST) RETURNS (PINST)
  22        
  23        INTERNAL
  24          sccsid ARRAY [* BYTE] := '@[$]StmtFixups.p%T1.1 11/05/81 12:44:49 - 87wega3.2c.%00'
  25        
  26        GLOBAL
  27          curtab PLTAB
  28          curline BYTE
  29        
  30        INTERNAL
  31        
  32          addstmt PROCEDURE (adr WORD)
  33          ENTRY
  34   1        IF curtab <> NIL THEN
  35   2          IF curtab^.n <= curline THEN
  36   3            curtab := curtab^.next
  37   4            curline := 0
  38   5            IF curtab = NIL THEN RETURN FI
  39              FI
  40   6          adr := WORD (BYTE adr) * %0100 + adr / %0100
  41   7          curtab^.tab[curline].val := adr
  42   8          curline += 1
  43            FI
  44   9      END addstmt
  45        
  46        GLOBAL
  47        
  48          stmtadrs PROCEDURE (i PINST, adr WORD)
  49          ENTRY
  50            DO
  51   1          IF i = NIL THEN EXIT FI
  52   2          IF instop(i) = ISTMT THEN addstmt(adr) FI
  53   4          adr += WORD instlen(i)
  54   5          i := nextinst(i)
  55            OD
  56   6      END stmtadrs
  57        
  58        END stmtfixups
