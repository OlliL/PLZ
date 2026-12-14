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
  c000 := 0 SHL 1
  c001 := 0 SHL 5
  c002 := 0 SHL K
  c003 := 0 SHL SIZEOF REC
  c004 := 0 SHL 16
  c005 := 1 SHL 1
  c006 := 1 SHL 5
  c007 := 1 SHL K
  c008 := 1 SHL SIZEOF REC
  c009 := 1 SHL 16
  c010 := 5 SHL 1
  c011 := 5 SHL 5
  c012 := 5 SHL K
  c013 := 5 SHL SIZEOF REC
  c014 := 5 SHL 16
  c015 := -5 SHL 1
  c016 := -5 SHL 5
  c017 := -5 SHL K
  c018 := -5 SHL SIZEOF REC
  c019 := -5 SHL 16
  c020 := %7F SHL 1
  c021 := %7F SHL 5
  c022 := %7F SHL K
  c023 := %7F SHL SIZEOF REC
  c024 := %7F SHL 16
  c025 := %FF SHL 1
  c026 := %FF SHL 5
  c027 := %FF SHL K
  c028 := %FF SHL SIZEOF REC
  c029 := %FF SHL 16
  c030 := %7FFF SHL 1
  c031 := %7FFF SHL 5
  c032 := %7FFF SHL K
  c033 := %7FFF SHL SIZEOF REC
  c034 := %7FFF SHL 16
  c035 := %FFFF SHL 1
  c036 := %FFFF SHL 5
  c037 := %FFFF SHL K
  c038 := %FFFF SHL SIZEOF REC
  c039 := %FFFF SHL 16
  c040 := %8000 SHL 1
  c041 := %8000 SHL 5
  c042 := %8000 SHL K
  c043 := %8000 SHL SIZEOF REC
  c044 := %8000 SHL 16
  c045 := %12345678 SHL 1
  c046 := %12345678 SHL 5
  c047 := %12345678 SHL K
  c048 := %12345678 SHL SIZEOF REC
  c049 := %12345678 SHL 16
  c050 := %FFFFFFFF SHL 1
  c051 := %FFFFFFFF SHL 5
  c052 := %FFFFFFFF SHL K
  c053 := %FFFFFFFF SHL SIZEOF REC
  c054 := %FFFFFFFF SHL 16
  c055 := 'A' SHL 1
  c056 := 'A' SHL 5
  c057 := 'A' SHL K
  c058 := 'A' SHL SIZEOF REC
  c059 := 'A' SHL 16
  c060 := 'AB' SHL 1
  c061 := 'AB' SHL 5
  c062 := 'AB' SHL K
  c063 := 'AB' SHL SIZEOF REC
  c064 := 'AB' SHL 16
  c065 := K SHL 1
  c066 := K SHL 5
  c067 := K SHL K
  c068 := K SHL SIZEOF REC
  c069 := K SHL 16
  c070 := KN SHL 1
  c071 := KN SHL 5
  c072 := KN SHL K
  c073 := KN SHL SIZEOF REC
  c074 := KN SHL 16
  c075 := SIZEOF REC SHL 1
  c076 := SIZEOF REC SHL 5
  c077 := SIZEOF REC SHL K
  c078 := SIZEOF REC SHL SIZEOF REC
  c079 := SIZEOF REC SHL 16
  c080 := xdat SHL 1
  c081 := xdat SHL 5
  c082 := xdat SHL K
  c083 := xdat SHL SIZEOF REC
  c084 := xdat SHL 16
  c085 := other SHL 1
  c086 := other SHL 5
  c087 := other SHL K
  c088 := other SHL SIZEOF REC
  c089 := other SHL 16
  c090 := 33 SHL 1
  c091 := 33 SHL 5
  c092 := 33 SHL K
  c093 := 33 SHL SIZEOF REC
  c094 := 33 SHL 16
  c095 := 16 SHL 1
  c096 := 16 SHL 5
  c097 := 16 SHL K
  c098 := 16 SHL SIZEOF REC
  c099 := 16 SHL 16
  c100 := 32 SHL 1
  c101 := 32 SHL 5
  c102 := 32 SHL K
  c103 := 32 SHL SIZEOF REC
  c104 := 32 SHL 16
  c105 := dA SHL 1
  c106 := dA SHL 5
  c107 := dA SHL K
  c108 := dA SHL SIZEOF REC
  c109 := dA SHL 16
  c110 := dB SHL 1
  c111 := dB SHL 5
  c112 := dB SHL K
  c113 := dB SHL SIZEOF REC
  c114 := dB SHL 16
  c115 := dZ SHL 1
  c116 := dZ SHL 5
  c117 := dZ SHL K
  c118 := dZ SHL SIZEOF REC
  c119 := dZ SHL 16
  c120 := SIZEOF dB SHL 1
  c121 := SIZEOF dB SHL 5
  c122 := SIZEOF dB SHL K
  c123 := SIZEOF dB SHL SIZEOF REC
  c124 := SIZEOF dB SHL 16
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
  ldl rr4,#c072
  ldl rr4,#c073
  ldl rr4,#c074
  ldl rr4,#c075
  ldl rr4,#c076
  ldl rr4,#c077
  ldl rr4,#c078
  ldl rr4,#c079
  ldl rr4,#c080
  ldl rr4,#c081
  ldl rr4,#c082
  ldl rr4,#c083
  ldl rr4,#c084
  ldl rr4,#c085
  ldl rr4,#c086
  ldl rr4,#c087
  ldl rr4,#c088
  ldl rr4,#c089
  ldl rr4,#c090
  ldl rr4,#c091
  ldl rr4,#c092
  ldl rr4,#c093
  ldl rr4,#c094
  ldl rr4,#c095
  ldl rr4,#c096
  ldl rr4,#c097
  ldl rr4,#c098
  ldl rr4,#c099
  ldl rr4,#c100
  ldl rr4,#c101
  ldl rr4,#c102
  ldl rr4,#c103
  ldl rr4,#c104
  ldl rr4,#c105
  ldl rr4,#c106
  ldl rr4,#c107
  ldl rr4,#c108
  ldl rr4,#c109
  ldl rr4,#c110
  ldl rr4,#c111
  ldl rr4,#c112
  ldl rr4,#c113
  ldl rr4,#c114
  ldl rr4,#c115
  ldl rr4,#c116
  ldl rr4,#c117
  ldl rr4,#c118
  ldl rr4,#c119
  ldl rr4,#c120
  ldl rr4,#c121
  ldl rr4,#c122
  ldl rr4,#c123
  ldl rr4,#c124
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
