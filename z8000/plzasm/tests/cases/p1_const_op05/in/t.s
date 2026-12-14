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
  c000 := 0 SHL 0
  c001 := 0 SHL 1
  c002 := 0 SHL 5
  c003 := 0 SHL 'A'
  c004 := 0 SHL K
  c005 := 0 SHL SIZEOF REC
  c006 := 0 SHL 33
  c007 := 0 SHL 16
  c008 := 0 SHL 32
  c009 := 1 SHL 0
  c010 := 1 SHL 1
  c011 := 1 SHL 5
  c012 := 1 SHL 'A'
  c013 := 1 SHL K
  c014 := 1 SHL SIZEOF REC
  c015 := 1 SHL 33
  c016 := 1 SHL 16
  c017 := 1 SHL 32
  c018 := 5 SHL 0
  c019 := 5 SHL 1
  c020 := 5 SHL 5
  c021 := 5 SHL 'A'
  c022 := 5 SHL K
  c023 := 5 SHL SIZEOF REC
  c024 := 5 SHL 33
  c025 := 5 SHL 16
  c026 := 5 SHL 32
  c027 := -5 SHL 0
  c028 := -5 SHL 1
  c029 := -5 SHL 5
  c030 := -5 SHL 'A'
  c031 := -5 SHL K
  c032 := -5 SHL SIZEOF REC
  c033 := -5 SHL 33
  c034 := -5 SHL 16
  c035 := -5 SHL 32
  c036 := %7F SHL 0
  c037 := %7F SHL 1
  c038 := %7F SHL 5
  c039 := %7F SHL 'A'
  c040 := %7F SHL K
  c041 := %7F SHL SIZEOF REC
  c042 := %7F SHL 33
  c043 := %7F SHL 16
  c044 := %7F SHL 32
  c045 := %FF SHL 0
  c046 := %FF SHL 1
  c047 := %FF SHL 5
  c048 := %FF SHL 'A'
  c049 := %FF SHL K
  c050 := %FF SHL SIZEOF REC
  c051 := %FF SHL 33
  c052 := %FF SHL 16
  c053 := %FF SHL 32
  c054 := %7FFF SHL 0
  c055 := %7FFF SHL 1
  c056 := %7FFF SHL 5
  c057 := %7FFF SHL 'A'
  c058 := %7FFF SHL K
  c059 := %7FFF SHL SIZEOF REC
  c060 := %7FFF SHL 33
  c061 := %7FFF SHL 16
  c062 := %7FFF SHL 32
  c063 := %FFFF SHL 0
  c064 := %FFFF SHL 1
  c065 := %FFFF SHL 5
  c066 := %FFFF SHL 'A'
  c067 := %FFFF SHL K
  c068 := %FFFF SHL SIZEOF REC
  c069 := %FFFF SHL 33
  c070 := %FFFF SHL 16
  c071 := %FFFF SHL 32
  c072 := %8000 SHL 0
  c073 := %8000 SHL 1
  c074 := %8000 SHL 5
  c075 := %8000 SHL 'A'
  c076 := %8000 SHL K
  c077 := %8000 SHL SIZEOF REC
  c078 := %8000 SHL 33
  c079 := %8000 SHL 16
  c080 := %8000 SHL 32
  c081 := %12345678 SHL 0
  c082 := %12345678 SHL 1
  c083 := %12345678 SHL 5
  c084 := %12345678 SHL 'A'
  c085 := %12345678 SHL K
  c086 := %12345678 SHL SIZEOF REC
  c087 := %12345678 SHL 33
  c088 := %12345678 SHL 16
  c089 := %12345678 SHL 32
  c090 := %FFFFFFFF SHL 0
  c091 := %FFFFFFFF SHL 1
  c092 := %FFFFFFFF SHL 5
  c093 := %FFFFFFFF SHL 'A'
  c094 := %FFFFFFFF SHL K
  c095 := %FFFFFFFF SHL SIZEOF REC
  c096 := %FFFFFFFF SHL 33
  c097 := %FFFFFFFF SHL 16
  c098 := %FFFFFFFF SHL 32
  c099 := 'A' SHL 0
  c100 := 'A' SHL 1
  c101 := 'A' SHL 5
  c102 := 'A' SHL 'A'
  c103 := 'A' SHL K
  c104 := 'A' SHL SIZEOF REC
  c105 := 'A' SHL 33
  c106 := 'A' SHL 16
  c107 := 'A' SHL 32
  c108 := 'AB' SHL 0
  c109 := 'AB' SHL 1
  c110 := 'AB' SHL 5
  c111 := 'AB' SHL 'A'
  c112 := 'AB' SHL K
  c113 := 'AB' SHL SIZEOF REC
  c114 := 'AB' SHL 33
  c115 := 'AB' SHL 16
  c116 := 'AB' SHL 32
  c117 := K SHL 0
  c118 := K SHL 1
  c119 := K SHL 5
  c120 := K SHL 'A'
  c121 := K SHL K
  c122 := K SHL SIZEOF REC
  c123 := K SHL 33
  c124 := K SHL 16
  c125 := K SHL 32
  c126 := KN SHL 0
  c127 := KN SHL 1
  c128 := KN SHL 5
  c129 := KN SHL 'A'
  c130 := KN SHL K
  c131 := KN SHL SIZEOF REC
  c132 := KN SHL 33
  c133 := KN SHL 16
  c134 := KN SHL 32
  c135 := SIZEOF REC SHL 0
  c136 := SIZEOF REC SHL 1
  c137 := SIZEOF REC SHL 5
  c138 := SIZEOF REC SHL 'A'
  c139 := SIZEOF REC SHL K
  c140 := SIZEOF REC SHL SIZEOF REC
  c141 := SIZEOF REC SHL 33
  c142 := SIZEOF REC SHL 16
  c143 := SIZEOF REC SHL 32
  c144 := xdat SHL 0
  c145 := xdat SHL 1
  c146 := xdat SHL 5
  c147 := xdat SHL 'A'
  c148 := xdat SHL K
  c149 := xdat SHL SIZEOF REC
  c150 := xdat SHL 33
  c151 := xdat SHL 16
  c152 := xdat SHL 32
  c153 := other SHL 0
  c154 := other SHL 1
  c155 := other SHL 5
  c156 := other SHL 'A'
  c157 := other SHL K
  c158 := other SHL SIZEOF REC
  c159 := other SHL 33
  c160 := other SHL 16
  c161 := other SHL 32
  c162 := 33 SHL 0
  c163 := 33 SHL 1
  c164 := 33 SHL 5
  c165 := 33 SHL 'A'
  c166 := 33 SHL K
  c167 := 33 SHL SIZEOF REC
  c168 := 33 SHL 33
  c169 := 33 SHL 16
  c170 := 33 SHL 32
  c171 := 16 SHL 0
  c172 := 16 SHL 1
  c173 := 16 SHL 5
  c174 := 16 SHL 'A'
  c175 := 16 SHL K
  c176 := 16 SHL SIZEOF REC
  c177 := 16 SHL 33
  c178 := 16 SHL 16
  c179 := 16 SHL 32
  c180 := 32 SHL 0
  c181 := 32 SHL 1
  c182 := 32 SHL 5
  c183 := 32 SHL 'A'
  c184 := 32 SHL K
  c185 := 32 SHL SIZEOF REC
  c186 := 32 SHL 33
  c187 := 32 SHL 16
  c188 := 32 SHL 32
  c189 := dA SHL 0
  c190 := dA SHL 1
  c191 := dA SHL 5
  c192 := dA SHL 'A'
  c193 := dA SHL K
  c194 := dA SHL SIZEOF REC
  c195 := dA SHL 33
  c196 := dA SHL 16
  c197 := dA SHL 32
  c198 := dB SHL 0
  c199 := dB SHL 1
  c200 := dB SHL 5
  c201 := dB SHL 'A'
  c202 := dB SHL K
  c203 := dB SHL SIZEOF REC
  c204 := dB SHL 33
  c205 := dB SHL 16
  c206 := dB SHL 32
  c207 := dZ SHL 0
  c208 := dZ SHL 1
  c209 := dZ SHL 5
  c210 := dZ SHL 'A'
  c211 := dZ SHL K
  c212 := dZ SHL SIZEOF REC
  c213 := dZ SHL 33
  c214 := dZ SHL 16
  c215 := dZ SHL 32
  c216 := SIZEOF dB SHL 0
  c217 := SIZEOF dB SHL 1
  c218 := SIZEOF dB SHL 5
  c219 := SIZEOF dB SHL 'A'
  c220 := SIZEOF dB SHL K
  c221 := SIZEOF dB SHL SIZEOF REC
  c222 := SIZEOF dB SHL 33
  c223 := SIZEOF dB SHL 16
  c224 := SIZEOF dB SHL 32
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
  ldl rr4,#c125
  ldl rr4,#c126
  ldl rr4,#c127
  ldl rr4,#c128
  ldl rr4,#c129
  ldl rr4,#c130
  ldl rr4,#c131
  ldl rr4,#c132
  ldl rr4,#c133
  ldl rr4,#c134
  ldl rr4,#c135
  ldl rr4,#c136
  ldl rr4,#c137
  ldl rr4,#c138
  ldl rr4,#c139
  ldl rr4,#c140
  ldl rr4,#c141
  ldl rr4,#c142
  ldl rr4,#c143
  ldl rr4,#c144
  ldl rr4,#c145
  ldl rr4,#c146
  ldl rr4,#c147
  ldl rr4,#c148
  ldl rr4,#c149
  ldl rr4,#c150
  ldl rr4,#c151
  ldl rr4,#c152
  ldl rr4,#c153
  ldl rr4,#c154
  ldl rr4,#c155
  ldl rr4,#c156
  ldl rr4,#c157
  ldl rr4,#c158
  ldl rr4,#c159
  ldl rr4,#c160
  ldl rr4,#c161
  ldl rr4,#c162
  ldl rr4,#c163
  ldl rr4,#c164
  ldl rr4,#c165
  ldl rr4,#c166
  ldl rr4,#c167
  ldl rr4,#c168
  ldl rr4,#c169
  ldl rr4,#c170
  ldl rr4,#c171
  ldl rr4,#c172
  ldl rr4,#c173
  ldl rr4,#c174
  ldl rr4,#c175
  ldl rr4,#c176
  ldl rr4,#c177
  ldl rr4,#c178
  ldl rr4,#c179
  ldl rr4,#c180
  ldl rr4,#c181
  ldl rr4,#c182
  ldl rr4,#c183
  ldl rr4,#c184
  ldl rr4,#c185
  ldl rr4,#c186
  ldl rr4,#c187
  ldl rr4,#c188
  ldl rr4,#c189
  ldl rr4,#c190
  ldl rr4,#c191
  ldl rr4,#c192
  ldl rr4,#c193
  ldl rr4,#c194
  ldl rr4,#c195
  ldl rr4,#c196
  ldl rr4,#c197
  ldl rr4,#c198
  ldl rr4,#c199
  ldl rr4,#c200
  ldl rr4,#c201
  ldl rr4,#c202
  ldl rr4,#c203
  ldl rr4,#c204
  ldl rr4,#c205
  ldl rr4,#c206
  ldl rr4,#c207
  ldl rr4,#c208
  ldl rr4,#c209
  ldl rr4,#c210
  ldl rr4,#c211
  ldl rr4,#c212
  ldl rr4,#c213
  ldl rr4,#c214
  ldl rr4,#c215
  ldl rr4,#c216
  ldl rr4,#c217
  ldl rr4,#c218
  ldl rr4,#c219
  ldl rr4,#c220
  ldl rr4,#c221
  ldl rr4,#c222
  ldl rr4,#c223
  ldl rr4,#c224
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
