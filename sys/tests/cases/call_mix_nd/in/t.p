m MODULE
EXTERNAL
  m0 PROCEDURE (BYTE WORD)
  m1 PROCEDURE (WORD BYTE)
  m2 PROCEDURE (BYTE LONG)
  m3 PROCEDURE (LONG BYTE)
  m4 PROCEDURE (WORD LONG)
  m5 PROCEDURE (LONG WORD)
  m6 PROCEDURE (BYTE BYTE LONG)
  m7 PROCEDURE (BYTE LONG BYTE)
  m8 PROCEDURE (LONG BYTE BYTE)
  m9 PROCEDURE (WORD LONG WORD)
  m10 PROCEDURE (LONG WORD LONG)
  m11 PROCEDURE (BYTE WORD LONG)
  m12 PROCEDURE (LONG WORD BYTE)
  m13 PROCEDURE (BYTE BYTE BYTE BYTE LONG)
  m14 PROCEDURE (LONG BYTE LONG BYTE)
  m15 PROCEDURE (WORD WORD LONG)
  m16 PROCEDURE (WORD WORD WORD WORD LONG)
  m17 PROCEDURE (LONG LONG LONG WORD)
  m18 PROCEDURE (BYTE BYTE BYTE BYTE BYTE BYTE BYTE BYTE)
  m19 PROCEDURE (WORD BYTE WORD BYTE WORD BYTE WORD BYTE)
  m20 PROCEDURE (LONG LONG LONG)
  m21 PROCEDURE (LONG LONG LONG LONG)
  m22 PROCEDURE (BYTE WORD LONG BYTE WORD LONG)
  m23 PROCEDURE (SHORT_INTEGER INTEGER LONG_INTEGER)
  m24 PROCEDURE (LONG_INTEGER INTEGER SHORT_INTEGER)
  m25 PROCEDURE (BYTE LONG WORD BYTE LONG WORD)
  m26 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD)
  m27 PROCEDURE (BYTE LONG LONG BYTE)
  m28 PROCEDURE (WORD BYTE LONG)
  m29 PROCEDURE (LONG BYTE WORD LONG BYTE)
