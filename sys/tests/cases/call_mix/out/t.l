plzsys 0.00                              
   1        m MODULE
   2        EXTERNAL
   3          m0 PROCEDURE (BYTE WORD)
   4          m1 PROCEDURE (WORD BYTE)
   5          m2 PROCEDURE (BYTE LONG)
   6          m3 PROCEDURE (LONG BYTE)
   7          m4 PROCEDURE (WORD LONG)
   8          m5 PROCEDURE (LONG WORD)
   9          m6 PROCEDURE (BYTE BYTE LONG)
  10          m7 PROCEDURE (BYTE LONG BYTE)
  11          m8 PROCEDURE (LONG BYTE BYTE)
  12          m9 PROCEDURE (WORD LONG WORD)
  13          m10 PROCEDURE (LONG WORD LONG)
  14          m11 PROCEDURE (BYTE WORD LONG)
  15          m12 PROCEDURE (LONG WORD BYTE)
  16          m13 PROCEDURE (BYTE BYTE BYTE BYTE LONG)
  17          m14 PROCEDURE (LONG BYTE LONG BYTE)
  18          m15 PROCEDURE (WORD WORD LONG)
  19          m16 PROCEDURE (WORD WORD WORD WORD LONG)
  20          m17 PROCEDURE (LONG LONG LONG WORD)
  21          m18 PROCEDURE (BYTE BYTE BYTE BYTE BYTE BYTE BYTE BYTE)
  22          m19 PROCEDURE (WORD BYTE WORD BYTE WORD BYTE WORD BYTE)
  23          m20 PROCEDURE (LONG LONG LONG)
  24          m21 PROCEDURE (LONG LONG LONG LONG)
  25          m22 PROCEDURE (BYTE WORD LONG BYTE WORD LONG)
  26          m23 PROCEDURE (SHORT_INTEGER INTEGER LONG_INTEGER)
  27          m24 PROCEDURE (LONG_INTEGER INTEGER SHORT_INTEGER)
  28          m25 PROCEDURE (BYTE LONG WORD BYTE LONG WORD)
  29          m26 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD)
  30          m27 PROCEDURE (BYTE LONG LONG BYTE)
  31          m28 PROCEDURE (WORD BYTE LONG)
  32          m29 PROCEDURE (LONG BYTE WORD LONG BYTE)
  33        GLOBAL
  34          gb hb BYTE
  35          gs hs SHORT_INTEGER
  36          gw hw WORD
  37          gi hi INTEGER
  38          gl hl LONG
  39          gj hj LONG_INTEGER
  40          p0 PROCEDURE
  41          ENTRY
  42   1        m0(gb, gw)
  43   2        m0(1, 2)
  44   3        m0(hb, gw + hw)
  45   4        m1(gw, gb)
  46   5        m1(1, 2)
  47   6        m1(hw, gb + hb)
  48   7        m2(gb, gl)
  49   8        m2(1, 2)
  50   9        m2(hb, gl + hl)
  51  10        m3(gl, gb)
  52  11      END p0
  53          p1 PROCEDURE
  54          ENTRY
  55   1        m3(1, 2)
  56   2        m3(hl, gb + hb)
  57   3        m4(gw, gl)
  58   4        m4(1, 2)
  59   5        m4(hw, gl + hl)
  60   6        m5(gl, gw)
  61   7        m5(1, 2)
  62   8        m5(hl, gw + hw)
  63   9        m6(gb, gb, gl)
  64  10        m6(1, 2, 3)
  65  11      END p1
  66          p2 PROCEDURE
  67          ENTRY
  68   1        m6(hb, gb + hb, hl)
  69   2        m7(gb, gl, gb)
  70   3        m7(1, 2, 3)
  71   4        m7(hb, gl + hl, hb)
  72   5        m8(gl, gb, gb)
  73   6        m8(1, 2, 3)
  74   7        m8(hl, gb + hb, hb)
  75   8        m9(gw, gl, gw)
  76   9        m9(1, 2, 3)
  77  10        m9(hw, gl + hl, hw)
  78  11      END p2
  79          p3 PROCEDURE
  80          ENTRY
  81   1        m10(gl, gw, gl)
  82   2        m10(1, 2, 3)
  83   3        m10(hl, gw + hw, hl)
  84   4        m11(gb, gw, gl)
  85   5        m11(1, 2, 3)
  86   6        m11(hb, gw + hw, hl)
  87   7        m12(gl, gw, gb)
  88   8        m12(1, 2, 3)
  89   9        m12(hl, gw + hw, hb)
  90  10        m13(gb, gb, gb, gb, gl)
  91  11      END p3
  92          p4 PROCEDURE
  93          ENTRY
  94   1        m13(1, 2, 3, 4, 5)
  95   2        m13(hb, gb + hb, hb, gb + hb, hl)
  96   3        m14(gl, gb, gl, gb)
  97   4        m14(1, 2, 3, 4)
  98   5        m14(hl, gb + hb, hl, gb + hb)
  99   6        m15(gw, gw, gl)
 100   7        m15(1, 2, 3)
 101   8        m15(hw, gw + hw, hl)
 102   9        m16(gw, gw, gw, gw, gl)
 103  10        m16(1, 2, 3, 4, 5)
 104  11      END p4
 105          p5 PROCEDURE
 106          ENTRY
 107   1        m16(hw, gw + hw, hw, gw + hw, hl)
 108   2        m17(gl, gl, gl, gw)
 109   3        m17(1, 2, 3, 4)
 110   4        m17(hl, gl + hl, hl, gw + hw)
 111   5        m18(gb, gb, gb, gb, gb, gb, gb, gb)
 112   6        m18(1, 2, 3, 4, 5, 6, 7, 8)
 113   7        m18(hb, gb + hb, hb, gb + hb, hb, gb + hb, hb, gb + hb)
 114   8        m19(gw, gb, gw, gb, gw, gb, gw, gb)
 115   9        m19(1, 2, 3, 4, 5, 6, 7, 8)
 116  10        m19(hw, gb + hb, hw, gb + hb, hw, gb + hb, hw, gb + hb)
 117  11      END p5
 118          p6 PROCEDURE
 119          ENTRY
 120   1        m20(gl, gl, gl)
 121   2        m20(1, 2, 3)
 122   3        m20(hl, gl + hl, hl)
 123   4        m21(gl, gl, gl, gl)
 124   5        m21(1, 2, 3, 4)
 125   6        m21(hl, gl + hl, hl, gl + hl)
 126   7        m22(gb, gw, gl, gb, gw, gl)
 127   8        m22(1, 2, 3, 4, 5, 6)
 128   9        m22(hb, gw + hw, hl, gb + hb, hw, gl + hl)
 129  10        m23(gs, gi, gj)
 130  11      END p6
 131          p7 PROCEDURE
 132          ENTRY
 133   1        m23(1, 2, 3)
 134   2        m23(hs, gi + hi, hj)
 135   3        m24(gj, gi, gs)
 136   4        m24(1, 2, 3)
 137   5        m24(hj, gi + hi, hs)
 138   6        m25(gb, gl, gw, gb, gl, gw)
 139   7        m25(1, 2, 3, 4, 5, 6)
 140   8        m25(hb, gl + hl, hw, gb + hb, hl, gw + hw)
 141   9        m26(gw, gw, gw, gw, gw, gw, gw, gw)
 142  10        m26(1, 2, 3, 4, 5, 6, 7, 8)
 143  11      END p7
 144          p8 PROCEDURE
 145          ENTRY
 146   1        m26(hw, gw + hw, hw, gw + hw, hw, gw + hw, hw, gw + hw)
 147   2        m27(gb, gl, gl, gb)
 148   3        m27(1, 2, 3, 4)
 149   4        m27(hb, gl + hl, hl, gb + hb)
 150   5        m28(gw, gb, gl)
 151   6        m28(1, 2, 3)
 152   7        m28(hw, gb + hb, hl)
 153   8        m29(gl, gb, gw, gl, gb)
 154   9        m29(1, 2, 3, 4, 5)
 155  10        m29(hl, gb + hb, hw, gl + hl, hb)
 156  11      END p8
 157          d0 PROCEDURE (a0 BYTE, a1 WORD)
 158          ENTRY
 159   1        gb := a0
 160   2        gw := a1
 161   3      END d0
 162          d1 PROCEDURE (a0 WORD, a1 BYTE)
 163          ENTRY
 164   1        gw := a0
 165   2        gb := a1
 166   3      END d1
 167          d2 PROCEDURE (a0 BYTE, a1 LONG)
 168          ENTRY
 169   1        gb := a0
 170   2        gl := a1
 171   3      END d2
 172          d3 PROCEDURE (a0 LONG, a1 BYTE)
 173          ENTRY
 174   1        gl := a0
 175   2        gb := a1
 176   3      END d3
 177          d4 PROCEDURE (a0 WORD, a1 LONG)
 178          ENTRY
 179   1        gw := a0
 180   2        gl := a1
 181   3      END d4
 182          d5 PROCEDURE (a0 LONG, a1 WORD)
 183          ENTRY
 184   1        gl := a0
 185   2        gw := a1
 186   3      END d5
 187          d6 PROCEDURE (a0 BYTE, a1 BYTE, a2 LONG)
 188          ENTRY
 189   1        gb := a0
 190   2        gb := a1
 191   3        gl := a2
 192   4      END d6
 193          d7 PROCEDURE (a0 BYTE, a1 LONG, a2 BYTE)
 194          ENTRY
 195   1        gb := a0
 196   2        gl := a1
 197   3        gb := a2
 198   4      END d7
 199          d8 PROCEDURE (a0 LONG, a1 BYTE, a2 BYTE)
 200          ENTRY
 201   1        gl := a0
 202   2        gb := a1
 203   3        gb := a2
 204   4      END d8
 205          d9 PROCEDURE (a0 WORD, a1 LONG, a2 WORD)
 206          ENTRY
 207   1        gw := a0
 208   2        gl := a1
 209   3        gw := a2
 210   4      END d9
 211          d10 PROCEDURE (a0 LONG, a1 WORD, a2 LONG)
 212          ENTRY
 213   1        gl := a0
 214   2        gw := a1
 215   3        gl := a2
 216   4      END d10
 217          d11 PROCEDURE (a0 BYTE, a1 WORD, a2 LONG)
 218          ENTRY
 219   1        gb := a0
 220   2        gw := a1
 221   3        gl := a2
 222   4      END d11
 223          d12 PROCEDURE (a0 LONG, a1 WORD, a2 BYTE)
 224          ENTRY
 225   1        gl := a0
 226   2        gw := a1
 227   3        gb := a2
 228   4      END d12
 229          d13 PROCEDURE (a0 BYTE, a1 BYTE, a2 BYTE, a3 BYTE, a4 LONG)
 230          ENTRY
 231   1        gb := a0
 232   2        gb := a1
 233   3        gb := a2
 234   4        gb := a3
 235   5        gl := a4
 236   6      END d13
 237          d14 PROCEDURE (a0 LONG, a1 BYTE, a2 LONG, a3 BYTE)
 238          ENTRY
 239   1        gl := a0
 240   2        gb := a1
 241   3        gl := a2
 242   4        gb := a3
 243   5      END d14
 244          d15 PROCEDURE (a0 WORD, a1 WORD, a2 LONG)
 245          ENTRY
 246   1        gw := a0
 247   2        gw := a1
 248   3        gl := a2
 249   4      END d15
 250          d16 PROCEDURE (a0 WORD, a1 WORD, a2 WORD, a3 WORD, a4 LONG)
 251          ENTRY
 252   1        gw := a0
 253   2        gw := a1
 254   3        gw := a2
 255   4        gw := a3
 256   5        gl := a4
 257   6      END d16
 258          d17 PROCEDURE (a0 LONG, a1 LONG, a2 LONG, a3 WORD)
 259          ENTRY
 260   1        gl := a0
 261   2        gl := a1
 262   3        gl := a2
 263   4        gw := a3
 264   5      END d17
 265          d18 PROCEDURE (a0 BYTE, a1 BYTE, a2 BYTE, a3 BYTE, a4 BYTE, a5 BYTE, a6 BYTE, a7 BYTE)
 266          ENTRY
 267   1        gb := a0
 268   2        gb := a1
 269   3        gb := a2
 270   4        gb := a3
 271   5        gb := a4
 272   6        gb := a5
 273   7        gb := a6
 274   8        gb := a7
 275   9      END d18
 276          d19 PROCEDURE (a0 WORD, a1 BYTE, a2 WORD, a3 BYTE, a4 WORD, a5 BYTE, a6 WORD, a7 BYTE)
 277          ENTRY
 278   1        gw := a0
 279   2        gb := a1
 280   3        gw := a2
 281   4        gb := a3
 282   5        gw := a4
 283   6        gb := a5
 284   7        gw := a6
 285   8        gb := a7
 286   9      END d19
 287          d20 PROCEDURE (a0 LONG, a1 LONG, a2 LONG)
 288          ENTRY
 289   1        gl := a0
 290   2        gl := a1
 291   3        gl := a2
 292   4      END d20
 293          d21 PROCEDURE (a0 LONG, a1 LONG, a2 LONG, a3 LONG)
 294          ENTRY
 295   1        gl := a0
 296   2        gl := a1
 297   3        gl := a2
 298   4        gl := a3
 299   5      END d21
 300          d22 PROCEDURE (a0 BYTE, a1 WORD, a2 LONG, a3 BYTE, a4 WORD, a5 LONG)
 301          ENTRY
 302   1        gb := a0
 303   2        gw := a1
 304   3        gl := a2
 305   4        gb := a3
 306   5        gw := a4
 307   6        gl := a5
 308   7      END d22
 309          d23 PROCEDURE (a0 SHORT_INTEGER, a1 INTEGER, a2 LONG_INTEGER)
 310          ENTRY
 311   1        gs := a0
 312   2        gi := a1
 313   3        gj := a2
 314   4      END d23
 315          d24 PROCEDURE (a0 LONG_INTEGER, a1 INTEGER, a2 SHORT_INTEGER)
 316          ENTRY
 317   1        gj := a0
 318   2        gi := a1
 319   3        gs := a2
 320   4      END d24
 321          d25 PROCEDURE (a0 BYTE, a1 LONG, a2 WORD, a3 BYTE, a4 LONG, a5 WORD)
 322          ENTRY
 323   1        gb := a0
 324   2        gl := a1
 325   3        gw := a2
 326   4        gb := a3
 327   5        gl := a4
 328   6        gw := a5
 329   7      END d25
 330          d26 PROCEDURE (a0 WORD, a1 WORD, a2 WORD, a3 WORD, a4 WORD, a5 WORD, a6 WORD, a7 WORD)
 331          ENTRY
 332   1        gw := a0
 333   2        gw := a1
 334   3        gw := a2
 335   4        gw := a3
 336   5        gw := a4
 337   6        gw := a5
 338   7        gw := a6
 339   8        gw := a7
 340   9      END d26
 341          d27 PROCEDURE (a0 BYTE, a1 LONG, a2 LONG, a3 BYTE)
 342          ENTRY
 343   1        gb := a0
 344   2        gl := a1
 345   3        gl := a2
 346   4        gb := a3
 347   5      END d27
 348          d28 PROCEDURE (a0 WORD, a1 BYTE, a2 LONG)
 349          ENTRY
 350   1        gw := a0
 351   2        gb := a1
 352   3        gl := a2
 353   4      END d28
 354          d29 PROCEDURE (a0 LONG, a1 BYTE, a2 WORD, a3 LONG, a4 BYTE)
 355          ENTRY
 356   1        gl := a0
 357   2        gb := a1
 358   3        gw := a2
 359   4        gl := a3
 360   5        gb := a4
 361   6      END d29
 362        END m
