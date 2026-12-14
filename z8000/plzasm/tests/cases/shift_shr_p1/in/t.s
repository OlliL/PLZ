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
  c000 := 5 SHR 0
  c001 := 5 SHR 1
  c002 := 5 SHR 2
  c003 := 5 SHR 30
  c004 := 5 SHR 31
  c005 := 5 SHR 32
  c006 := 5 SHR 33
  c007 := 5 SHR 40
  c008 := 5 SHR -1
  c009 := 5 SHR -31
  c010 := 5 SHR -32
  c011 := 5 SHR %FFFFFFFF
  c012 := 5 SHR 'A'
  c013 := -5 SHR 0
  c014 := -5 SHR 1
  c015 := -5 SHR 2
  c016 := -5 SHR 30
  c017 := -5 SHR 31
  c018 := -5 SHR 32
  c019 := -5 SHR 33
  c020 := -5 SHR 40
  c021 := -5 SHR -1
  c022 := -5 SHR -31
  c023 := -5 SHR -32
  c024 := -5 SHR %FFFFFFFF
  c025 := -5 SHR 'A'
  c026 := %80000001 SHR 0
  c027 := %80000001 SHR 1
  c028 := %80000001 SHR 2
  c029 := %80000001 SHR 30
  c030 := %80000001 SHR 31
  c031 := %80000001 SHR 32
  c032 := %80000001 SHR 33
  c033 := %80000001 SHR 40
  c034 := %80000001 SHR -1
  c035 := %80000001 SHR -31
  c036 := %80000001 SHR -32
  c037 := %80000001 SHR %FFFFFFFF
  c038 := %80000001 SHR 'A'
  c039 := %7FFFFFFF SHR 0
  c040 := %7FFFFFFF SHR 1
  c041 := %7FFFFFFF SHR 2
  c042 := %7FFFFFFF SHR 30
  c043 := %7FFFFFFF SHR 31
  c044 := %7FFFFFFF SHR 32
  c045 := %7FFFFFFF SHR 33
  c046 := %7FFFFFFF SHR 40
  c047 := %7FFFFFFF SHR -1
  c048 := %7FFFFFFF SHR -31
  c049 := %7FFFFFFF SHR -32
  c050 := %7FFFFFFF SHR %FFFFFFFF
  c051 := %7FFFFFFF SHR 'A'
  c052 := 0 SHR 0
  c053 := 0 SHR 1
  c054 := 0 SHR 2
  c055 := 0 SHR 30
  c056 := 0 SHR 31
  c057 := 0 SHR 32
  c058 := 0 SHR 33
  c059 := 0 SHR 40
  c060 := 0 SHR -1
  c061 := 0 SHR -31
  c062 := 0 SHR -32
  c063 := 0 SHR %FFFFFFFF
  c064 := 0 SHR 'A'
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
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
