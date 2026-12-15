plzsys 0.00                              
   1        m MODULE
   2        TYPE
   3          PT ^LONG_INTEGER
   4          AT ARRAY [10 LONG_INTEGER]
   5          RT RECORD [f0 BYTE f1 LONG_INTEGER f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew LONG_INTEGER
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (LONG_INTEGER)
  14          eg PROCEDURE (LONG_INTEGER) RETURNS (LONG_INTEGER)
  15        GLOBAL
  16          gv gw LONG_INTEGER
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv LONG_INTEGER
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        GLOBAL
  26          p0 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
  27          LOCAL
  28            lv lw LONG_INTEGER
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
  47          p1 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
  48          LOCAL
  49            lv lw LONG_INTEGER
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
  68          p2 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
  69          LOCAL
  70            lv lw LONG_INTEGER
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
  89          p3 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
  90          LOCAL
  91            lv lw LONG_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := gv * 100
  98   2        r := lv * 100
  99   3        r := ga[n] * 100
 100   4        r := gv * 128
 101   5        r := lv * 128
 102   6        r := ga[n] * 128
 103   7        r := gv * 255
 104   8        r := lv * 255
 105   9        r := ga[n] * 255
 106  10        r := gv * 256
 107  11        r := lv * 256
 108  12        r := ga[n] * 256
 109  13      END p3
 110          p4 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 111          LOCAL
 112            lv lw LONG_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := gv * 1024
 119   2        r := lv * 1024
 120   3        r := ga[n] * 1024
 121   4        r := gv * 4096
 122   5        r := lv * 4096
 123   6        r := ga[n] * 4096
 124   7        r := gv * 16384
 125   8        r := lv * 16384
 126   9        r := ga[n] * 16384
 127  10        r := gv / 1
 128  11        r := lv / 1
 129  12        r := ga[n] / 1
 130  13      END p4
 131          p5 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 132          LOCAL
 133            lv lw LONG_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := gv / 2
 140   2        r := lv / 2
 141   3        r := ga[n] / 2
 142   4        r := gv / 3
 143   5        r := lv / 3
 144   6        r := ga[n] / 3
 145   7        r := gv / 4
 146   8        r := lv / 4
 147   9        r := ga[n] / 4
 148  10        r := gv / 5
 149  11        r := lv / 5
 150  12        r := ga[n] / 5
 151  13      END p5
 152          p6 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 153          LOCAL
 154            lv lw LONG_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := gv / 6
 161   2        r := lv / 6
 162   3        r := ga[n] / 6
 163   4        r := gv / 8
 164   5        r := lv / 8
 165   6        r := ga[n] / 8
 166   7        r := gv / 10
 167   8        r := lv / 10
 168   9        r := ga[n] / 10
 169  10        r := gv / 16
 170  11        r := lv / 16
 171  12        r := ga[n] / 16
 172  13      END p6
 173          p7 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 174          LOCAL
 175            lv lw LONG_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gv / 32
 182   2        r := lv / 32
 183   3        r := ga[n] / 32
 184   4        r := gv / 64
 185   5        r := lv / 64
 186   6        r := ga[n] / 64
 187   7        r := gv / 100
 188   8        r := lv / 100
 189   9        r := ga[n] / 100
 190  10        r := gv / 128
 191  11        r := lv / 128
 192  12        r := ga[n] / 128
 193  13      END p7
 194          p8 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 195          LOCAL
 196            lv lw LONG_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := gv / 255
 203   2        r := lv / 255
 204   3        r := ga[n] / 255
 205   4        r := gv / 256
 206   5        r := lv / 256
 207   6        r := ga[n] / 256
 208   7        r := gv / 1024
 209   8        r := lv / 1024
 210   9        r := ga[n] / 1024
 211  10        r := gv / 4096
 212  11        r := lv / 4096
 213  12        r := ga[n] / 4096
 214  13      END p8
 215          p9 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 216          LOCAL
 217            lv lw LONG_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := gv / 16384
 224   2        r := lv / 16384
 225   3        r := ga[n] / 16384
 226   4        r := gv MOD 1
 227   5        r := lv MOD 1
 228   6        r := ga[n] MOD 1
 229   7        r := gv MOD 2
 230   8        r := lv MOD 2
 231   9        r := ga[n] MOD 2
 232  10        r := gv MOD 3
 233  11        r := lv MOD 3
 234  12        r := ga[n] MOD 3
 235  13      END p9
 236          p10 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 237          LOCAL
 238            lv lw LONG_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := gv MOD 4
 245   2        r := lv MOD 4
 246   3        r := ga[n] MOD 4
 247   4        r := gv MOD 5
 248   5        r := lv MOD 5
 249   6        r := ga[n] MOD 5
 250   7        r := gv MOD 6
 251   8        r := lv MOD 6
 252   9        r := ga[n] MOD 6
 253  10        r := gv MOD 8
 254  11        r := lv MOD 8
 255  12        r := ga[n] MOD 8
 256  13      END p10
 257          p11 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 258          LOCAL
 259            lv lw LONG_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        r := gv MOD 10
 266   2        r := lv MOD 10
 267   3        r := ga[n] MOD 10
 268   4        r := gv MOD 16
 269   5        r := lv MOD 16
 270   6        r := ga[n] MOD 16
 271   7        r := gv MOD 32
 272   8        r := lv MOD 32
 273   9        r := ga[n] MOD 32
 274  10        r := gv MOD 64
 275  11        r := lv MOD 64
 276  12        r := ga[n] MOD 64
 277  13      END p11
 278          p12 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 279          LOCAL
 280            lv lw LONG_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        r := gv MOD 100
 287   2        r := lv MOD 100
 288   3        r := ga[n] MOD 100
 289   4        r := gv MOD 128
 290   5        r := lv MOD 128
 291   6        r := ga[n] MOD 128
 292   7        r := gv MOD 255
 293   8        r := lv MOD 255
 294   9        r := ga[n] MOD 255
 295  10        r := gv MOD 256
 296  11        r := lv MOD 256
 297  12        r := ga[n] MOD 256
 298  13      END p12
 299          p13 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 300          LOCAL
 301            lv lw LONG_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        r := gv MOD 1024
 308   2        r := lv MOD 1024
 309   3        r := ga[n] MOD 1024
 310   4        r := gv MOD 4096
 311   5        r := lv MOD 4096
 312   6        r := ga[n] MOD 4096
 313   7        r := gv MOD 16384
 314   8        r := lv MOD 16384
 315   9        r := ga[n] MOD 16384
 316  10        r := 0 * gv
 317  11        r := 1 * gv
 318  12        r := 2 * gv
 319  13      END p13
 320          p14 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 321          LOCAL
 322            lv lw LONG_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        r := 3 * gv
 329   2        r := 4 * gv
 330   3        r := 5 * gv
 331   4        r := 6 * gv
 332   5        r := 8 * gv
 333   6        r := 10 * gv
 334   7        r := 16 * gv
 335   8        r := 32 * gv
 336   9        r := 64 * gv
 337  10        r := 100 * gv
 338  11        r := 128 * gv
 339  12        r := 255 * gv
 340  13      END p14
 341          p15 PROCEDURE (pv LONG_INTEGER, pp PT, pr PR, n WORD) RETURNS (r LONG_INTEGER)
 342          LOCAL
 343            lv lw LONG_INTEGER
 344            la AT
 345            lr RT
 346            lp PT
 347            c BYTE
 348          ENTRY
 349   1        r := 256 * gv
 350   2        r := 1024 * gv
 351   3        r := 4096 * gv
 352   4        r := 16384 * gv
 353   5        r := gv * (-1)
 354   6        r := gv * (-2)
 355   7        r := gv * (-3)
 356   8      END p15
 357        END m
