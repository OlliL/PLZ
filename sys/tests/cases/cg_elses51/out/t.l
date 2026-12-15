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
  33   1        IF w = 0 THEN v := 1 ELSE v := 2 FI
  34   4        IF w = 1 THEN v := 1 ELSE v := 2 FI
  35   7        IF w = 2 THEN v := 1 ELSE v := 2 FI
  36  10        IF w = 3 THEN v := 1 ELSE v := 2 FI
  37  13        IF w = 4 THEN v := 1 ELSE v := 2 FI
  38  16        IF w = 5 THEN v := 1 ELSE v := 2 FI
  39  19        IF w = 6 THEN v := 1 ELSE v := 2 FI
  40  22        IF w = 7 THEN v := 1 ELSE v := 2 FI
  41  25        IF w = 8 THEN v := 1 ELSE v := 2 FI
  42  28        IF w = 9 THEN v := 1 ELSE v := 2 FI
  43  31        IF w = 10 THEN v := 1 ELSE v := 2 FI
  44  34        IF w = 11 THEN v := 1 ELSE v := 2 FI
  45  37        IF w = 12 THEN v := 1 ELSE v := 2 FI
  46  40        IF w = 13 THEN v := 1 ELSE v := 2 FI
  47  43        IF w = 14 THEN v := 1 ELSE v := 2 FI
  48  46        IF w = 15 THEN v := 1 ELSE v := 2 FI
  49  49        IF w = 16 THEN v := 1 ELSE v := 2 FI
  50  52        IF w = 17 THEN v := 1 ELSE v := 2 FI
  51  55        IF w = 18 THEN v := 1 ELSE v := 2 FI
  52  58        IF w = 19 THEN v := 1 ELSE v := 2 FI
  53  61        IF w = 20 THEN v := 1 ELSE v := 2 FI
  54  64        IF w = 21 THEN v := 1 ELSE v := 2 FI
  55  67        IF w = 22 THEN v := 1 ELSE v := 2 FI
  56  70        IF w = 23 THEN v := 1 ELSE v := 2 FI
  57  73        IF w = 24 THEN v := 1 ELSE v := 2 FI
  58  76        IF w = 25 THEN v := 1 ELSE v := 2 FI
  59  79        IF w = 26 THEN v := 1 ELSE v := 2 FI
  60  82        IF w = 27 THEN v := 1 ELSE v := 2 FI
  61  85        IF w = 28 THEN v := 1 ELSE v := 2 FI
  62  88        IF w = 29 THEN v := 1 ELSE v := 2 FI
  63  91        IF w = 30 THEN v := 1 ELSE v := 2 FI
  64  94        IF w = 31 THEN v := 1 ELSE v := 2 FI
  65  97        IF w = 32 THEN v := 1 ELSE v := 2 FI
  66 100        IF w = 33 THEN v := 1 ELSE v := 2 FI
  67 103        IF w = 34 THEN v := 1 ELSE v := 2 FI
  68 106        IF w = 35 THEN v := 1 ELSE v := 2 FI
  69 109        IF w = 36 THEN v := 1 ELSE v := 2 FI
  70 112        IF w = 37 THEN v := 1 ELSE v := 2 FI
  71 115        IF w = 38 THEN v := 1 ELSE v := 2 FI
  72 118        IF w = 39 THEN v := 1 ELSE v := 2 FI
  73 121        IF w = 40 THEN v := 1 ELSE v := 2 FI
  74 124        IF w = 41 THEN v := 1 ELSE v := 2 FI
  75 127        IF w = 42 THEN v := 1 ELSE v := 2 FI
  76 130        IF w = 43 THEN v := 1 ELSE v := 2 FI
  77 133        IF w = 44 THEN v := 1 ELSE v := 2 FI
  78 136        IF w = 45 THEN v := 1 ELSE v := 2 FI
  79 139        IF w = 46 THEN v := 1 ELSE v := 2 FI
  80 142        IF w = 47 THEN v := 1 ELSE v := 2 FI
  81 145        IF w = 48 THEN v := 1 ELSE v := 2 FI
  82 148        IF w = 49 THEN v := 1 ELSE v := 2 FI
  83 151        IF w = 50 THEN v := 1 ELSE v := 2 FI
                                    ^
***error(S)   232
  84 154      END main
  85        
  86        END m
