l MODULE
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
    IF pv = 1 THEN gv := 1 ELSE IF pv = 2 THEN gv := 2 ELSE IF pv = 3 THEN gv := 3 ELSE gv := 4 FI FI FI
  END p0
  p1 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN FI
    IF pv = 1 THEN ELSE FI
    IF pv = 1 THEN ELSE gv := 1 FI
    IF pv = 1 THEN gv := 1 ELSE FI
  END p1
  p2 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO OD
  END p2
  p3 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO EXIT OD
  END p3
  p4 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO gv += 1 IF gv > 10 THEN EXIT FI OD
  END p4
  p5 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO gv += 1 IF gv > 10 THEN EXIT ELSE REPEAT FI OD
  END p5
  p6 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    a: DO b: DO c1: DO
    IF gv = 1 THEN EXIT FROM a FI
    IF gv = 2 THEN EXIT FROM b FI
    IF gv = 3 THEN REPEAT FROM a FI
    IF gv = 4 THEN REPEAT FROM b FI
    IF gv = 5 THEN EXIT FI
    IF gv = 6 THEN REPEAT FI
    gv += 1
    OD
    lv += 1
    OD
    pv += 1
    OD
  END p6
  p7 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO IF gv
    CASE 1 THEN EXIT
    CASE 2 THEN REPEAT
    CASE 3 THEN RETURN
    ELSE gv := 0
    FI
    gv += 1
    OD
    gv := 5
  END p7
  p8 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 0 THEN RETURN FI
    gv := 1
    IF gv = 0 THEN r := 1 RETURN ELSE r := 2 RETURN FI
    r := 3
  END p8
  p9 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    IF gv = 1 ANDIF (lv = 2 ORIF pv = 3) THEN EXIT FI
    DO IF gv = 4 THEN EXIT FI OD
    OD
  END p9
  p10 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv = 0 THEN
    IF gv = 1 THEN
    IF gv = 2 THEN
    IF gv = 3 THEN
    IF gv = 4 THEN
    lv := 1
    FI
    FI
    FI
    FI
    FI
  END p10
  p11 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    DO
    DO
    DO
    DO
    IF gv = 1 THEN EXIT FI
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
  END p11
  p12 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF gv = 0 THEN
    IF gv = 1 THEN
    IF gv = 2 THEN
    IF gv = 3 THEN
    IF gv = 4 THEN
    IF gv = 5 THEN
    IF gv = 6 THEN
    IF gv = 7 THEN
    IF gv = 8 THEN
    IF gv = 9 THEN
    IF gv = 10 THEN
    IF gv = 11 THEN
    lv := 1
    FI
    FI
    FI
    FI
    FI
    FI
    FI
    FI
    FI
    FI
    FI
    FI
  END p12
  p13 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  LOCAL
    lv lw INTEGER
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    DO
    IF gv = 1 THEN EXIT FI
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
    EXIT OD
  END p13
END l
