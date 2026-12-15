plzsys 0.00                              
   1        m MODULE
   2        CONSTANT
   3          K := 5
   4        TYPE
   5          T ARRAY [3 WORD]
   6        EXTERNAL
   7          puts PROCEDURE (^BYTE)
   8          ew WORD
   9        GLOBAL
  10          gw WORD := 7
  11          gb BYTE := 'x'
  12          gl LONG := 7
                       ^
***error(S)    60
  13          gt T := [1 2 3]
  14          msg ARRAY [* BYTE] := 'hello%R'
  15          gp ^BYTE := #msg[0]
  16          u1 u2 WORD := [4 5]
  17        INTERNAL
  18          iw WORD
  19          ib BYTE
  20          ia T
  21        GLOBAL
  22          d PROCEDURE
  23          LOCAL a b T
  24          ENTRY
  25   1        puts(#'text')
  26   2        iw := ew + K
  27   3        ib := gb
  28   4        a := b
                     ^
***error(S)   100
  29   5        a := gt
                      ^
***error(S)    50
  30   6      END d
  31        END m
