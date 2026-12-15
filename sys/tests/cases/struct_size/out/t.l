plzsys 0.00                              
   1        s MODULE
   2        TYPE
   3          A1 ARRAY [1 BYTE]
   4          P1 ^A1
   5          A2 ARRAY [2 BYTE]
   6          P2 ^A2
   7          A3 ARRAY [3 BYTE]
   8          P3 ^A3
   9          A4 ARRAY [4 BYTE]
  10          P4 ^A4
  11          A5 ARRAY [5 BYTE]
  12          P5 ^A5
  13          A6 ARRAY [6 BYTE]
  14          P6 ^A6
  15          A7 ARRAY [7 BYTE]
  16          P7 ^A7
  17          A8 ARRAY [8 BYTE]
  18          P8 ^A8
  19          A9 ARRAY [9 BYTE]
  20          P9 ^A9
  21          A10 ARRAY [10 BYTE]
  22          P10 ^A10
  23          A16 ARRAY [16 BYTE]
  24          P16 ^A16
  25          A17 ARRAY [17 BYTE]
  26          P17 ^A17
  27          A100 ARRAY [100 BYTE]
  28          P100 ^A100
  29          A1000 ARRAY [1000 BYTE]
  30          P1000 ^A1000
  31        EXTERNAL
  32          f1 PROCEDURE (A1)
  33          g1 PROCEDURE (WORD A1 WORD)
  34          h1 PROCEDURE RETURNS (A1)
  35          e1 A1
  36          f2 PROCEDURE (A2)
  37          g2 PROCEDURE (WORD A2 WORD)
  38          h2 PROCEDURE RETURNS (A2)
  39          e2 A2
  40          f3 PROCEDURE (A3)
  41          g3 PROCEDURE (WORD A3 WORD)
  42          h3 PROCEDURE RETURNS (A3)
  43          e3 A3
  44          f4 PROCEDURE (A4)
  45          g4 PROCEDURE (WORD A4 WORD)
  46          h4 PROCEDURE RETURNS (A4)
  47          e4 A4
  48          f5 PROCEDURE (A5)
  49          g5 PROCEDURE (WORD A5 WORD)
  50          h5 PROCEDURE RETURNS (A5)
  51          e5 A5
  52          f6 PROCEDURE (A6)
  53          g6 PROCEDURE (WORD A6 WORD)
  54          h6 PROCEDURE RETURNS (A6)
  55          e6 A6
  56          f7 PROCEDURE (A7)
  57          g7 PROCEDURE (WORD A7 WORD)
  58          h7 PROCEDURE RETURNS (A7)
  59          e7 A7
  60          f8 PROCEDURE (A8)
  61          g8 PROCEDURE (WORD A8 WORD)
  62          h8 PROCEDURE RETURNS (A8)
  63          e8 A8
  64          f9 PROCEDURE (A9)
  65          g9 PROCEDURE (WORD A9 WORD)
  66          h9 PROCEDURE RETURNS (A9)
  67          e9 A9
  68          f10 PROCEDURE (A10)
  69          g10 PROCEDURE (WORD A10 WORD)
  70          h10 PROCEDURE RETURNS (A10)
  71          e10 A10
  72          f16 PROCEDURE (A16)
  73          g16 PROCEDURE (WORD A16 WORD)
  74          h16 PROCEDURE RETURNS (A16)
  75          e16 A16
  76          f17 PROCEDURE (A17)
  77          g17 PROCEDURE (WORD A17 WORD)
  78          h17 PROCEDURE RETURNS (A17)
  79          e17 A17
  80          f100 PROCEDURE (A100)
  81          g100 PROCEDURE (WORD A100 WORD)
  82          h100 PROCEDURE RETURNS (A100)
  83          e100 A100
  84          f1000 PROCEDURE (A1000)
  85          g1000 PROCEDURE (WORD A1000 WORD)
  86          h1000 PROCEDURE RETURNS (A1000)
  87          e1000 A1000
  88        GLOBAL
  89          x1 y1 A1
  90          p1 P1
  91          t1 ARRAY [3 A1]
  92          x2 y2 A2
  93          p2 P2
  94          t2 ARRAY [3 A2]
  95          x3 y3 A3
  96          p3 P3
  97          t3 ARRAY [3 A3]
  98          x4 y4 A4
  99          p4 P4
 100          t4 ARRAY [3 A4]
 101          x5 y5 A5
 102          p5 P5
 103          t5 ARRAY [3 A5]
 104          x6 y6 A6
 105          p6 P6
 106          t6 ARRAY [3 A6]
 107          x7 y7 A7
 108          p7 P7
 109          t7 ARRAY [3 A7]
 110          x8 y8 A8
 111          p8 P8
 112          t8 ARRAY [3 A8]
 113          x9 y9 A9
 114          p9 P9
 115          t9 ARRAY [3 A9]
 116          x10 y10 A10
 117          p10 P10
 118          t10 ARRAY [3 A10]
 119          x16 y16 A16
 120          p16 P16
 121          t16 ARRAY [3 A16]
 122          x17 y17 A17
 123          p17 P17
 124          t17 ARRAY [3 A17]
 125          x100 y100 A100
 126          p100 P100
 127          t100 ARRAY [3 A100]
 128          x1000 y1000 A1000
 129          p1000 P1000
 130          t1000 ARRAY [3 A1000]
 131          w WORD
 132          c1 PROCEDURE (a A1) RETURNS (r A1)
 133          LOCAL
 134            l1 A1
 135          ENTRY
 136   1        x1 := y1
 137   2        x1 := l1
 138   3        l1 := p1^
 139   4        p1^ := e1
 140   5        t1[w] := x1
 141   6        x1 := t1[2]
 142   7        x1 := h1
 143   8        f1(x1)
 144   9        f1(l1)
 145  10        f1(p1^)
 146  11        f1(h1)
 147  12        g1(1, x1, w)
 148  13        g1(w, t1[w], 2)
 149  14        IF x1 = y1 THEN w := 1 FI
 150  16        IF x1 <> l1 THEN w := 1 FI
 151  18        IF p1^ = e1 THEN w := 1 FI
 152  20        r := x1
 153  21        l1 := a
 154  22      END c1
 155          c2 PROCEDURE (a A2) RETURNS (r A2)
 156          LOCAL
 157            l2 A2
 158          ENTRY
 159   1        x2 := y2
 160   2        x2 := l2
 161   3        l2 := p2^
 162   4        p2^ := e2
 163   5        t2[w] := x2
 164   6        x2 := t2[2]
 165   7        x2 := h2
 166   8        f2(x2)
 167   9        f2(l2)
 168  10        f2(p2^)
 169  11        f2(h2)
 170  12        g2(1, x2, w)
 171  13        g2(w, t2[w], 2)
 172  14        IF x2 = y2 THEN w := 1 FI
 173  16        IF x2 <> l2 THEN w := 1 FI
 174  18        IF p2^ = e2 THEN w := 1 FI
 175  20        r := x2
 176  21        l2 := a
 177  22      END c2
 178          c3 PROCEDURE (a A3) RETURNS (r A3)
 179          LOCAL
 180            l3 A3
 181          ENTRY
 182   1        x3 := y3
 183   2        x3 := l3
 184   3        l3 := p3^
 185   4        p3^ := e3
 186   5        t3[w] := x3
 187   6        x3 := t3[2]
 188   7        x3 := h3
 189   8        f3(x3)
 190   9        f3(l3)
 191  10        f3(p3^)
 192  11        f3(h3)
 193  12        g3(1, x3, w)
 194  13        g3(w, t3[w], 2)
 195  14        IF x3 = y3 THEN w := 1 FI
 196  16        IF x3 <> l3 THEN w := 1 FI
 197  18        IF p3^ = e3 THEN w := 1 FI
 198  20        r := x3
 199  21        l3 := a
 200  22      END c3
 201          c4 PROCEDURE (a A4) RETURNS (r A4)
 202          LOCAL
 203            l4 A4
 204          ENTRY
 205   1        x4 := y4
 206   2        x4 := l4
 207   3        l4 := p4^
 208   4        p4^ := e4
 209   5        t4[w] := x4
 210   6        x4 := t4[2]
 211   7        x4 := h4
 212   8        f4(x4)
 213   9        f4(l4)
 214  10        f4(p4^)
 215  11        f4(h4)
 216  12        g4(1, x4, w)
 217  13        g4(w, t4[w], 2)
 218  14        IF x4 = y4 THEN w := 1 FI
 219  16        IF x4 <> l4 THEN w := 1 FI
 220  18        IF p4^ = e4 THEN w := 1 FI
 221  20        r := x4
 222  21        l4 := a
 223  22      END c4
 224          c5 PROCEDURE (a A5) RETURNS (r A5)
 225          LOCAL
 226            l5 A5
 227          ENTRY
 228   1        x5 := y5
 229   2        x5 := l5
 230   3        l5 := p5^
 231   4        p5^ := e5
 232   5        t5[w] := x5
 233   6        x5 := t5[2]
 234   7        x5 := h5
 235   8        f5(x5)
 236   9        f5(l5)
 237  10        f5(p5^)
 238  11        f5(h5)
 239  12        g5(1, x5, w)
 240  13        g5(w, t5[w], 2)
 241  14        IF x5 = y5 THEN w := 1 FI
 242  16        IF x5 <> l5 THEN w := 1 FI
 243  18        IF p5^ = e5 THEN w := 1 FI
 244  20        r := x5
 245  21        l5 := a
 246  22      END c5
 247          c6 PROCEDURE (a A6) RETURNS (r A6)
 248          LOCAL
 249            l6 A6
 250          ENTRY
 251   1        x6 := y6
 252   2        x6 := l6
 253   3        l6 := p6^
 254   4        p6^ := e6
 255   5        t6[w] := x6
 256   6        x6 := t6[2]
 257   7        x6 := h6
 258   8        f6(x6)
 259   9        f6(l6)
 260  10        f6(p6^)
 261  11        f6(h6)
 262  12        g6(1, x6, w)
 263  13        g6(w, t6[w], 2)
 264  14        IF x6 = y6 THEN w := 1 FI
 265  16        IF x6 <> l6 THEN w := 1 FI
 266  18        IF p6^ = e6 THEN w := 1 FI
 267  20        r := x6
 268  21        l6 := a
 269  22      END c6
 270          c7 PROCEDURE (a A7) RETURNS (r A7)
 271          LOCAL
 272            l7 A7
 273          ENTRY
 274   1        x7 := y7
 275   2        x7 := l7
 276   3        l7 := p7^
 277   4        p7^ := e7
 278   5        t7[w] := x7
 279   6        x7 := t7[2]
 280   7        x7 := h7
 281   8        f7(x7)
 282   9        f7(l7)
 283  10        f7(p7^)
 284  11        f7(h7)
 285  12        g7(1, x7, w)
 286  13        g7(w, t7[w], 2)
 287  14        IF x7 = y7 THEN w := 1 FI
 288  16        IF x7 <> l7 THEN w := 1 FI
 289  18        IF p7^ = e7 THEN w := 1 FI
 290  20        r := x7
 291  21        l7 := a
 292  22      END c7
 293          c8 PROCEDURE (a A8) RETURNS (r A8)
 294          LOCAL
 295            l8 A8
 296          ENTRY
 297   1        x8 := y8
 298   2        x8 := l8
 299   3        l8 := p8^
 300   4        p8^ := e8
 301   5        t8[w] := x8
 302   6        x8 := t8[2]
 303   7        x8 := h8
 304   8        f8(x8)
 305   9        f8(l8)
 306  10        f8(p8^)
 307  11        f8(h8)
 308  12        g8(1, x8, w)
 309  13        g8(w, t8[w], 2)
 310  14        IF x8 = y8 THEN w := 1 FI
 311  16        IF x8 <> l8 THEN w := 1 FI
 312  18        IF p8^ = e8 THEN w := 1 FI
 313  20        r := x8
 314  21        l8 := a
 315  22      END c8
 316          c9 PROCEDURE (a A9) RETURNS (r A9)
 317          LOCAL
 318            l9 A9
 319          ENTRY
 320   1        x9 := y9
 321   2        x9 := l9
 322   3        l9 := p9^
 323   4        p9^ := e9
 324   5        t9[w] := x9
 325   6        x9 := t9[2]
 326   7        x9 := h9
 327   8        f9(x9)
 328   9        f9(l9)
 329  10        f9(p9^)
 330  11        f9(h9)
 331  12        g9(1, x9, w)
 332  13        g9(w, t9[w], 2)
 333  14        IF x9 = y9 THEN w := 1 FI
 334  16        IF x9 <> l9 THEN w := 1 FI
 335  18        IF p9^ = e9 THEN w := 1 FI
 336  20        r := x9
 337  21        l9 := a
 338  22      END c9
 339          c10 PROCEDURE (a A10) RETURNS (r A10)
 340          LOCAL
 341            l10 A10
 342          ENTRY
 343   1        x10 := y10
 344   2        x10 := l10
 345   3        l10 := p10^
 346   4        p10^ := e10
 347   5        t10[w] := x10
 348   6        x10 := t10[2]
 349   7        x10 := h10
 350   8        f10(x10)
 351   9        f10(l10)
 352  10        f10(p10^)
 353  11        f10(h10)
 354  12        g10(1, x10, w)
 355  13        g10(w, t10[w], 2)
 356  14        IF x10 = y10 THEN w := 1 FI
 357  16        IF x10 <> l10 THEN w := 1 FI
 358  18        IF p10^ = e10 THEN w := 1 FI
 359  20        r := x10
 360  21        l10 := a
 361  22      END c10
 362          c16 PROCEDURE (a A16) RETURNS (r A16)
 363          LOCAL
 364            l16 A16
 365          ENTRY
 366   1        x16 := y16
 367   2        x16 := l16
 368   3        l16 := p16^
 369   4        p16^ := e16
 370   5        t16[w] := x16
 371   6        x16 := t16[2]
 372   7        x16 := h16
 373   8        f16(x16)
 374   9        f16(l16)
 375  10        f16(p16^)
 376  11        f16(h16)
 377  12        g16(1, x16, w)
 378  13        g16(w, t16[w], 2)
 379  14        IF x16 = y16 THEN w := 1 FI
 380  16        IF x16 <> l16 THEN w := 1 FI
 381  18        IF p16^ = e16 THEN w := 1 FI
 382  20        r := x16
 383  21        l16 := a
 384  22      END c16
 385          c17 PROCEDURE (a A17) RETURNS (r A17)
 386          LOCAL
 387            l17 A17
 388          ENTRY
 389   1        x17 := y17
 390   2        x17 := l17
 391   3        l17 := p17^
 392   4        p17^ := e17
 393   5        t17[w] := x17
 394   6        x17 := t17[2]
 395   7        x17 := h17
 396   8        f17(x17)
 397   9        f17(l17)
 398  10        f17(p17^)
 399  11        f17(h17)
 400  12        g17(1, x17, w)
 401  13        g17(w, t17[w], 2)
 402  14        IF x17 = y17 THEN w := 1 FI
 403  16        IF x17 <> l17 THEN w := 1 FI
 404  18        IF p17^ = e17 THEN w := 1 FI
 405  20        r := x17
 406  21        l17 := a
 407  22      END c17
 408          c100 PROCEDURE (a A100) RETURNS (r A100)
 409          LOCAL
 410            l100 A100
 411          ENTRY
 412   1        x100 := y100
 413   2        x100 := l100
 414   3        l100 := p100^
 415   4        p100^ := e100
 416   5        t100[w] := x100
 417   6        x100 := t100[2]
 418   7        x100 := h100
 419   8        f100(x100)
 420   9        f100(l100)
 421  10        f100(p100^)
 422  11        f100(h100)
 423  12        g100(1, x100, w)
 424  13        g100(w, t100[w], 2)
 425  14        IF x100 = y100 THEN w := 1 FI
 426  16        IF x100 <> l100 THEN w := 1 FI
 427  18        IF p100^ = e100 THEN w := 1 FI
 428  20        r := x100
 429  21        l100 := a
 430  22      END c100
 431          c1000 PROCEDURE (a A1000) RETURNS (r A1000)
 432          LOCAL
 433            l1000 A1000
 434          ENTRY
 435   1        x1000 := y1000
 436   2        x1000 := l1000
 437   3        l1000 := p1000^
 438   4        p1000^ := e1000
 439   5        t1000[w] := x1000
 440   6        x1000 := t1000[2]
 441   7        x1000 := h1000
 442   8        f1000(x1000)
 443   9        f1000(l1000)
 444  10        f1000(p1000^)
 445  11        f1000(h1000)
 446  12        g1000(1, x1000, w)
 447  13        g1000(w, t1000[w], 2)
 448  14        IF x1000 = y1000 THEN w := 1 FI
 449  16        IF x1000 <> l1000 THEN w := 1 FI
 450  18        IF p1000^ = e1000 THEN w := 1 FI
 451  20        r := x1000
 452  21        l1000 := a
 453  22      END c1000
 454        END s
