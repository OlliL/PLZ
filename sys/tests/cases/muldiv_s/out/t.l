plzsys 0.00                              
   1        m MODULE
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
  25        GLOBAL
  26          p0 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  27          LOCAL
  28            lv lw SHORT_INTEGER
  29            la AT
  30            lr RT
  31            lp PT
  32            c BYTE
  33          ENTRY
  34   1        r := gv * 0
  35   2        r := lv * 0
  36   3        r := ga[n] * 0
  37   4        r := gv * 1
  38   5        r := lv * 1
  39   6        r := ga[n] * 1
  40   7        r := gv * 2
  41   8        r := lv * 2
  42   9        r := ga[n] * 2
  43  10        r := gv * 3
  44  11        r := lv * 3
  45  12        r := ga[n] * 3
  46  13      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := gv * 4
  56   2        r := lv * 4
  57   3        r := ga[n] * 4
  58   4        r := gv * 5
  59   5        r := lv * 5
  60   6        r := ga[n] * 5
  61   7        r := gv * 6
  62   8        r := lv * 6
  63   9        r := ga[n] * 6
  64  10        r := gv * 8
  65  11        r := lv * 8
  66  12        r := ga[n] * 8
  67  13      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := gv * 10
  77   2        r := lv * 10
  78   3        r := ga[n] * 10
  79   4        r := gv * 16
  80   5        r := lv * 16
  81   6        r := ga[n] * 16
  82   7        r := gv * 32
  83   8        r := lv * 32
  84   9        r := ga[n] * 32
  85  10        r := gv * 64
  86  11        r := lv * 64
  87  12        r := ga[n] * 64
  88  13      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := gv * 100
  98   2        r := lv * 100
  99   3        r := ga[n] * 100
 100   4        r := gv / 1
 101   5        r := lv / 1
 102   6        r := ga[n] / 1
 103   7        r := gv / 2
 104   8        r := lv / 2
 105   9        r := ga[n] / 2
 106  10        r := gv / 3
 107  11        r := lv / 3
 108  12        r := ga[n] / 3
 109  13      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := gv / 4
 119   2        r := lv / 4
 120   3        r := ga[n] / 4
 121   4        r := gv / 5
 122   5        r := lv / 5
 123   6        r := ga[n] / 5
 124   7        r := gv / 6
 125   8        r := lv / 6
 126   9        r := ga[n] / 6
 127  10        r := gv / 8
 128  11        r := lv / 8
 129  12        r := ga[n] / 8
 130  13      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := gv / 10
 140   2        r := lv / 10
 141   3        r := ga[n] / 10
 142   4        r := gv / 16
 143   5        r := lv / 16
 144   6        r := ga[n] / 16
 145   7        r := gv / 32
 146   8        r := lv / 32
 147   9        r := ga[n] / 32
 148  10        r := gv / 64
 149  11        r := lv / 64
 150  12        r := ga[n] / 64
 151  13      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := gv / 100
 161   2        r := lv / 100
 162   3        r := ga[n] / 100
 163   4        r := gv MOD 1
 164   5        r := lv MOD 1
 165   6        r := ga[n] MOD 1
 166   7        r := gv MOD 2
 167   8        r := lv MOD 2
 168   9        r := ga[n] MOD 2
 169  10        r := gv MOD 3
 170  11        r := lv MOD 3
 171  12        r := ga[n] MOD 3
 172  13      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gv MOD 4
 182   2        r := lv MOD 4
 183   3        r := ga[n] MOD 4
 184   4        r := gv MOD 5
 185   5        r := lv MOD 5
 186   6        r := ga[n] MOD 5
 187   7        r := gv MOD 6
 188   8        r := lv MOD 6
 189   9        r := ga[n] MOD 6
 190  10        r := gv MOD 8
 191  11        r := lv MOD 8
 192  12        r := ga[n] MOD 8
 193  13      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := gv MOD 10
 203   2        r := lv MOD 10
 204   3        r := ga[n] MOD 10
 205   4        r := gv MOD 16
 206   5        r := lv MOD 16
 207   6        r := ga[n] MOD 16
 208   7        r := gv MOD 32
 209   8        r := lv MOD 32
 210   9        r := ga[n] MOD 32
 211  10        r := gv MOD 64
 212  11        r := lv MOD 64
 213  12        r := ga[n] MOD 64
 214  13      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := gv MOD 100
 224   2        r := lv MOD 100
 225   3        r := ga[n] MOD 100
 226   4        r := 0 * gv
 227   5        r := 1 * gv
 228   6        r := 2 * gv
 229   7        r := 3 * gv
 230   8        r := 4 * gv
 231   9        r := 5 * gv
 232  10        r := 6 * gv
 233  11        r := 8 * gv
 234  12        r := 10 * gv
 235  13      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := 16 * gv
 245   2        r := 32 * gv
 246   3        r := 64 * gv
 247   4        r := 100 * gv
 248   5        r := gv * (-1)
 249   6        r := gv * (-2)
 250   7        r := gv * (-3)
 251   8      END p10
 252        END m
