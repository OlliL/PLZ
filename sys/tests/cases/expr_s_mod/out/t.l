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
  34   1        r := gv MOD gv
  35   2        r := gv MOD ew
  36   3        r := gv MOD lv
  37   4        r := gv MOD pv
  38   5        r := gv MOD pp^
  39   6        r := gv MOD ga[2]
  40   7        r := gv MOD la[n]
  41   8        r := gv MOD gr.f1
  42   9        r := gv MOD pr^.f1
  43  10        r := gv MOD 1
  44  11        r := gv MOD 5
  45  12        r := gv MOD ef
  46  13      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := ew MOD gv
  56   2        r := ew MOD ew
  57   3        r := ew MOD lv
  58   4        r := ew MOD pv
  59   5        r := ew MOD pp^
  60   6        r := ew MOD ga[2]
  61   7        r := ew MOD la[n]
  62   8        r := ew MOD gr.f1
  63   9        r := ew MOD pr^.f1
  64  10        r := ew MOD 1
  65  11        r := ew MOD 5
  66  12        r := ew MOD ef
  67  13      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := lv MOD gv
  77   2        r := lv MOD ew
  78   3        r := lv MOD lv
  79   4        r := lv MOD pv
  80   5        r := lv MOD pp^
  81   6        r := lv MOD ga[2]
  82   7        r := lv MOD la[n]
  83   8        r := lv MOD gr.f1
  84   9        r := lv MOD pr^.f1
  85  10        r := lv MOD 1
  86  11        r := lv MOD 5
  87  12        r := lv MOD ef
  88  13      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := pv MOD gv
  98   2        r := pv MOD ew
  99   3        r := pv MOD lv
 100   4        r := pv MOD pv
 101   5        r := pv MOD pp^
 102   6        r := pv MOD ga[2]
 103   7        r := pv MOD la[n]
 104   8        r := pv MOD gr.f1
 105   9        r := pv MOD pr^.f1
 106  10        r := pv MOD 1
 107  11        r := pv MOD 5
 108  12        r := pv MOD ef
 109  13      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := pp^ MOD gv
 119   2        r := pp^ MOD ew
 120   3        r := pp^ MOD lv
 121   4        r := pp^ MOD pv
 122   5        r := pp^ MOD pp^
 123   6        r := pp^ MOD ga[2]
 124   7        r := pp^ MOD la[n]
 125   8        r := pp^ MOD gr.f1
 126   9        r := pp^ MOD pr^.f1
 127  10        r := pp^ MOD 1
 128  11        r := pp^ MOD 5
 129  12        r := pp^ MOD ef
 130  13      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := ga[2] MOD gv
 140   2        r := ga[2] MOD ew
 141   3        r := ga[2] MOD lv
 142   4        r := ga[2] MOD pv
 143   5        r := ga[2] MOD pp^
 144   6        r := ga[2] MOD ga[2]
 145   7        r := ga[2] MOD la[n]
 146   8        r := ga[2] MOD gr.f1
 147   9        r := ga[2] MOD pr^.f1
 148  10        r := ga[2] MOD 1
 149  11        r := ga[2] MOD 5
 150  12        r := ga[2] MOD ef
 151  13      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := la[n] MOD gv
 161   2        r := la[n] MOD ew
 162   3        r := la[n] MOD lv
 163   4        r := la[n] MOD pv
 164   5        r := la[n] MOD pp^
 165   6        r := la[n] MOD ga[2]
 166   7        r := la[n] MOD la[n]
 167   8        r := la[n] MOD gr.f1
 168   9        r := la[n] MOD pr^.f1
 169  10        r := la[n] MOD 1
 170  11        r := la[n] MOD 5
 171  12        r := la[n] MOD ef
 172  13      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := gr.f1 MOD gv
 182   2        r := gr.f1 MOD ew
 183   3        r := gr.f1 MOD lv
 184   4        r := gr.f1 MOD pv
 185   5        r := gr.f1 MOD pp^
 186   6        r := gr.f1 MOD ga[2]
 187   7        r := gr.f1 MOD la[n]
 188   8        r := gr.f1 MOD gr.f1
 189   9        r := gr.f1 MOD pr^.f1
 190  10        r := gr.f1 MOD 1
 191  11        r := gr.f1 MOD 5
 192  12        r := gr.f1 MOD ef
 193  13      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := pr^.f1 MOD gv
 203   2        r := pr^.f1 MOD ew
 204   3        r := pr^.f1 MOD lv
 205   4        r := pr^.f1 MOD pv
 206   5        r := pr^.f1 MOD pp^
 207   6        r := pr^.f1 MOD ga[2]
 208   7        r := pr^.f1 MOD la[n]
 209   8        r := pr^.f1 MOD gr.f1
 210   9        r := pr^.f1 MOD pr^.f1
 211  10        r := pr^.f1 MOD 1
 212  11        r := pr^.f1 MOD 5
 213  12        r := pr^.f1 MOD ef
 214  13      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        r := 1 MOD gv
 224   2        r := 1 MOD ew
 225   3        r := 1 MOD lv
 226   4        r := 1 MOD pv
 227   5        r := 1 MOD pp^
 228   6        r := 1 MOD ga[2]
 229   7        r := 1 MOD la[n]
 230   8        r := 1 MOD gr.f1
 231   9        r := 1 MOD pr^.f1
 232  10        r := 1 MOD ef
 233  11        r := 5 MOD gv
 234  12        r := 5 MOD ew
 235  13      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        r := 5 MOD lv
 245   2        r := 5 MOD pv
 246   3        r := 5 MOD pp^
 247   4        r := 5 MOD ga[2]
 248   5        r := 5 MOD la[n]
 249   6        r := 5 MOD gr.f1
 250   7        r := 5 MOD pr^.f1
 251   8        r := 5 MOD ef
 252   9        r := ef MOD gv
 253  10        r := ef MOD ew
 254  11        r := ef MOD lv
 255  12        r := ef MOD pv
 256  13      END p10
 257          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 258          LOCAL
 259            lv lw SHORT_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        r := ef MOD pp^
 266   2        r := ef MOD ga[2]
 267   3        r := ef MOD la[n]
 268   4        r := ef MOD gr.f1
 269   5        r := ef MOD pr^.f1
 270   6        r := ef MOD 1
 271   7        r := ef MOD 5
 272   8        r := ef MOD ef
 273   9        gv := (gv MOD pp^) MOD gv
 274  10        gv := (gv MOD ga[2]) MOD gv
 275  11        gv := (gv MOD la[n]) MOD gv
 276  12        gv := (gv MOD gr.f1) MOD gv
 277  13      END p11
 278          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        gv := (ew MOD pp^) MOD ew
 287   2        gv := (ew MOD ga[2]) MOD ew
 288   3        gv := (ew MOD la[n]) MOD ew
 289   4        gv := (ew MOD gr.f1) MOD ew
 290   5        gv := (lv MOD pp^) MOD lv
 291   6        gv := (lv MOD ga[2]) MOD lv
 292   7        gv := (lv MOD la[n]) MOD lv
 293   8        gv := (lv MOD gr.f1) MOD lv
 294   9        gv := (pv MOD pp^) MOD pv
 295  10        gv := (pv MOD ga[2]) MOD pv
 296  11        gv := (pv MOD la[n]) MOD pv
 297  12        gv := (pv MOD gr.f1) MOD pv
 298  13      END p12
 299          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 300          LOCAL
 301            lv lw SHORT_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        lv := gv MOD (pp^ MOD gv)
 308   2        lv := gv MOD (ga[2] MOD gv)
 309   3        lv := gv MOD (la[n] MOD gv)
 310   4        lv := gv MOD (gr.f1 MOD gv)
 311   5        lv := ew MOD (pp^ MOD ew)
 312   6        lv := ew MOD (ga[2] MOD ew)
 313   7        lv := ew MOD (la[n] MOD ew)
 314   8        lv := ew MOD (gr.f1 MOD ew)
 315   9        lv := lv MOD (pp^ MOD lv)
 316  10        lv := lv MOD (ga[2] MOD lv)
 317  11        lv := lv MOD (la[n] MOD lv)
 318  12        lv := lv MOD (gr.f1 MOD lv)
 319  13      END p13
 320          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        lv := pv MOD (pp^ MOD pv)
 329   2        lv := pv MOD (ga[2] MOD pv)
 330   3        lv := pv MOD (la[n] MOD pv)
 331   4        lv := pv MOD (gr.f1 MOD pv)
 332   5      END p14
 333        END e
