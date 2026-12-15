e MODULE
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
    r := gv AND gv
    r := gv AND ew
    r := gv AND lv
    r := gv AND pv
    r := gv AND pp^
    r := gv AND ga[2]
    r := gv AND la[n]
    r := gv AND gr.f1
    r := gv AND pr^.f1
    r := gv AND 1
    r := gv AND 5
    r := gv AND ef
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ew AND gv
    r := ew AND ew
    r := ew AND lv
    r := ew AND pv
    r := ew AND pp^
    r := ew AND ga[2]
    r := ew AND la[n]
    r := ew AND gr.f1
    r := ew AND pr^.f1
    r := ew AND 1
    r := ew AND 5
    r := ew AND ef
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := lv AND gv
    r := lv AND ew
    r := lv AND lv
    r := lv AND pv
    r := lv AND pp^
    r := lv AND ga[2]
    r := lv AND la[n]
    r := lv AND gr.f1
    r := lv AND pr^.f1
    r := lv AND 1
    r := lv AND 5
    r := lv AND ef
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pv AND gv
    r := pv AND ew
    r := pv AND lv
    r := pv AND pv
    r := pv AND pp^
    r := pv AND ga[2]
    r := pv AND la[n]
    r := pv AND gr.f1
    r := pv AND pr^.f1
    r := pv AND 1
    r := pv AND 5
    r := pv AND ef
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pp^ AND gv
    r := pp^ AND ew
    r := pp^ AND lv
    r := pp^ AND pv
    r := pp^ AND pp^
    r := pp^ AND ga[2]
    r := pp^ AND la[n]
    r := pp^ AND gr.f1
    r := pp^ AND pr^.f1
    r := pp^ AND 1
    r := pp^ AND 5
    r := pp^ AND ef
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ga[2] AND gv
    r := ga[2] AND ew
    r := ga[2] AND lv
    r := ga[2] AND pv
    r := ga[2] AND pp^
    r := ga[2] AND ga[2]
    r := ga[2] AND la[n]
    r := ga[2] AND gr.f1
    r := ga[2] AND pr^.f1
    r := ga[2] AND 1
    r := ga[2] AND 5
    r := ga[2] AND ef
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := la[n] AND gv
    r := la[n] AND ew
    r := la[n] AND lv
    r := la[n] AND pv
    r := la[n] AND pp^
    r := la[n] AND ga[2]
    r := la[n] AND la[n]
    r := la[n] AND gr.f1
    r := la[n] AND pr^.f1
    r := la[n] AND 1
    r := la[n] AND 5
    r := la[n] AND ef
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gr.f1 AND gv
    r := gr.f1 AND ew
    r := gr.f1 AND lv
    r := gr.f1 AND pv
    r := gr.f1 AND pp^
    r := gr.f1 AND ga[2]
    r := gr.f1 AND la[n]
    r := gr.f1 AND gr.f1
    r := gr.f1 AND pr^.f1
    r := gr.f1 AND 1
    r := gr.f1 AND 5
    r := gr.f1 AND ef
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pr^.f1 AND gv
    r := pr^.f1 AND ew
    r := pr^.f1 AND lv
    r := pr^.f1 AND pv
    r := pr^.f1 AND pp^
    r := pr^.f1 AND ga[2]
    r := pr^.f1 AND la[n]
    r := pr^.f1 AND gr.f1
    r := pr^.f1 AND pr^.f1
    r := pr^.f1 AND 1
    r := pr^.f1 AND 5
    r := pr^.f1 AND ef
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 1 AND gv
    r := 1 AND ew
    r := 1 AND lv
    r := 1 AND pv
    r := 1 AND pp^
    r := 1 AND ga[2]
    r := 1 AND la[n]
    r := 1 AND gr.f1
    r := 1 AND pr^.f1
    r := 1 AND ef
    r := 5 AND gv
    r := 5 AND ew
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 5 AND lv
    r := 5 AND pv
    r := 5 AND pp^
    r := 5 AND ga[2]
    r := 5 AND la[n]
    r := 5 AND gr.f1
    r := 5 AND pr^.f1
    r := 5 AND ef
    r := ef AND gv
    r := ef AND ew
    r := ef AND lv
    r := ef AND pv
  END p10
  p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ef AND pp^
    r := ef AND ga[2]
    r := ef AND la[n]
    r := ef AND gr.f1
    r := ef AND pr^.f1
    r := ef AND 1
    r := ef AND 5
    r := ef AND ef
    gv := (gv AND pp^) AND gv
    gv := (gv AND ga[2]) AND gv
    gv := (gv AND la[n]) AND gv
    gv := (gv AND gr.f1) AND gv
  END p11
  p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    gv := (ew AND pp^) AND ew
    gv := (ew AND ga[2]) AND ew
    gv := (ew AND la[n]) AND ew
    gv := (ew AND gr.f1) AND ew
    gv := (lv AND pp^) AND lv
    gv := (lv AND ga[2]) AND lv
    gv := (lv AND la[n]) AND lv
    gv := (lv AND gr.f1) AND lv
    gv := (pv AND pp^) AND pv
    gv := (pv AND ga[2]) AND pv
    gv := (pv AND la[n]) AND pv
    gv := (pv AND gr.f1) AND pv
  END p12
  p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := gv AND (pp^ AND gv)
    lv := gv AND (ga[2] AND gv)
    lv := gv AND (la[n] AND gv)
    lv := gv AND (gr.f1 AND gv)
    lv := ew AND (pp^ AND ew)
    lv := ew AND (ga[2] AND ew)
    lv := ew AND (la[n] AND ew)
    lv := ew AND (gr.f1 AND ew)
    lv := lv AND (pp^ AND lv)
    lv := lv AND (ga[2] AND lv)
    lv := lv AND (la[n] AND lv)
    lv := lv AND (gr.f1 AND lv)
  END p13
  p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := pv AND (pp^ AND pv)
    lv := pv AND (ga[2] AND pv)
    lv := pv AND (la[n] AND pv)
    lv := pv AND (gr.f1 AND pv)
  END p14
END e
