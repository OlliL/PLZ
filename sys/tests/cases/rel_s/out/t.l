plzsys 0.00                              
   1        r MODULE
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
  34   1        IF gv = ew THEN c := 0 FI
  35   3        IF gv = pv THEN c := 1 FI
  36   5        IF gv = la[2] THEN c := 2 FI
  37   7        IF gv = gr.f1 THEN c := 3 FI
  38   9        IF gv = 0 THEN c := 4 FI
  39  11        IF gv = 7 THEN c := 5 FI
  40  13        IF gv = eg(gv) THEN c := 6 FI
  41  15        IF lv = ew THEN c := 7 FI
  42  17        IF lv = pv THEN c := 8 FI
  43  19        IF lv = la[2] THEN c := 9 FI
  44  21        IF lv = gr.f1 THEN c := 10 FI
  45  23        IF lv = 0 THEN c := 11 FI
  46  25      END p0
  47          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  48          LOCAL
  49            lv lw SHORT_INTEGER
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        IF lv = 7 THEN c := 12 FI
  56   3        IF lv = eg(gv) THEN c := 13 FI
  57   5        IF pp^ = ew THEN c := 14 FI
  58   7        IF pp^ = pv THEN c := 15 FI
  59   9        IF pp^ = la[2] THEN c := 16 FI
  60  11        IF pp^ = gr.f1 THEN c := 17 FI
  61  13        IF pp^ = 0 THEN c := 18 FI
  62  15        IF pp^ = 7 THEN c := 19 FI
  63  17        IF pp^ = eg(gv) THEN c := 20 FI
  64  19        IF ga[n] = ew THEN c := 21 FI
  65  21        IF ga[n] = pv THEN c := 22 FI
  66  23        IF ga[n] = la[2] THEN c := 23 FI
  67  25      END p1
  68          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  69          LOCAL
  70            lv lw SHORT_INTEGER
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        IF ga[n] = gr.f1 THEN c := 24 FI
  77   3        IF ga[n] = 0 THEN c := 25 FI
  78   5        IF ga[n] = 7 THEN c := 26 FI
  79   7        IF ga[n] = eg(gv) THEN c := 27 FI
  80   9        IF ef = ew THEN c := 28 FI
  81  11        IF ef = pv THEN c := 29 FI
  82  13        IF ef = la[2] THEN c := 30 FI
  83  15        IF ef = gr.f1 THEN c := 31 FI
  84  17        IF ef = 0 THEN c := 32 FI
  85  19        IF ef = 7 THEN c := 33 FI
  86  21        IF ef = eg(gv) THEN c := 34 FI
  87  23        IF 0 = ew THEN c := 35 FI
  88  25      END p2
  89          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  90          LOCAL
  91            lv lw SHORT_INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        IF 0 = pv THEN c := 36 FI
  98   3        IF 0 = la[2] THEN c := 37 FI
  99   5        IF 0 = gr.f1 THEN c := 38 FI
 100   7        IF 0 = eg(gv) THEN c := 39 FI
 101   9        IF 7 = ew THEN c := 40 FI
 102  11        IF 7 = pv THEN c := 41 FI
 103  13        IF 7 = la[2] THEN c := 42 FI
 104  15        IF 7 = gr.f1 THEN c := 43 FI
 105  17        IF 7 = eg(gv) THEN c := 44 FI
 106  19        IF gv <> ew THEN c := 0 FI
 107  21        IF gv <> pv THEN c := 1 FI
 108  23        IF gv <> la[2] THEN c := 2 FI
 109  25      END p3
 110          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 111          LOCAL
 112            lv lw SHORT_INTEGER
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        IF gv <> gr.f1 THEN c := 3 FI
 119   3        IF gv <> 0 THEN c := 4 FI
 120   5        IF gv <> 7 THEN c := 5 FI
 121   7        IF gv <> eg(gv) THEN c := 6 FI
 122   9        IF lv <> ew THEN c := 7 FI
 123  11        IF lv <> pv THEN c := 8 FI
 124  13        IF lv <> la[2] THEN c := 9 FI
 125  15        IF lv <> gr.f1 THEN c := 10 FI
 126  17        IF lv <> 0 THEN c := 11 FI
 127  19        IF lv <> 7 THEN c := 12 FI
 128  21        IF lv <> eg(gv) THEN c := 13 FI
 129  23        IF pp^ <> ew THEN c := 14 FI
 130  25      END p4
 131          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 132          LOCAL
 133            lv lw SHORT_INTEGER
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        IF pp^ <> pv THEN c := 15 FI
 140   3        IF pp^ <> la[2] THEN c := 16 FI
 141   5        IF pp^ <> gr.f1 THEN c := 17 FI
 142   7        IF pp^ <> 0 THEN c := 18 FI
 143   9        IF pp^ <> 7 THEN c := 19 FI
 144  11        IF pp^ <> eg(gv) THEN c := 20 FI
 145  13        IF ga[n] <> ew THEN c := 21 FI
 146  15        IF ga[n] <> pv THEN c := 22 FI
 147  17        IF ga[n] <> la[2] THEN c := 23 FI
 148  19        IF ga[n] <> gr.f1 THEN c := 24 FI
 149  21        IF ga[n] <> 0 THEN c := 25 FI
 150  23        IF ga[n] <> 7 THEN c := 26 FI
 151  25      END p5
 152          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 153          LOCAL
 154            lv lw SHORT_INTEGER
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        IF ga[n] <> eg(gv) THEN c := 27 FI
 161   3        IF ef <> ew THEN c := 28 FI
 162   5        IF ef <> pv THEN c := 29 FI
 163   7        IF ef <> la[2] THEN c := 30 FI
 164   9        IF ef <> gr.f1 THEN c := 31 FI
 165  11        IF ef <> 0 THEN c := 32 FI
 166  13        IF ef <> 7 THEN c := 33 FI
 167  15        IF ef <> eg(gv) THEN c := 34 FI
 168  17        IF 0 <> ew THEN c := 35 FI
 169  19        IF 0 <> pv THEN c := 36 FI
 170  21        IF 0 <> la[2] THEN c := 37 FI
 171  23        IF 0 <> gr.f1 THEN c := 38 FI
 172  25      END p6
 173          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 174          LOCAL
 175            lv lw SHORT_INTEGER
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        IF 0 <> eg(gv) THEN c := 39 FI
 182   3        IF 7 <> ew THEN c := 40 FI
 183   5        IF 7 <> pv THEN c := 41 FI
 184   7        IF 7 <> la[2] THEN c := 42 FI
 185   9        IF 7 <> gr.f1 THEN c := 43 FI
 186  11        IF 7 <> eg(gv) THEN c := 44 FI
 187  13        IF gv < ew THEN c := 0 FI
 188  15        IF gv < pv THEN c := 1 FI
 189  17        IF gv < la[2] THEN c := 2 FI
 190  19        IF gv < gr.f1 THEN c := 3 FI
 191  21        IF gv < 0 THEN c := 4 FI
 192  23        IF gv < 7 THEN c := 5 FI
 193  25      END p7
 194          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 195          LOCAL
 196            lv lw SHORT_INTEGER
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        IF gv < eg(gv) THEN c := 6 FI
 203   3        IF lv < ew THEN c := 7 FI
 204   5        IF lv < pv THEN c := 8 FI
 205   7        IF lv < la[2] THEN c := 9 FI
 206   9        IF lv < gr.f1 THEN c := 10 FI
 207  11        IF lv < 0 THEN c := 11 FI
 208  13        IF lv < 7 THEN c := 12 FI
 209  15        IF lv < eg(gv) THEN c := 13 FI
 210  17        IF pp^ < ew THEN c := 14 FI
 211  19        IF pp^ < pv THEN c := 15 FI
 212  21        IF pp^ < la[2] THEN c := 16 FI
 213  23        IF pp^ < gr.f1 THEN c := 17 FI
 214  25      END p8
 215          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 216          LOCAL
 217            lv lw SHORT_INTEGER
 218            la AT
 219            lr RT
 220            lp PT
 221            c BYTE
 222          ENTRY
 223   1        IF pp^ < 0 THEN c := 18 FI
 224   3        IF pp^ < 7 THEN c := 19 FI
 225   5        IF pp^ < eg(gv) THEN c := 20 FI
 226   7        IF ga[n] < ew THEN c := 21 FI
 227   9        IF ga[n] < pv THEN c := 22 FI
 228  11        IF ga[n] < la[2] THEN c := 23 FI
 229  13        IF ga[n] < gr.f1 THEN c := 24 FI
 230  15        IF ga[n] < 0 THEN c := 25 FI
 231  17        IF ga[n] < 7 THEN c := 26 FI
 232  19        IF ga[n] < eg(gv) THEN c := 27 FI
 233  21        IF ef < ew THEN c := 28 FI
 234  23        IF ef < pv THEN c := 29 FI
 235  25      END p9
 236          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 237          LOCAL
 238            lv lw SHORT_INTEGER
 239            la AT
 240            lr RT
 241            lp PT
 242            c BYTE
 243          ENTRY
 244   1        IF ef < la[2] THEN c := 30 FI
 245   3        IF ef < gr.f1 THEN c := 31 FI
 246   5        IF ef < 0 THEN c := 32 FI
 247   7        IF ef < 7 THEN c := 33 FI
 248   9        IF ef < eg(gv) THEN c := 34 FI
 249  11        IF 0 < ew THEN c := 35 FI
 250  13        IF 0 < pv THEN c := 36 FI
 251  15        IF 0 < la[2] THEN c := 37 FI
 252  17        IF 0 < gr.f1 THEN c := 38 FI
 253  19        IF 0 < eg(gv) THEN c := 39 FI
 254  21        IF 7 < ew THEN c := 40 FI
 255  23        IF 7 < pv THEN c := 41 FI
 256  25      END p10
 257          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 258          LOCAL
 259            lv lw SHORT_INTEGER
 260            la AT
 261            lr RT
 262            lp PT
 263            c BYTE
 264          ENTRY
 265   1        IF 7 < la[2] THEN c := 42 FI
 266   3        IF 7 < gr.f1 THEN c := 43 FI
 267   5        IF 7 < eg(gv) THEN c := 44 FI
 268   7        IF gv > ew THEN c := 0 FI
 269   9        IF gv > pv THEN c := 1 FI
 270  11        IF gv > la[2] THEN c := 2 FI
 271  13        IF gv > gr.f1 THEN c := 3 FI
 272  15        IF gv > 0 THEN c := 4 FI
 273  17        IF gv > 7 THEN c := 5 FI
 274  19        IF gv > eg(gv) THEN c := 6 FI
 275  21        IF lv > ew THEN c := 7 FI
 276  23        IF lv > pv THEN c := 8 FI
 277  25      END p11
 278          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 279          LOCAL
 280            lv lw SHORT_INTEGER
 281            la AT
 282            lr RT
 283            lp PT
 284            c BYTE
 285          ENTRY
 286   1        IF lv > la[2] THEN c := 9 FI
 287   3        IF lv > gr.f1 THEN c := 10 FI
 288   5        IF lv > 0 THEN c := 11 FI
 289   7        IF lv > 7 THEN c := 12 FI
 290   9        IF lv > eg(gv) THEN c := 13 FI
 291  11        IF pp^ > ew THEN c := 14 FI
 292  13        IF pp^ > pv THEN c := 15 FI
 293  15        IF pp^ > la[2] THEN c := 16 FI
 294  17        IF pp^ > gr.f1 THEN c := 17 FI
 295  19        IF pp^ > 0 THEN c := 18 FI
 296  21        IF pp^ > 7 THEN c := 19 FI
 297  23        IF pp^ > eg(gv) THEN c := 20 FI
 298  25      END p12
 299          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 300          LOCAL
 301            lv lw SHORT_INTEGER
 302            la AT
 303            lr RT
 304            lp PT
 305            c BYTE
 306          ENTRY
 307   1        IF ga[n] > ew THEN c := 21 FI
 308   3        IF ga[n] > pv THEN c := 22 FI
 309   5        IF ga[n] > la[2] THEN c := 23 FI
 310   7        IF ga[n] > gr.f1 THEN c := 24 FI
 311   9        IF ga[n] > 0 THEN c := 25 FI
 312  11        IF ga[n] > 7 THEN c := 26 FI
 313  13        IF ga[n] > eg(gv) THEN c := 27 FI
 314  15        IF ef > ew THEN c := 28 FI
 315  17        IF ef > pv THEN c := 29 FI
 316  19        IF ef > la[2] THEN c := 30 FI
 317  21        IF ef > gr.f1 THEN c := 31 FI
 318  23        IF ef > 0 THEN c := 32 FI
 319  25      END p13
 320          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 321          LOCAL
 322            lv lw SHORT_INTEGER
 323            la AT
 324            lr RT
 325            lp PT
 326            c BYTE
 327          ENTRY
 328   1        IF ef > 7 THEN c := 33 FI
 329   3        IF ef > eg(gv) THEN c := 34 FI
 330   5        IF 0 > ew THEN c := 35 FI
 331   7        IF 0 > pv THEN c := 36 FI
 332   9        IF 0 > la[2] THEN c := 37 FI
 333  11        IF 0 > gr.f1 THEN c := 38 FI
 334  13        IF 0 > eg(gv) THEN c := 39 FI
 335  15        IF 7 > ew THEN c := 40 FI
 336  17        IF 7 > pv THEN c := 41 FI
 337  19        IF 7 > la[2] THEN c := 42 FI
 338  21        IF 7 > gr.f1 THEN c := 43 FI
 339  23        IF 7 > eg(gv) THEN c := 44 FI
 340  25      END p14
 341          p15 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 342          LOCAL
 343            lv lw SHORT_INTEGER
 344            la AT
 345            lr RT
 346            lp PT
 347            c BYTE
 348          ENTRY
 349   1        IF gv <= ew THEN c := 0 FI
 350   3        IF gv <= pv THEN c := 1 FI
 351   5        IF gv <= la[2] THEN c := 2 FI
 352   7        IF gv <= gr.f1 THEN c := 3 FI
 353   9        IF gv <= 0 THEN c := 4 FI
 354  11        IF gv <= 7 THEN c := 5 FI
 355  13        IF gv <= eg(gv) THEN c := 6 FI
 356  15        IF lv <= ew THEN c := 7 FI
 357  17        IF lv <= pv THEN c := 8 FI
 358  19        IF lv <= la[2] THEN c := 9 FI
 359  21        IF lv <= gr.f1 THEN c := 10 FI
 360  23        IF lv <= 0 THEN c := 11 FI
 361  25      END p15
 362          p16 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 363          LOCAL
 364            lv lw SHORT_INTEGER
 365            la AT
 366            lr RT
 367            lp PT
 368            c BYTE
 369          ENTRY
 370   1        IF lv <= 7 THEN c := 12 FI
 371   3        IF lv <= eg(gv) THEN c := 13 FI
 372   5        IF pp^ <= ew THEN c := 14 FI
 373   7        IF pp^ <= pv THEN c := 15 FI
 374   9        IF pp^ <= la[2] THEN c := 16 FI
 375  11        IF pp^ <= gr.f1 THEN c := 17 FI
 376  13        IF pp^ <= 0 THEN c := 18 FI
 377  15        IF pp^ <= 7 THEN c := 19 FI
 378  17        IF pp^ <= eg(gv) THEN c := 20 FI
 379  19        IF ga[n] <= ew THEN c := 21 FI
 380  21        IF ga[n] <= pv THEN c := 22 FI
 381  23        IF ga[n] <= la[2] THEN c := 23 FI
 382  25      END p16
 383          p17 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 384          LOCAL
 385            lv lw SHORT_INTEGER
 386            la AT
 387            lr RT
 388            lp PT
 389            c BYTE
 390          ENTRY
 391   1        IF ga[n] <= gr.f1 THEN c := 24 FI
 392   3        IF ga[n] <= 0 THEN c := 25 FI
 393   5        IF ga[n] <= 7 THEN c := 26 FI
 394   7        IF ga[n] <= eg(gv) THEN c := 27 FI
 395   9        IF ef <= ew THEN c := 28 FI
 396  11        IF ef <= pv THEN c := 29 FI
 397  13        IF ef <= la[2] THEN c := 30 FI
 398  15        IF ef <= gr.f1 THEN c := 31 FI
 399  17        IF ef <= 0 THEN c := 32 FI
 400  19        IF ef <= 7 THEN c := 33 FI
 401  21        IF ef <= eg(gv) THEN c := 34 FI
 402  23        IF 0 <= ew THEN c := 35 FI
 403  25      END p17
 404          p18 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 405          LOCAL
 406            lv lw SHORT_INTEGER
 407            la AT
 408            lr RT
 409            lp PT
 410            c BYTE
 411          ENTRY
 412   1        IF 0 <= pv THEN c := 36 FI
 413   3        IF 0 <= la[2] THEN c := 37 FI
 414   5        IF 0 <= gr.f1 THEN c := 38 FI
 415   7        IF 0 <= eg(gv) THEN c := 39 FI
 416   9        IF 7 <= ew THEN c := 40 FI
 417  11        IF 7 <= pv THEN c := 41 FI
 418  13        IF 7 <= la[2] THEN c := 42 FI
 419  15        IF 7 <= gr.f1 THEN c := 43 FI
 420  17        IF 7 <= eg(gv) THEN c := 44 FI
 421  19        IF gv >= ew THEN c := 0 FI
 422  21        IF gv >= pv THEN c := 1 FI
 423  23        IF gv >= la[2] THEN c := 2 FI
 424  25      END p18
 425          p19 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 426          LOCAL
 427            lv lw SHORT_INTEGER
 428            la AT
 429            lr RT
 430            lp PT
 431            c BYTE
 432          ENTRY
 433   1        IF gv >= gr.f1 THEN c := 3 FI
 434   3        IF gv >= 0 THEN c := 4 FI
 435   5        IF gv >= 7 THEN c := 5 FI
 436   7        IF gv >= eg(gv) THEN c := 6 FI
 437   9        IF lv >= ew THEN c := 7 FI
 438  11        IF lv >= pv THEN c := 8 FI
 439  13        IF lv >= la[2] THEN c := 9 FI
 440  15        IF lv >= gr.f1 THEN c := 10 FI
 441  17        IF lv >= 0 THEN c := 11 FI
 442  19        IF lv >= 7 THEN c := 12 FI
 443  21        IF lv >= eg(gv) THEN c := 13 FI
 444  23        IF pp^ >= ew THEN c := 14 FI
 445  25      END p19
 446          p20 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 447          LOCAL
 448            lv lw SHORT_INTEGER
 449            la AT
 450            lr RT
 451            lp PT
 452            c BYTE
 453          ENTRY
 454   1        IF pp^ >= pv THEN c := 15 FI
 455   3        IF pp^ >= la[2] THEN c := 16 FI
 456   5        IF pp^ >= gr.f1 THEN c := 17 FI
 457   7        IF pp^ >= 0 THEN c := 18 FI
 458   9        IF pp^ >= 7 THEN c := 19 FI
 459  11        IF pp^ >= eg(gv) THEN c := 20 FI
 460  13        IF ga[n] >= ew THEN c := 21 FI
 461  15        IF ga[n] >= pv THEN c := 22 FI
 462  17        IF ga[n] >= la[2] THEN c := 23 FI
 463  19        IF ga[n] >= gr.f1 THEN c := 24 FI
 464  21        IF ga[n] >= 0 THEN c := 25 FI
 465  23        IF ga[n] >= 7 THEN c := 26 FI
 466  25      END p20
 467          p21 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 468          LOCAL
 469            lv lw SHORT_INTEGER
 470            la AT
 471            lr RT
 472            lp PT
 473            c BYTE
 474          ENTRY
 475   1        IF ga[n] >= eg(gv) THEN c := 27 FI
 476   3        IF ef >= ew THEN c := 28 FI
 477   5        IF ef >= pv THEN c := 29 FI
 478   7        IF ef >= la[2] THEN c := 30 FI
 479   9        IF ef >= gr.f1 THEN c := 31 FI
 480  11        IF ef >= 0 THEN c := 32 FI
 481  13        IF ef >= 7 THEN c := 33 FI
 482  15        IF ef >= eg(gv) THEN c := 34 FI
 483  17        IF 0 >= ew THEN c := 35 FI
 484  19        IF 0 >= pv THEN c := 36 FI
 485  21        IF 0 >= la[2] THEN c := 37 FI
 486  23        IF 0 >= gr.f1 THEN c := 38 FI
 487  25      END p21
 488          p22 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 489          LOCAL
 490            lv lw SHORT_INTEGER
 491            la AT
 492            lr RT
 493            lp PT
 494            c BYTE
 495          ENTRY
 496   1        IF 0 >= eg(gv) THEN c := 39 FI
 497   3        IF 7 >= ew THEN c := 40 FI
 498   5        IF 7 >= pv THEN c := 41 FI
 499   7        IF 7 >= la[2] THEN c := 42 FI
 500   9        IF 7 >= gr.f1 THEN c := 43 FI
 501  11        IF 7 >= eg(gv) THEN c := 44 FI
 502  13      END p22
 503        END r
