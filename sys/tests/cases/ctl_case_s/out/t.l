plzsys 0.00                              
   1        c MODULE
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
  34   1        IF gv
  35   2        CASE 0 THEN c := 0
  36   3        ELSE c := 255
  37            FI
  38   4      END p0
  39          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  40          LOCAL
  41            lv lw SHORT_INTEGER
  42            la AT
  43            lr RT
  44            lp PT
  45            c BYTE
  46          ENTRY
  47   1        IF lv + 1
  48   2        CASE 0 THEN c := 1
  49   3        CASE 100 99 THEN c := 2
  50            FI
  51   4      END p1
  52          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  53          LOCAL
  54            lv lw SHORT_INTEGER
  55            la AT
  56            lr RT
  57            lp PT
  58            c BYTE
  59          ENTRY
  60   1        IF gv
  61   2        CASE 0 THEN c := 0
  62   3        CASE 7 THEN c := 1
  63   4        ELSE c := 255
  64            FI
  65   5      END p2
  66          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  67          LOCAL
  68            lv lw SHORT_INTEGER
  69            la AT
  70            lr RT
  71            lp PT
  72            c BYTE
  73          ENTRY
  74   1        IF lv + 1
  75   2        CASE 0 7 THEN c := 1
  76   3        CASE 100 99 THEN c := 2
  77            FI
  78   4      END p3
  79          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  80          LOCAL
  81            lv lw SHORT_INTEGER
  82            la AT
  83            lr RT
  84            lp PT
  85            c BYTE
  86          ENTRY
  87   1        IF gv
  88   2        CASE 0 THEN c := 0
  89   3        CASE 7 THEN c := 1
  90   4        CASE 14 THEN c := 2
  91   5        ELSE c := 255
  92            FI
  93   6      END p4
  94          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  95          LOCAL
  96            lv lw SHORT_INTEGER
  97            la AT
  98            lr RT
  99            lp PT
 100            c BYTE
 101          ENTRY
 102   1        IF lv + 1
 103   2        CASE 0 7 14 THEN c := 1
 104   3        CASE 100 99 THEN c := 2
 105            FI
 106   4      END p5
 107          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 108          LOCAL
 109            lv lw SHORT_INTEGER
 110            la AT
 111            lr RT
 112            lp PT
 113            c BYTE
 114          ENTRY
 115   1        IF gv
 116   2        CASE 0 THEN c := 0
 117   3        CASE 7 THEN c := 1
 118   4        CASE 14 THEN c := 2
 119   5        CASE 21 THEN c := 3
 120   6        CASE 28 THEN c := 4
 121   7        ELSE c := 255
 122            FI
 123   8      END p6
 124          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 125          LOCAL
 126            lv lw SHORT_INTEGER
 127            la AT
 128            lr RT
 129            lp PT
 130            c BYTE
 131          ENTRY
 132   1        IF lv + 1
 133   2        CASE 0 7 14 21 28 THEN c := 1
 134   3        CASE 100 99 THEN c := 2
 135            FI
 136   4      END p7
 137          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 138          LOCAL
 139            lv lw SHORT_INTEGER
 140            la AT
 141            lr RT
 142            lp PT
 143            c BYTE
 144          ENTRY
 145   1        IF gv
 146   2        CASE 0 THEN c := 0
 147   3        CASE 7 THEN c := 1
 148   4        CASE 14 THEN c := 2
 149   5        CASE 21 THEN c := 3
 150   6        CASE 28 THEN c := 4
 151   7        CASE 35 THEN c := 5
 152   8        CASE 42 THEN c := 6
 153   9        CASE 49 THEN c := 7
 154  10        CASE 56 THEN c := 8
 155  11        ELSE c := 255
 156            FI
 157  12      END p8
 158          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 159          LOCAL
 160            lv lw SHORT_INTEGER
 161            la AT
 162            lr RT
 163            lp PT
 164            c BYTE
 165          ENTRY
 166   1        IF lv + 1
 167   2        CASE 0 7 14 21 28 35 42 49 56 THEN c := 1
 168   3        CASE 100 99 THEN c := 2
 169            FI
 170   4      END p9
 171          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 172          LOCAL
 173            lv lw SHORT_INTEGER
 174            la AT
 175            lr RT
 176            lp PT
 177            c BYTE
 178          ENTRY
 179   1        IF gv
 180   2        CASE 0 THEN c := 0
 181   3        CASE 7 THEN c := 1
 182   4        CASE 14 THEN c := 2
 183   5        CASE 21 THEN c := 3
 184   6        CASE 28 THEN c := 4
 185   7        CASE 35 THEN c := 5
 186   8        CASE 42 THEN c := 6
 187   9        CASE 49 THEN c := 7
 188  10        CASE 56 THEN c := 8
 189  11        CASE 63 THEN c := 9
 190  12        CASE 70 THEN c := 10
 191  13        CASE 77 THEN c := 11
 192  14        CASE 84 THEN c := 12
 193  15        CASE 91 THEN c := 13
 194  16        ELSE c := 255
 195            FI
 196  17      END p10
 197          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 198          LOCAL
 199            lv lw SHORT_INTEGER
 200            la AT
 201            lr RT
 202            lp PT
 203            c BYTE
 204          ENTRY
 205   1        IF lv + 1
 206   2        CASE 0 7 14 21 28 35 42 49 56 63 70 77 84 91 THEN c := 1
 207   3        CASE 100 99 THEN c := 2
 208            FI
 209   4      END p11
 210          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 211          LOCAL
 212            lv lw SHORT_INTEGER
 213            la AT
 214            lr RT
 215            lp PT
 216            c BYTE
 217          ENTRY
 218   1        IF gv
 219   2        CASE 0 THEN c := 0
 220   3        CASE 7 THEN c := 1
 221   4        CASE 14 THEN c := 2
 222   5        CASE 21 THEN c := 3
 223   6        CASE 28 THEN c := 4
 224   7        CASE 35 THEN c := 5
 225   8        CASE 42 THEN c := 6
 226   9        CASE 49 THEN c := 7
 227  10        CASE 56 THEN c := 8
 228  11        CASE 63 THEN c := 9
 229  12        CASE 70 THEN c := 10
 230  13        CASE 77 THEN c := 11
 231  14        CASE 84 THEN c := 12
 232  15        CASE 91 THEN c := 13
 233  16        CASE 1 THEN c := 14
 234  17        ELSE c := 255
 235            FI
 236  18      END p12
 237          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 238          LOCAL
 239            lv lw SHORT_INTEGER
 240            la AT
 241            lr RT
 242            lp PT
 243            c BYTE
 244          ENTRY
 245   1        IF lv + 1
 246   2        CASE 0 7 14 21 28 35 42 49 56 63 70 77 84 91 1 THEN c := 1
 247   3        CASE 100 99 THEN c := 2
 248            FI
 249   4      END p13
 250          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 251          LOCAL
 252            lv lw SHORT_INTEGER
 253            la AT
 254            lr RT
 255            lp PT
 256            c BYTE
 257          ENTRY
 258   1        IF gv
 259   2        CASE 0 THEN c := 0
 260   3        CASE 7 THEN c := 1
 261   4        CASE 14 THEN c := 2
 262   5        CASE 21 THEN c := 3
 263   6        CASE 28 THEN c := 4
 264   7        CASE 35 THEN c := 5
 265   8        CASE 42 THEN c := 6
 266   9        CASE 49 THEN c := 7
 267  10        CASE 56 THEN c := 8
 268  11        CASE 63 THEN c := 9
 269  12        CASE 70 THEN c := 10
 270  13        CASE 77 THEN c := 11
 271  14        CASE 84 THEN c := 12
 272  15        CASE 91 THEN c := 13
 273  16        CASE 1 THEN c := 14
 274  17        CASE 8 THEN c := 15
 275  18        ELSE c := 255
 276            FI
 277  19      END p14
 278          p15 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        IF lv + 1
 287   2        CASE 0 7 14 21 28 35 42 49 56 63 70 77 84 91 1 8 THEN c := 1
 288   3        CASE 100 99 THEN c := 2
 289            FI
 290   4      END p15
 291          p16 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 292          LOCAL
 293            lv lw SHORT_INTEGER
 294            la AT
 295            lr RT
 296            lp PT
 297            c BYTE
 298          ENTRY
 299   1        IF gv
 300   2        CASE 0 THEN c := 0
 301   3        CASE 7 THEN c := 1
 302   4        CASE 14 THEN c := 2
 303   5        CASE 21 THEN c := 3
 304   6        CASE 28 THEN c := 4
 305   7        CASE 35 THEN c := 5
 306   8        CASE 42 THEN c := 6
 307   9        CASE 49 THEN c := 7
 308  10        CASE 56 THEN c := 8
 309  11        CASE 63 THEN c := 9
 310  12        CASE 70 THEN c := 10
 311  13        CASE 77 THEN c := 11
 312  14        CASE 84 THEN c := 12
 313  15        CASE 91 THEN c := 13
 314  16        CASE 1 THEN c := 14
 315  17        CASE 8 THEN c := 15
 316  18        CASE 15 THEN c := 16
 317  19        ELSE c := 255
 318            FI
 319  20      END p16
 320          p17 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        IF lv + 1
 329   2        CASE 0 7 14 21 28 35 42 49 56 63 70 77 84 91 1 8 15 THEN c := 1
 330   3        CASE 100 99 THEN c := 2
 331            FI
 332   4      END p17
 333          p18 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 334          LOCAL
 335            lv lw SHORT_INTEGER
 336            la AT
 337            lr RT
 338            lp PT
 339            c BYTE
 340          ENTRY
 341   1        IF gv
 342   2        CASE 0 THEN c := 0
 343   3        CASE 7 THEN c := 1
 344   4        CASE 14 THEN c := 2
 345   5        CASE 21 THEN c := 3
 346   6        CASE 28 THEN c := 4
 347   7        CASE 35 THEN c := 5
 348   8        CASE 42 THEN c := 6
 349   9        CASE 49 THEN c := 7
 350  10        CASE 56 THEN c := 8
 351  11        CASE 63 THEN c := 9
 352  12        CASE 70 THEN c := 10
 353  13        CASE 77 THEN c := 11
 354  14        CASE 84 THEN c := 12
 355  15        CASE 91 THEN c := 13
 356  16        CASE 1 THEN c := 14
 357  17        CASE 8 THEN c := 15
 358  18        CASE 15 THEN c := 16
 359  19        CASE 22 THEN c := 17
 360  20        CASE 29 THEN c := 18
 361  21        CASE 36 THEN c := 19
 362  22        CASE 43 THEN c := 20
 363  23        CASE 50 THEN c := 21
 364  24        CASE 57 THEN c := 22
 365  25        CASE 64 THEN c := 23
 366  26        CASE 71 THEN c := 24
 367  27        CASE 78 THEN c := 25
 368  28        CASE 85 THEN c := 26
 369  29        CASE 92 THEN c := 27
 370  30        CASE 2 THEN c := 28
 371  31        CASE 9 THEN c := 29
 372  32        ELSE c := 255
 373            FI
 374  33      END p18
 375          p19 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 376          LOCAL
 377            lv lw SHORT_INTEGER
 378            la AT
 379            lr RT
 380            lp PT
 381            c BYTE
 382          ENTRY
 383   1        IF lv + 1
 384   2        CASE 0 7 14 21 28 35 42 49 56 63 70 77 84 91 1 8 15 22 29 36 43 50 57 64 71 78 85 92 2 9 THEN c := 1
 385   3        CASE 100 99 THEN c := 2
 386            FI
 387   4      END p19
 388          p20 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 389          LOCAL
 390            lv lw SHORT_INTEGER
 391            la AT
 392            lr RT
 393            lp PT
 394            c BYTE
 395          ENTRY
 396   1        IF gv
 397            CASE 1 THEN
 398   2        CASE 2 THEN c := 1
 399            CASE 3 THEN
 400            ELSE
 401            FI
 402   3        c := 3
 403   4      END p20
 404          p21 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 405          LOCAL
 406            lv lw SHORT_INTEGER
 407            la AT
 408            lr RT
 409            lp PT
 410            c BYTE
 411          ENTRY
 412   1        IF ef
 413   2        CASE 1 THEN IF lv
 414   3        CASE 1 THEN c := 1
 415   4        CASE 2 THEN c := 2
 416            FI
 417   5        CASE 2 THEN IF lv
 418   6        CASE 3 THEN c := 3
 419            FI
 420            FI
 421   7      END p21
 422          p22 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 423          LOCAL
 424            lv lw SHORT_INTEGER
 425            la AT
 426            lr RT
 427            lp PT
 428            c BYTE
 429          ENTRY
 430   1        IF gv
 431   2        CASE (-1) (-2) (-100) THEN c := 1
 432   3        CASE 0 THEN c := 2
 433            FI
 434   4      END p22
 435        END c
