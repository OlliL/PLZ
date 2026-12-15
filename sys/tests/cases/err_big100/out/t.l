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
  33   1        w := w + 0 * v
  34   2        w := w + 1 * v
  35   3        w := w + 2 * v
  36   4        w := w + 3 * v
  37   5        w := w + 4 * v
  38   6        w := w + 5 * v
  39   7        w := w + 6 * v
  40   8        w := w + 7 * v
  41   9        w := w + 8 * v
  42  10        w := w + 9 * v
  43  11        w := w + 10 * v
  44  12        w := w + 11 * v
  45  13        w := w + 12 * v
  46  14        w := w + 13 * v
  47  15        w := w + 14 * v
  48  16        w := w + 15 * v
  49  17        w := w + 16 * v
  50  18        w := w + 17 * v
  51  19        w := w + 18 * v
  52  20        w := w + 19 * v
  53  21        w := w + 20 * v
  54  22        w := w + 21 * v
  55  23        w := w + 22 * v
  56  24        w := w + 23 * v
  57  25        w := w + 24 * v
  58  26        w := w + 25 * v
  59  27        w := w + 26 * v
  60  28        w := w + 27 * v
  61  29        w := w + 28 * v
  62  30        w := w + 29 * v
  63  31        w := w + 30 * v
  64  32        w := w + 31 * v
  65  33        w := w + 32 * v
  66  34        w := w + 33 * v
  67  35        w := w + 34 * v
  68  36        w := w + 35 * v
  69  37        w := w + 36 * v
  70  38        w := w + 37 * v
  71  39        w := w + 38 * v
  72  40        w := w + 39 * v
  73  41        w := w + 40 * v
  74  42        w := w + 41 * v
  75  43        w := w + 42 * v
  76  44        w := w + 43 * v
  77  45        w := w + 44 * v
  78  46        w := w + 45 * v
  79  47        w := w + 46 * v
  80  48        w := w + 47 * v
  81  49        w := w + 48 * v
  82  50        w := w + 49 * v
  83  51        w := w + 50 * v
  84  52        w := w + 51 * v
  85  53        w := w + 52 * v
  86  54        w := w + 53 * v
  87  55        w := w + 54 * v
  88  56        w := w + 55 * v
  89  57        w := w + 56 * v
  90  58        w := w + 57 * v
  91  59        w := w + 58 * v
  92  60        w := w + 59 * v
  93  61        w := w + 60 * v
  94  62        w := w + 61 * v
  95  63        w := w + 62 * v
  96  64        w := w + 63 * v
  97  65        w := w + 64 * v
  98  66        w := w + 65 * v
  99  67        w := w + 66 * v
 100  68        w := w + 67 * v
 101  69        w := w + 68 * v
 102  70        w := w + 69 * v
 103  71        w := w + 70 * v
 104  72        w := w + 71 * v
 105  73        w := w + 72 * v
 106  74        w := w + 73 * v
 107  75        w := w + 74 * v
 108  76        w := w + 75 * v
 109  77        w := w + 76 * v
 110  78        w := w + 77 * v
 111  79        w := w + 78 * v
 112  80        w := w + 79 * v
 113  81        w := w + 80 * v
 114  82        w := w + 81 * v
 115  83        w := w + 82 * v
 116  84        w := w + 83 * v
 117  85        w := w + 84 * v
 118  86        w := w + 85 * v
 119  87        w := w + 86 * v
 120  88        w := w + 87 * v
 121  89        w := w + 88 * v
 122  90        w := w + 89 * v
 123  91        w := w + 90 * v
 124  92        w := w + 91 * v
                              ^
***error(S)   232
 125  93        w := w + 92 * v
 126  94        w := w + 93 * v
 127  95        w := w + 94 * v
 128  96        w := w + 95 * v
 129  97        w := w + 96 * v
 130  98        w := w + 97 * v
 131  99        w := w + 98 * v
 132 100        w := w + 99 * v
 133 101      END main
 134        
 135        END m
