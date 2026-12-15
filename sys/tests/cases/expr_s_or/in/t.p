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
    r := gv OR gv
    r := gv OR ew
    r := gv OR lv
    r := gv OR pv
    r := gv OR pp^
    r := gv OR ga[2]
    r := gv OR la[n]
    r := gv OR gr.f1
    r := gv OR pr^.f1
    r := gv OR 1
    r := gv OR 5
    r := gv OR ef
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ew OR gv
    r := ew OR ew
    r := ew OR lv
    r := ew OR pv
    r := ew OR pp^
    r := ew OR ga[2]
    r := ew OR la[n]
    r := ew OR gr.f1
    r := ew OR pr^.f1
    r := ew OR 1
    r := ew OR 5
    r := ew OR ef
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := lv OR gv
    r := lv OR ew
    r := lv OR lv
    r := lv OR pv
    r := lv OR pp^
    r := lv OR ga[2]
    r := lv OR la[n]
    r := lv OR gr.f1
    r := lv OR pr^.f1
    r := lv OR 1
    r := lv OR 5
    r := lv OR ef
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pv OR gv
    r := pv OR ew
    r := pv OR lv
    r := pv OR pv
    r := pv OR pp^
    r := pv OR ga[2]
    r := pv OR la[n]
    r := pv OR gr.f1
    r := pv OR pr^.f1
    r := pv OR 1
    r := pv OR 5
    r := pv OR ef
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pp^ OR gv
    r := pp^ OR ew
    r := pp^ OR lv
    r := pp^ OR pv
    r := pp^ OR pp^
    r := pp^ OR ga[2]
    r := pp^ OR la[n]
    r := pp^ OR gr.f1
    r := pp^ OR pr^.f1
    r := pp^ OR 1
    r := pp^ OR 5
    r := pp^ OR ef
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ga[2] OR gv
    r := ga[2] OR ew
    r := ga[2] OR lv
    r := ga[2] OR pv
    r := ga[2] OR pp^
    r := ga[2] OR ga[2]
    r := ga[2] OR la[n]
    r := ga[2] OR gr.f1
    r := ga[2] OR pr^.f1
    r := ga[2] OR 1
    r := ga[2] OR 5
    r := ga[2] OR ef
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := la[n] OR gv
    r := la[n] OR ew
    r := la[n] OR lv
    r := la[n] OR pv
    r := la[n] OR pp^
    r := la[n] OR ga[2]
    r := la[n] OR la[n]
    r := la[n] OR gr.f1
    r := la[n] OR pr^.f1
    r := la[n] OR 1
    r := la[n] OR 5
    r := la[n] OR ef
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gr.f1 OR gv
    r := gr.f1 OR ew
    r := gr.f1 OR lv
    r := gr.f1 OR pv
    r := gr.f1 OR pp^
    r := gr.f1 OR ga[2]
    r := gr.f1 OR la[n]
    r := gr.f1 OR gr.f1
    r := gr.f1 OR pr^.f1
    r := gr.f1 OR 1
    r := gr.f1 OR 5
    r := gr.f1 OR ef
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pr^.f1 OR gv
    r := pr^.f1 OR ew
    r := pr^.f1 OR lv
    r := pr^.f1 OR pv
    r := pr^.f1 OR pp^
    r := pr^.f1 OR ga[2]
    r := pr^.f1 OR la[n]
    r := pr^.f1 OR gr.f1
    r := pr^.f1 OR pr^.f1
    r := pr^.f1 OR 1
    r := pr^.f1 OR 5
    r := pr^.f1 OR ef
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 1 OR gv
    r := 1 OR ew
    r := 1 OR lv
    r := 1 OR pv
    r := 1 OR pp^
    r := 1 OR ga[2]
    r := 1 OR la[n]
    r := 1 OR gr.f1
    r := 1 OR pr^.f1
    r := 1 OR ef
    r := 5 OR gv
    r := 5 OR ew
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 5 OR lv
    r := 5 OR pv
    r := 5 OR pp^
    r := 5 OR ga[2]
    r := 5 OR la[n]
    r := 5 OR gr.f1
    r := 5 OR pr^.f1
    r := 5 OR ef
    r := ef OR gv
    r := ef OR ew
    r := ef OR lv
    r := ef OR pv
  END p10
  p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ef OR pp^
    r := ef OR ga[2]
    r := ef OR la[n]
    r := ef OR gr.f1
    r := ef OR pr^.f1
    r := ef OR 1
    r := ef OR 5
    r := ef OR ef
    gv := (gv OR pp^) OR gv
    gv := (gv OR ga[2]) OR gv
    gv := (gv OR la[n]) OR gv
    gv := (gv OR gr.f1) OR gv
  END p11
  p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    gv := (ew OR pp^) OR ew
    gv := (ew OR ga[2]) OR ew
    gv := (ew OR la[n]) OR ew
    gv := (ew OR gr.f1) OR ew
    gv := (lv OR pp^) OR lv
    gv := (lv OR ga[2]) OR lv
    gv := (lv OR la[n]) OR lv
    gv := (lv OR gr.f1) OR lv
    gv := (pv OR pp^) OR pv
    gv := (pv OR ga[2]) OR pv
    gv := (pv OR la[n]) OR pv
    gv := (pv OR gr.f1) OR pv
  END p12
  p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := gv OR (pp^ OR gv)
    lv := gv OR (ga[2] OR gv)
    lv := gv OR (la[n] OR gv)
    lv := gv OR (gr.f1 OR gv)
    lv := ew OR (pp^ OR ew)
    lv := ew OR (ga[2] OR ew)
    lv := ew OR (la[n] OR ew)
    lv := ew OR (gr.f1 OR ew)
    lv := lv OR (pp^ OR lv)
    lv := lv OR (ga[2] OR lv)
    lv := lv OR (la[n] OR lv)
    lv := lv OR (gr.f1 OR lv)
  END p13
  p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := pv OR (pp^ OR pv)
    lv := pv OR (ga[2] OR pv)
    lv := pv OR (la[n] OR pv)
    lv := pv OR (gr.f1 OR pv)
  END p14
END e
