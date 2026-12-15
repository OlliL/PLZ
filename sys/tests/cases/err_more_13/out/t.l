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
  11   1        l := l * (w + w + w + w + w)
                                           ^
***error(S)   150
  12   2      END p
  13        END m
