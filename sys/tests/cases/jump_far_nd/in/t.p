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
    gv := 1024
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
    gv := 1024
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
    gv := 1024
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
    gv := 1024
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
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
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
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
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
    gv := 1018
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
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
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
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
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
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
    gv := 1019
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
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
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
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
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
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
    gv := 1020
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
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
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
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
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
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
    gv := 1021
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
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
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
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
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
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
    gv := 1022
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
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
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
    gv := 1044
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
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
    gv := 1044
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
    gv := 1023
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
    gv := 1044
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
    gv := 1024
    gv := 1025
    gv := 1026
    gv := 1027
    gv := 1028
    gv := 1029
    gv := 1030
    gv := 1031
    gv := 1032
    gv := 1033
    gv := 1034
    gv := 1035
    gv := 1036
    gv := 1037
    gv := 1038
    gv := 1039
    gv := 1040
    gv := 1041
    gv := 1042
    gv := 1043
    gv := 1044
    FI
  END p20
END j
