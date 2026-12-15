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
    r := gv MOD gv
    r := gv MOD ew
    r := gv MOD lv
    r := gv MOD pv
    r := gv MOD pp^
    r := gv MOD ga[2]
    r := gv MOD la[n]
    r := gv MOD gr.f1
    r := gv MOD pr^.f1
    r := gv MOD 1
    r := gv MOD 5
    r := gv MOD ef
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ew MOD gv
    r := ew MOD ew
    r := ew MOD lv
    r := ew MOD pv
    r := ew MOD pp^
    r := ew MOD ga[2]
    r := ew MOD la[n]
    r := ew MOD gr.f1
    r := ew MOD pr^.f1
    r := ew MOD 1
    r := ew MOD 5
    r := ew MOD ef
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := lv MOD gv
    r := lv MOD ew
    r := lv MOD lv
    r := lv MOD pv
    r := lv MOD pp^
    r := lv MOD ga[2]
    r := lv MOD la[n]
    r := lv MOD gr.f1
    r := lv MOD pr^.f1
    r := lv MOD 1
    r := lv MOD 5
    r := lv MOD ef
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pv MOD gv
    r := pv MOD ew
    r := pv MOD lv
    r := pv MOD pv
    r := pv MOD pp^
    r := pv MOD ga[2]
    r := pv MOD la[n]
    r := pv MOD gr.f1
    r := pv MOD pr^.f1
    r := pv MOD 1
    r := pv MOD 5
    r := pv MOD ef
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pp^ MOD gv
    r := pp^ MOD ew
    r := pp^ MOD lv
    r := pp^ MOD pv
    r := pp^ MOD pp^
    r := pp^ MOD ga[2]
    r := pp^ MOD la[n]
    r := pp^ MOD gr.f1
    r := pp^ MOD pr^.f1
    r := pp^ MOD 1
    r := pp^ MOD 5
    r := pp^ MOD ef
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ga[2] MOD gv
    r := ga[2] MOD ew
    r := ga[2] MOD lv
    r := ga[2] MOD pv
    r := ga[2] MOD pp^
    r := ga[2] MOD ga[2]
    r := ga[2] MOD la[n]
    r := ga[2] MOD gr.f1
    r := ga[2] MOD pr^.f1
    r := ga[2] MOD 1
    r := ga[2] MOD 5
    r := ga[2] MOD ef
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := la[n] MOD gv
    r := la[n] MOD ew
    r := la[n] MOD lv
    r := la[n] MOD pv
    r := la[n] MOD pp^
    r := la[n] MOD ga[2]
    r := la[n] MOD la[n]
    r := la[n] MOD gr.f1
    r := la[n] MOD pr^.f1
    r := la[n] MOD 1
    r := la[n] MOD 5
    r := la[n] MOD ef
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := gr.f1 MOD gv
    r := gr.f1 MOD ew
    r := gr.f1 MOD lv
    r := gr.f1 MOD pv
    r := gr.f1 MOD pp^
    r := gr.f1 MOD ga[2]
    r := gr.f1 MOD la[n]
    r := gr.f1 MOD gr.f1
    r := gr.f1 MOD pr^.f1
    r := gr.f1 MOD 1
    r := gr.f1 MOD 5
    r := gr.f1 MOD ef
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := pr^.f1 MOD gv
    r := pr^.f1 MOD ew
    r := pr^.f1 MOD lv
    r := pr^.f1 MOD pv
    r := pr^.f1 MOD pp^
    r := pr^.f1 MOD ga[2]
    r := pr^.f1 MOD la[n]
    r := pr^.f1 MOD gr.f1
    r := pr^.f1 MOD pr^.f1
    r := pr^.f1 MOD 1
    r := pr^.f1 MOD 5
    r := pr^.f1 MOD ef
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 1 MOD gv
    r := 1 MOD ew
    r := 1 MOD lv
    r := 1 MOD pv
    r := 1 MOD pp^
    r := 1 MOD ga[2]
    r := 1 MOD la[n]
    r := 1 MOD gr.f1
    r := 1 MOD pr^.f1
    r := 1 MOD ef
    r := 5 MOD gv
    r := 5 MOD ew
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := 5 MOD lv
    r := 5 MOD pv
    r := 5 MOD pp^
    r := 5 MOD ga[2]
    r := 5 MOD la[n]
    r := 5 MOD gr.f1
    r := 5 MOD pr^.f1
    r := 5 MOD ef
    r := ef MOD gv
    r := ef MOD ew
    r := ef MOD lv
    r := ef MOD pv
  END p10
  p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    r := ef MOD pp^
    r := ef MOD ga[2]
    r := ef MOD la[n]
    r := ef MOD gr.f1
    r := ef MOD pr^.f1
    r := ef MOD 1
    r := ef MOD 5
    r := ef MOD ef
    gv := (gv MOD pp^) MOD gv
    gv := (gv MOD ga[2]) MOD gv
    gv := (gv MOD la[n]) MOD gv
    gv := (gv MOD gr.f1) MOD gv
  END p11
  p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    gv := (ew MOD pp^) MOD ew
    gv := (ew MOD ga[2]) MOD ew
    gv := (ew MOD la[n]) MOD ew
    gv := (ew MOD gr.f1) MOD ew
    gv := (lv MOD pp^) MOD lv
    gv := (lv MOD ga[2]) MOD lv
    gv := (lv MOD la[n]) MOD lv
    gv := (lv MOD gr.f1) MOD lv
    gv := (pv MOD pp^) MOD pv
    gv := (pv MOD ga[2]) MOD pv
    gv := (pv MOD la[n]) MOD pv
    gv := (pv MOD gr.f1) MOD pv
  END p12
  p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := gv MOD (pp^ MOD gv)
    lv := gv MOD (ga[2] MOD gv)
    lv := gv MOD (la[n] MOD gv)
    lv := gv MOD (gr.f1 MOD gv)
    lv := ew MOD (pp^ MOD ew)
    lv := ew MOD (ga[2] MOD ew)
    lv := ew MOD (la[n] MOD ew)
    lv := ew MOD (gr.f1 MOD ew)
    lv := lv MOD (pp^ MOD lv)
    lv := lv MOD (ga[2] MOD lv)
    lv := lv MOD (la[n] MOD lv)
    lv := lv MOD (gr.f1 MOD lv)
  END p13
  p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    lv := pv MOD (pp^ MOD pv)
    lv := pv MOD (ga[2] MOD pv)
    lv := pv MOD (la[n] MOD pv)
    lv := pv MOD (gr.f1 MOD pv)
  END p14
END e
