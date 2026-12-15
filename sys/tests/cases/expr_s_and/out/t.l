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
  34   1        r := gv AND gv
  35   2        r := gv AND ew
  36   3        r := gv AND lv
  37   4        r := gv AND pv
  38   5        r := gv AND pp^
  39   6        r := gv AND ga[2]
  40   7        r := gv AND la[n]
  41   8        r := gv AND gr.f1
  42   9        r := gv AND pr^.f1
  43  10        r := gv AND 1
  44  11        r := gv AND 5
  45  12        r := gv AND ef
  46  13      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := ew AND gv
  56   2        r := ew AND ew
  57   3        r := ew AND lv
  58   4        r := ew AND pv
  59   5        r := ew AND pp^
  60   6        r := ew AND ga[2]
  61   7        r := ew AND la[n]
  62   8        r := ew AND gr.f1
  63   9        r := ew AND pr^.f1
  64  10        r := ew AND 1
  65  11        r := ew AND 5
  66  12        r := ew AND ef
  67  13      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := lv AND gv
  77   2        r := lv AND ew
  78   3        r := lv AND lv
  79   4        r := lv AND pv
  80   5        r := lv AND pp^
  81   6        r := lv AND ga[2]
  82   7        r := lv AND la[n]
  83   8        r := lv AND gr.f1
  84   9        r := lv AND pr^.f1
  85  10        r := lv AND 1
  86  11        r := lv AND 5
  87  12        r := lv AND ef
  88  13      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := pv AND gv
  98   2        r := pv AND ew
  99   3        r := pv AND lv
 100   4        r := pv AND pv
 101   5        r := pv AND pp^
 102   6        r := pv AND ga[2]
 103   7        r := pv AND la[n]
 104   8        r := pv AND gr.f1
 105   9        r := pv AND pr^.f1
 106  10        r := pv AND 1
 107  11        r := pv AND 5
 108  12        r := pv AND ef
 109  13      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := pp^ AND gv
 119   2        r := pp^ AND ew
 120   3        r := pp^ AND lv
 121   4        r := pp^ AND pv
 122   5        r := pp^ AND pp^
 123   6        r := pp^ AND ga[2]
 124   7        r := pp^ AND la[n]
 125   8        r := pp^ AND gr.f1
 126   9        r := pp^ AND pr^.f1
 127  10        r := pp^ AND 1
 128  11        r := pp^ AND 5
 129  12        r := pp^ AND ef
 130  13      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := ga[2] AND gv
 140   2        r := ga[2] AND ew
 141   3        r := ga[2] AND lv
 142   4        r := ga[2] AND pv
 143   5        r := ga[2] AND pp^
 144   6        r := ga[2] AND ga[2]
 145   7        r := ga[2] AND la[n]
 146   8        r := ga[2] AND gr.f1
 147   9        r := ga[2] AND pr^.f1
 148  10        r := ga[2] AND 1
 149  11        r := ga[2] AND 5
 150  12        r := ga[2] AND ef
 151  13      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := la[n] AND gv
 161   2        r := la[n] AND ew
 162   3        r := la[n] AND lv
 163   4        r := la[n] AND pv
 164   5        r := la[n] AND pp^
 165   6        r := la[n] AND ga[2]
 166   7        r := la[n] AND la[n]
 167   8        r := la[n] AND gr.f1
 168   9        r := la[n] AND pr^.f1
 169  10        r := la[n] AND 1
 170  11        r := la[n] AND 5
 171  12        r := la[n] AND ef
 172  13      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gr.f1 AND gv
 182   2        r := gr.f1 AND ew
 183   3        r := gr.f1 AND lv
 184   4        r := gr.f1 AND pv
 185   5        r := gr.f1 AND pp^
 186   6        r := gr.f1 AND ga[2]
 187   7        r := gr.f1 AND la[n]
 188   8        r := gr.f1 AND gr.f1
 189   9        r := gr.f1 AND pr^.f1
 190  10        r := gr.f1 AND 1
 191  11        r := gr.f1 AND 5
 192  12        r := gr.f1 AND ef
 193  13      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := pr^.f1 AND gv
 203   2        r := pr^.f1 AND ew
 204   3        r := pr^.f1 AND lv
 205   4        r := pr^.f1 AND pv
 206   5        r := pr^.f1 AND pp^
 207   6        r := pr^.f1 AND ga[2]
 208   7        r := pr^.f1 AND la[n]
 209   8        r := pr^.f1 AND gr.f1
 210   9        r := pr^.f1 AND pr^.f1
 211  10        r := pr^.f1 AND 1
 212  11        r := pr^.f1 AND 5
 213  12        r := pr^.f1 AND ef
 214  13      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := 1 AND gv
 224   2        r := 1 AND ew
 225   3        r := 1 AND lv
 226   4        r := 1 AND pv
 227   5        r := 1 AND pp^
 228   6        r := 1 AND ga[2]
 229   7        r := 1 AND la[n]
 230   8        r := 1 AND gr.f1
 231   9        r := 1 AND pr^.f1
 232  10        r := 1 AND ef
 233  11        r := 5 AND gv
 234  12        r := 5 AND ew
 235  13      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := 5 AND lv
 245   2        r := 5 AND pv
 246   3        r := 5 AND pp^
 247   4        r := 5 AND ga[2]
 248   5        r := 5 AND la[n]
 249   6        r := 5 AND gr.f1
 250   7        r := 5 AND pr^.f1
 251   8        r := 5 AND ef
 252   9        r := ef AND gv
 253  10        r := ef AND ew
 254  11        r := ef AND lv
 255  12        r := ef AND pv
 256  13      END p10
 257          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 258          LOCAL
 259            lv lw SHORT_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        r := ef AND pp^
 266   2        r := ef AND ga[2]
 267   3        r := ef AND la[n]
 268   4        r := ef AND gr.f1
 269   5        r := ef AND pr^.f1
 270   6        r := ef AND 1
 271   7        r := ef AND 5
 272   8        r := ef AND ef
 273   9        gv := (gv AND pp^) AND gv
 274  10        gv := (gv AND ga[2]) AND gv
 275  11        gv := (gv AND la[n]) AND gv
 276  12        gv := (gv AND gr.f1) AND gv
 277  13      END p11
 278          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        gv := (ew AND pp^) AND ew
 287   2        gv := (ew AND ga[2]) AND ew
 288   3        gv := (ew AND la[n]) AND ew
 289   4        gv := (ew AND gr.f1) AND ew
 290   5        gv := (lv AND pp^) AND lv
 291   6        gv := (lv AND ga[2]) AND lv
 292   7        gv := (lv AND la[n]) AND lv
 293   8        gv := (lv AND gr.f1) AND lv
 294   9        gv := (pv AND pp^) AND pv
 295  10        gv := (pv AND ga[2]) AND pv
 296  11        gv := (pv AND la[n]) AND pv
 297  12        gv := (pv AND gr.f1) AND pv
 298  13      END p12
 299          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 300          LOCAL
 301            lv lw SHORT_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        lv := gv AND (pp^ AND gv)
 308   2        lv := gv AND (ga[2] AND gv)
 309   3        lv := gv AND (la[n] AND gv)
 310   4        lv := gv AND (gr.f1 AND gv)
 311   5        lv := ew AND (pp^ AND ew)
 312   6        lv := ew AND (ga[2] AND ew)
 313   7        lv := ew AND (la[n] AND ew)
 314   8        lv := ew AND (gr.f1 AND ew)
 315   9        lv := lv AND (pp^ AND lv)
 316  10        lv := lv AND (ga[2] AND lv)
 317  11        lv := lv AND (la[n] AND lv)
 318  12        lv := lv AND (gr.f1 AND lv)
 319  13      END p13
 320          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        lv := pv AND (pp^ AND pv)
 329   2        lv := pv AND (ga[2] AND pv)
 330   3        lv := pv AND (la[n] AND pv)
 331   4        lv := pv AND (gr.f1 AND pv)
 332   5      END p14
 333        END e
