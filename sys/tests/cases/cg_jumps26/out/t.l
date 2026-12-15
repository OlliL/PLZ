plzsys 0.00                              
   1        m MODULE
   2        CONSTANT
   3          K := 5
   4        TYPE
   5          PR ^R
   6          R RECORD [a BYTE b WORD n PR]
   7          PB ^BYTE
   8          A ARRAY [5 WORD]
   9          A2 ARRAY [3 4 BYTE]
  10        EXTERNAL
  11          f0 PROCEDURE
  12          f1 PROCEDURE (WORD)
  13          f2 PROCEDURE (BYTE PB) RETURNS (WORD)
  14          f3 PROCEDURE RETURNS (WORD BYTE)
  15        GLOBAL
  16          b c BYTE
  17          w v WORD
  18          i INTEGER
  19          s SHORT_INTEGER
  20          l LONG
  21          j LONG_INTEGER
  22          p PB
  23          q PR
  24          r R
  25          a A
  26          t A2
  27        
  28          main PROCEDURE (pv WORD) RETURNS (rv WORD)
  29          LOCAL
  30            lv WORD
  31        
  32          ENTRY
  33   1        IF w = 0 THEN v := 1 FI
  34   3        IF w = 1 THEN v := 1 FI
  35   5        IF w = 2 THEN v := 1 FI
  36   7        IF w = 3 THEN v := 1 FI
  37   9        IF w = 4 THEN v := 1 FI
  38  11        IF w = 5 THEN v := 1 FI
  39  13        IF w = 6 THEN v := 1 FI
  40  15        IF w = 7 THEN v := 1 FI
  41  17        IF w = 8 THEN v := 1 FI
  42  19        IF w = 9 THEN v := 1 FI
  43  21        IF w = 10 THEN v := 1 FI
  44  23        IF w = 11 THEN v := 1 FI
  45  25        IF w = 12 THEN v := 1 FI
  46  27        IF w = 13 THEN v := 1 FI
  47  29        IF w = 14 THEN v := 1 FI
  48  31        IF w = 15 THEN v := 1 FI
  49  33        IF w = 16 THEN v := 1 FI
  50  35        IF w = 17 THEN v := 1 FI
  51  37        IF w = 18 THEN v := 1 FI
  52  39        IF w = 19 THEN v := 1 FI
  53  41        IF w = 20 THEN v := 1 FI
  54  43        IF w = 21 THEN v := 1 FI
  55  45        IF w = 22 THEN v := 1 FI
  56  47        IF w = 23 THEN v := 1 FI
  57  49        IF w = 24 THEN v := 1 FI
  58  51        IF w = 25 THEN v := 1 FI
  59  53      END main
  60        
  61        END m
