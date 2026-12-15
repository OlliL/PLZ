r MODULE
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
    IF gv = ew THEN c := 0 FI
    IF gv = pv THEN c := 1 FI
    IF gv = la[2] THEN c := 2 FI
    IF gv = gr.f1 THEN c := 3 FI
    IF gv = 0 THEN c := 4 FI
    IF gv = 7 THEN c := 5 FI
    IF gv = eg(gv) THEN c := 6 FI
    IF lv = ew THEN c := 7 FI
    IF lv = pv THEN c := 8 FI
    IF lv = la[2] THEN c := 9 FI
    IF lv = gr.f1 THEN c := 10 FI
    IF lv = 0 THEN c := 11 FI
  END p0
  p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF lv = 7 THEN c := 12 FI
    IF lv = eg(gv) THEN c := 13 FI
    IF pp^ = ew THEN c := 14 FI
    IF pp^ = pv THEN c := 15 FI
    IF pp^ = la[2] THEN c := 16 FI
    IF pp^ = gr.f1 THEN c := 17 FI
    IF pp^ = 0 THEN c := 18 FI
    IF pp^ = 7 THEN c := 19 FI
    IF pp^ = eg(gv) THEN c := 20 FI
    IF ga[n] = ew THEN c := 21 FI
    IF ga[n] = pv THEN c := 22 FI
    IF ga[n] = la[2] THEN c := 23 FI
  END p1
  p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ga[n] = gr.f1 THEN c := 24 FI
    IF ga[n] = 0 THEN c := 25 FI
    IF ga[n] = 7 THEN c := 26 FI
    IF ga[n] = eg(gv) THEN c := 27 FI
    IF ef = ew THEN c := 28 FI
    IF ef = pv THEN c := 29 FI
    IF ef = la[2] THEN c := 30 FI
    IF ef = gr.f1 THEN c := 31 FI
    IF ef = 0 THEN c := 32 FI
    IF ef = 7 THEN c := 33 FI
    IF ef = eg(gv) THEN c := 34 FI
    IF 0 = ew THEN c := 35 FI
  END p2
  p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF 0 = pv THEN c := 36 FI
    IF 0 = la[2] THEN c := 37 FI
    IF 0 = gr.f1 THEN c := 38 FI
    IF 0 = eg(gv) THEN c := 39 FI
    IF 7 = ew THEN c := 40 FI
    IF 7 = pv THEN c := 41 FI
    IF 7 = la[2] THEN c := 42 FI
    IF 7 = gr.f1 THEN c := 43 FI
    IF 7 = eg(gv) THEN c := 44 FI
    IF gv <> ew THEN c := 0 FI
    IF gv <> pv THEN c := 1 FI
    IF gv <> la[2] THEN c := 2 FI
  END p3
  p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv <> gr.f1 THEN c := 3 FI
    IF gv <> 0 THEN c := 4 FI
    IF gv <> 7 THEN c := 5 FI
    IF gv <> eg(gv) THEN c := 6 FI
    IF lv <> ew THEN c := 7 FI
    IF lv <> pv THEN c := 8 FI
    IF lv <> la[2] THEN c := 9 FI
    IF lv <> gr.f1 THEN c := 10 FI
    IF lv <> 0 THEN c := 11 FI
    IF lv <> 7 THEN c := 12 FI
    IF lv <> eg(gv) THEN c := 13 FI
    IF pp^ <> ew THEN c := 14 FI
  END p4
  p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pp^ <> pv THEN c := 15 FI
    IF pp^ <> la[2] THEN c := 16 FI
    IF pp^ <> gr.f1 THEN c := 17 FI
    IF pp^ <> 0 THEN c := 18 FI
    IF pp^ <> 7 THEN c := 19 FI
    IF pp^ <> eg(gv) THEN c := 20 FI
    IF ga[n] <> ew THEN c := 21 FI
    IF ga[n] <> pv THEN c := 22 FI
    IF ga[n] <> la[2] THEN c := 23 FI
    IF ga[n] <> gr.f1 THEN c := 24 FI
    IF ga[n] <> 0 THEN c := 25 FI
    IF ga[n] <> 7 THEN c := 26 FI
  END p5
  p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ga[n] <> eg(gv) THEN c := 27 FI
    IF ef <> ew THEN c := 28 FI
    IF ef <> pv THEN c := 29 FI
    IF ef <> la[2] THEN c := 30 FI
    IF ef <> gr.f1 THEN c := 31 FI
    IF ef <> 0 THEN c := 32 FI
    IF ef <> 7 THEN c := 33 FI
    IF ef <> eg(gv) THEN c := 34 FI
    IF 0 <> ew THEN c := 35 FI
    IF 0 <> pv THEN c := 36 FI
    IF 0 <> la[2] THEN c := 37 FI
    IF 0 <> gr.f1 THEN c := 38 FI
  END p6
  p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF 0 <> eg(gv) THEN c := 39 FI
    IF 7 <> ew THEN c := 40 FI
    IF 7 <> pv THEN c := 41 FI
    IF 7 <> la[2] THEN c := 42 FI
    IF 7 <> gr.f1 THEN c := 43 FI
    IF 7 <> eg(gv) THEN c := 44 FI
    IF gv < ew THEN c := 0 FI
    IF gv < pv THEN c := 1 FI
    IF gv < la[2] THEN c := 2 FI
    IF gv < gr.f1 THEN c := 3 FI
    IF gv < 0 THEN c := 4 FI
    IF gv < 7 THEN c := 5 FI
  END p7
  p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv < eg(gv) THEN c := 6 FI
    IF lv < ew THEN c := 7 FI
    IF lv < pv THEN c := 8 FI
    IF lv < la[2] THEN c := 9 FI
    IF lv < gr.f1 THEN c := 10 FI
    IF lv < 0 THEN c := 11 FI
    IF lv < 7 THEN c := 12 FI
    IF lv < eg(gv) THEN c := 13 FI
    IF pp^ < ew THEN c := 14 FI
    IF pp^ < pv THEN c := 15 FI
    IF pp^ < la[2] THEN c := 16 FI
    IF pp^ < gr.f1 THEN c := 17 FI
  END p8
  p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pp^ < 0 THEN c := 18 FI
    IF pp^ < 7 THEN c := 19 FI
    IF pp^ < eg(gv) THEN c := 20 FI
    IF ga[n] < ew THEN c := 21 FI
    IF ga[n] < pv THEN c := 22 FI
    IF ga[n] < la[2] THEN c := 23 FI
    IF ga[n] < gr.f1 THEN c := 24 FI
    IF ga[n] < 0 THEN c := 25 FI
    IF ga[n] < 7 THEN c := 26 FI
    IF ga[n] < eg(gv) THEN c := 27 FI
    IF ef < ew THEN c := 28 FI
    IF ef < pv THEN c := 29 FI
  END p9
  p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ef < la[2] THEN c := 30 FI
    IF ef < gr.f1 THEN c := 31 FI
    IF ef < 0 THEN c := 32 FI
    IF ef < 7 THEN c := 33 FI
    IF ef < eg(gv) THEN c := 34 FI
    IF 0 < ew THEN c := 35 FI
    IF 0 < pv THEN c := 36 FI
    IF 0 < la[2] THEN c := 37 FI
    IF 0 < gr.f1 THEN c := 38 FI
    IF 0 < eg(gv) THEN c := 39 FI
    IF 7 < ew THEN c := 40 FI
    IF 7 < pv THEN c := 41 FI
  END p10
  p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF 7 < la[2] THEN c := 42 FI
    IF 7 < gr.f1 THEN c := 43 FI
    IF 7 < eg(gv) THEN c := 44 FI
    IF gv > ew THEN c := 0 FI
    IF gv > pv THEN c := 1 FI
    IF gv > la[2] THEN c := 2 FI
    IF gv > gr.f1 THEN c := 3 FI
    IF gv > 0 THEN c := 4 FI
    IF gv > 7 THEN c := 5 FI
    IF gv > eg(gv) THEN c := 6 FI
    IF lv > ew THEN c := 7 FI
    IF lv > pv THEN c := 8 FI
  END p11
  p12 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF lv > la[2] THEN c := 9 FI
    IF lv > gr.f1 THEN c := 10 FI
    IF lv > 0 THEN c := 11 FI
    IF lv > 7 THEN c := 12 FI
    IF lv > eg(gv) THEN c := 13 FI
    IF pp^ > ew THEN c := 14 FI
    IF pp^ > pv THEN c := 15 FI
    IF pp^ > la[2] THEN c := 16 FI
    IF pp^ > gr.f1 THEN c := 17 FI
    IF pp^ > 0 THEN c := 18 FI
    IF pp^ > 7 THEN c := 19 FI
    IF pp^ > eg(gv) THEN c := 20 FI
  END p12
  p13 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ga[n] > ew THEN c := 21 FI
    IF ga[n] > pv THEN c := 22 FI
    IF ga[n] > la[2] THEN c := 23 FI
    IF ga[n] > gr.f1 THEN c := 24 FI
    IF ga[n] > 0 THEN c := 25 FI
    IF ga[n] > 7 THEN c := 26 FI
    IF ga[n] > eg(gv) THEN c := 27 FI
    IF ef > ew THEN c := 28 FI
    IF ef > pv THEN c := 29 FI
    IF ef > la[2] THEN c := 30 FI
    IF ef > gr.f1 THEN c := 31 FI
    IF ef > 0 THEN c := 32 FI
  END p13
  p14 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ef > 7 THEN c := 33 FI
    IF ef > eg(gv) THEN c := 34 FI
    IF 0 > ew THEN c := 35 FI
    IF 0 > pv THEN c := 36 FI
    IF 0 > la[2] THEN c := 37 FI
    IF 0 > gr.f1 THEN c := 38 FI
    IF 0 > eg(gv) THEN c := 39 FI
    IF 7 > ew THEN c := 40 FI
    IF 7 > pv THEN c := 41 FI
    IF 7 > la[2] THEN c := 42 FI
    IF 7 > gr.f1 THEN c := 43 FI
    IF 7 > eg(gv) THEN c := 44 FI
  END p14
  p15 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv <= ew THEN c := 0 FI
    IF gv <= pv THEN c := 1 FI
    IF gv <= la[2] THEN c := 2 FI
    IF gv <= gr.f1 THEN c := 3 FI
    IF gv <= 0 THEN c := 4 FI
    IF gv <= 7 THEN c := 5 FI
    IF gv <= eg(gv) THEN c := 6 FI
    IF lv <= ew THEN c := 7 FI
    IF lv <= pv THEN c := 8 FI
    IF lv <= la[2] THEN c := 9 FI
    IF lv <= gr.f1 THEN c := 10 FI
    IF lv <= 0 THEN c := 11 FI
  END p15
  p16 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF lv <= 7 THEN c := 12 FI
    IF lv <= eg(gv) THEN c := 13 FI
    IF pp^ <= ew THEN c := 14 FI
    IF pp^ <= pv THEN c := 15 FI
    IF pp^ <= la[2] THEN c := 16 FI
    IF pp^ <= gr.f1 THEN c := 17 FI
    IF pp^ <= 0 THEN c := 18 FI
    IF pp^ <= 7 THEN c := 19 FI
    IF pp^ <= eg(gv) THEN c := 20 FI
    IF ga[n] <= ew THEN c := 21 FI
    IF ga[n] <= pv THEN c := 22 FI
    IF ga[n] <= la[2] THEN c := 23 FI
  END p16
  p17 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ga[n] <= gr.f1 THEN c := 24 FI
    IF ga[n] <= 0 THEN c := 25 FI
    IF ga[n] <= 7 THEN c := 26 FI
    IF ga[n] <= eg(gv) THEN c := 27 FI
    IF ef <= ew THEN c := 28 FI
    IF ef <= pv THEN c := 29 FI
    IF ef <= la[2] THEN c := 30 FI
    IF ef <= gr.f1 THEN c := 31 FI
    IF ef <= 0 THEN c := 32 FI
    IF ef <= 7 THEN c := 33 FI
    IF ef <= eg(gv) THEN c := 34 FI
    IF 0 <= ew THEN c := 35 FI
  END p17
  p18 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF 0 <= pv THEN c := 36 FI
    IF 0 <= la[2] THEN c := 37 FI
    IF 0 <= gr.f1 THEN c := 38 FI
    IF 0 <= eg(gv) THEN c := 39 FI
    IF 7 <= ew THEN c := 40 FI
    IF 7 <= pv THEN c := 41 FI
    IF 7 <= la[2] THEN c := 42 FI
    IF 7 <= gr.f1 THEN c := 43 FI
    IF 7 <= eg(gv) THEN c := 44 FI
    IF gv >= ew THEN c := 0 FI
    IF gv >= pv THEN c := 1 FI
    IF gv >= la[2] THEN c := 2 FI
  END p18
  p19 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv >= gr.f1 THEN c := 3 FI
    IF gv >= 0 THEN c := 4 FI
    IF gv >= 7 THEN c := 5 FI
    IF gv >= eg(gv) THEN c := 6 FI
    IF lv >= ew THEN c := 7 FI
    IF lv >= pv THEN c := 8 FI
    IF lv >= la[2] THEN c := 9 FI
    IF lv >= gr.f1 THEN c := 10 FI
    IF lv >= 0 THEN c := 11 FI
    IF lv >= 7 THEN c := 12 FI
    IF lv >= eg(gv) THEN c := 13 FI
    IF pp^ >= ew THEN c := 14 FI
  END p19
  p20 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pp^ >= pv THEN c := 15 FI
    IF pp^ >= la[2] THEN c := 16 FI
    IF pp^ >= gr.f1 THEN c := 17 FI
    IF pp^ >= 0 THEN c := 18 FI
    IF pp^ >= 7 THEN c := 19 FI
    IF pp^ >= eg(gv) THEN c := 20 FI
    IF ga[n] >= ew THEN c := 21 FI
    IF ga[n] >= pv THEN c := 22 FI
    IF ga[n] >= la[2] THEN c := 23 FI
    IF ga[n] >= gr.f1 THEN c := 24 FI
    IF ga[n] >= 0 THEN c := 25 FI
    IF ga[n] >= 7 THEN c := 26 FI
  END p20
  p21 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF ga[n] >= eg(gv) THEN c := 27 FI
    IF ef >= ew THEN c := 28 FI
    IF ef >= pv THEN c := 29 FI
    IF ef >= la[2] THEN c := 30 FI
    IF ef >= gr.f1 THEN c := 31 FI
    IF ef >= 0 THEN c := 32 FI
    IF ef >= 7 THEN c := 33 FI
    IF ef >= eg(gv) THEN c := 34 FI
    IF 0 >= ew THEN c := 35 FI
    IF 0 >= pv THEN c := 36 FI
    IF 0 >= la[2] THEN c := 37 FI
    IF 0 >= gr.f1 THEN c := 38 FI
  END p21
  p22 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  LOCAL
    lv lw SHORT_INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF 0 >= eg(gv) THEN c := 39 FI
    IF 7 >= ew THEN c := 40 FI
    IF 7 >= pv THEN c := 41 FI
    IF 7 >= la[2] THEN c := 42 FI
    IF 7 >= gr.f1 THEN c := 43 FI
    IF 7 >= eg(gv) THEN c := 44 FI
  END p22
END r
