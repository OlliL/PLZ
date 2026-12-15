plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          e0 PROCEDURE
   4          e1 PROCEDURE (BYTE)
   5          e7 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD)
   6          el PROCEDURE (WORD LONG WORD)
   7          er2 PROCEDURE RETURNS (WORD BYTE)
   8        GLOBAL
   9          gw WORD
  10          gb BYTE
  11          p0 PROCEDURE
  12          ENTRY
  13   1        e0
  14   2      END p0
  15          p1 PROCEDURE (a BYTE)
  16          ENTRY
  17   1        e1(a)
  18   2      END p1
  19          p7 PROCEDURE (a b c d e f g WORD)
  20          ENTRY
  21   1        e7(a b c d e f g)
  22   2      END p7
  23          pl PROCEDURE (a WORD, l LONG, b WORD)
  24          ENTRY
  25   1        el(a l b)
                       ^
***error(S)   136
  26   2      END pl
  27          pr2 PROCEDURE RETURNS (x WORD, y BYTE)
  28          ENTRY
  29   1        x := 1
  30   2        y := 2
  31   3      END pr2
  32          cr2 PROCEDURE
  33          ENTRY
  34   1        gw, gb := er2
  35   2      END cr2
  36          pb PROCEDURE (a BYTE, b WORD) RETURNS (r BYTE)
  37          LOCAL c BYTE
  38          ENTRY
  39   1        c := a
  40   2        r := c
  41   3      END pb
  42        END m
