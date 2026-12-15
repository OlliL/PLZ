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
  34   1        r := gv OR gv
  35   2        r := gv OR ew
  36   3        r := gv OR lv
  37   4        r := gv OR pv
  38   5        r := gv OR pp^
  39   6        r := gv OR ga[2]
  40   7        r := gv OR la[n]
  41   8        r := gv OR gr.f1
  42   9        r := gv OR pr^.f1
  43  10        r := gv OR 1
  44  11        r := gv OR 5
  45  12        r := gv OR ef
  46  13      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := ew OR gv
  56   2        r := ew OR ew
  57   3        r := ew OR lv
  58   4        r := ew OR pv
  59   5        r := ew OR pp^
  60   6        r := ew OR ga[2]
  61   7        r := ew OR la[n]
  62   8        r := ew OR gr.f1
  63   9        r := ew OR pr^.f1
  64  10        r := ew OR 1
  65  11        r := ew OR 5
  66  12        r := ew OR ef
  67  13      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := lv OR gv
  77   2        r := lv OR ew
  78   3        r := lv OR lv
  79   4        r := lv OR pv
  80   5        r := lv OR pp^
  81   6        r := lv OR ga[2]
  82   7        r := lv OR la[n]
  83   8        r := lv OR gr.f1
  84   9        r := lv OR pr^.f1
  85  10        r := lv OR 1
  86  11        r := lv OR 5
  87  12        r := lv OR ef
  88  13      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := pv OR gv
  98   2        r := pv OR ew
  99   3        r := pv OR lv
 100   4        r := pv OR pv
 101   5        r := pv OR pp^
 102   6        r := pv OR ga[2]
 103   7        r := pv OR la[n]
 104   8        r := pv OR gr.f1
 105   9        r := pv OR pr^.f1
 106  10        r := pv OR 1
 107  11        r := pv OR 5
 108  12        r := pv OR ef
 109  13      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := pp^ OR gv
 119   2        r := pp^ OR ew
 120   3        r := pp^ OR lv
 121   4        r := pp^ OR pv
 122   5        r := pp^ OR pp^
 123   6        r := pp^ OR ga[2]
 124   7        r := pp^ OR la[n]
 125   8        r := pp^ OR gr.f1
 126   9        r := pp^ OR pr^.f1
 127  10        r := pp^ OR 1
 128  11        r := pp^ OR 5
 129  12        r := pp^ OR ef
 130  13      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := ga[2] OR gv
 140   2        r := ga[2] OR ew
 141   3        r := ga[2] OR lv
 142   4        r := ga[2] OR pv
 143   5        r := ga[2] OR pp^
 144   6        r := ga[2] OR ga[2]
 145   7        r := ga[2] OR la[n]
 146   8        r := ga[2] OR gr.f1
 147   9        r := ga[2] OR pr^.f1
 148  10        r := ga[2] OR 1
 149  11        r := ga[2] OR 5
 150  12        r := ga[2] OR ef
 151  13      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := la[n] OR gv
 161   2        r := la[n] OR ew
 162   3        r := la[n] OR lv
 163   4        r := la[n] OR pv
 164   5        r := la[n] OR pp^
 165   6        r := la[n] OR ga[2]
 166   7        r := la[n] OR la[n]
 167   8        r := la[n] OR gr.f1
 168   9        r := la[n] OR pr^.f1
 169  10        r := la[n] OR 1
 170  11        r := la[n] OR 5
 171  12        r := la[n] OR ef
 172  13      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gr.f1 OR gv
 182   2        r := gr.f1 OR ew
 183   3        r := gr.f1 OR lv
 184   4        r := gr.f1 OR pv
 185   5        r := gr.f1 OR pp^
 186   6        r := gr.f1 OR ga[2]
 187   7        r := gr.f1 OR la[n]
 188   8        r := gr.f1 OR gr.f1
 189   9        r := gr.f1 OR pr^.f1
 190  10        r := gr.f1 OR 1
 191  11        r := gr.f1 OR 5
 192  12        r := gr.f1 OR ef
 193  13      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := pr^.f1 OR gv
 203   2        r := pr^.f1 OR ew
 204   3        r := pr^.f1 OR lv
 205   4        r := pr^.f1 OR pv
 206   5        r := pr^.f1 OR pp^
 207   6        r := pr^.f1 OR ga[2]
 208   7        r := pr^.f1 OR la[n]
 209   8        r := pr^.f1 OR gr.f1
 210   9        r := pr^.f1 OR pr^.f1
 211  10        r := pr^.f1 OR 1
 212  11        r := pr^.f1 OR 5
 213  12        r := pr^.f1 OR ef
 214  13      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := 1 OR gv
 224   2        r := 1 OR ew
 225   3        r := 1 OR lv
 226   4        r := 1 OR pv
 227   5        r := 1 OR pp^
 228   6        r := 1 OR ga[2]
 229   7        r := 1 OR la[n]
 230   8        r := 1 OR gr.f1
 231   9        r := 1 OR pr^.f1
 232  10        r := 1 OR ef
 233  11        r := 5 OR gv
 234  12        r := 5 OR ew
 235  13      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := 5 OR lv
 245   2        r := 5 OR pv
 246   3        r := 5 OR pp^
 247   4        r := 5 OR ga[2]
 248   5        r := 5 OR la[n]
 249   6        r := 5 OR gr.f1
 250   7        r := 5 OR pr^.f1
 251   8        r := 5 OR ef
 252   9        r := ef OR gv
 253  10        r := ef OR ew
 254  11        r := ef OR lv
 255  12        r := ef OR pv
 256  13      END p10
 257          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 258          LOCAL
 259            lv lw SHORT_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        r := ef OR pp^
 266   2        r := ef OR ga[2]
 267   3        r := ef OR la[n]
 268   4        r := ef OR gr.f1
 269   5        r := ef OR pr^.f1
 270   6        r := ef OR 1
 271   7        r := ef OR 5
 272   8        r := ef OR ef
 273   9        gv := (gv OR pp^) OR gv
 274  10        gv := (gv OR ga[2]) OR gv
 275  11        gv := (gv OR la[n]) OR gv
 276  12        gv := (gv OR gr.f1) OR gv
 277  13      END p11
 278          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        gv := (ew OR pp^) OR ew
 287   2        gv := (ew OR ga[2]) OR ew
 288   3        gv := (ew OR la[n]) OR ew
 289   4        gv := (ew OR gr.f1) OR ew
 290   5        gv := (lv OR pp^) OR lv
 291   6        gv := (lv OR ga[2]) OR lv
 292   7        gv := (lv OR la[n]) OR lv
 293   8        gv := (lv OR gr.f1) OR lv
 294   9        gv := (pv OR pp^) OR pv
 295  10        gv := (pv OR ga[2]) OR pv
 296  11        gv := (pv OR la[n]) OR pv
 297  12        gv := (pv OR gr.f1) OR pv
 298  13      END p12
 299          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 300          LOCAL
 301            lv lw SHORT_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        lv := gv OR (pp^ OR gv)
 308   2        lv := gv OR (ga[2] OR gv)
 309   3        lv := gv OR (la[n] OR gv)
 310   4        lv := gv OR (gr.f1 OR gv)
 311   5        lv := ew OR (pp^ OR ew)
 312   6        lv := ew OR (ga[2] OR ew)
 313   7        lv := ew OR (la[n] OR ew)
 314   8        lv := ew OR (gr.f1 OR ew)
 315   9        lv := lv OR (pp^ OR lv)
 316  10        lv := lv OR (ga[2] OR lv)
 317  11        lv := lv OR (la[n] OR lv)
 318  12        lv := lv OR (gr.f1 OR lv)
 319  13      END p13
 320          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        lv := pv OR (pp^ OR pv)
 329   2        lv := pv OR (ga[2] OR pv)
 330   3        lv := pv OR (la[n] OR pv)
 331   4        lv := pv OR (gr.f1 OR pv)
 332   5      END p14
 333        END e
