plzsys 0.00                              
   1        n MODULE
   2        TYPE
   3          PT ^SHORT_INTEGER
   4          AT ARRAY [10 SHORT_INTEGER]
   5          RT RECORD [f0 BYTE f1 SHORT_INTEGER f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew SHORT_INTEGER
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (SHORT_INTEGER)
  14          eg PROCEDURE (SHORT_INTEGER) RETURNS (SHORT_INTEGER)
  15        GLOBAL
  16          gv gw SHORT_INTEGER
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv SHORT_INTEGER
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        EXTERNAL
  26          f1 PROCEDURE (SHORT_INTEGER)
  27          f2 PROCEDURE (SHORT_INTEGER SHORT_INTEGER)
  28          f3 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER)
  29          f4 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER)
  30          f5 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER)
  31          f6 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER)
  32          f7 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER)
  33          f8 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_
  34          f9 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_
  35          f10 PROCEDURE (SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT_INTEGER SHORT
  36        GLOBAL
  37          p0 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  38          LOCAL
  39            lv lw SHORT_INTEGER
  40            la AT
  41            lr RT
  42            lp PT
  43            c BYTE
  44          ENTRY
  45   1        f1(1)
  46   2        f1(gv)
  47   3        f1(lv)
  48   4        f1(pv)
  49   5        f1(pp^)
  50   6        f1(ef)
  51   7        f1(eg(gv))
  52   8        f2(1, 1)
  53   9        f2(gv, gv)
  54  10        f2(lv, gv)
  55  11      END p0
  56          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  57          LOCAL
  58            lv lw SHORT_INTEGER
  59            la AT
  60            lr RT
  61            lp PT
  62            c BYTE
  63          ENTRY
  64   1        f2(pv, 2)
  65   2        f2(pp^, ga[k])
  66   3        f2(ef, gv)
  67   4        f2(eg(gv), ef)
  68   5        f3(1, 1, 1)
  69   6        f3(gv, gv, gv)
  70   7        f3(lv, gv, lv)
  71   8        f3(pv, 2, gv + 1)
  72   9        f3(pp^, ga[k], (-gv))
  73  10        f3(ef, gv, ef)
  74  11      END p1
  75          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  76          LOCAL
  77            lv lw SHORT_INTEGER
  78            la AT
  79            lr RT
  80            lp PT
  81            c BYTE
  82          ENTRY
  83   1        f3(eg(gv), ef, lv + gv)
  84   2        f4(1, 1, 1, 1)
  85   3        f4(gv, gv, gv, gv)
  86   4        f4(lv, gv, lv, gv)
  87   5        f4(pv, 2, gv + 1, pv)
  88   6        f4(pp^, ga[k], (-gv), pp^)
  89   7        f4(ef, gv, ef, gv)
  90   8        f4(eg(gv), ef, lv + gv, eg(gv))
  91   9        f5(1, 1, 1, 1, 1)
  92  10        f5(gv, gv, gv, gv, gv)
  93  11      END p2
  94          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  95          LOCAL
  96            lv lw SHORT_INTEGER
  97            la AT
  98            lr RT
  99            lp PT
 100            c BYTE
 101          ENTRY
 102   1        f5(lv, gv, lv, gv, lv)
 103   2        f5(pv, 2, gv + 1, pv, 2)
 104   3        f5(pp^, ga[k], (-gv), pp^, ga[k])
 105   4        f5(ef, gv, ef, gv, ef)
 106   5        f5(eg(gv), ef, lv + gv, eg(gv), ef)
 107   6        f6(1, 1, 1, 1, 1, 1)
 108   7        f6(gv, gv, gv, gv, gv, gv)
 109   8        f6(lv, gv, lv, gv, lv, gv)
 110   9        f6(pv, 2, gv + 1, pv, 2, gv + 1)
 111  10        f6(pp^, ga[k], (-gv), pp^, ga[k], (-gv))
 112  11      END p3
 113          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 114          LOCAL
 115            lv lw SHORT_INTEGER
 116            la AT
 117            lr RT
 118            lp PT
 119            c BYTE
 120          ENTRY
 121   1        f6(ef, gv, ef, gv, ef, gv)
 122   2        f6(eg(gv), ef, lv + gv, eg(gv), ef, lv + gv)
 123   3        f7(1, 1, 1, 1, 1, 1, 1)
 124   4        f7(gv, gv, gv, gv, gv, gv, gv)
 125   5        f7(lv, gv, lv, gv, lv, gv, lv)
 126   6        f8(1, 1, 1, 1, 1, 1, 1, 1)
 127   7        f8(gv, gv, gv, gv, gv, gv, gv, gv)
 128   8        f8(lv, gv, lv, gv, lv, gv, lv, gv)
 129   9        f9(1, 1, 1, 1, 1, 1, 1, 1, 1)
 130  10        f9(gv, gv, gv, gv, gv, gv, gv, gv, gv)
 131  11      END p4
 132          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 133          LOCAL
 134            lv lw SHORT_INTEGER
 135            la AT
 136            lr RT
 137            lp PT
 138            c BYTE
 139          ENTRY
 140   1        f9(lv, gv, lv, gv, lv, gv, lv, gv, lv)
 141   2        f10(1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
 142   3        f10(gv, gv, gv, gv, gv, gv, gv, gv, gv, gv)
 143   4        f10(lv, gv, lv, gv, lv, gv, lv, gv, lv, gv)
 144   5      END p5
 145        END n
