plzsys 0.00                              
   1        e MODULE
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
  34   1        r := gv - gv
  35   2        r := gv - ew
  36   3        r := gv - lv
  37   4        r := gv - pv
  38   5        r := gv - pp^
  39   6        r := gv - ga[2]
  40   7        r := gv - la[n]
  41   8        r := gv - gr.f1
  42   9        r := gv - pr^.f1
  43  10        r := gv - 1
  44  11        r := gv - 5
  45  12        r := gv - ef
  46  13      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := ew - gv
  56   2        r := ew - ew
  57   3        r := ew - lv
  58   4        r := ew - pv
  59   5        r := ew - pp^
  60   6        r := ew - ga[2]
  61   7        r := ew - la[n]
  62   8        r := ew - gr.f1
  63   9        r := ew - pr^.f1
  64  10        r := ew - 1
  65  11        r := ew - 5
  66  12        r := ew - ef
  67  13      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := lv - gv
  77   2        r := lv - ew
  78   3        r := lv - lv
  79   4        r := lv - pv
  80   5        r := lv - pp^
  81   6        r := lv - ga[2]
  82   7        r := lv - la[n]
  83   8        r := lv - gr.f1
  84   9        r := lv - pr^.f1
  85  10        r := lv - 1
  86  11        r := lv - 5
  87  12        r := lv - ef
  88  13      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := pv - gv
  98   2        r := pv - ew
  99   3        r := pv - lv
 100   4        r := pv - pv
 101   5        r := pv - pp^
 102   6        r := pv - ga[2]
 103   7        r := pv - la[n]
 104   8        r := pv - gr.f1
 105   9        r := pv - pr^.f1
 106  10        r := pv - 1
 107  11        r := pv - 5
 108  12        r := pv - ef
 109  13      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := pp^ - gv
 119   2        r := pp^ - ew
 120   3        r := pp^ - lv
 121   4        r := pp^ - pv
 122   5        r := pp^ - pp^
 123   6        r := pp^ - ga[2]
 124   7        r := pp^ - la[n]
 125   8        r := pp^ - gr.f1
 126   9        r := pp^ - pr^.f1
 127  10        r := pp^ - 1
 128  11        r := pp^ - 5
 129  12        r := pp^ - ef
 130  13      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := ga[2] - gv
 140   2        r := ga[2] - ew
 141   3        r := ga[2] - lv
 142   4        r := ga[2] - pv
 143   5        r := ga[2] - pp^
 144   6        r := ga[2] - ga[2]
 145   7        r := ga[2] - la[n]
 146   8        r := ga[2] - gr.f1
 147   9        r := ga[2] - pr^.f1
 148  10        r := ga[2] - 1
 149  11        r := ga[2] - 5
 150  12        r := ga[2] - ef
 151  13      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := la[n] - gv
 161   2        r := la[n] - ew
 162   3        r := la[n] - lv
 163   4        r := la[n] - pv
 164   5        r := la[n] - pp^
 165   6        r := la[n] - ga[2]
 166   7        r := la[n] - la[n]
 167   8        r := la[n] - gr.f1
 168   9        r := la[n] - pr^.f1
 169  10        r := la[n] - 1
 170  11        r := la[n] - 5
 171  12        r := la[n] - ef
 172  13      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gr.f1 - gv
 182   2        r := gr.f1 - ew
 183   3        r := gr.f1 - lv
 184   4        r := gr.f1 - pv
 185   5        r := gr.f1 - pp^
 186   6        r := gr.f1 - ga[2]
 187   7        r := gr.f1 - la[n]
 188   8        r := gr.f1 - gr.f1
 189   9        r := gr.f1 - pr^.f1
 190  10        r := gr.f1 - 1
 191  11        r := gr.f1 - 5
 192  12        r := gr.f1 - ef
 193  13      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := pr^.f1 - gv
 203   2        r := pr^.f1 - ew
 204   3        r := pr^.f1 - lv
 205   4        r := pr^.f1 - pv
 206   5        r := pr^.f1 - pp^
 207   6        r := pr^.f1 - ga[2]
 208   7        r := pr^.f1 - la[n]
 209   8        r := pr^.f1 - gr.f1
 210   9        r := pr^.f1 - pr^.f1
 211  10        r := pr^.f1 - 1
 212  11        r := pr^.f1 - 5
 213  12        r := pr^.f1 - ef
 214  13      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := 1 - gv
 224   2        r := 1 - ew
 225   3        r := 1 - lv
 226   4        r := 1 - pv
 227   5        r := 1 - pp^
 228   6        r := 1 - ga[2]
 229   7        r := 1 - la[n]
 230   8        r := 1 - gr.f1
 231   9        r := 1 - pr^.f1
 232  10        r := 1 - ef
 233  11        r := 5 - gv
 234  12        r := 5 - ew
 235  13      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := 5 - lv
 245   2        r := 5 - pv
 246   3        r := 5 - pp^
 247   4        r := 5 - ga[2]
 248   5        r := 5 - la[n]
 249   6        r := 5 - gr.f1
 250   7        r := 5 - pr^.f1
 251   8        r := 5 - ef
 252   9        r := ef - gv
 253  10        r := ef - ew
 254  11        r := ef - lv
 255  12        r := ef - pv
 256  13      END p10
 257          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 258          LOCAL
 259            lv lw SHORT_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        r := ef - pp^
 266   2        r := ef - ga[2]
 267   3        r := ef - la[n]
 268   4        r := ef - gr.f1
 269   5        r := ef - pr^.f1
 270   6        r := ef - 1
 271   7        r := ef - 5
 272   8        r := ef - ef
 273   9        gv := (gv - pp^) - gv
 274  10        gv := (gv - ga[2]) - gv
 275  11        gv := (gv - la[n]) - gv
 276  12        gv := (gv - gr.f1) - gv
 277  13      END p11
 278          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        gv := (ew - pp^) - ew
 287   2        gv := (ew - ga[2]) - ew
 288   3        gv := (ew - la[n]) - ew
 289   4        gv := (ew - gr.f1) - ew
 290   5        gv := (lv - pp^) - lv
 291   6        gv := (lv - ga[2]) - lv
 292   7        gv := (lv - la[n]) - lv
 293   8        gv := (lv - gr.f1) - lv
 294   9        gv := (pv - pp^) - pv
 295  10        gv := (pv - ga[2]) - pv
 296  11        gv := (pv - la[n]) - pv
 297  12        gv := (pv - gr.f1) - pv
 298  13      END p12
 299          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 300          LOCAL
 301            lv lw SHORT_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        lv := gv - (pp^ - gv)
 308   2        lv := gv - (ga[2] - gv)
 309   3        lv := gv - (la[n] - gv)
 310   4        lv := gv - (gr.f1 - gv)
 311   5        lv := ew - (pp^ - ew)
 312   6        lv := ew - (ga[2] - ew)
 313   7        lv := ew - (la[n] - ew)
 314   8        lv := ew - (gr.f1 - ew)
 315   9        lv := lv - (pp^ - lv)
 316  10        lv := lv - (ga[2] - lv)
 317  11        lv := lv - (la[n] - lv)
 318  12        lv := lv - (gr.f1 - lv)
 319  13      END p13
 320          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        lv := pv - (pp^ - pv)
 329   2        lv := pv - (ga[2] - pv)
 330   3        lv := pv - (la[n] - pv)
 331   4        lv := pv - (gr.f1 - pv)
 332   5      END p14
 333        END e
