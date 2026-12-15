c MODULE
TYPE
  PT ^INTEGER
  AT ARRAY [10 INTEGER]
  RT RECORD [f0 BYTE f1 INTEGER f2 WORD f3 AT]
  PR ^RT
  PA ^AT
EXTERNAL
  ev ew INTEGER
  ea AT
  er RT
  ep PT
  ef PROCEDURE RETURNS (INTEGER)
  eg PROCEDURE (INTEGER) RETURNS (INTEGER)
GLOBAL
  gv gw INTEGER
  ga AT
  gr RT
  gp PT
INTERNAL
  iv INTEGER
  k WORD
  kb BYTE
  ki INTEGER
GLOBAL
  p0 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv = 1 ANDIF lv = 2 THEN c := 1 FI
    IF gv = 1 ORIF lv = 2 THEN c := 1 FI
    IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN c := 1 FI
    IF gv < lv ORIF lv < pv ORIF pv < ew THEN c := 1 FI
    IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN c := 1 FI
    IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN c := 1 FI
    IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN c := 1 FI
    IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN c := 1 FI
  END p0
  p1 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN c := 1 FI
    IF ef = 1 ANDIF ef = 2 THEN c := 1 FI
    IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN c := 1 FI
    IF gv = 1 ANDIF lv = 2 THEN c := 1 ELSE c := 2 FI
    IF gv = 1 ORIF lv = 2 THEN c := 1 ELSE c := 2 FI
    IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN c := 1 ELSE c := 2 FI
    IF gv < lv ORIF lv < pv ORIF pv < ew THEN c := 1 ELSE c := 2 FI
    IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN c := 1 ELSE c := 2 FI
  END p1
  p2 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN c := 1 ELSE c := 2 FI
    IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN c := 1 ELSE c := 2 FI
    IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN c := 1 ELSE c := 2 FI
    IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN c := 1 ELSE c := 2 FI
    IF ef = 1 ANDIF ef = 2 THEN c := 1 ELSE c := 2 FI
    IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN c := 1 ELSE c := 2 FI
    DO IF gv = 1 ANDIF lv = 2 THEN EXIT FI gv += 1 OD
    DO IF gv = 1 ORIF lv = 2 THEN EXIT FI gv += 1 OD
  END p2
  p3 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN EXIT FI gv += 1 OD
    DO IF gv < lv ORIF lv < pv ORIF pv < ew THEN EXIT FI gv += 1 OD
    DO IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN EXIT FI gv += 1 OD
    DO IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN EXIT FI gv += 1 OD
    DO IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN EXIT FI gv += 1 OD
    DO IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN EXIT FI gv += 1 OD
    DO IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN EXIT FI gv += 1 OD
    DO IF ef = 1 ANDIF ef = 2 THEN EXIT FI gv += 1 OD
  END p3
  p4 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN EXIT FI gv += 1 OD
    DO IF gv = 1 ANDIF lv = 2 THEN gv += 1 ELSE EXIT FI OD
    DO IF gv = 1 ORIF lv = 2 THEN gv += 1 ELSE EXIT FI OD
    DO IF gv < lv ANDIF lv < pv ANDIF pv < ew THEN gv += 1 ELSE EXIT FI OD
    DO IF gv < lv ORIF lv < pv ORIF pv < ew THEN gv += 1 ELSE EXIT FI OD
    DO IF gv = 1 ANDIF lv = 2 ORIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
    DO IF gv = 1 ORIF lv = 2 ANDIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
    DO IF (gv = 1 ORIF lv = 2) ANDIF pv = 3 THEN gv += 1 ELSE EXIT FI OD
  END p4
  p5 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO IF (gv = 1 ORIF lv = 2) ANDIF (pv = 3 ORIF ew = 4) THEN gv += 1 ELSE EXIT FI OD
    DO IF gv = 1 ANDIF (lv = 2 ORIF (pv = 3 ANDIF (ew = 4 ORIF iv = 5))) THEN gv += 1 ELSE EXIT FI OD
    DO IF ef = 1 ANDIF ef = 2 THEN gv += 1 ELSE EXIT FI OD
    DO IF gv + 1 = lv * 2 ORIF pp^ <> ga[n] THEN gv += 1 ELSE EXIT FI OD
  END p5
END c
