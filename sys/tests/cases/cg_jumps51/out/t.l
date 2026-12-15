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
  59  53        IF w = 26 THEN v := 1 FI
  60  55        IF w = 27 THEN v := 1 FI
  61  57        IF w = 28 THEN v := 1 FI
  62  59        IF w = 29 THEN v := 1 FI
  63  61        IF w = 30 THEN v := 1 FI
  64  63        IF w = 31 THEN v := 1 FI
  65  65        IF w = 32 THEN v := 1 FI
  66  67        IF w = 33 THEN v := 1 FI
  67  69        IF w = 34 THEN v := 1 FI
  68  71        IF w = 35 THEN v := 1 FI
  69  73        IF w = 36 THEN v := 1 FI
  70  75        IF w = 37 THEN v := 1 FI
  71  77        IF w = 38 THEN v := 1 FI
  72  79        IF w = 39 THEN v := 1 FI
  73  81        IF w = 40 THEN v := 1 FI
  74  83        IF w = 41 THEN v := 1 FI
  75  85        IF w = 42 THEN v := 1 FI
  76  87        IF w = 43 THEN v := 1 FI
  77  89        IF w = 44 THEN v := 1 FI
  78  91        IF w = 45 THEN v := 1 FI
  79  93        IF w = 46 THEN v := 1 FI
  80  95        IF w = 47 THEN v := 1 FI
  81  97        IF w = 48 THEN v := 1 FI
  82  99        IF w = 49 THEN v := 1 FI
  83 101        IF w = 50 THEN v := 1 FI
  84 103      END main
  85        
  86        END m
