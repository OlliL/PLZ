plzsys 0.00                              
   1        m MODULE
   2        
   3        EXTERNAL
   4          g PROCEDURE (c WORD) RETURNS (r WORD)
   5        
   6        GLOBAL
   7          cnt WORD
   8        
   9          f PROCEDURE (a WORD, b WORD) RETURNS (r WORD)
  10          LOCAL x WORD
  11                y WORD
  12          ENTRY
  13   1        x := a + b
  14   2        y := b
  15   3        IF x > 10 THEN
  16   4          x := g(x)
  17            FI
  18   5        cnt := cnt + y
  19   6        r := x
  20   7      END f
  21        END m
