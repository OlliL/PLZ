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
  34   1        gv += 1
  35   2        gv += 2
  36   3        gv += 16
  37   4        gv += 17
  38            gv += 0
  39   5        gv += gv
  40   6        gv += lv
  41   7        gv += pp^
  42   8        gv += ef
  43   9        gv += gv + lv
  44  10        ev += 1
  45  11        ev += 2
  46  12        ev += 16
  47  13        ev += 17
  48  14      END p0
  49          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  50          LOCAL
  51            lv lw SHORT_INTEGER
  52            la AT
  53            lr RT
  54            lp PT
  55            c BYTE
  56          ENTRY
  57            ev += 0
  58   1        ev += gv
  59   2        ev += lv
  60   3        ev += pp^
  61   4        ev += ef
  62   5        ev += gv + lv
  63   6        iv += 1
  64   7        iv += 2
  65   8        iv += 16
  66   9        iv += 17
  67            iv += 0
  68  10        iv += gv
  69  11        iv += lv
  70  12        iv += pp^
  71  13      END p1
  72          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  73          LOCAL
  74            lv lw SHORT_INTEGER
  75            la AT
  76            lr RT
  77            lp PT
  78            c BYTE
  79          ENTRY
  80   1        iv += ef
  81   2        iv += gv + lv
  82   3        lv += 1
  83   4        lv += 2
  84   5        lv += 16
  85   6        lv += 17
  86            lv += 0
  87   7        lv += gv
  88   8        lv += lv
  89   9        lv += pp^
  90  10        lv += ef
  91  11        lv += gv + lv
  92  12        pv += 1
  93  13        pv += 2
  94  14      END p2
  95          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  96          LOCAL
  97            lv lw SHORT_INTEGER
  98            la AT
  99            lr RT
 100            lp PT
 101            c BYTE
 102          ENTRY
 103   1        pv += 16
 104   2        pv += 17
 105            pv += 0
 106   3        pv += gv
 107   4        pv += lv
 108   5        pv += pp^
 109   6        pv += ef
 110   7        pv += gv + lv
 111   8        r += 1
 112   9        r += 2
 113  10        r += 16
 114  11        r += 17
 115            r += 0
 116  12        r += gv
 117  13      END p3
 118          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 119          LOCAL
 120            lv lw SHORT_INTEGER
 121            la AT
 122            lr RT
 123            lp PT
 124            c BYTE
 125          ENTRY
 126   1        r += lv
 127   2        r += pp^
 128   3        r += ef
 129   4        r += gv + lv
 130   5        pp^ += 1
 131   6        pp^ += 2
 132   7        pp^ += 16
 133   8        pp^ += 17
 134   9        pp^ += 0
 135  10        pp^ += gv
 136  11        pp^ += lv
 137  12        pp^ += pp^
 138  13        pp^ += ef
 139  14        pp^ += gv + lv
 140  15      END p4
 141          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 142          LOCAL
 143            lv lw SHORT_INTEGER
 144            la AT
 145            lr RT
 146            lp PT
 147            c BYTE
 148          ENTRY
 149   1        gp^ += 1
 150   2        gp^ += 2
 151   3        gp^ += 16
 152   4        gp^ += 17
 153   5        gp^ += 0
 154   6        gp^ += gv
 155   7        gp^ += lv
 156   8        gp^ += pp^
 157   9        gp^ += ef
 158  10        gp^ += gv + lv
 159  11        lp^ += 1
 160  12        lp^ += 2
 161  13        lp^ += 16
 162  14        lp^ += 17
 163  15      END p5
 164          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 165          LOCAL
 166            lv lw SHORT_INTEGER
 167            la AT
 168            lr RT
 169            lp PT
 170            c BYTE
 171          ENTRY
 172   1        lp^ += 0
 173   2        lp^ += gv
 174   3        lp^ += lv
 175   4        lp^ += pp^
 176   5        lp^ += ef
 177   6        lp^ += gv + lv
 178   7        pr^.f1 += 1
 179   8        pr^.f1 += 2
 180   9        pr^.f1 += 16
 181  10        pr^.f1 += 17
 182  11        pr^.f1 += 0
 183  12        pr^.f1 += gv
 184  13        pr^.f1 += lv
 185  14        pr^.f1 += pp^
 186  15      END p6
 187          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 188          LOCAL
 189            lv lw SHORT_INTEGER
 190            la AT
 191            lr RT
 192            lp PT
 193            c BYTE
 194          ENTRY
 195   1        pr^.f1 += ef
 196   2        pr^.f1 += gv + lv
 197   3        ga[0] += 1
 198   4        ga[0] += 2
 199   5        ga[0] += 16
 200   6        ga[0] += 17
 201            ga[0] += 0
 202   7        ga[0] += gv
 203   8        ga[0] += lv
 204   9        ga[0] += pp^
 205  10        ga[0] += ef
 206  11        ga[0] += gv + lv
 207  12        ga[3] += 1
 208  13        ga[3] += 2
 209  14      END p7
 210          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 211          LOCAL
 212            lv lw SHORT_INTEGER
 213            la AT
 214            lr RT
 215            lp PT
 216            c BYTE
 217          ENTRY
 218   1        ga[3] += 16
 219   2        ga[3] += 17
 220            ga[3] += 0
 221   3        ga[3] += gv
 222   4        ga[3] += lv
 223   5        ga[3] += pp^
 224   6        ga[3] += ef
 225   7        ga[3] += gv + lv
 226   8        ea[2] += 1
 227   9        ea[2] += 2
 228  10        ea[2] += 16
 229  11        ea[2] += 17
 230  12        ea[2] += 0
 231  13        ea[2] += gv
 232  14      END p8
 233          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 234          LOCAL
 235            lv lw SHORT_INTEGER
 236            la AT
 237            lr RT
 238            lp PT
 239            c BYTE
 240          ENTRY
 241   1        ea[2] += lv
 242   2        ea[2] += pp^
 243   3        ea[2] += ef
 244   4        ea[2] += gv + lv
 245   5        la[4] += 1
 246   6        la[4] += 2
 247   7        la[4] += 16
 248   8        la[4] += 17
 249            la[4] += 0
 250   9        la[4] += gv
 251  10        la[4] += lv
 252  11        la[4] += pp^
 253  12        la[4] += ef
 254  13        la[4] += gv + lv
 255  14      END p9
 256          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 257          LOCAL
 258            lv lw SHORT_INTEGER
 259            la AT
 260            lr RT
 261            lp PT
 262            c BYTE
 263          ENTRY
 264   1        ga[k] += 1
 265   2        ga[k] += 2
 266   3        ga[k] += 16
 267   4        ga[k] += 17
 268   5        ga[k] += 0
 269   6        ga[k] += gv
 270   7        ga[k] += lv
 271   8        ga[k] += pp^
 272   9        ga[k] += ef
 273  10        ga[k] += gv + lv
 274  11        ga[n] += 1
 275  12        ga[n] += 2
 276  13        ga[n] += 16
 277  14        ga[n] += 17
 278  15      END p10
 279          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 280          LOCAL
 281            lv lw SHORT_INTEGER
 282            la AT
 283            lr RT
 284            lp PT
 285            c BYTE
 286          ENTRY
 287   1        ga[n] += 0
 288   2        ga[n] += gv
 289   3        ga[n] += lv
 290   4        ga[n] += pp^
 291   5        ga[n] += ef
 292   6        ga[n] += gv + lv
 293   7        la[n] += 1
 294   8        la[n] += 2
 295   9        la[n] += 16
 296  10        la[n] += 17
 297  11        la[n] += 0
 298  12        la[n] += gv
 299  13        la[n] += lv
 300  14        la[n] += pp^
 301  15      END p11
 302          p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 303          LOCAL
 304            lv lw SHORT_INTEGER
 305            la AT
 306            lr RT
 307            lp PT
 308            c BYTE
 309          ENTRY
 310   1        la[n] += ef
 311   2        la[n] += gv + lv
 312   3        ea[kb] += 1
 313   4        ea[kb] += 2
 314   5        ea[kb] += 16
 315   6        ea[kb] += 17
 316   7        ea[kb] += 0
 317   8        ea[kb] += gv
 318   9        ea[kb] += lv
 319  10        ea[kb] += pp^
 320  11        ea[kb] += ef
 321  12        ea[kb] += gv + lv
 322  13        gr.f1 += 1
 323  14        gr.f1 += 2
 324  15      END p12
 325          p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 326          LOCAL
 327            lv lw SHORT_INTEGER
 328            la AT
 329            lr RT
 330            lp PT
 331            c BYTE
 332          ENTRY
 333   1        gr.f1 += 16
 334   2        gr.f1 += 17
 335            gr.f1 += 0
 336   3        gr.f1 += gv
 337   4        gr.f1 += lv
 338   5        gr.f1 += pp^
 339   6        gr.f1 += ef
 340   7        gr.f1 += gv + lv
 341   8        er.f1 += 1
 342   9        er.f1 += 2
 343  10        er.f1 += 16
 344  11        er.f1 += 17
 345  12        er.f1 += 0
 346  13        er.f1 += gv
 347  14      END p13
 348          p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 349          LOCAL
 350            lv lw SHORT_INTEGER
 351            la AT
 352            lr RT
 353            lp PT
 354            c BYTE
 355          ENTRY
 356   1        er.f1 += lv
 357   2        er.f1 += pp^
 358   3        er.f1 += ef
 359   4        er.f1 += gv + lv
 360   5        lr.f1 += 1
 361   6        lr.f1 += 2
 362   7        lr.f1 += 16
 363   8        lr.f1 += 17
 364            lr.f1 += 0
 365   9        lr.f1 += gv
 366  10        lr.f1 += lv
 367  11        lr.f1 += pp^
 368  12        lr.f1 += ef
 369  13        lr.f1 += gv + lv
 370  14      END p14
 371          p15 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 372          LOCAL
 373            lv lw SHORT_INTEGER
 374            la AT
 375            lr RT
 376            lp PT
 377            c BYTE
 378          ENTRY
 379   1        lr.f3[2] += 1
 380   2        lr.f3[2] += 2
 381   3        lr.f3[2] += 16
 382   4        lr.f3[2] += 17
 383            lr.f3[2] += 0
 384   5        lr.f3[2] += gv
 385   6        lr.f3[2] += lv
 386   7        lr.f3[2] += pp^
 387   8        lr.f3[2] += ef
 388   9        lr.f3[2] += gv + lv
 389  10        pr^.f3[n] += 1
 390  11        pr^.f3[n] += 2
 391  12        pr^.f3[n] += 16
 392  13        pr^.f3[n] += 17
 393  14      END p15
 394          p16 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 395          LOCAL
 396            lv lw SHORT_INTEGER
 397            la AT
 398            lr RT
 399            lp PT
 400            c BYTE
 401          ENTRY
 402   1        pr^.f3[n] += 0
 403   2        pr^.f3[n] += gv
 404   3        pr^.f3[n] += lv
 405   4        pr^.f3[n] += pp^
 406   5        pr^.f3[n] += ef
 407   6        pr^.f3[n] += gv + lv
 408   7        gv -= 1
 409   8        gv -= 2
 410   9        gv -= 16
 411  10        gv -= 17
 412            gv -= 0
 413  11        gv -= gv
 414  12        gv -= lv
 415  13        gv -= pp^
 416  14      END p16
 417          p17 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 418          LOCAL
 419            lv lw SHORT_INTEGER
 420            la AT
 421            lr RT
 422            lp PT
 423            c BYTE
 424          ENTRY
 425   1        gv -= ef
 426   2        gv -= gv + lv
 427   3        ev -= 1
 428   4        ev -= 2
 429   5        ev -= 16
 430   6        ev -= 17
 431            ev -= 0
 432   7        ev -= gv
 433   8        ev -= lv
 434   9        ev -= pp^
 435  10        ev -= ef
 436  11        ev -= gv + lv
 437  12        iv -= 1
 438  13        iv -= 2
 439  14      END p17
 440          p18 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 441          LOCAL
 442            lv lw SHORT_INTEGER
 443            la AT
 444            lr RT
 445            lp PT
 446            c BYTE
 447          ENTRY
 448   1        iv -= 16
 449   2        iv -= 17
 450            iv -= 0
 451   3        iv -= gv
 452   4        iv -= lv
 453   5        iv -= pp^
 454   6        iv -= ef
 455   7        iv -= gv + lv
 456   8        lv -= 1
 457   9        lv -= 2
 458  10        lv -= 16
 459  11        lv -= 17
 460            lv -= 0
 461  12        lv -= gv
 462  13      END p18
 463          p19 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 464          LOCAL
 465            lv lw SHORT_INTEGER
 466            la AT
 467            lr RT
 468            lp PT
 469            c BYTE
 470          ENTRY
 471   1        lv -= lv
 472   2        lv -= pp^
 473   3        lv -= ef
 474   4        lv -= gv + lv
 475   5        pv -= 1
 476   6        pv -= 2
 477   7        pv -= 16
 478   8        pv -= 17
 479            pv -= 0
 480   9        pv -= gv
 481  10        pv -= lv
 482  11        pv -= pp^
 483  12        pv -= ef
 484  13        pv -= gv + lv
 485  14      END p19
 486          p20 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 487          LOCAL
 488            lv lw SHORT_INTEGER
 489            la AT
 490            lr RT
 491            lp PT
 492            c BYTE
 493          ENTRY
 494   1        r -= 1
 495   2        r -= 2
 496   3        r -= 16
 497   4        r -= 17
 498            r -= 0
 499   5        r -= gv
 500   6        r -= lv
 501   7        r -= pp^
 502   8        r -= ef
 503   9        r -= gv + lv
 504  10        pp^ -= 1
 505  11        pp^ -= 2
 506  12        pp^ -= 16
 507  13        pp^ -= 17
 508  14      END p20
 509          p21 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 510          LOCAL
 511            lv lw SHORT_INTEGER
 512            la AT
 513            lr RT
 514            lp PT
 515            c BYTE
 516          ENTRY
 517   1        pp^ -= 0
 518   2        pp^ -= gv
 519   3        pp^ -= lv
 520   4        pp^ -= pp^
 521   5        pp^ -= ef
 522   6        pp^ -= gv + lv
 523   7        gp^ -= 1
 524   8        gp^ -= 2
 525   9        gp^ -= 16
 526  10        gp^ -= 17
 527  11        gp^ -= 0
 528  12        gp^ -= gv
 529  13        gp^ -= lv
 530  14        gp^ -= pp^
 531  15      END p21
 532          p22 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 533          LOCAL
 534            lv lw SHORT_INTEGER
 535            la AT
 536            lr RT
 537            lp PT
 538            c BYTE
 539          ENTRY
 540   1        gp^ -= ef
 541   2        gp^ -= gv + lv
 542   3        lp^ -= 1
 543   4        lp^ -= 2
 544   5        lp^ -= 16
 545   6        lp^ -= 17
 546   7        lp^ -= 0
 547   8        lp^ -= gv
 548   9        lp^ -= lv
 549  10        lp^ -= pp^
 550  11        lp^ -= ef
 551  12        lp^ -= gv + lv
 552  13        pr^.f1 -= 1
 553  14        pr^.f1 -= 2
 554  15      END p22
 555          p23 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 556          LOCAL
 557            lv lw SHORT_INTEGER
 558            la AT
 559            lr RT
 560            lp PT
 561            c BYTE
 562          ENTRY
 563   1        pr^.f1 -= 16
 564   2        pr^.f1 -= 17
 565   3        pr^.f1 -= 0
 566   4        pr^.f1 -= gv
 567   5        pr^.f1 -= lv
 568   6        pr^.f1 -= pp^
 569   7        pr^.f1 -= ef
 570   8        pr^.f1 -= gv + lv
 571   9        ga[0] -= 1
 572  10        ga[0] -= 2
 573  11        ga[0] -= 16
 574  12        ga[0] -= 17
 575            ga[0] -= 0
 576  13        ga[0] -= gv
 577  14      END p23
 578          p24 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 579          LOCAL
 580            lv lw SHORT_INTEGER
 581            la AT
 582            lr RT
 583            lp PT
 584            c BYTE
 585          ENTRY
 586   1        ga[0] -= lv
 587   2        ga[0] -= pp^
 588   3        ga[0] -= ef
 589   4        ga[0] -= gv + lv
 590   5        ga[3] -= 1
 591   6        ga[3] -= 2
 592   7        ga[3] -= 16
 593   8        ga[3] -= 17
 594            ga[3] -= 0
 595   9        ga[3] -= gv
 596  10        ga[3] -= lv
 597  11        ga[3] -= pp^
 598  12        ga[3] -= ef
 599  13        ga[3] -= gv + lv
 600  14      END p24
 601          p25 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 602          LOCAL
 603            lv lw SHORT_INTEGER
 604            la AT
 605            lr RT
 606            lp PT
 607            c BYTE
 608          ENTRY
 609   1        ea[2] -= 1
 610   2        ea[2] -= 2
 611   3        ea[2] -= 16
 612   4        ea[2] -= 17
 613   5        ea[2] -= 0
 614   6        ea[2] -= gv
 615   7        ea[2] -= lv
 616   8        ea[2] -= pp^
 617   9        ea[2] -= ef
 618  10        ea[2] -= gv + lv
 619  11        la[4] -= 1
 620  12        la[4] -= 2
 621  13        la[4] -= 16
 622  14        la[4] -= 17
 623  15      END p25
 624          p26 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 625          LOCAL
 626            lv lw SHORT_INTEGER
 627            la AT
 628            lr RT
 629            lp PT
 630            c BYTE
 631          ENTRY
 632            la[4] -= 0
 633   1        la[4] -= gv
 634   2        la[4] -= lv
 635   3        la[4] -= pp^
 636   4        la[4] -= ef
 637   5        la[4] -= gv + lv
 638   6        ga[k] -= 1
 639   7        ga[k] -= 2
 640   8        ga[k] -= 16
 641   9        ga[k] -= 17
 642  10        ga[k] -= 0
 643  11        ga[k] -= gv
 644  12        ga[k] -= lv
 645  13        ga[k] -= pp^
 646  14      END p26
 647          p27 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 648          LOCAL
 649            lv lw SHORT_INTEGER
 650            la AT
 651            lr RT
 652            lp PT
 653            c BYTE
 654          ENTRY
 655   1        ga[k] -= ef
 656   2        ga[k] -= gv + lv
 657   3        ga[n] -= 1
 658   4        ga[n] -= 2
 659   5        ga[n] -= 16
 660   6        ga[n] -= 17
 661   7        ga[n] -= 0
 662   8        ga[n] -= gv
 663   9        ga[n] -= lv
 664  10        ga[n] -= pp^
 665  11        ga[n] -= ef
 666  12        ga[n] -= gv + lv
 667  13        la[n] -= 1
 668  14        la[n] -= 2
 669  15      END p27
 670          p28 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 671          LOCAL
 672            lv lw SHORT_INTEGER
 673            la AT
 674            lr RT
 675            lp PT
 676            c BYTE
 677          ENTRY
 678   1        la[n] -= 16
 679   2        la[n] -= 17
 680   3        la[n] -= 0
 681   4        la[n] -= gv
 682   5        la[n] -= lv
 683   6        la[n] -= pp^
 684   7        la[n] -= ef
 685   8        la[n] -= gv + lv
 686   9        ea[kb] -= 1
 687  10        ea[kb] -= 2
 688  11        ea[kb] -= 16
 689  12        ea[kb] -= 17
 690  13        ea[kb] -= 0
 691  14        ea[kb] -= gv
 692  15      END p28
 693          p29 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 694          LOCAL
 695            lv lw SHORT_INTEGER
 696            la AT
 697            lr RT
 698            lp PT
 699            c BYTE
 700          ENTRY
 701   1        ea[kb] -= lv
 702   2        ea[kb] -= pp^
 703   3        ea[kb] -= ef
 704   4        ea[kb] -= gv + lv
 705   5        gr.f1 -= 1
 706   6        gr.f1 -= 2
 707   7        gr.f1 -= 16
 708   8        gr.f1 -= 17
 709            gr.f1 -= 0
 710   9        gr.f1 -= gv
 711  10        gr.f1 -= lv
 712  11        gr.f1 -= pp^
 713  12        gr.f1 -= ef
 714  13        gr.f1 -= gv + lv
 715  14      END p29
 716          p30 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 717          LOCAL
 718            lv lw SHORT_INTEGER
 719            la AT
 720            lr RT
 721            lp PT
 722            c BYTE
 723          ENTRY
 724   1        er.f1 -= 1
 725   2        er.f1 -= 2
 726   3        er.f1 -= 16
 727   4        er.f1 -= 17
 728   5        er.f1 -= 0
 729   6        er.f1 -= gv
 730   7        er.f1 -= lv
 731   8        er.f1 -= pp^
 732   9        er.f1 -= ef
 733  10        er.f1 -= gv + lv
 734  11        lr.f1 -= 1
 735  12        lr.f1 -= 2
 736  13        lr.f1 -= 16
 737  14        lr.f1 -= 17
 738  15      END p30
 739          p31 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 740          LOCAL
 741            lv lw SHORT_INTEGER
 742            la AT
 743            lr RT
 744            lp PT
 745            c BYTE
 746          ENTRY
 747            lr.f1 -= 0
 748   1        lr.f1 -= gv
 749   2        lr.f1 -= lv
 750   3        lr.f1 -= pp^
 751   4        lr.f1 -= ef
 752   5        lr.f1 -= gv + lv
 753   6        lr.f3[2] -= 1
 754   7        lr.f3[2] -= 2
 755   8        lr.f3[2] -= 16
 756   9        lr.f3[2] -= 17
 757            lr.f3[2] -= 0
 758  10        lr.f3[2] -= gv
 759  11        lr.f3[2] -= lv
 760  12        lr.f3[2] -= pp^
 761  13      END p31
 762          p32 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 763          LOCAL
 764            lv lw SHORT_INTEGER
 765            la AT
 766            lr RT
 767            lp PT
 768            c BYTE
 769          ENTRY
 770   1        lr.f3[2] -= ef
 771   2        lr.f3[2] -= gv + lv
 772   3        pr^.f3[n] -= 1
 773   4        pr^.f3[n] -= 2
 774   5        pr^.f3[n] -= 16
 775   6        pr^.f3[n] -= 17
 776   7        pr^.f3[n] -= 0
 777   8        pr^.f3[n] -= gv
 778   9        pr^.f3[n] -= lv
 779  10        pr^.f3[n] -= pp^
 780  11        pr^.f3[n] -= ef
 781  12        pr^.f3[n] -= gv + lv
 782  13      END p32
 783        END a