GLOBAL
  gb hb BYTE
  gs hs SHORT_INTEGER
  gw hw WORD
  gi hi INTEGER
  gl hl LONG
  gj hj LONG_INTEGER
  p0 PROCEDURE
  ENTRY
    m0(gb, gw)
    m0(1, 2)
    m0(hb, gw + hw)
    m1(gw, gb)
    m1(1, 2)
    m1(hw, gb + hb)
    m2(gb, gl)
    m2(1, 2)
    m2(hb, gl + hl)
    m3(gl, gb)
  END p0
  p1 PROCEDURE
  ENTRY
    m3(1, 2)
    m3(hl, gb + hb)
    m4(gw, gl)
    m4(1, 2)
    m4(hw, gl + hl)
    m5(gl, gw)
    m5(1, 2)
    m5(hl, gw + hw)
    m6(gb, gb, gl)
    m6(1, 2, 3)
  END p1
  p2 PROCEDURE
  ENTRY
    m6(hb, gb + hb, hl)
    m7(gb, gl, gb)
    m7(1, 2, 3)
    m7(hb, gl + hl, hb)
    m8(gl, gb, gb)
    m8(1, 2, 3)
    m8(hl, gb + hb, hb)
    m9(gw, gl, gw)
    m9(1, 2, 3)
    m9(hw, gl + hl, hw)
  END p2
  p3 PROCEDURE
  ENTRY
    m10(gl, gw, gl)
    m10(1, 2, 3)
    m10(hl, gw + hw, hl)
    m11(gb, gw, gl)
    m11(1, 2, 3)
    m11(hb, gw + hw, hl)
    m12(gl, gw, gb)
    m12(1, 2, 3)
    m12(hl, gw + hw, hb)
    m13(gb, gb, gb, gb, gl)
  END p3
  p4 PROCEDURE
  ENTRY
    m13(1, 2, 3, 4, 5)
    m13(hb, gb + hb, hb, gb + hb, hl)
    m14(gl, gb, gl, gb)
    m14(1, 2, 3, 4)
    m14(hl, gb + hb, hl, gb + hb)
    m15(gw, gw, gl)
    m15(1, 2, 3)
    m15(hw, gw + hw, hl)
    m16(gw, gw, gw, gw, gl)
    m16(1, 2, 3, 4, 5)
  END p4
  p5 PROCEDURE
  ENTRY
    m16(hw, gw + hw, hw, gw + hw, hl)
    m17(gl, gl, gl, gw)
    m17(1, 2, 3, 4)
    m17(hl, gl + hl, hl, gw + hw)
    m18(gb, gb, gb, gb, gb, gb, gb, gb)
    m18(1, 2, 3, 4, 5, 6, 7, 8)
    m18(hb, gb + hb, hb, gb + hb, hb, gb + hb, hb, gb + hb)
    m19(gw, gb, gw, gb, gw, gb, gw, gb)
    m19(1, 2, 3, 4, 5, 6, 7, 8)
    m19(hw, gb + hb, hw, gb + hb, hw, gb + hb, hw, gb + hb)
  END p5
  p6 PROCEDURE
  ENTRY
    m20(gl, gl, gl)
    m20(1, 2, 3)
    m20(hl, gl + hl, hl)
    m21(gl, gl, gl, gl)
    m21(1, 2, 3, 4)
    m21(hl, gl + hl, hl, gl + hl)
    m22(gb, gw, gl, gb, gw, gl)
    m22(1, 2, 3, 4, 5, 6)
    m22(hb, gw + hw, hl, gb + hb, hw, gl + hl)
    m23(gs, gi, gj)
  END p6
  p7 PROCEDURE
  ENTRY
    m23(1, 2, 3)
    m23(hs, gi + hi, hj)
    m24(gj, gi, gs)
    m24(1, 2, 3)
    m24(hj, gi + hi, hs)
    m25(gb, gl, gw, gb, gl, gw)
    m25(1, 2, 3, 4, 5, 6)
    m25(hb, gl + hl, hw, gb + hb, hl, gw + hw)
    m26(gw, gw, gw, gw, gw, gw, gw, gw)
    m26(1, 2, 3, 4, 5, 6, 7, 8)
  END p7
  p8 PROCEDURE
  ENTRY
    m26(hw, gw + hw, hw, gw + hw, hw, gw + hw, hw, gw + hw)
    m27(gb, gl, gl, gb)
    m27(1, 2, 3, 4)
    m27(hb, gl + hl, hl, gb + hb)
    m28(gw, gb, gl)
    m28(1, 2, 3)
    m28(hw, gb + hb, hl)
    m29(gl, gb, gw, gl, gb)
    m29(1, 2, 3, 4, 5)
    m29(hl, gb + hb, hw, gl + hl, hb)
  END p8
  d0 PROCEDURE (a0 BYTE, a1 WORD)
  ENTRY
    gb := a0
    gw := a1
  END d0
  d1 PROCEDURE (a0 WORD, a1 BYTE)
  ENTRY
    gw := a0
    gb := a1
  END d1
  d2 PROCEDURE (a0 BYTE, a1 LONG)
  ENTRY
    gb := a0
    gl := a1
  END d2
  d3 PROCEDURE (a0 LONG, a1 BYTE)
  ENTRY
    gl := a0
    gb := a1
  END d3
  d4 PROCEDURE (a0 WORD, a1 LONG)
  ENTRY
    gw := a0
    gl := a1
  END d4
  d5 PROCEDURE (a0 LONG, a1 WORD)
  ENTRY
    gl := a0
    gw := a1
  END d5
  d6 PROCEDURE (a0 BYTE, a1 BYTE, a2 LONG)
  ENTRY
    gb := a0
    gb := a1
    gl := a2
  END d6
  d7 PROCEDURE (a0 BYTE, a1 LONG, a2 BYTE)
  ENTRY
    gb := a0
    gl := a1
    gb := a2
  END d7
  d8 PROCEDURE (a0 LONG, a1 BYTE, a2 BYTE)
  ENTRY
    gl := a0
    gb := a1
    gb := a2
  END d8
  d9 PROCEDURE (a0 WORD, a1 LONG, a2 WORD)
  ENTRY
    gw := a0
    gl := a1
    gw := a2
  END d9
  d10 PROCEDURE (a0 LONG, a1 WORD, a2 LONG)
  ENTRY
    gl := a0
    gw := a1
    gl := a2
  END d10
  d11 PROCEDURE (a0 BYTE, a1 WORD, a2 LONG)
  ENTRY
    gb := a0
    gw := a1
    gl := a2
  END d11
  d12 PROCEDURE (a0 LONG, a1 WORD, a2 BYTE)
  ENTRY
    gl := a0
    gw := a1
    gb := a2
  END d12
  d13 PROCEDURE (a0 BYTE, a1 BYTE, a2 BYTE, a3 BYTE, a4 LONG)
  ENTRY
    gb := a0
    gb := a1
    gb := a2
    gb := a3
    gl := a4
  END d13
  d14 PROCEDURE (a0 LONG, a1 BYTE, a2 LONG, a3 BYTE)
  ENTRY
    gl := a0
    gb := a1
    gl := a2
    gb := a3
  END d14
  d15 PROCEDURE (a0 WORD, a1 WORD, a2 LONG)
  ENTRY
    gw := a0
    gw := a1
    gl := a2
  END d15
  d16 PROCEDURE (a0 WORD, a1 WORD, a2 WORD, a3 WORD, a4 LONG)
  ENTRY
    gw := a0
    gw := a1
    gw := a2
    gw := a3
    gl := a4
  END d16
  d17 PROCEDURE (a0 LONG, a1 LONG, a2 LONG, a3 WORD)
  ENTRY
    gl := a0
    gl := a1
    gl := a2
    gw := a3
  END d17
  d18 PROCEDURE (a0 BYTE, a1 BYTE, a2 BYTE, a3 BYTE, a4 BYTE, a5 BYTE, a6 BYTE, a7 BYTE)
  ENTRY
    gb := a0
    gb := a1
    gb := a2
    gb := a3
    gb := a4
    gb := a5
    gb := a6
    gb := a7
  END d18
  d19 PROCEDURE (a0 WORD, a1 BYTE, a2 WORD, a3 BYTE, a4 WORD, a5 BYTE, a6 WORD, a7 BYTE)
  ENTRY
    gw := a0
    gb := a1
    gw := a2
    gb := a3
    gw := a4
    gb := a5
    gw := a6
    gb := a7
  END d19
  d20 PROCEDURE (a0 LONG, a1 LONG, a2 LONG)
  ENTRY
    gl := a0
    gl := a1
    gl := a2
  END d20
  d21 PROCEDURE (a0 LONG, a1 LONG, a2 LONG, a3 LONG)
  ENTRY
    gl := a0
    gl := a1
    gl := a2
    gl := a3
  END d21
  d22 PROCEDURE (a0 BYTE, a1 WORD, a2 LONG, a3 BYTE, a4 WORD, a5 LONG)
  ENTRY
    gb := a0
    gw := a1
    gl := a2
    gb := a3
    gw := a4
    gl := a5
  END d22
  d23 PROCEDURE (a0 SHORT_INTEGER, a1 INTEGER, a2 LONG_INTEGER)
  ENTRY
    gs := a0
    gi := a1
    gj := a2
  END d23
  d24 PROCEDURE (a0 LONG_INTEGER, a1 INTEGER, a2 SHORT_INTEGER)
  ENTRY
    gj := a0
    gi := a1
    gs := a2
  END d24
  d25 PROCEDURE (a0 BYTE, a1 LONG, a2 WORD, a3 BYTE, a4 LONG, a5 WORD)
  ENTRY
    gb := a0
    gl := a1
    gw := a2
    gb := a3
    gl := a4
    gw := a5
  END d25
  d26 PROCEDURE (a0 WORD, a1 WORD, a2 WORD, a3 WORD, a4 WORD, a5 WORD, a6 WORD, a7 WORD)
  ENTRY
    gw := a0
    gw := a1
    gw := a2
    gw := a3
    gw := a4
    gw := a5
    gw := a6
    gw := a7
  END d26
  d27 PROCEDURE (a0 BYTE, a1 LONG, a2 LONG, a3 BYTE)
  ENTRY
    gb := a0
    gl := a1
    gl := a2
    gb := a3
  END d27
  d28 PROCEDURE (a0 WORD, a1 BYTE, a2 LONG)
  ENTRY
    gw := a0
    gb := a1
    gl := a2
  END d28
  d29 PROCEDURE (a0 LONG, a1 BYTE, a2 WORD, a3 LONG, a4 BYTE)
  ENTRY
    gl := a0
    gb := a1
    gw := a2
    gl := a3
    gb := a4
  END d29
END m
