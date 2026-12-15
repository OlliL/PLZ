plzsys 0.00                              
   1        j MODULE
   2        TYPE
   3          PT ^WORD
   4          AT ARRAY [10 WORD]
   5          RT RECORD [f0 BYTE f1 WORD f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew WORD
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (WORD)
  14          eg PROCEDURE (WORD) RETURNS (WORD)
  15        GLOBAL
  16          gv gw WORD
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv WORD
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        GLOBAL
  26          p0 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  27          LOCAL
  28            lv lw WORD
  29            la AT
  30            lr RT
  31            lp PT
  32            c BYTE
  33          ENTRY
  34   1        IF pv = 1 THEN
  35   2        gv := 1000
  36            FI
  37   3      END p0
  38          p1 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  39          LOCAL
  40            lv lw WORD
  41            la AT
  42            lr RT
  43            lp PT
  44            c BYTE
  45          ENTRY
  46            DO
  47   1        gv := 1000
  48   2        IF pv = 2 THEN EXIT FI
  49            OD
  50   3      END p1
  51          p2 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  52          LOCAL
  53            lv lw WORD
  54            la AT
  55            lr RT
  56            lp PT
  57            c BYTE
  58          ENTRY
  59   1        IF pv = 1 THEN
  60   2        gv := 1000
  61            ELSE
  62   3        gv := 1000
  63            FI
  64   4      END p2
  65          p3 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  66          LOCAL
  67            lv lw WORD
  68            la AT
  69            lr RT
  70            lp PT
  71            c BYTE
  72          ENTRY
  73   1        IF pv = 1 THEN
  74   2        gv := 1000
  75   3        gv := 1001
  76   4        gv := 1002
  77   5        gv := 1003
  78   6        gv := 1004
  79   7        gv := 1005
  80   8        gv := 1006
  81   9        gv := 1007
  82  10        gv := 1008
  83  11        gv := 1009
  84  12        gv := 1010
  85  13        gv := 1011
  86  14        gv := 1012
  87  15        gv := 1013
  88  16        gv := 1014
  89  17        gv := 1015
  90  18        gv := 1016
  91  19        gv := 1017
  92            FI
  93  20      END p3
  94          p4 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  95          LOCAL
  96            lv lw WORD
  97            la AT
  98            lr RT
  99            lp PT
 100            c BYTE
 101          ENTRY
 102            DO
 103   1        gv := 1000
 104   2        gv := 1001
 105   3        gv := 1002
 106   4        gv := 1003
 107   5        gv := 1004
 108   6        gv := 1005
 109   7        gv := 1006
 110   8        gv := 1007
 111   9        gv := 1008
 112  10        gv := 1009
 113  11        gv := 1010
 114  12        gv := 1011
 115  13        gv := 1012
 116  14        gv := 1013
 117  15        gv := 1014
 118  16        gv := 1015
 119  17        gv := 1016
 120  18        gv := 1017
 121  19        IF pv = 2 THEN EXIT FI
 122            OD
 123  20      END p4
 124          p5 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 125          LOCAL
 126            lv lw WORD
 127            la AT
 128            lr RT
 129            lp PT
 130            c BYTE
 131          ENTRY
 132   1        IF pv = 1 THEN
 133   2        gv := 1000
 134   3        gv := 1001
 135   4        gv := 1002
 136   5        gv := 1003
 137   6        gv := 1004
 138   7        gv := 1005
 139   8        gv := 1006
 140   9        gv := 1007
 141  10        gv := 1008
 142  11        gv := 1009
 143  12        gv := 1010
 144  13        gv := 1011
 145  14        gv := 1012
 146  15        gv := 1013
 147  16        gv := 1014
 148  17        gv := 1015
 149  18        gv := 1016
 150  19        gv := 1017
 151            ELSE
 152  20        gv := 1000
 153  21        gv := 1001
 154  22        gv := 1002
 155  23        gv := 1003
 156  24        gv := 1004
 157  25        gv := 1005
 158  26        gv := 1006
 159  27        gv := 1007
 160  28        gv := 1008
 161  29        gv := 1009
 162  30        gv := 1010
 163  31        gv := 1011
 164  32        gv := 1012
 165  33        gv := 1013
 166  34        gv := 1014
 167  35        gv := 1015
 168  36        gv := 1016
 169  37        gv := 1017
 170            FI
 171  38      END p5
 172          p6 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 173          LOCAL
 174            lv lw WORD
 175            la AT
 176            lr RT
 177            lp PT
 178            c BYTE
 179          ENTRY
 180   1        IF pv = 1 THEN
 181   2        gv := 1000
 182   3        gv := 1001
 183   4        gv := 1002
 184   5        gv := 1003
 185   6        gv := 1004
 186   7        gv := 1005
 187   8        gv := 1006
 188   9        gv := 1007
 189  10        gv := 1008
 190  11        gv := 1009
 191  12        gv := 1010
 192  13        gv := 1011
 193  14        gv := 1012
 194  15        gv := 1013
 195  16        gv := 1014
 196  17        gv := 1015
 197  18        gv := 1016
 198  19        gv := 1017
 199  20        gv := 1018
 200            FI
 201  21      END p6
 202          p7 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 203          LOCAL
 204            lv lw WORD
 205            la AT
 206            lr RT
 207            lp PT
 208            c BYTE
 209          ENTRY
 210            DO
 211   1        gv := 1000
 212   2        gv := 1001
 213   3        gv := 1002
 214   4        gv := 1003
 215   5        gv := 1004
 216   6        gv := 1005
 217   7        gv := 1006
 218   8        gv := 1007
 219   9        gv := 1008
 220  10        gv := 1009
 221  11        gv := 1010
 222  12        gv := 1011
 223  13        gv := 1012
 224  14        gv := 1013
 225  15        gv := 1014
 226  16        gv := 1015
 227  17        gv := 1016
 228  18        gv := 1017
 229  19        gv := 1018
 230  20        IF pv = 2 THEN EXIT FI
 231            OD
 232  21      END p7
 233          p8 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 234          LOCAL
 235            lv lw WORD
 236            la AT
 237            lr RT
 238            lp PT
 239            c BYTE
 240          ENTRY
 241   1        IF pv = 1 THEN
 242   2        gv := 1000
 243   3        gv := 1001
 244   4        gv := 1002
 245   5        gv := 1003
 246   6        gv := 1004
 247   7        gv := 1005
 248   8        gv := 1006
 249   9        gv := 1007
 250  10        gv := 1008
 251  11        gv := 1009
 252  12        gv := 1010
 253  13        gv := 1011
 254  14        gv := 1012
 255  15        gv := 1013
 256  16        gv := 1014
 257  17        gv := 1015
 258  18        gv := 1016
 259  19        gv := 1017
 260  20        gv := 1018
 261            ELSE
 262  21        gv := 1000
 263  22        gv := 1001
 264  23        gv := 1002
 265  24        gv := 1003
 266  25        gv := 1004
 267  26        gv := 1005
 268  27        gv := 1006
 269  28        gv := 1007
 270  29        gv := 1008
 271  30        gv := 1009
 272  31        gv := 1010
 273  32        gv := 1011
 274  33        gv := 1012
 275  34        gv := 1013
 276  35        gv := 1014
 277  36        gv := 1015
 278  37        gv := 1016
 279  38        gv := 1017
 280  39        gv := 1018
 281            FI
 282  40      END p8
 283          p9 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 284          LOCAL
 285            lv lw WORD
 286            la AT
 287            lr RT
 288            lp PT
 289            c BYTE
 290          ENTRY
 291   1        IF pv = 1 THEN
 292   2        gv := 1000
 293   3        gv := 1001
 294   4        gv := 1002
 295   5        gv := 1003
 296   6        gv := 1004
 297   7        gv := 1005
 298   8        gv := 1006
 299   9        gv := 1007
 300  10        gv := 1008
 301  11        gv := 1009
 302  12        gv := 1010
 303  13        gv := 1011
 304  14        gv := 1012
 305  15        gv := 1013
 306  16        gv := 1014
 307  17        gv := 1015
 308  18        gv := 1016
 309  19        gv := 1017
 310  20        gv := 1018
 311  21        gv := 1019
 312            FI
 313  22      END p9
 314          p10 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 315          LOCAL
 316            lv lw WORD
 317            la AT
 318            lr RT
 319            lp PT
 320            c BYTE
 321          ENTRY
 322            DO
 323   1        gv := 1000
 324   2        gv := 1001
 325   3        gv := 1002
 326   4        gv := 1003
 327   5        gv := 1004
 328   6        gv := 1005
 329   7        gv := 1006
 330   8        gv := 1007
 331   9        gv := 1008
 332  10        gv := 1009
 333  11        gv := 1010
 334  12        gv := 1011
 335  13        gv := 1012
 336  14        gv := 1013
 337  15        gv := 1014
 338  16        gv := 1015
 339  17        gv := 1016
 340  18        gv := 1017
 341  19        gv := 1018
 342  20        gv := 1019
 343  21        IF pv = 2 THEN EXIT FI
 344            OD
 345  22      END p10
 346          p11 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 347          LOCAL
 348            lv lw WORD
 349            la AT
 350            lr RT
 351            lp PT
 352            c BYTE
 353          ENTRY
 354   1        IF pv = 1 THEN
 355   2        gv := 1000
 356   3        gv := 1001
 357   4        gv := 1002
 358   5        gv := 1003
 359   6        gv := 1004
 360   7        gv := 1005
 361   8        gv := 1006
 362   9        gv := 1007
 363  10        gv := 1008
 364  11        gv := 1009
 365  12        gv := 1010
 366  13        gv := 1011
 367  14        gv := 1012
 368  15        gv := 1013
 369  16        gv := 1014
 370  17        gv := 1015
 371  18        gv := 1016
 372  19        gv := 1017
 373  20        gv := 1018
 374  21        gv := 1019
 375            ELSE
 376  22        gv := 1000
 377  23        gv := 1001
 378  24        gv := 1002
 379  25        gv := 1003
 380  26        gv := 1004
 381  27        gv := 1005
 382  28        gv := 1006
 383  29        gv := 1007
 384  30        gv := 1008
 385  31        gv := 1009
 386  32        gv := 1010
 387  33        gv := 1011
 388  34        gv := 1012
 389  35        gv := 1013
 390  36        gv := 1014
 391  37        gv := 1015
 392  38        gv := 1016
 393  39        gv := 1017
 394  40        gv := 1018
 395  41        gv := 1019
 396            FI
 397  42      END p11
 398          p12 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 399          LOCAL
 400            lv lw WORD
 401            la AT
 402            lr RT
 403            lp PT
 404            c BYTE
 405          ENTRY
 406   1        IF pv = 1 THEN
 407   2        gv := 1000
 408   3        gv := 1001
 409   4        gv := 1002
 410   5        gv := 1003
 411   6        gv := 1004
 412   7        gv := 1005
 413   8        gv := 1006
 414   9        gv := 1007
 415  10        gv := 1008
 416  11        gv := 1009
 417  12        gv := 1010
 418  13        gv := 1011
 419  14        gv := 1012
 420  15        gv := 1013
 421  16        gv := 1014
 422  17        gv := 1015
 423  18        gv := 1016
 424  19        gv := 1017
 425  20        gv := 1018
 426  21        gv := 1019
 427  22        gv := 1020
 428            FI
 429  23      END p12
 430          p13 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 431          LOCAL
 432            lv lw WORD
 433            la AT
 434            lr RT
 435            lp PT
 436            c BYTE
 437          ENTRY
 438            DO
 439   1        gv := 1000
 440   2        gv := 1001
 441   3        gv := 1002
 442   4        gv := 1003
 443   5        gv := 1004
 444   6        gv := 1005
 445   7        gv := 1006
 446   8        gv := 1007
 447   9        gv := 1008
 448  10        gv := 1009
 449  11        gv := 1010
 450  12        gv := 1011
 451  13        gv := 1012
 452  14        gv := 1013
 453  15        gv := 1014
 454  16        gv := 1015
 455  17        gv := 1016
 456  18        gv := 1017
 457  19        gv := 1018
 458  20        gv := 1019
 459  21        gv := 1020
 460  22        IF pv = 2 THEN EXIT FI
 461            OD
 462  23      END p13
 463          p14 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 464          LOCAL
 465            lv lw WORD
 466            la AT
 467            lr RT
 468            lp PT
 469            c BYTE
 470          ENTRY
 471   1        IF pv = 1 THEN
 472   2        gv := 1000
 473   3        gv := 1001
 474   4        gv := 1002
 475   5        gv := 1003
 476   6        gv := 1004
 477   7        gv := 1005
 478   8        gv := 1006
 479   9        gv := 1007
 480  10        gv := 1008
 481  11        gv := 1009
 482  12        gv := 1010
 483  13        gv := 1011
 484  14        gv := 1012
 485  15        gv := 1013
 486  16        gv := 1014
 487  17        gv := 1015
 488  18        gv := 1016
 489  19        gv := 1017
 490  20        gv := 1018
 491  21        gv := 1019
 492  22        gv := 1020
 493            ELSE
 494  23        gv := 1000
 495  24        gv := 1001
 496  25        gv := 1002
 497  26        gv := 1003
 498  27        gv := 1004
 499  28        gv := 1005
 500  29        gv := 1006
 501  30        gv := 1007
 502  31        gv := 1008
 503  32        gv := 1009
 504  33        gv := 1010
 505  34        gv := 1011
 506  35        gv := 1012
 507  36        gv := 1013
 508  37        gv := 1014
 509  38        gv := 1015
 510  39        gv := 1016
 511  40        gv := 1017
 512  41        gv := 1018
 513  42        gv := 1019
 514  43        gv := 1020
 515            FI
 516  44      END p14
 517          p15 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 518          LOCAL
 519            lv lw WORD
 520            la AT
 521            lr RT
 522            lp PT
 523            c BYTE
 524          ENTRY
 525   1        IF pv = 1 THEN
 526   2        gv := 1000
 527   3        gv := 1001
 528   4        gv := 1002
 529   5        gv := 1003
 530   6        gv := 1004
 531   7        gv := 1005
 532   8        gv := 1006
 533   9        gv := 1007
 534  10        gv := 1008
 535  11        gv := 1009
 536  12        gv := 1010
 537  13        gv := 1011
 538  14        gv := 1012
 539  15        gv := 1013
 540  16        gv := 1014
 541  17        gv := 1015
 542  18        gv := 1016
 543  19        gv := 1017
 544  20        gv := 1018
 545  21        gv := 1019
 546  22        gv := 1020
 547  23        gv := 1021
 548            FI
 549  24      END p15
 550          p16 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 551          LOCAL
 552            lv lw WORD
 553            la AT
 554            lr RT
 555            lp PT
 556            c BYTE
 557          ENTRY
 558            DO
 559   1        gv := 1000
 560   2        gv := 1001
 561   3        gv := 1002
 562   4        gv := 1003
 563   5        gv := 1004
 564   6        gv := 1005
 565   7        gv := 1006
 566   8        gv := 1007
 567   9        gv := 1008
 568  10        gv := 1009
 569  11        gv := 1010
 570  12        gv := 1011
 571  13        gv := 1012
 572  14        gv := 1013
 573  15        gv := 1014
 574  16        gv := 1015
 575  17        gv := 1016
 576  18        gv := 1017
 577  19        gv := 1018
 578  20        gv := 1019
 579  21        gv := 1020
 580  22        gv := 1021
 581  23        IF pv = 2 THEN EXIT FI
 582            OD
 583  24      END p16
 584          p17 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 585          LOCAL
 586            lv lw WORD
 587            la AT
 588            lr RT
 589            lp PT
 590            c BYTE
 591          ENTRY
 592   1        IF pv = 1 THEN
 593   2        gv := 1000
 594   3        gv := 1001
 595   4        gv := 1002
 596   5        gv := 1003
 597   6        gv := 1004
 598   7        gv := 1005
 599   8        gv := 1006
 600   9        gv := 1007
 601  10        gv := 1008
 602  11        gv := 1009
 603  12        gv := 1010
 604  13        gv := 1011
 605  14        gv := 1012
 606  15        gv := 1013
 607  16        gv := 1014
 608  17        gv := 1015
 609  18        gv := 1016
 610  19        gv := 1017
 611  20        gv := 1018
 612  21        gv := 1019
 613  22        gv := 1020
 614  23        gv := 1021
 615            ELSE
 616  24        gv := 1000
 617  25        gv := 1001
 618  26        gv := 1002
 619  27        gv := 1003
 620  28        gv := 1004
 621  29        gv := 1005
 622  30        gv := 1006
 623  31        gv := 1007
 624  32        gv := 1008
 625  33        gv := 1009
 626  34        gv := 1010
 627  35        gv := 1011
 628  36        gv := 1012
 629  37        gv := 1013
 630  38        gv := 1014
 631  39        gv := 1015
 632  40        gv := 1016
 633  41        gv := 1017
 634  42        gv := 1018
 635  43        gv := 1019
 636  44        gv := 1020
 637  45        gv := 1021
 638            FI
 639  46      END p17
 640          p18 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 641          LOCAL
 642            lv lw WORD
 643            la AT
 644            lr RT
 645            lp PT
 646            c BYTE
 647          ENTRY
 648   1        IF pv = 1 THEN
 649   2        gv := 1000
 650   3        gv := 1001
 651   4        gv := 1002
 652   5        gv := 1003
 653   6        gv := 1004
 654   7        gv := 1005
 655   8        gv := 1006
 656   9        gv := 1007
 657  10        gv := 1008
 658  11        gv := 1009
 659  12        gv := 1010
 660  13        gv := 1011
 661  14        gv := 1012
 662  15        gv := 1013
 663  16        gv := 1014
 664  17        gv := 1015
 665  18        gv := 1016
 666  19        gv := 1017
 667  20        gv := 1018
 668  21        gv := 1019
 669  22        gv := 1020
 670  23        gv := 1021
 671  24        gv := 1022
 672            FI
 673  25      END p18
 674          p19 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 675          LOCAL
 676            lv lw WORD
 677            la AT
 678            lr RT
 679            lp PT
 680            c BYTE
 681          ENTRY
 682            DO
 683   1        gv := 1000
 684   2        gv := 1001
 685   3        gv := 1002
 686   4        gv := 1003
 687   5        gv := 1004
 688   6        gv := 1005
 689   7        gv := 1006
 690   8        gv := 1007
 691   9        gv := 1008
 692  10        gv := 1009
 693  11        gv := 1010
 694  12        gv := 1011
 695  13        gv := 1012
 696  14        gv := 1013
 697  15        gv := 1014
 698  16        gv := 1015
 699  17        gv := 1016
 700  18        gv := 1017
 701  19        gv := 1018
 702  20        gv := 1019
 703  21        gv := 1020
 704  22        gv := 1021
 705  23        gv := 1022
 706  24        IF pv = 2 THEN EXIT FI
 707            OD
 708  25      END p19
 709          p20 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 710          LOCAL
 711            lv lw WORD
 712            la AT
 713            lr RT
 714            lp PT
 715            c BYTE
 716          ENTRY
 717   1        IF pv = 1 THEN
 718   2        gv := 1000
 719   3        gv := 1001
 720   4        gv := 1002
 721   5        gv := 1003
 722   6        gv := 1004
 723   7        gv := 1005
 724   8        gv := 1006
 725   9        gv := 1007
 726  10        gv := 1008
 727  11        gv := 1009
 728  12        gv := 1010
 729  13        gv := 1011
 730  14        gv := 1012
 731  15        gv := 1013
 732  16        gv := 1014
 733  17        gv := 1015
 734  18        gv := 1016
 735  19        gv := 1017
 736  20        gv := 1018
 737  21        gv := 1019
 738  22        gv := 1020
 739  23        gv := 1021
 740  24        gv := 1022
 741            ELSE
 742  25        gv := 1000
 743  26        gv := 1001
 744  27        gv := 1002
 745  28        gv := 1003
 746  29        gv := 1004
 747  30        gv := 1005
 748  31        gv := 1006
 749  32        gv := 1007
 750  33        gv := 1008
 751  34        gv := 1009
 752  35        gv := 1010
 753  36        gv := 1011
 754  37        gv := 1012
 755  38        gv := 1013
 756  39        gv := 1014
 757  40        gv := 1015
 758  41        gv := 1016
 759  42        gv := 1017
 760  43        gv := 1018
 761  44        gv := 1019
 762  45        gv := 1020
 763  46        gv := 1021
 764  47        gv := 1022
 765            FI
 766  48      END p20
 767          p21 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 768          LOCAL
 769            lv lw WORD
 770            la AT
 771            lr RT
 772            lp PT
 773            c BYTE
 774          ENTRY
 775   1        IF pv = 1 THEN
 776   2        gv := 1000
 777   3        gv := 1001
 778   4        gv := 1002
 779   5        gv := 1003
 780   6        gv := 1004
 781   7        gv := 1005
 782   8        gv := 1006
 783   9        gv := 1007
 784  10        gv := 1008
 785  11        gv := 1009
 786  12        gv := 1010
 787  13        gv := 1011
 788  14        gv := 1012
 789  15        gv := 1013
 790  16        gv := 1014
 791  17        gv := 1015
 792  18        gv := 1016
 793  19        gv := 1017
 794  20        gv := 1018
 795  21        gv := 1019
 796  22        gv := 1020
 797  23        gv := 1021
 798  24        gv := 1022
 799  25        gv := 1023
 800            FI
 801  26      END p21
 802          p22 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 803          LOCAL
 804            lv lw WORD
 805            la AT
 806            lr RT
 807            lp PT
 808            c BYTE
 809          ENTRY
 810            DO
 811   1        gv := 1000
 812   2        gv := 1001
 813   3        gv := 1002
 814   4        gv := 1003
 815   5        gv := 1004
 816   6        gv := 1005
 817   7        gv := 1006
 818   8        gv := 1007
 819   9        gv := 1008
 820  10        gv := 1009
 821  11        gv := 1010
 822  12        gv := 1011
 823  13        gv := 1012
 824  14        gv := 1013
 825  15        gv := 1014
 826  16        gv := 1015
 827  17        gv := 1016
 828  18        gv := 1017
 829  19        gv := 1018
 830  20        gv := 1019
 831  21        gv := 1020
 832  22        gv := 1021
 833  23        gv := 1022
 834  24        gv := 1023
 835  25        IF pv = 2 THEN EXIT FI
 836            OD
 837  26      END p22
 838          p23 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
 839          LOCAL
 840            lv lw WORD
 841            la AT
 842            lr RT
 843            lp PT
 844            c BYTE
 845          ENTRY
 846   1        IF pv = 1 THEN
 847   2        gv := 1000
 848   3        gv := 1001
 849   4        gv := 1002
 850   5        gv := 1003
 851   6        gv := 1004
 852   7        gv := 1005
 853   8        gv := 1006
 854   9        gv := 1007
 855  10        gv := 1008
 856  11        gv := 1009
 857  12        gv := 1010
 858  13        gv := 1011
 859  14        gv := 1012
 860  15        gv := 1013
 861  16        gv := 1014
 862  17        gv := 1015
 863  18        gv := 1016
 864  19        gv := 1017
 865  20        gv := 1018
 866  21        gv := 1019
 867  22        gv := 1020
 868  23        gv := 1021
 869  24        gv := 1022
 870  25        gv := 1023
 871            ELSE
 872  26        gv := 1000
 873  27        gv := 1001
 874  28        gv := 1002
 875  29        gv := 1003
 876  30        gv := 1004
 877  31        gv := 1005
 878  32        gv := 1006
 879  33        gv := 1007
 880  34        gv := 1008
 881  35        gv := 1009
 882  36        gv := 1010
 883  37        gv := 1011
 884  38        gv := 1012
 885  39        gv := 1013
 886  40        gv := 1014
 887  41        gv := 1015
 888  42        gv := 1016
 889  43        gv := 1017
 890  44        gv := 1018
 891  45        gv := 1019
 892  46        gv := 1020
 893  47        gv := 1021
 894  48        gv := 1022
 895  49        gv := 1023
 896            FI
 897  50      END p23
 898        END j
