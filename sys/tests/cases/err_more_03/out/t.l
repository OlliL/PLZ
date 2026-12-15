plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          f3 PROCEDURE RETURNS (WORD BYTE LONG)
   4          f1 PROCEDURE (WORD)
   5        GLOBAL
   6          w v WORD
   7          b BYTE
   8          l j LONG
   9          p PROCEDURE
  10          ENTRY
  11            f3
                 ^
***error(S)   130
  12   1      END p
                ^
***error(S)    44
  13        END m
