m MODULE
TYPE
  PT ^SHORT_INTEGER
  AT ARRAY [10 SHORT_INTEGER]
  RT RECORD [f0 BYTE f1 SHORT_INTEGER f2 WORD f3 AT]
  PR ^RT
  PA ^AT
EXTERNAL
  ev ew SHORT_INTEGER
  ea AT
  er RT
  ep PT
  ef PROCEDURE RETURNS (SHORT_INTEGER)
  eg PROCEDURE (SHORT_INTEGER) RETURNS (SHORT_INTEGER)
GLOBAL
  gv gw SHORT_INTEGER
  ga AT
  gr RT
  gp PT
INTERNAL
  iv SHORT_INTEGER
  k WORD
  kb BYTE
  ki INTEGER
GLOBAL
  p0 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv * 0
    r := lv * 0
    r := ga[n] * 0
    r := gv * 1
    r := lv * 1
    r := ga[n] * 1
    r := gv * 2
    r := lv * 2
    r := ga[n] * 2
    r := gv * 3
    r := lv * 3
    r := ga[n] * 3
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv * 4
    r := lv * 4
    r := ga[n] * 4
    r := gv * 5
    r := lv * 5
    r := ga[n] * 5
    r := gv * 6
    r := lv * 6
    r := ga[n] * 6
    r := gv * 8
    r := lv * 8
    r := ga[n] * 8
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv * 10
    r := lv * 10
    r := ga[n] * 10
    r := gv * 16
    r := lv * 16
    r := ga[n] * 16
    r := gv * 32
    r := lv * 32
    r := ga[n] * 32
    r := gv * 64
    r := lv * 64
    r := ga[n] * 64
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv * 100
    r := lv * 100
    r := ga[n] * 100
    r := gv / 1
    r := lv / 1
    r := ga[n] / 1
    r := gv / 2
    r := lv / 2
    r := ga[n] / 2
    r := gv / 3
    r := lv / 3
    r := ga[n] / 3
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv / 4
    r := lv / 4
    r := ga[n] / 4
    r := gv / 5
    r := lv / 5
    r := ga[n] / 5
    r := gv / 6
    r := lv / 6
    r := ga[n] / 6
    r := gv / 8
    r := lv / 8
    r := ga[n] / 8
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv / 10
    r := lv / 10
    r := ga[n] / 10
    r := gv / 16
    r := lv / 16
    r := ga[n] / 16
    r := gv / 32
    r := lv / 32
    r := ga[n] / 32
    r := gv / 64
    r := lv / 64
    r := ga[n] / 64
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv / 100
    r := lv / 100
    r := ga[n] / 100
    r := gv MOD 1
    r := lv MOD 1
    r := ga[n] MOD 1
    r := gv MOD 2
    r := lv MOD 2
    r := ga[n] MOD 2
    r := gv MOD 3
    r := lv MOD 3
    r := ga[n] MOD 3
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv MOD 4
    r := lv MOD 4
    r := ga[n] MOD 4
    r := gv MOD 5
    r := lv MOD 5
    r := ga[n] MOD 5
    r := gv MOD 6
    r := lv MOD 6
    r := ga[n] MOD 6
    r := gv MOD 8
    r := lv MOD 8
    r := ga[n] MOD 8
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv MOD 10
    r := lv MOD 10
    r := ga[n] MOD 10
    r := gv MOD 16
    r := lv MOD 16
    r := ga[n] MOD 16
    r := gv MOD 32
    r := lv MOD 32
    r := ga[n] MOD 32
    r := gv MOD 64
    r := lv MOD 64
    r := ga[n] MOD 64
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gv MOD 100
    r := lv MOD 100
    r := ga[n] MOD 100
    r := 0 * gv
    r := 1 * gv
    r := 2 * gv
    r := 3 * gv
    r := 4 * gv
    r := 5 * gv
    r := 6 * gv
    r := 8 * gv
    r := 10 * gv
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 16 * gv
    r := 32 * gv
    r := 64 * gv
    r := 100 * gv
    r := gv * (-1)
    r := gv * (-2)
    r := gv * (-3)
  END p10
END m
