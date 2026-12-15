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
  59  79      END main
  60        
  61        END m
