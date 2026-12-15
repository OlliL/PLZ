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
    r := gv XOR gv
    r := gv XOR ew
    r := gv XOR lv
    r := gv XOR pv
    r := gv XOR pp^
    r := gv XOR ga[2]
    r := gv XOR la[n]
    r := gv XOR gr.f1
    r := gv XOR pr^.f1
    r := gv XOR 1
    r := gv XOR 5
    r := gv XOR ef
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ew XOR gv
    r := ew XOR ew
    r := ew XOR lv
    r := ew XOR pv
    r := ew XOR pp^
    r := ew XOR ga[2]
    r := ew XOR la[n]
    r := ew XOR gr.f1
    r := ew XOR pr^.f1
    r := ew XOR 1
    r := ew XOR 5
    r := ew XOR ef
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := lv XOR gv
    r := lv XOR ew
    r := lv XOR lv
    r := lv XOR pv
    r := lv XOR pp^
    r := lv XOR ga[2]
    r := lv XOR la[n]
    r := lv XOR gr.f1
    r := lv XOR pr^.f1
    r := lv XOR 1
    r := lv XOR 5
    r := lv XOR ef
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pv XOR gv
    r := pv XOR ew
    r := pv XOR lv
    r := pv XOR pv
    r := pv XOR pp^
    r := pv XOR ga[2]
    r := pv XOR la[n]
    r := pv XOR gr.f1
    r := pv XOR pr^.f1
    r := pv XOR 1
    r := pv XOR 5
    r := pv XOR ef
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pp^ XOR gv
    r := pp^ XOR ew
    r := pp^ XOR lv
    r := pp^ XOR pv
    r := pp^ XOR pp^
    r := pp^ XOR ga[2]
    r := pp^ XOR la[n]
    r := pp^ XOR gr.f1
    r := pp^ XOR pr^.f1
    r := pp^ XOR 1
    r := pp^ XOR 5
    r := pp^ XOR ef
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ga[2] XOR gv
    r := ga[2] XOR ew
    r := ga[2] XOR lv
    r := ga[2] XOR pv
    r := ga[2] XOR pp^
    r := ga[2] XOR ga[2]
    r := ga[2] XOR la[n]
    r := ga[2] XOR gr.f1
    r := ga[2] XOR pr^.f1
    r := ga[2] XOR 1
    r := ga[2] XOR 5
    r := ga[2] XOR ef
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := la[n] XOR gv
    r := la[n] XOR ew
    r := la[n] XOR lv
    r := la[n] XOR pv
    r := la[n] XOR pp^
    r := la[n] XOR ga[2]
    r := la[n] XOR la[n]
    r := la[n] XOR gr.f1
    r := la[n] XOR pr^.f1
    r := la[n] XOR 1
    r := la[n] XOR 5
    r := la[n] XOR ef
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gr.f1 XOR gv
    r := gr.f1 XOR ew
    r := gr.f1 XOR lv
    r := gr.f1 XOR pv
    r := gr.f1 XOR pp^
    r := gr.f1 XOR ga[2]
    r := gr.f1 XOR la[n]
    r := gr.f1 XOR gr.f1
    r := gr.f1 XOR pr^.f1
    r := gr.f1 XOR 1
    r := gr.f1 XOR 5
    r := gr.f1 XOR ef
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pr^.f1 XOR gv
    r := pr^.f1 XOR ew
    r := pr^.f1 XOR lv
    r := pr^.f1 XOR pv
    r := pr^.f1 XOR pp^
    r := pr^.f1 XOR ga[2]
    r := pr^.f1 XOR la[n]
    r := pr^.f1 XOR gr.f1
    r := pr^.f1 XOR pr^.f1
    r := pr^.f1 XOR 1
    r := pr^.f1 XOR 5
    r := pr^.f1 XOR ef
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 1 XOR gv
    r := 1 XOR ew
    r := 1 XOR lv
    r := 1 XOR pv
    r := 1 XOR pp^
    r := 1 XOR ga[2]
    r := 1 XOR la[n]
    r := 1 XOR gr.f1
    r := 1 XOR pr^.f1
    r := 1 XOR ef
    r := 5 XOR gv
    r := 5 XOR ew
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 5 XOR lv
    r := 5 XOR pv
    r := 5 XOR pp^
    r := 5 XOR ga[2]
    r := 5 XOR la[n]
    r := 5 XOR gr.f1
    r := 5 XOR pr^.f1
    r := 5 XOR ef
    r := ef XOR gv
    r := ef XOR ew
    r := ef XOR lv
    r := ef XOR pv
  END p10
  p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ef XOR pp^
    r := ef XOR ga[2]
    r := ef XOR la[n]
    r := ef XOR gr.f1
    r := ef XOR pr^.f1
    r := ef XOR 1
    r := ef XOR 5
    r := ef XOR ef
    gv := (gv XOR pp^) XOR gv
    gv := (gv XOR ga[2]) XOR gv
    gv := (gv XOR la[n]) XOR gv
    gv := (gv XOR gr.f1) XOR gv
  END p11
  p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    gv := (ew XOR pp^) XOR ew
    gv := (ew XOR ga[2]) XOR ew
    gv := (ew XOR la[n]) XOR ew
    gv := (ew XOR gr.f1) XOR ew
    gv := (lv XOR pp^) XOR lv
    gv := (lv XOR ga[2]) XOR lv
    gv := (lv XOR la[n]) XOR lv
    gv := (lv XOR gr.f1) XOR lv
    gv := (pv XOR pp^) XOR pv
    gv := (pv XOR ga[2]) XOR pv
    gv := (pv XOR la[n]) XOR pv
    gv := (pv XOR gr.f1) XOR pv
  END p12
  p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := gv XOR (pp^ XOR gv)
    lv := gv XOR (ga[2] XOR gv)
    lv := gv XOR (la[n] XOR gv)
    lv := gv XOR (gr.f1 XOR gv)
    lv := ew XOR (pp^ XOR ew)
    lv := ew XOR (ga[2] XOR ew)
    lv := ew XOR (la[n] XOR ew)
    lv := ew XOR (gr.f1 XOR ew)
    lv := lv XOR (pp^ XOR lv)
    lv := lv XOR (ga[2] XOR lv)
    lv := lv XOR (la[n] XOR lv)
    lv := lv XOR (gr.f1 XOR lv)
  END p13
  p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := pv XOR (pp^ XOR pv)
    lv := pv XOR (ga[2] XOR pv)
    lv := pv XOR (la[n] XOR pv)
    lv := pv XOR (gr.f1 XOR pv)
  END p14
END e
