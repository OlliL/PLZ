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
  c000 := 0 SHR 0
  c001 := 0 SHR 1
  c002 := 0 SHR 5
  c003 := 0 SHR 'A'
  c004 := 0 SHR K
  c005 := 0 SHR SIZEOF REC
  c006 := 0 SHR 33
  c007 := 0 SHR 16
  c008 := 0 SHR 32
  c009 := 1 SHR 0
  c010 := 1 SHR 1
  c011 := 1 SHR 5
  c012 := 1 SHR 'A'
  c013 := 1 SHR K
  c014 := 1 SHR SIZEOF REC
  c015 := 1 SHR 33
  c016 := 1 SHR 16
  c017 := 1 SHR 32
  c018 := 5 SHR 0
  c019 := 5 SHR 1
  c020 := 5 SHR 5
  c021 := 5 SHR 'A'
  c022 := 5 SHR K
  c023 := 5 SHR SIZEOF REC
  c024 := 5 SHR 33
  c025 := 5 SHR 16
  c026 := 5 SHR 32
  c027 := -5 SHR 0
  c028 := -5 SHR 1
  c029 := -5 SHR 5
  c030 := -5 SHR 'A'
  c031 := -5 SHR K
  c032 := -5 SHR SIZEOF REC
  c033 := -5 SHR 33
  c034 := -5 SHR 16
  c035 := -5 SHR 32
  c036 := %7F SHR 0
  c037 := %7F SHR 1
  c038 := %7F SHR 5
  c039 := %7F SHR 'A'
  c040 := %7F SHR K
  c041 := %7F SHR SIZEOF REC
  c042 := %7F SHR 33
  c043 := %7F SHR 16
  c044 := %7F SHR 32
  c045 := %FF SHR 0
  c046 := %FF SHR 1
  c047 := %FF SHR 5
  c048 := %FF SHR 'A'
  c049 := %FF SHR K
  c050 := %FF SHR SIZEOF REC
  c051 := %FF SHR 33
  c052 := %FF SHR 16
  c053 := %FF SHR 32
  c054 := %7FFF SHR 0
  c055 := %7FFF SHR 1
  c056 := %7FFF SHR 5
  c057 := %7FFF SHR 'A'
  c058 := %7FFF SHR K
  c059 := %7FFF SHR SIZEOF REC
  c060 := %7FFF SHR 33
  c061 := %7FFF SHR 16
  c062 := %7FFF SHR 32
  c063 := %FFFF SHR 0
  c064 := %FFFF SHR 1
  c065 := %FFFF SHR 5
  c066 := %FFFF SHR 'A'
  c067 := %FFFF SHR K
  c068 := %FFFF SHR SIZEOF REC
  c069 := %FFFF SHR 33
  c070 := %FFFF SHR 16
  c071 := %FFFF SHR 32
  c072 := %8000 SHR 0
  c073 := %8000 SHR 1
  c074 := %8000 SHR 5
  c075 := %8000 SHR 'A'
  c076 := %8000 SHR K
  c077 := %8000 SHR SIZEOF REC
  c078 := %8000 SHR 33
  c079 := %8000 SHR 16
  c080 := %8000 SHR 32
  c081 := %12345678 SHR 0
  c082 := %12345678 SHR 1
  c083 := %12345678 SHR 5
  c084 := %12345678 SHR 'A'
  c085 := %12345678 SHR K
  c086 := %12345678 SHR SIZEOF REC
  c087 := %12345678 SHR 33
  c088 := %12345678 SHR 16
  c089 := %12345678 SHR 32
  c090 := %FFFFFFFF SHR 0
  c091 := %FFFFFFFF SHR 1
  c092 := %FFFFFFFF SHR 5
  c093 := %FFFFFFFF SHR 'A'
  c094 := %FFFFFFFF SHR K
  c095 := %FFFFFFFF SHR SIZEOF REC
  c096 := %FFFFFFFF SHR 33
  c097 := %FFFFFFFF SHR 16
  c098 := %FFFFFFFF SHR 32
  c099 := 'A' SHR 0
  c100 := 'A' SHR 1
  c101 := 'A' SHR 5
  c102 := 'A' SHR 'A'
  c103 := 'A' SHR K
  c104 := 'A' SHR SIZEOF REC
  c105 := 'A' SHR 33
  c106 := 'A' SHR 16
  c107 := 'A' SHR 32
  c108 := 'AB' SHR 0
  c109 := 'AB' SHR 1
  c110 := 'AB' SHR 5
  c111 := 'AB' SHR 'A'
  c112 := 'AB' SHR K
  c113 := 'AB' SHR SIZEOF REC
  c114 := 'AB' SHR 33
  c115 := 'AB' SHR 16
  c116 := 'AB' SHR 32
  c117 := K SHR 0
  c118 := K SHR 1
  c119 := K SHR 5
  c120 := K SHR 'A'
  c121 := K SHR K
  c122 := K SHR SIZEOF REC
  c123 := K SHR 33
  c124 := K SHR 16
  c125 := K SHR 32
  c126 := KN SHR 0
  c127 := KN SHR 1
  c128 := KN SHR 5
  c129 := KN SHR 'A'
  c130 := KN SHR K
  c131 := KN SHR SIZEOF REC
  c132 := KN SHR 33
  c133 := KN SHR 16
  c134 := KN SHR 32
  c135 := SIZEOF REC SHR 0
  c136 := SIZEOF REC SHR 1
  c137 := SIZEOF REC SHR 5
  c138 := SIZEOF REC SHR 'A'
  c139 := SIZEOF REC SHR K
  c140 := SIZEOF REC SHR SIZEOF REC
  c141 := SIZEOF REC SHR 33
  c142 := SIZEOF REC SHR 16
  c143 := SIZEOF REC SHR 32
  c144 := xdat SHR 0
  c145 := xdat SHR 1
  c146 := xdat SHR 5
  c147 := xdat SHR 'A'
  c148 := xdat SHR K
  c149 := xdat SHR SIZEOF REC
  c150 := xdat SHR 33
  c151 := xdat SHR 16
  c152 := xdat SHR 32
  c153 := other SHR 0
  c154 := other SHR 1
  c155 := other SHR 5
  c156 := other SHR 'A'
  c157 := other SHR K
  c158 := other SHR SIZEOF REC
  c159 := other SHR 33
  c160 := other SHR 16
  c161 := other SHR 32
  c162 := 33 SHR 0
  c163 := 33 SHR 1
  c164 := 33 SHR 5
  c165 := 33 SHR 'A'
  c166 := 33 SHR K
  c167 := 33 SHR SIZEOF REC
  c168 := 33 SHR 33
  c169 := 33 SHR 16
  c170 := 33 SHR 32
  c171 := 16 SHR 0
  c172 := 16 SHR 1
  c173 := 16 SHR 5
  c174 := 16 SHR 'A'
  c175 := 16 SHR K
  c176 := 16 SHR SIZEOF REC
  c177 := 16 SHR 33
  c178 := 16 SHR 16
  c179 := 16 SHR 32
  c180 := 32 SHR 0
  c181 := 32 SHR 1
  c182 := 32 SHR 5
  c183 := 32 SHR 'A'
  c184 := 32 SHR K
  c185 := 32 SHR SIZEOF REC
  c186 := 32 SHR 33
  c187 := 32 SHR 16
  c188 := 32 SHR 32
  c189 := dA SHR 0
  c190 := dA SHR 1
  c191 := dA SHR 5
  c192 := dA SHR 'A'
  c193 := dA SHR K
  c194 := dA SHR SIZEOF REC
  c195 := dA SHR 33
  c196 := dA SHR 16
  c197 := dA SHR 32
  c198 := dB SHR 0
  c199 := dB SHR 1
  c200 := dB SHR 5
  c201 := dB SHR 'A'
  c202 := dB SHR K
  c203 := dB SHR SIZEOF REC
  c204 := dB SHR 33
  c205 := dB SHR 16
  c206 := dB SHR 32
  c207 := dZ SHR 0
  c208 := dZ SHR 1
  c209 := dZ SHR 5
  c210 := dZ SHR 'A'
  c211 := dZ SHR K
  c212 := dZ SHR SIZEOF REC
  c213 := dZ SHR 33
  c214 := dZ SHR 16
  c215 := dZ SHR 32
  c216 := SIZEOF dB SHR 0
  c217 := SIZEOF dB SHR 1
  c218 := SIZEOF dB SHR 5
  c219 := SIZEOF dB SHR 'A'
  c220 := SIZEOF dB SHR K
  c221 := SIZEOF dB SHR SIZEOF REC
  c222 := SIZEOF dB SHR 33
  c223 := SIZEOF dB SHR 16
  c224 := SIZEOF dB SHR 32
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
