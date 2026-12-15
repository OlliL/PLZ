j MODULE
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
GLOBAL
  p0 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    FI
  END p0
  p1 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    IF pv = 2 THEN EXIT FI
    OD
  END p1
  p2 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    ELSE
    gv := 1000
    FI
  END p2
  p3 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    FI
  END p3
  p4 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    IF pv = 2 THEN EXIT FI
    OD
  END p4
  p5 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    FI
  END p5
  p6 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    FI
  END p6
  p7 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    IF pv = 2 THEN EXIT FI
    OD
  END p7
  p8 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    FI
  END p8
  p9 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    FI
  END p9
  p10 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    IF pv = 2 THEN EXIT FI
    OD
  END p10
  p11 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    FI
  END p11
  p12 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    FI
  END p12
  p13 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    IF pv = 2 THEN EXIT FI
    OD
  END p13
  p14 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    FI
  END p14
  p15 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    FI
  END p15
  p16 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    IF pv = 2 THEN EXIT FI
    OD
  END p16
  p17 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    FI
  END p17
  p18 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    FI
  END p18
  p19 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    IF pv = 2 THEN EXIT FI
    OD
  END p19
  p20 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    FI
  END p20
  p21 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    FI
  END p21
  p22 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    DO
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    IF pv = 2 THEN EXIT FI
    OD
  END p22
  p23 PROCEDURE (pv WORD, pp PT, pr PR, n WORD) RETURNS (r WORD)
  LOCAL
    lv lw WORD
    la AT
    lr RT
    lp PT
    c BYTE
  ENTRY
    IF pv = 1 THEN
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    ELSE
    gv := 1000
    gv := 1001
    gv := 1002
    gv := 1003
    gv := 1004
    gv := 1005
    gv := 1006
    gv := 1007
    gv := 1008
    gv := 1009
    gv := 1010
    gv := 1011
    gv := 1012
    gv := 1013
    gv := 1014
    gv := 1015
    gv := 1016
    gv := 1017
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    FI
  END p23
END j
