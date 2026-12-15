plzsys 0.00                              
   1        f MODULE
   2        EXTERNAL
   3          f PROCEDURE (WORD) RETURNS (WORD)
   4        GLOBAL
   5          w0 w1 w2 w3 w4 w5 w6 w7 WORD
   6          l0 l1 l2 l3 LONG
   7          a ARRAY [9 9 WORD]
   8          p PROCEDURE (x WORD) RETURNS (r WORD)
   9          ENTRY
  10   1        r := w0 + (w1 + (w2 + (w3 + (w4 + (w5 + (w6 + w7))))))
  11   2        r := f(x) + f(w0 + (w1 + (w2 + (w3 + (w4 + (w5 + (w6 + w7)))))))
  12   3        r := (w0 + f(1)) * (w1 + f(2)) + (w2 - f(3)) * (w3 - f(4))
  13   4        l0 := (l0 + l1) * (l2 + l3) - (l1 * l2 + l3)
  14   5        a[w0 + f(1) w1 + f(2)] := a[w2 * 2 w3 + 1] + a[f(5) f(6)]
  15   6        r := a[a[x w1] a[w2 w3]]
  16   7      END p
  17        END f
