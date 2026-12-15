plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          g PROCEDURE
   4          h PROCEDURE (WORD)
   5        GLOBAL
   6          a b WORD
   7          i j INTEGER
   8          x BYTE
   9          p ^WORD
  10          c PROCEDURE
  11          ENTRY
  12   1        IF a = b THEN g FI
  13   3        IF a < b THEN g ELSE h(a) FI
  14   6        IF i < j THEN g FI
  15   8        IF a > 0 ANDIF b <> 1 THEN g FI
  16  10        IF a = 0 ORIF b = 0 THEN g FI
  17  12        IF p = NIL THEN g FI
  18  14        IF x = 'A' THEN g FI
  19  16      END c
  20          l PROCEDURE
  21          ENTRY
  22            DO
  23   1          IF a = 0 THEN EXIT FI
  24   2          a -= 1
  25            OD
  26            o: DO
  27              DO
  28   3            IF a = 1 THEN EXIT FROM o FI
  29   4            IF b = 1 THEN REPEAT FROM o FI
  30   5            IF b = 2 THEN RETURN FI
  31   6            g
  32              OD
  33            OD
  34   7      END l
  35          s PROCEDURE
  36          ENTRY
  37   1        IF a
  38   2          CASE 1 THEN g
  39   3          CASE 2 3 THEN h(1)
  40   4          CASE 10 THEN h(2)
  41   5        ELSE h(3)
  42            FI
  43   6        IF x
  44   7          CASE 'a' THEN g
  45   8          CASE 'b' THEN h(1)
  46            FI
  47   9      END s
  48        END m
