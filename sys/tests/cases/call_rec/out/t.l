plzsys 0.00                              
   1        m MODULE
   2        INTERNAL
   3          depth WORD
   4        GLOBAL
   5          fib PROCEDURE (n WORD) RETURNS (r WORD)
   6          ENTRY
   7   1        IF n < 2 THEN r := n ELSE r := fib(n - 1) + fib(n - 2) FI
   8   4      END fib
   9          ack PROCEDURE (m n WORD) RETURNS (r WORD)
  10          ENTRY
  11   1        IF m = 0 THEN r := n + 1 RETURN FI
  12   4        IF n = 0 THEN r := ack(m - 1, 1) ELSE r := ack(m - 1, ack(m, n - 1)) FI
  13   7      END ack
  14          none PROCEDURE
  15          ENTRY
  16   1      END none
  17          noentry PROCEDURE
  18   1      END noentry
  19          ret PROCEDURE
  20          ENTRY
  21   1        none
  22   2        RETURN
  23            noentry
  24   2      END ret
  25        END m
