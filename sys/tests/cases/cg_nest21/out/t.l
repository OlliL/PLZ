plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          f PROCEDURE (WORD) RETURNS (WORD)
   4        GLOBAL
   5          w WORD
   6          p PROCEDURE
   7          ENTRY
   8   1        w := f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(f(w)))))))))))))))))))))
   9   2      END p
  10        END m
