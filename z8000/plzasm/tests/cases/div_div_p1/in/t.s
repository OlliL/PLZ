t MODULE
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
CONSTANT
  c000 := 0 / -5
  c001 := 0 / %FFFFFFFF
  c002 := 0 / %FFFFFFFE
  c003 := 0 / %80000000
  c004 := 0 / %80000001
  c005 := 0 / KN
  c006 := 0 / 3
  c007 := 0 / 0
  c008 := 1 / -5
  c009 := 1 / %FFFFFFFF
  c010 := 1 / %FFFFFFFE
  c011 := 1 / %80000000
  c012 := 1 / %80000001
  c013 := 1 / KN
  c014 := 1 / 3
  c015 := 1 / 0
  c016 := 5 / -5
  c017 := 5 / %FFFFFFFF
  c018 := 5 / %FFFFFFFE
  c019 := 5 / %80000000
  c020 := 5 / %80000001
  c021 := 5 / KN
  c022 := 5 / 3
  c023 := 5 / 0
  c024 := -5 / -5
  c025 := -5 / %FFFFFFFF
  c026 := -5 / %FFFFFFFE
  c027 := -5 / %80000000
  c028 := -5 / %80000001
  c029 := -5 / KN
  c030 := -5 / 3
  c031 := -5 / 0
  c032 := %7FFFFFFF / -5
  c033 := %7FFFFFFF / %FFFFFFFF
  c034 := %7FFFFFFF / %FFFFFFFE
  c035 := %7FFFFFFF / %80000000
  c036 := %7FFFFFFF / %80000001
  c037 := %7FFFFFFF / KN
  c038 := %7FFFFFFF / 3
  c039 := %7FFFFFFF / 0
  c040 := %80000000 / -5
  c041 := %80000000 / %FFFFFFFF
  c042 := %80000000 / %FFFFFFFE
  c043 := %80000000 / %80000000
  c044 := %80000000 / %80000001
  c045 := %80000000 / KN
  c046 := %80000000 / 3
  c047 := %80000000 / 0
  c048 := %FFFFFFFE / -5
  c049 := %FFFFFFFE / %FFFFFFFF
  c050 := %FFFFFFFE / %FFFFFFFE
  c051 := %FFFFFFFE / %80000000
  c052 := %FFFFFFFE / %80000001
  c053 := %FFFFFFFE / KN
  c054 := %FFFFFFFE / 3
  c055 := %FFFFFFFE / 0
  c056 := %FFFFFFFF / -5
  c057 := %FFFFFFFF / %FFFFFFFF
  c058 := %FFFFFFFF / %FFFFFFFE
  c059 := %FFFFFFFF / %80000000
  c060 := %FFFFFFFF / %80000001
  c061 := %FFFFFFFF / KN
  c062 := %FFFFFFFF / 3
  c063 := %FFFFFFFF / 0
  c064 := K / -5
  c065 := K / %FFFFFFFF
  c066 := K / %FFFFFFFE
  c067 := K / %80000000
  c068 := K / %80000001
  c069 := K / KN
  c070 := K / 3
  c071 := K / 0
GLOBAL
  dA WORD
  dB ARRAY [3 WORD]
GLOBAL
tproc PROCEDURE
ENTRY
back:
  ldl rr4,#c000
  ldl rr4,#c001
  ldl rr4,#c002
  ldl rr4,#c003
  ldl rr4,#c004
  ldl rr4,#c005
  ldl rr4,#c006
  ldl rr4,#c007
  ldl rr4,#c008
  ldl rr4,#c009
  ldl rr4,#c010
  ldl rr4,#c011
  ldl rr4,#c012
  ldl rr4,#c013
  ldl rr4,#c014
  ldl rr4,#c015
  ldl rr4,#c016
  ldl rr4,#c017
  ldl rr4,#c018
  ldl rr4,#c019
  ldl rr4,#c020
  ldl rr4,#c021
  ldl rr4,#c022
  ldl rr4,#c023
  ldl rr4,#c024
  ldl rr4,#c025
  ldl rr4,#c026
  ldl rr4,#c027
  ldl rr4,#c028
  ldl rr4,#c029
  ldl rr4,#c030
  ldl rr4,#c031
  ldl rr4,#c032
  ldl rr4,#c033
  ldl rr4,#c034
  ldl rr4,#c035
  ldl rr4,#c036
  ldl rr4,#c037
  ldl rr4,#c038
  ldl rr4,#c039
  ldl rr4,#c040
  ldl rr4,#c041
  ldl rr4,#c042
  ldl rr4,#c043
  ldl rr4,#c044
  ldl rr4,#c045
  ldl rr4,#c046
  ldl rr4,#c047
  ldl rr4,#c048
  ldl rr4,#c049
  ldl rr4,#c050
  ldl rr4,#c051
  ldl rr4,#c052
  ldl rr4,#c053
  ldl rr4,#c054
  ldl rr4,#c055
  ldl rr4,#c056
  ldl rr4,#c057
  ldl rr4,#c058
  ldl rr4,#c059
  ldl rr4,#c060
  ldl rr4,#c061
  ldl rr4,#c062
  ldl rr4,#c063
  ldl rr4,#c064
  ldl rr4,#c065
  ldl rr4,#c066
  ldl rr4,#c067
  ldl rr4,#c068
  ldl rr4,#c069
  ldl rr4,#c070
  ldl rr4,#c071
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
