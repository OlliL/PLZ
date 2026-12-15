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
  33   1        IF w
  34   2        CASE 1 2 THEN v := 0
  35   3        CASE 3 THEN v := 0
  36            FI
  37   4        IF w
  38   5        CASE 1 2 THEN v := 1
  39   6        CASE 3 THEN v := 0
  40            FI
  41   7        IF w
  42   8        CASE 1 2 THEN v := 2
  43   9        CASE 3 THEN v := 0
  44            FI
  45  10        IF w
  46  11        CASE 1 2 THEN v := 3
  47  12        CASE 3 THEN v := 0
  48            FI
  49  13        IF w
  50  14        CASE 1 2 THEN v := 4
  51  15        CASE 3 THEN v := 0
  52            FI
  53  16        IF w
  54  17        CASE 1 2 THEN v := 5
  55  18        CASE 3 THEN v := 0
  56            FI
  57  19        IF w
  58  20        CASE 1 2 THEN v := 6
  59  21        CASE 3 THEN v := 0
  60            FI
  61  22        IF w
  62  23        CASE 1 2 THEN v := 7
  63  24        CASE 3 THEN v := 0
  64            FI
  65  25        IF w
  66  26        CASE 1 2 THEN v := 8
  67  27        CASE 3 THEN v := 0
  68            FI
  69  28        IF w
  70  29        CASE 1 2 THEN v := 9
  71  30        CASE 3 THEN v := 0
  72            FI
  73  31        IF w
  74  32        CASE 1 2 THEN v := 10
  75  33        CASE 3 THEN v := 0
  76            FI
  77  34      END main
  78        
  79        END m
