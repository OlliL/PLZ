plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          f PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD)
   4          g PROCEDURE RETURNS (WORD)
   5        GLOBAL
   6          p PROCEDURE
   7          ENTRY
   8   1        f(g, g, g, g, g, g, g, g, g, g)
   9   2      END p
  10        END m
