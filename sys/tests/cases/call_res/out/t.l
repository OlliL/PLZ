plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          x0 PROCEDURE (WORD) RETURNS (WORD)
   4          x1 PROCEDURE (WORD) RETURNS (BYTE)
   5          x2 PROCEDURE (WORD) RETURNS (LONG)
   6          x3 PROCEDURE (WORD) RETURNS (WORD WORD)
   7          x4 PROCEDURE (WORD) RETURNS (BYTE BYTE)
   8          x5 PROCEDURE (WORD) RETURNS (WORD BYTE)
   9          x6 PROCEDURE (WORD) RETURNS (BYTE WORD)
  10          x7 PROCEDURE (WORD) RETURNS (WORD LONG)
  11          x8 PROCEDURE (WORD) RETURNS (LONG WORD)
  12          x9 PROCEDURE (WORD) RETURNS (LONG LONG)
  13          x10 PROCEDURE (WORD) RETURNS (WORD WORD WORD)
  14          x11 PROCEDURE (WORD) RETURNS (BYTE WORD LONG)
  15          x12 PROCEDURE (WORD) RETURNS (BYTE BYTE BYTE BYTE)
  16          x13 PROCEDURE (WORD) RETURNS (WORD WORD WORD WORD)
  17          x14 PROCEDURE (WORD) RETURNS (LONG LONG LONG)
  18          x15 PROCEDURE (WORD) RETURNS (BYTE WORD BYTE WORD BYTE WORD)
  19          x16 PROCEDURE (WORD) RETURNS (WORD WORD WORD WORD WORD WORD)
  20          x17 PROCEDURE (WORD) RETURNS (WORD WORD WORD WORD WORD WORD WORD WORD)
  21          x18 PROCEDURE (WORD) RETURNS (LONG WORD LONG WORD)
  22        GLOBAL
  23          gb hb BYTE
  24          gs hs SHORT_INTEGER
  25          gw hw WORD
  26          gi hi INTEGER
  27          gl hl LONG
  28          gj hj LONG_INTEGER
  29          tb ARRAY [9 BYTE]
  30          ts ARRAY [9 SHORT_INTEGER]
  31          tw ARRAY [9 WORD]
  32          ti ARRAY [9 INTEGER]
  33          tl ARRAY [9 LONG]
  34          tj ARRAY [9 LONG_INTEGER]
  35          i WORD
  36          d0 PROCEDURE (n WORD) RETURNS (r0 WORD)
  37          ENTRY
  38   1        r0 := gw
  39   2      END d0
  40          d1 PROCEDURE (n WORD) RETURNS (r0 BYTE)
  41          ENTRY
  42   1        r0 := gb
  43   2      END d1
  44          d2 PROCEDURE (n WORD) RETURNS (r0 LONG)
  45          ENTRY
  46   1        r0 := gl
  47   2      END d2
  48          d3 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 WORD)
  49          ENTRY
  50   1        r0 := gw
  51   2        r1 := gw
  52   3      END d3
  53          d4 PROCEDURE (n WORD) RETURNS (r0 BYTE, r1 BYTE)
  54          ENTRY
  55   1        r0 := gb
  56   2        r1 := gb
  57   3      END d4
  58          d5 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 BYTE)
  59          ENTRY
  60   1        r0 := gw
  61   2        r1 := gb
  62   3      END d5
  63          d6 PROCEDURE (n WORD) RETURNS (r0 BYTE, r1 WORD)
  64          ENTRY
  65   1        r0 := gb
  66   2        r1 := gw
  67   3      END d6
  68          d7 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 LONG)
  69          ENTRY
  70   1        r0 := gw
  71   2        r1 := gl
  72   3      END d7
  73          d8 PROCEDURE (n WORD) RETURNS (r0 LONG, r1 WORD)
  74          ENTRY
  75   1        r0 := gl
  76   2        r1 := gw
  77   3      END d8
  78          d9 PROCEDURE (n WORD) RETURNS (r0 LONG, r1 LONG)
  79          ENTRY
  80   1        r0 := gl
  81   2        r1 := gl
  82   3      END d9
  83          d10 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 WORD, r2 WORD)
  84          ENTRY
  85   1        r0 := gw
  86   2        r1 := gw
  87   3        r2 := gw
  88   4      END d10
  89          d11 PROCEDURE (n WORD) RETURNS (r0 BYTE, r1 WORD, r2 LONG)
  90          ENTRY
  91   1        r0 := gb
  92   2        r1 := gw
  93   3        r2 := gl
  94   4      END d11
  95          d12 PROCEDURE (n WORD) RETURNS (r0 BYTE, r1 BYTE, r2 BYTE, r3 BYTE)
  96          ENTRY
  97   1        r0 := gb
  98   2        r1 := gb
  99   3        r2 := gb
 100   4        r3 := gb
 101   5      END d12
 102          d13 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 WORD, r2 WORD, r3 WORD)
 103          ENTRY
 104   1        r0 := gw
 105   2        r1 := gw
 106   3        r2 := gw
 107   4        r3 := gw
 108   5      END d13
 109          d14 PROCEDURE (n WORD) RETURNS (r0 LONG, r1 LONG, r2 LONG)
 110          ENTRY
 111   1        r0 := gl
 112   2        r1 := gl
 113   3        r2 := gl
 114   4      END d14
 115          d15 PROCEDURE (n WORD) RETURNS (r0 BYTE, r1 WORD, r2 BYTE, r3 WORD, r4 BYTE, r5 WORD)
 116          ENTRY
 117   1        r0 := gb
 118   2        r1 := gw
 119   3        r2 := gb
 120   4        r3 := gw
 121   5        r4 := gb
 122   6        r5 := gw
 123   7      END d15
 124          d16 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 WORD, r2 WORD, r3 WORD, r4 WORD, r5 WORD)
 125          ENTRY
 126   1        r0 := gw
 127   2        r1 := gw
 128   3        r2 := gw
 129   4        r3 := gw
 130   5        r4 := gw
 131   6        r5 := gw
 132   7      END d16
 133          d17 PROCEDURE (n WORD) RETURNS (r0 WORD, r1 WORD, r2 WORD, r3 WORD, r4 WORD, r5 WORD, r6 WORD, r7 WORD)
 134          ENTRY
 135   1        r0 := gw
 136   2        r1 := gw
 137   3        r2 := gw
 138   4        r3 := gw
 139   5        r4 := gw
 140   6        r5 := gw
 141   7        r6 := gw
 142   8        r7 := gw
 143   9      END d17
 144          d18 PROCEDURE (n WORD) RETURNS (r0 LONG, r1 WORD, r2 LONG, r3 WORD)
 145          ENTRY
 146   1        r0 := gl
 147   2        r1 := gw
 148   3        r2 := gl
 149   4        r3 := gw
 150   5      END d18
 151          u0 PROCEDURE
 152          LOCAL
 153            v0 WORD
 154          ENTRY
 155   1        v0 := x0(0)
 156   2        tw[0] := x0(0)
 157   3        tw[i] := x0(0)
 158   4        v0 := d0(i)
 159   5      END u0
 160          u1 PROCEDURE
 161          LOCAL
 162            v0 BYTE
 163          ENTRY
 164   1        v0 := x1(1)
 165   2        tb[0] := x1(1)
 166   3        tb[i] := x1(1)
 167   4        v0 := d1(i)
 168   5      END u1
 169          u2 PROCEDURE
 170          LOCAL
 171            v0 LONG
 172          ENTRY
 173   1        v0 := x2(2)
 174   2        tl[0] := x2(2)
 175   3        tl[i] := x2(2)
 176   4        v0 := d2(i)
 177   5      END u2
 178          u3 PROCEDURE
 179          LOCAL
 180            v0 WORD
 181            v1 WORD
 182          ENTRY
 183   1        v0, v1 := x3(3)
 184   2        tw[0], tw[1] := x3(3)
 185   3        tw[i], tw[i] := x3(3)
 186   4        v0, v1 := d3(i)
 187   5      END u3
 188          u4 PROCEDURE
 189          LOCAL
 190            v0 BYTE
 191            v1 BYTE
 192          ENTRY
 193   1        v0, v1 := x4(4)
 194   2        tb[0], tb[1] := x4(4)
 195   3        tb[i], tb[i] := x4(4)
 196   4        v0, v1 := d4(i)
 197   5      END u4
 198          u5 PROCEDURE
 199          LOCAL
 200            v0 WORD
 201            v1 BYTE
 202          ENTRY
 203   1        v0, v1 := x5(5)
 204   2        tw[0], tb[1] := x5(5)
 205   3        tw[i], tb[i] := x5(5)
 206   4        v0, v1 := d5(i)
 207   5      END u5
 208          u6 PROCEDURE
 209          LOCAL
 210            v0 BYTE
 211            v1 WORD
 212          ENTRY
 213   1        v0, v1 := x6(6)
 214   2        tb[0], tw[1] := x6(6)
 215   3        tb[i], tw[i] := x6(6)
 216   4        v0, v1 := d6(i)
 217   5      END u6
 218          u7 PROCEDURE
 219          LOCAL
 220            v0 WORD
 221            v1 LONG
 222          ENTRY
 223   1        v0, v1 := x7(7)
 224   2        tw[0], tl[1] := x7(7)
 225   3        tw[i], tl[i] := x7(7)
 226   4        v0, v1 := d7(i)
 227   5      END u7
 228          u8 PROCEDURE
 229          LOCAL
 230            v0 LONG
 231            v1 WORD
 232          ENTRY
 233   1        v0, v1 := x8(8)
 234   2        tl[0], tw[1] := x8(8)
 235   3        tl[i], tw[i] := x8(8)
 236   4        v0, v1 := d8(i)
 237   5      END u8
 238          u9 PROCEDURE
 239          LOCAL
 240            v0 LONG
 241            v1 LONG
 242          ENTRY
 243   1        v0, v1 := x9(9)
 244   2        tl[0], tl[1] := x9(9)
 245   3        tl[i], tl[i] := x9(9)
 246   4        v0, v1 := d9(i)
 247   5      END u9
 248          u10 PROCEDURE
 249          LOCAL
 250            v0 WORD
 251            v1 WORD
 252            v2 WORD
 253          ENTRY
 254   1        v0, v1, v2 := x10(10)
 255   2        tw[0], tw[1], tw[2] := x10(10)
 256   3        tw[i], tw[i], tw[i] := x10(10)
 257   4        v0, v1, v2 := d10(i)
 258   5      END u10
 259          u11 PROCEDURE
 260          LOCAL
 261            v0 BYTE
 262            v1 WORD
 263            v2 LONG
 264          ENTRY
 265   1        v0, v1, v2 := x11(11)
 266   2        tb[0], tw[1], tl[2] := x11(11)
 267   3        tb[i], tw[i], tl[i] := x11(11)
 268   4        v0, v1, v2 := d11(i)
 269   5      END u11
 270          u12 PROCEDURE
 271          LOCAL
 272            v0 BYTE
 273            v1 BYTE
 274            v2 BYTE
 275            v3 BYTE
 276          ENTRY
 277   1        v0, v1, v2, v3 := x12(12)
 278   2        tb[0], tb[1], tb[2], tb[3] := x12(12)
 279   3        tb[i], tb[i], tb[i], tb[i] := x12(12)
 280   4        v0, v1, v2, v3 := d12(i)
 281   5      END u12
 282          u13 PROCEDURE
 283          LOCAL
 284            v0 WORD
 285            v1 WORD
 286            v2 WORD
 287            v3 WORD
 288          ENTRY
 289   1        v0, v1, v2, v3 := x13(13)
 290   2        tw[0], tw[1], tw[2], tw[3] := x13(13)
 291   3        tw[i], tw[i], tw[i], tw[i] := x13(13)
 292   4        v0, v1, v2, v3 := d13(i)
 293   5      END u13
 294          u14 PROCEDURE
 295          LOCAL
 296            v0 LONG
 297            v1 LONG
 298            v2 LONG
 299          ENTRY
 300   1        v0, v1, v2 := x14(14)
 301   2        tl[0], tl[1], tl[2] := x14(14)
 302   3        tl[i], tl[i], tl[i] := x14(14)
 303   4        v0, v1, v2 := d14(i)
 304   5      END u14
 305          u15 PROCEDURE
 306          LOCAL
 307            v0 BYTE
 308            v1 WORD
 309            v2 BYTE
 310            v3 WORD
 311            v4 BYTE
 312            v5 WORD
 313          ENTRY
 314   1        v0, v1, v2, v3, v4, v5 := x15(15)
 315   2        tb[0], tw[1], tb[2], tw[3], tb[4], tw[5] := x15(15)
 316   3        tb[i], tw[i], tb[i], tw[i], tb[i], tw[i] := x15(15)
 317   4        v0, v1, v2, v3, v4, v5 := d15(i)
 318   5      END u15
 319          u16 PROCEDURE
 320          LOCAL
 321            v0 WORD
 322            v1 WORD
 323            v2 WORD
 324            v3 WORD
 325            v4 WORD
 326            v5 WORD
 327          ENTRY
 328   1        v0, v1, v2, v3, v4, v5 := x16(16)
 329   2        tw[0], tw[1], tw[2], tw[3], tw[4], tw[5] := x16(16)
 330   3        tw[i], tw[i], tw[i], tw[i], tw[i], tw[i] := x16(16)
 331   4        v0, v1, v2, v3, v4, v5 := d16(i)
 332   5      END u16
 333          u17 PROCEDURE
 334          LOCAL
 335            v0 WORD
 336            v1 WORD
 337            v2 WORD
 338            v3 WORD
 339            v4 WORD
 340            v5 WORD
 341            v6 WORD
 342            v7 WORD
 343          ENTRY
 344   1        v0, v1, v2, v3, v4, v5, v6, v7 := x17(17)
 345   2        tw[0], tw[1], tw[2], tw[3], tw[4], tw[5], tw[6], tw[7] := x17(17)
 346   3        tw[i], tw[i], tw[i], tw[i], tw[i], tw[i], tw[i], tw[i] := x17(17)
 347   4        v0, v1, v2, v3, v4, v5, v6, v7 := d17(i)
 348   5      END u17
 349          u18 PROCEDURE
 350          LOCAL
 351            v0 LONG
 352            v1 WORD
 353            v2 LONG
 354            v3 WORD
 355          ENTRY
 356   1        v0, v1, v2, v3 := x18(18)
 357   2        tl[0], tw[1], tl[2], tw[3] := x18(18)
 358   3        tl[i], tw[i], tl[i], tw[i] := x18(18)
 359   4        v0, v1, v2, v3 := d18(i)
 360   5      END u18
 361        END m
