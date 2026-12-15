plzsys 0.00                              
   1        c MODULE
   2        TYPE
   3          PT ^INTEGER
   4          AT ARRAY [10 INTEGER]
   5          RT RECORD [f0 BYTE f1 INTEGER f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew INTEGER
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (INTEGER)
  14          eg PROCEDURE (INTEGER) RETURNS (INTEGER)
  15        GLOBAL
  16          gv gw INTEGER
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv INTEGER
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        GLOBAL
  26          p0 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  27          LOCAL
  28            lv lw INTEGER
  29            la AT
  30            lr RT
  31            lp PT
  32            c BYTE
  33          ENTRY
  34   1        IF gv = 1 ANDIF lv = 2 THEN c := 1 FI
  35   3        IF gv = 1 ORIF lv = 2 THEN c := 1 FI
  36   5        IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN c := 1 FI
  37   7        IF gv < lv ORIF lv < pv ORIF pv < ew THEN c := 1 FI
  38   9        IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN c := 1 FI
  39  11        IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN c := 1 FI
  40  13        IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN c := 1 FI
  41  15        IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN c := 1 FI
  42  17      END p0
  43          p1 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  44          LOCAL
  45            lv lw INTEGER
  46            la AT
  47            lr RT
  48            lp PT
  49            c BYTE
  50          ENTRY
  51   1        IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN c := 1 FI
  52   3        IF ef = 1 ANDIF ef = 2 THEN c := 1 FI
  53   5        IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN c := 1 FI
  54   7        IF gv = 1 ANDIF lv = 2 THEN c := 1 ELSE c := 2 FI
  55  10        IF gv = 1 ORIF lv = 2 THEN c := 1 ELSE c := 2 FI
  56  13        IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN c := 1 ELSE c := 2 FI
  57  16        IF gv < lv ORIF lv < pv ORIF pv < ew THEN c := 1 ELSE c := 2 FI
  58  19        IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN c := 1 ELSE c := 2 FI
  59  22      END p1
  60          p2 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  61          LOCAL
  62            lv lw INTEGER
  63            la AT
  64            lr RT
  65            lp PT
  66            c BYTE
  67          ENTRY
  68   1        IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN c := 1 ELSE c := 2 FI
  69   4        IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN c := 1 ELSE c := 2 FI
  70   7        IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN c := 1 ELSE c := 2 FI
  71  10        IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN c := 1 ELSE c := 2 FI
  72  13        IF ef = 1 ANDIF ef = 2 THEN c := 1 ELSE c := 2 FI
  73  16        IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN c := 1 ELSE c := 2 FI
  74  19        DO IF gv = 1 ANDIF lv = 2 THEN EXIT FI gv += 1 OD
  75  21        DO IF gv = 1 ORIF lv = 2 THEN EXIT FI gv += 1 OD
  76  23      END p2
  77          p3 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  78          LOCAL
  79            lv lw INTEGER
  80            la AT
  81            lr RT
  82            lp PT
  83            c BYTE
  84          ENTRY
  85   1        DO IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN EXIT FI gv += 1 OD
  86   3        DO IF gv < lv ORIF lv < pv ORIF pv < ew THEN EXIT FI gv += 1 OD
  87   5        DO IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN EXIT FI gv += 1 OD
  88   7        DO IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN EXIT FI gv += 1 OD
  89   9        DO IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN EXIT FI gv += 1 OD
  90  11        DO IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN EXIT FI gv += 1 OD
  91  13        DO IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN EXIT FI gv += 1 OD
  92  15        DO IF ef = 1 ANDIF ef = 2 THEN EXIT FI gv += 1 OD
  93  17      END p3
  94          p4 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  95          LOCAL
  96            lv lw INTEGER
  97            la AT
  98            lr RT
  99            lp PT
 100            c BYTE
 101          ENTRY
 102   1        DO IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN EXIT FI gv += 1 OD
 103   3        DO IF gv = 1 ANDIF lv = 2 THEN gv += 1 ELSE EXIT FI OD
 104   5        DO IF gv = 1 ORIF lv = 2 THEN gv += 1 ELSE EXIT FI OD
 105   7        DO IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN gv += 1 ELSE EXIT FI OD
 106   9        DO IF gv < lv ORIF lv < pv ORIF pv < ew THEN gv += 1 ELSE EXIT FI OD
 107  11        DO IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
 108  13        DO IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
 109  15        DO IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
 110  17      END p4
 111          p5 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 112          LOCAL
 113            lv lw INTEGER
 114            la AT
 115            lr RT
 116            lp PT
 117            c BYTE
 118          ENTRY
 119   1        DO IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN gv += 1 ELSE EXIT FI OD
 120   3        DO IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN gv += 1 ELSE EXIT FI OD
 121   5        DO IF ef = 1 ANDIF ef = 2 THEN gv += 1 ELSE EXIT FI OD
 122   7        DO IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN gv += 1 ELSE EXIT FI OD
 123   9      END p5
 124        END c
