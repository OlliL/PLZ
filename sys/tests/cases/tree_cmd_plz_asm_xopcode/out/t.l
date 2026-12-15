plzsys 0.00                              
   1        ! xopcode.p: /bin/as 0xa38c..0xa44a (PLZ/SYS), module xopcode of the overlay of pass 1 (u8as: e.xopcod (the end of the
   2          name guessed)): a data statement (datastmt) !
   3        
   4        xopcode MODULE
   5        
   6        CONSTANT
   7          TRUE := %FF
   8          FALSE := 0
   9        
  10        TYPE
  11          PB ^BYTE
  12          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  13          PSYM ^SYM
  14          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  15        
  16        EXTERNAL
  17          alignpc PROCEDURE (WORD WORD) RETURNS (WORD)
  18          error PROCEDURE (BYTE)
  19          eolerror PROCEDURE (BYTE)
  20          advance PROCEDURE
  21          setlab PROCEDURE
  22          iputbyte PROCEDURE (BYTE)
  23          advpc PROCEDURE (WORD)
  24          outpc PROCEDURE
  25          iputopr PROCEDURE
  26          iputeols PROCEDURE
  27          initexpr PROCEDURE RETURNS (BYTE)
  28          slocation WORD
  29          lc WORD
  30        
  31        GLOBAL
  32          ! A data line: BVAL, WVAL, LVAL (%CC %D6 %D7) and an expression, at the even address for words and longs. !
  33          datastmt PROCEDURE
  34          ENTRY
  35   1        iputeols
  36   2        IF slocation
  37            CASE %CC THEN
  38   3          outpc
  39   4          advpc(1)
  40   5          iputbyte(%1D)
  41            CASE %D6 THEN
  42   6          lc := alignpc(lc, %74)
  43   7          setlab
  44   8          outpc
  45   9          advpc(2)
  46  10          iputbyte(%1E)
  47            CASE %D7 THEN
  48  11          lc := alignpc(lc, %75)
  49  12          setlab
  50  13          outpc
  51  14          advpc(4)
  52  15          iputbyte(%1F)
  53            ELSE
  54  16          eolerror(%E5)
  55  17          RETURN
  56            FI
  57  18        advance
  58  19        IF initexpr <> 1 THEN error(%70) ELSE iputopr FI
  59  22      END datastmt
  60        END xopcode
