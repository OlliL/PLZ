n MODULE
TYPE
  PT ^WORD
  AT ARRAY [10 WORD]
  RT RECORD [f0 BYTE f1 WORD f2 WORD f3 AT]
  PR ^RT
  PA ^AT
EXTERNAL
  ev ew WORD
  ea AT
  er RT
  ep PT
  ef PROCEDURE RETURNS (WORD)
  eg PROCEDURE (WORD) RETURNS (WORD)
GLOBAL
  gv gw WORD
  ga AT
  gr RT
  gp PT
INTERNAL
  iv WORD
  k WORD
  kb BYTE
  ki INTEGER
EXTERNAL
  f1 PROCEDURE (WORD)
  f2 PROCEDURE (WORD WORD)
  f3 PROCEDURE (WORD WORD WORD)
  f4 PROCEDURE (WORD WORD WORD WORD)
  f5 PROCEDURE (WORD WORD WORD WORD WORD)
  f6 PROCEDURE (WORD WORD WORD WORD WORD WORD)
  f7 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD)
  f8 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD)
  f9 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD WORD)
  f10 PROCEDURE (WORD WORD WORD WORD WORD WORD WORD WORD WORD WORD)
GLOBAL
  p0 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f1(1)
    f1(gv)
    f1(lv)
    f1(pv)
    f1(pp^)
    f1(ef)
    f1(eg(gv))
    f2(1, 1)
    f2(gv, gv)
    f2(lv, gv)
  END p0
  p1 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f2(pv, 2)
    f2(pp^, ga[k])
    f2(ef, gv)
    f2(eg(gv), ef)
    f3(1, 1, 1)
    f3(gv, gv, gv)
    f3(lv, gv, lv)
    f3(pv, 2, gv + 1)
    f3(pp^, ga[k], (-gv))
    f3(ef, gv, ef)
  END p1
  p2 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f3(eg(gv), ef, lv + gv)
    f4(1, 1, 1, 1)
    f4(gv, gv, gv, gv)
    f4(lv, gv, lv, gv)
    f4(pv, 2, gv + 1, pv)
    f4(pp^, ga[k], (-gv), pp^)
    f4(ef, gv, ef, gv)
    f4(eg(gv), ef, lv + gv, eg(gv))
    f5(1, 1, 1, 1, 1)
    f5(gv, gv, gv, gv, gv)
  END p2
  p3 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f5(lv, gv, lv, gv, lv)
    f5(pv, 2, gv + 1, pv, 2)
    f5(pp^, ga[k], (-gv), pp^, ga[k])
    f5(ef, gv, ef, gv, ef)
    f5(eg(gv), ef, lv + gv, eg(gv), ef)
    f6(1, 1, 1, 1, 1, 1)
    f6(gv, gv, gv, gv, gv, gv)
    f6(lv, gv, lv, gv, lv, gv)
    f6(pv, 2, gv + 1, pv, 2, gv + 1)
    f6(pp^, ga[k], (-gv), pp^, ga[k], (-gv))
  END p3
  p4 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f6(ef, gv, ef, gv, ef, gv)
    f6(eg(gv), ef, lv + gv, eg(gv), ef, lv + gv)
    f7(1, 1, 1, 1, 1, 1, 1)
    f7(gv, gv, gv, gv, gv, gv, gv)
    f7(lv, gv, lv, gv, lv, gv, lv)
    f8(1, 1, 1, 1, 1, 1, 1, 1)
    f8(gv, gv, gv, gv, gv, gv, gv, gv)
    f8(lv, gv, lv, gv, lv, gv, lv, gv)
    f9(1, 1, 1, 1, 1, 1, 1, 1, 1)
    f9(gv, gv, gv, gv, gv, gv, gv, gv, gv)
  END p4
  p5 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    f9(lv, gv, lv, gv, lv, gv, lv, gv, lv)
    f10(1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
    f10(gv, gv, gv, gv, gv, gv, gv, gv, gv, gv)
    f10(lv, gv, lv, gv, lv, gv, lv, gv, lv, gv)
  END p5
END n
