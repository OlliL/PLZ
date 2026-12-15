plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          f PROCEDURE RETURNS (WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD)
   4        GLOBAL
   5          w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 w12 w13 w14 w15 w16 w17 WORD
   6          p PROCEDURE
   7          ENTRY
   8   1        w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17 := f
                                                                                             ^  ^ ^
***error(S)   233 233 133
   9   2      END p
  10        END m
