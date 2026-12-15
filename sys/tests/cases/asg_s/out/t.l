plzsys 0.00                              
   1        a MODULE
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
  34   1        gv := gv
  35   2        gv := lv
  36   3        gv := pp^
  37   4        gv := la[n]
  38   5        gv := 1
  39   6        gv := 0
  40   7        gv := 100
  41   8        gv := ef
  42   9        gv := eg(gv)
  43  10        gv := gv + 1
  44  11        gv := SIZEOF WORD
  45  12        ev := gv
  46  13        ev := lv
  47  14        ev := pp^
  48  15      END p0
  49          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  50          LOCAL
  51            lv lw SHORT_INTEGER
  52            la AT
  53            lr RT
  54            lp PT
  55            c BYTE
  56          ENTRY
  57   1        ev := la[n]
  58   2        ev := 1
  59   3        ev := 0
  60   4        ev := 100
  61   5        ev := ef
  62   6        ev := eg(gv)
  63   7        ev := gv + 1
  64   8        ev := SIZEOF WORD
  65   9        iv := gv
  66  10        iv := lv
  67  11        iv := pp^
  68  12        iv := la[n]
  69  13        iv := 1
  70  14        iv := 0
  71  15      END p1
  72          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  73          LOCAL
  74            lv lw SHORT_INTEGER
  75            la AT
  76            lr RT
  77            lp PT
  78            c BYTE
  79          ENTRY
  80   1        iv := 100
  81   2        iv := ef
  82   3        iv := eg(gv)
  83   4        iv := gv + 1
  84   5        iv := SIZEOF WORD
  85   6        lv := gv
  86   7        lv := lv
  87   8        lv := pp^
  88   9        lv := la[n]
  89  10        lv := 1
  90  11        lv := 0
  91  12        lv := 100
  92  13        lv := ef
  93  14        lv := eg(gv)
  94  15      END p2
  95          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  96          LOCAL
  97            lv lw SHORT_INTEGER
  98            la AT
  99            lr RT
 100            lp PT
 101            c BYTE
 102          ENTRY
 103   1        lv := gv + 1
 104   2        lv := SIZEOF WORD
 105   3        pv := gv
 106   4        pv := lv
 107   5        pv := pp^
 108   6        pv := la[n]
 109   7        pv := 1
 110   8        pv := 0
 111   9        pv := 100
 112  10        pv := ef
 113  11        pv := eg(gv)
 114  12        pv := gv + 1
 115  13        pv := SIZEOF WORD
 116  14        r := gv
 117  15      END p3
 118          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 119          LOCAL
 120            lv lw SHORT_INTEGER
 121            la AT
 122            lr RT
 123            lp PT
 124            c BYTE
 125          ENTRY
 126   1        r := lv
 127   2        r := pp^
 128   3        r := la[n]
 129   4        r := 1
 130   5        r := 0
 131   6        r := 100
 132   7        r := ef
 133   8        r := eg(gv)
 134   9        r := gv + 1
 135  10        r := SIZEOF WORD
 136  11        pp^ := gv
 137  12        pp^ := lv
 138  13        pp^ := pp^
 139  14        pp^ := la[n]
 140  15      END p4
 141          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 142          LOCAL
 143            lv lw SHORT_INTEGER
 144            la AT
 145            lr RT
 146            lp PT
 147            c BYTE
 148          ENTRY
 149   1        pp^ := 1
 150   2        pp^ := 0
 151   3        pp^ := 100
 152   4        pp^ := ef
 153   5        pp^ := eg(gv)
 154   6        pp^ := gv + 1
 155   7        pp^ := SIZEOF WORD
 156   8        gp^ := gv
 157   9        gp^ := lv
 158  10        gp^ := pp^
 159  11        gp^ := la[n]
 160  12        gp^ := 1
 161  13        gp^ := 0
 162  14        gp^ := 100
 163  15      END p5
 164          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 165          LOCAL
 166            lv lw SHORT_INTEGER
 167            la AT
 168            lr RT
 169            lp PT
 170            c BYTE
 171          ENTRY
 172   1        gp^ := ef
 173   2        gp^ := eg(gv)
 174   3        gp^ := gv + 1
 175   4        gp^ := SIZEOF WORD
 176   5        lp^ := gv
 177   6        lp^ := lv
 178   7        lp^ := pp^
 179   8        lp^ := la[n]
 180   9        lp^ := 1
 181  10        lp^ := 0
 182  11        lp^ := 100
 183  12        lp^ := ef
 184  13        lp^ := eg(gv)
 185  14        lp^ := gv + 1
 186  15      END p6
 187          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 188          LOCAL
 189            lv lw SHORT_INTEGER
 190            la AT
 191            lr RT
 192            lp PT
 193            c BYTE
 194          ENTRY
 195   1        lp^ := SIZEOF WORD
 196   2        pr^.f1 := gv
 197   3        pr^.f1 := lv
 198   4        pr^.f1 := pp^
 199   5        pr^.f1 := la[n]
 200   6        pr^.f1 := 1
 201   7        pr^.f1 := 0
 202   8        pr^.f1 := 100
 203   9        pr^.f1 := ef
 204  10        pr^.f1 := eg(gv)
 205  11        pr^.f1 := gv + 1
 206  12        pr^.f1 := SIZEOF WORD
 207  13        ga[0] := gv
 208  14        ga[0] := lv
 209  15      END p7
 210          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 211          LOCAL
 212            lv lw SHORT_INTEGER
 213            la AT
 214            lr RT
 215            lp PT
 216            c BYTE
 217          ENTRY
 218   1        ga[0] := pp^
 219   2        ga[0] := la[n]
 220   3        ga[0] := 1
 221   4        ga[0] := 0
 222   5        ga[0] := 100
 223   6        ga[0] := ef
 224   7        ga[0] := eg(gv)
 225   8        ga[0] := gv + 1
 226   9        ga[0] := SIZEOF WORD
 227  10        ga[3] := gv
 228  11        ga[3] := lv
 229  12        ga[3] := pp^
 230  13        ga[3] := la[n]
 231  14        ga[3] := 1
 232  15      END p8
 233          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 234          LOCAL
 235            lv lw SHORT_INTEGER
 236            la AT
 237            lr RT
 238            lp PT
 239            c BYTE
 240          ENTRY
 241   1        ga[3] := 0
 242   2        ga[3] := 100
 243   3        ga[3] := ef
 244   4        ga[3] := eg(gv)
 245   5        ga[3] := gv + 1
 246   6        ga[3] := SIZEOF WORD
 247   7        ea[2] := gv
 248   8        ea[2] := lv
 249   9        ea[2] := pp^
 250  10        ea[2] := la[n]
 251  11        ea[2] := 1
 252  12        ea[2] := 0
 253  13        ea[2] := 100
 254  14        ea[2] := ef
 255  15      END p9
 256          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 257          LOCAL
 258            lv lw SHORT_INTEGER
 259            la AT
 260            lr RT
 261            lp PT
 262            c BYTE
 263          ENTRY
 264   1        ea[2] := eg(gv)
 265   2        ea[2] := gv + 1
 266   3        ea[2] := SIZEOF WORD
 267   4        la[4] := gv
 268   5        la[4] := lv
 269   6        la[4] := pp^
 270   7        la[4] := la[n]
 271   8        la[4] := 1
 272   9        la[4] := 0
 273  10        la[4] := 100
 274  11        la[4] := ef
 275  12        la[4] := eg(gv)
 276  13        la[4] := gv + 1
 277  14        la[4] := SIZEOF WORD
 278  15      END p10
 279          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 280          LOCAL
 281            lv lw SHORT_INTEGER
 282            la AT
 283            lr RT
 284            lp PT
 285            c BYTE
 286          ENTRY
 287   1        ga[k] := gv
 288   2        ga[k] := lv
 289   3        ga[k] := pp^
 290   4        ga[k] := la[n]
 291   5        ga[k] := 1
 292   6        ga[k] := 0
 293   7        ga[k] := 100
 294   8        ga[k] := ef
 295   9        ga[k] := eg(gv)
 296  10        ga[k] := gv + 1
 297  11        ga[k] := SIZEOF WORD
 298  12        ga[n] := gv
 299  13        ga[n] := lv
 300  14        ga[n] := pp^
 301  15      END p11
 302          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 303          LOCAL
 304            lv lw SHORT_INTEGER
 305            la AT
 306            lr RT
 307            lp PT
 308            c BYTE
 309          ENTRY
 310   1        ga[n] := la[n]
 311   2        ga[n] := 1
 312   3        ga[n] := 0
 313   4        ga[n] := 100
 314   5        ga[n] := ef
 315   6        ga[n] := eg(gv)
 316   7        ga[n] := gv + 1
 317   8        ga[n] := SIZEOF WORD
 318   9        la[n] := gv
 319  10        la[n] := lv
 320  11        la[n] := pp^
 321  12        la[n] := la[n]
 322  13        la[n] := 1
 323  14        la[n] := 0
 324  15      END p12
 325          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 326          LOCAL
 327            lv lw SHORT_INTEGER
 328            la AT
 329            lr RT
 330            lp PT
 331            c BYTE
 332          ENTRY
 333   1        la[n] := 100
 334   2        la[n] := ef
 335   3        la[n] := eg(gv)
 336   4        la[n] := gv + 1
 337   5        la[n] := SIZEOF WORD
 338   6        ea[kb] := gv
 339   7        ea[kb] := lv
 340   8        ea[kb] := pp^
 341   9        ea[kb] := la[n]
 342  10        ea[kb] := 1
 343  11        ea[kb] := 0
 344  12        ea[kb] := 100
 345  13        ea[kb] := ef
 346  14        ea[kb] := eg(gv)
 347  15      END p13
 348          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 349          LOCAL
 350            lv lw SHORT_INTEGER
 351            la AT
 352            lr RT
 353            lp PT
 354            c BYTE
 355          ENTRY
 356   1        ea[kb] := gv + 1
 357   2        ea[kb] := SIZEOF WORD
 358   3        gr.f1 := gv
 359   4        gr.f1 := lv
 360   5        gr.f1 := pp^
 361   6        gr.f1 := la[n]
 362   7        gr.f1 := 1
 363   8        gr.f1 := 0
 364   9        gr.f1 := 100
 365  10        gr.f1 := ef
 366  11        gr.f1 := eg(gv)
 367  12        gr.f1 := gv + 1
 368  13        gr.f1 := SIZEOF WORD
 369  14        er.f1 := gv
 370  15      END p14
 371          p15 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 372          LOCAL
 373            lv lw SHORT_INTEGER
 374            la AT
 375            lr RT
 376            lp PT
 377            c BYTE
 378          ENTRY
 379   1        er.f1 := lv
 380   2        er.f1 := pp^
 381   3        er.f1 := la[n]
 382   4        er.f1 := 1
 383   5        er.f1 := 0
 384   6        er.f1 := 100
 385   7        er.f1 := ef
 386   8        er.f1 := eg(gv)
 387   9        er.f1 := gv + 1
 388  10        er.f1 := SIZEOF WORD
 389  11        lr.f1 := gv
 390  12        lr.f1 := lv
 391  13        lr.f1 := pp^
 392  14        lr.f1 := la[n]
 393  15      END p15
 394          p16 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 395          LOCAL
 396            lv lw SHORT_INTEGER
 397            la AT
 398            lr RT
 399            lp PT
 400            c BYTE
 401          ENTRY
 402   1        lr.f1 := 1
 403   2        lr.f1 := 0
 404   3        lr.f1 := 100
 405   4        lr.f1 := ef
 406   5        lr.f1 := eg(gv)
 407   6        lr.f1 := gv + 1
 408   7        lr.f1 := SIZEOF WORD
 409   8        lr.f3[2] := gv
 410   9        lr.f3[2] := lv
 411  10        lr.f3[2] := pp^
 412  11        lr.f3[2] := la[n]
 413  12        lr.f3[2] := 1
 414  13        lr.f3[2] := 0
 415  14        lr.f3[2] := 100
 416  15      END p16
 417          p17 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 418          LOCAL
 419            lv lw SHORT_INTEGER
 420            la AT
 421            lr RT
 422            lp PT
 423            c BYTE
 424          ENTRY
 425   1        lr.f3[2] := ef
 426   2        lr.f3[2] := eg(gv)
 427   3        lr.f3[2] := gv + 1
 428   4        lr.f3[2] := SIZEOF WORD
 429   5        pr^.f3[n] := gv
 430   6        pr^.f3[n] := lv
 431   7        pr^.f3[n] := pp^
 432   8        pr^.f3[n] := la[n]
 433   9        pr^.f3[n] := 1
 434  10        pr^.f3[n] := 0
 435  11        pr^.f3[n] := 100
 436  12        pr^.f3[n] := ef
 437  13        pr^.f3[n] := eg(gv)
 438  14        pr^.f3[n] := gv + 1
 439  15      END p17
 440          p18 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 441          LOCAL
 442            lv lw SHORT_INTEGER
 443            la AT
 444            lr RT
 445            lp PT
 446            c BYTE
 447          ENTRY
 448   1        pr^.f3[n] := SIZEOF WORD
 449   2      END p18
 450        END a
