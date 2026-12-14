t MODULE
$SEGMENTED
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
GLOBAL
tproc PROCEDURE
ENTRY
back:
  jpr jl000
  callr jl000
  jpr eq,jl001
  jpr nz,jl002
  jpr ult,jl003
  jpr ov,jl004
  jpr ge,jl005
  jpr jl006
  jpr eq,jl007
  callr jl021
  jpr nz,jl008
  jpr ult,jl009
  jpr ov,jl010
  jpr ge,jl011
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr jl012
  jpr eq,jl013
  jpr nz,jl014
  callr jl042
  jpr ult,jl015
  jpr ov,jl016
  jpr ge,jl017
  jpr jl018
  jpr eq,jl019
  jpr nz,jl020
  jpr ult,jl021
  callr jl063
  jpr ov,jl022
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ge,jl023
  jpr jl024
  jpr eq,jl025
  jpr nz,jl026
  jpr ult,jl027
  jpr ov,jl028
  callr jl084
  jpr ge,jl029
  jpr jl030
  jpr eq,jl031
  jpr nz,jl032
  jpr ult,jl033
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ov,jl034
  jpr ge,jl035
  callr jl105
  jpr jl036
  jpr eq,jl037
  jpr nz,jl038
  jpr ult,jl039
  jpr ov,jl040
  jpr ge,jl041
  jpr jl042
  callr jl126
  jpr eq,jl043
  jpr nz,jl044
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ult,jl045
  jpr ov,jl046
  jpr ge,jl047
  jpr jl048
  jpr eq,jl049
  callr jl147
  jpr nz,jl050
  jpr ult,jl051
  jpr ov,jl052
  jpr ge,jl053
  jpr jl054
  jpr eq,jl055
  jpr nz,jl056
  callr jl168
  jpr ult,jl057
  jpr ov,jl058
  jpr ge,jl059
  jpr jl060
  jpr eq,jl061
  jpr nz,jl062
  jpr ult,jl063
  callr jl189
  jpr ov,jl064
  jpr ge,jl065
  jpr jl066
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr eq,jl067
  jpr nz,jl068
  jpr ult,jl069
  jpr ov,jl070
  callr jl210
  jpr ge,jl071
  jpr jl072
  jpr eq,jl073
  jpr nz,jl074
  jpr ult,jl075
  jpr ov,jl076
  jpr ge,jl077
  callr jl231
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr jl078
  jpr eq,jl079
  jpr nz,jl080
  jpr ult,jl081
  jpr ov,jl082
  jpr ge,jl083
  jpr jl084
  callr jl252
  jpr eq,jl085
  jpr nz,jl086
  jpr ult,jl087
  jpr ov,jl088
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ge,jl089
  jpr jl090
  jpr eq,jl091
  callr jl273
  jpr nz,jl092
  jpr ult,jl093
  jpr ov,jl094
  jpr ge,jl095
  jpr jl096
  jpr eq,jl097
  jpr nz,jl098
  callr jl294
  jpr ult,jl099
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ov,jl100
  jpr ge,jl101
  jpr jl102
  jpr eq,jl103
  jpr nz,jl104
  jpr ult,jl105
  callr jl015
  jpr ov,jl106
  jpr ge,jl107
  jpr jl108
  jpr eq,jl109
  jpr nz,jl110
  jpr ult,jl111
  jpr ov,jl112
  callr jl036
  jpr ge,jl113
  jpr jl114
  jpr eq,jl115
  jpr nz,jl116
  jpr ult,jl117
  jpr ov,jl118
  jpr ge,jl119
  callr jl057
  jpr jl120
  jpr eq,jl121
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr nz,jl122
  jpr ult,jl123
  jpr ov,jl124
  jpr ge,jl125
  jpr jl126
  callr jl078
  jpr eq,jl127
  jpr nz,jl128
  jpr ult,jl129
  jpr ov,jl130
  jpr ge,jl131
  jpr jl132
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr eq,jl133
  callr jl099
  jpr nz,jl134
  jpr ult,jl135
  jpr ov,jl136
  jpr ge,jl137
  jpr jl138
  jpr eq,jl139
  jpr nz,jl140
  callr jl120
  jpr ult,jl141
  jpr ov,jl142
  jpr ge,jl143
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr jl144
  jpr eq,jl145
  jpr nz,jl146
  jpr ult,jl147
  callr jl141
  jpr ov,jl148
  jpr ge,jl149
  jpr jl150
  jpr eq,jl151
  jpr nz,jl152
  jpr ult,jl153
  jpr ov,jl154
  callr jl162
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ge,jl155
  jpr jl156
  jpr eq,jl157
  jpr nz,jl158
  jpr ult,jl159
  jpr ov,jl160
  jpr ge,jl161
  callr jl183
  jpr jl162
  jpr eq,jl163
  jpr nz,jl164
  jpr ult,jl165
  jpr ov,jl166
  jpr ge,jl167
  jpr jl168
  callr jl204
  jpr eq,jl169
  jpr nz,jl170
  jpr ult,jl171
  jpr ov,jl172
  jpr ge,jl173
  jpr jl174
  jpr eq,jl175
  callr jl225
  jpr nz,jl176
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ult,jl177
  jpr ov,jl178
  jpr ge,jl179
  jpr jl180
  jpr eq,jl181
  jpr nz,jl182
  callr jl246
  jpr ult,jl183
  jpr ov,jl184
  jpr ge,jl185
  jpr jl186
  jpr eq,jl187
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr nz,jl188
  jpr ult,jl189
  callr jl267
  jpr ov,jl190
  jpr ge,jl191
  jpr jl192
  jpr eq,jl193
  jpr nz,jl194
  jpr ult,jl195
  jpr ov,jl196
  callr jl288
  jpr ge,jl197
  jpr jl198
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr eq,jl199
  jpr nz,jl200
  jpr ult,jl201
  jpr ov,jl202
  jpr ge,jl203
  callr jl009
  jpr jl204
  jpr eq,jl205
  jpr nz,jl206
  jpr ult,jl207
  jpr ov,jl208
  jpr ge,jl209
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr jl210
  callr jl030
  jpr eq,jl211
  jpr nz,jl212
  jpr ult,jl213
  jpr ov,jl214
  jpr ge,jl215
  jpr jl216
  jpr eq,jl217
  callr jl051
  jpr nz,jl218
  jpr ult,jl219
  jpr ov,jl220
  jpr ge,jl221
  jpr jl222
  jpr eq,jl223
  jpr nz,jl224
  callr jl072
  jpr ult,jl225
  jpr ov,jl226
  jpr ge,jl227
  jpr jl228
  jpr eq,jl229
  jpr nz,jl230
  jpr ult,jl231
  callr jl093
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ov,jl232
  jpr ge,jl233
  jpr jl234
  jpr eq,jl235
  jpr nz,jl236
  jpr ult,jl237
  jpr ov,jl238
  callr jl114
  jpr ge,jl239
  jpr jl240
  jpr eq,jl241
  jpr nz,jl242
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ult,jl243
  jpr ov,jl244
  jpr ge,jl245
  callr jl135
  jpr jl246
  jpr eq,jl247
  jpr nz,jl248
  jpr ult,jl249
  jpr ov,jl250
  jpr ge,jl251
  jpr jl252
  callr jl156
  jpr eq,jl253
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr nz,jl254
  jpr ult,jl255
  jpr ov,jl256
  jpr ge,jl257
  jpr jl258
  jpr eq,jl259
  callr jl177
  jpr nz,jl260
  jpr ult,jl261
  jpr ov,jl262
  jpr ge,jl263
  jpr jl264
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr eq,jl265
  jpr nz,jl266
  callr jl198
  jpr ult,jl267
  jpr ov,jl268
  jpr ge,jl269
  jpr jl270
  jpr eq,jl271
  jpr nz,jl272
  jpr ult,jl273
  callr jl219
  jpr ov,jl274
  jpr ge,jl275
  jpr jl276
  jpr eq,jl277
  jpr nz,jl278
  jpr ult,jl279
  jpr ov,jl280
  callr jl240
  jpr ge,jl281
  jpr jl282
  jpr eq,jl283
  jpr nz,jl284
  jpr ult,jl285
  jpr ov,jl286
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ge,jl287
  callr jl261
  jpr jl288
  jpr eq,jl289
  jpr nz,jl290
  jpr ult,jl291
  jpr ov,jl292
  jpr ge,jl293
  jpr jl294
  callr jl282
  jpr eq,jl295
  jpr nz,jl296
  jpr ult,jl297
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jpr ov,jl298
  jpr ge,jl299
  jl000: nop
  jl001: nop
  jl002: nop
  jl003: nop
  jl004: nop
  jl005: nop
  jl006: nop
  jl007: nop
  jl008: nop
  jl009: nop
  jl010: nop
  jl011: nop
  jl012: nop
  jl013: nop
  jl014: nop
  jl015: nop
  jl016: nop
  jl017: nop
  jl018: nop
  jl019: nop
  jl020: nop
  jl021: nop
  jl022: nop
  jl023: nop
  jl024: nop
  jl025: nop
  jl026: nop
  jl027: nop
  jl028: nop
  jl029: nop
  jl030: nop
  jl031: nop
  jl032: nop
  jl033: nop
  jl034: nop
  jl035: nop
  jl036: nop
  jl037: nop
  jl038: nop
  jl039: nop
  jl040: nop
  jl041: nop
  jl042: nop
  jl043: nop
  jl044: nop
  jl045: nop
  jl046: nop
  jl047: nop
  jl048: nop
  jl049: nop
  jl050: nop
  jl051: nop
  jl052: nop
  jl053: nop
  jl054: nop
  jl055: nop
  jl056: nop
  jl057: nop
  jl058: nop
  jl059: nop
  jl060: nop
  jl061: nop
  jl062: nop
  jl063: nop
  jl064: nop
  jl065: nop
  jl066: nop
  jl067: nop
  jl068: nop
  jl069: nop
  jl070: nop
  jl071: nop
  jl072: nop
  jl073: nop
  jl074: nop
  jl075: nop
  jl076: nop
  jl077: nop
  jl078: nop
  jl079: nop
  jl080: nop
  jl081: nop
  jl082: nop
  jl083: nop
  jl084: nop
  jl085: nop
  jl086: nop
  jl087: nop
  jl088: nop
  jl089: nop
  jl090: nop
  jl091: nop
  jl092: nop
  jl093: nop
  jl094: nop
  jl095: nop
  jl096: nop
  jl097: nop
  jl098: nop
  jl099: nop
  jl100: nop
  jl101: nop
  jl102: nop
  jl103: nop
  jl104: nop
  jl105: nop
  jl106: nop
  jl107: nop
  jl108: nop
  jl109: nop
  jl110: nop
  jl111: nop
  jl112: nop
  jl113: nop
  jl114: nop
  jl115: nop
  jl116: nop
  jl117: nop
  jl118: nop
  jl119: nop
  jl120: nop
  jl121: nop
  jl122: nop
  jl123: nop
  jl124: nop
  jl125: nop
  jl126: nop
  jl127: nop
  jl128: nop
  jl129: nop
  jl130: nop
  jl131: nop
  jl132: nop
  jl133: nop
  jl134: nop
  jl135: nop
  jl136: nop
  jl137: nop
  jl138: nop
  jl139: nop
  jl140: nop
  jl141: nop
  jl142: nop
  jl143: nop
  jl144: nop
  jl145: nop
  jl146: nop
  jl147: nop
  jl148: nop
  jl149: nop
  jl150: nop
  jl151: nop
  jl152: nop
  jl153: nop
  jl154: nop
  jl155: nop
  jl156: nop
  jl157: nop
  jl158: nop
  jl159: nop
  jl160: nop
  jl161: nop
  jl162: nop
  jl163: nop
  jl164: nop
  jl165: nop
  jl166: nop
  jl167: nop
  jl168: nop
  jl169: nop
  jl170: nop
  jl171: nop
  jl172: nop
  jl173: nop
  jl174: nop
  jl175: nop
  jl176: nop
  jl177: nop
  jl178: nop
  jl179: nop
  jl180: nop
  jl181: nop
  jl182: nop
  jl183: nop
  jl184: nop
  jl185: nop
  jl186: nop
  jl187: nop
  jl188: nop
  jl189: nop
  jl190: nop
  jl191: nop
  jl192: nop
  jl193: nop
  jl194: nop
  jl195: nop
  jl196: nop
  jl197: nop
  jl198: nop
  jl199: nop
  jl200: nop
  jl201: nop
  jl202: nop
  jl203: nop
  jl204: nop
  jl205: nop
  jl206: nop
  jl207: nop
  jl208: nop
  jl209: nop
  jl210: nop
  jl211: nop
  jl212: nop
  jl213: nop
  jl214: nop
  jl215: nop
  jl216: nop
  jl217: nop
  jl218: nop
  jl219: nop
  jl220: nop
  jl221: nop
  jl222: nop
  jl223: nop
  jl224: nop
  jl225: nop
  jl226: nop
  jl227: nop
  jl228: nop
  jl229: nop
  jl230: nop
  jl231: nop
  jl232: nop
  jl233: nop
  jl234: nop
  jl235: nop
  jl236: nop
  jl237: nop
  jl238: nop
  jl239: nop
  jl240: nop
  jl241: nop
  jl242: nop
  jl243: nop
  jl244: nop
  jl245: nop
  jl246: nop
  jl247: nop
  jl248: nop
  jl249: nop
  jl250: nop
  jl251: nop
  jl252: nop
  jl253: nop
  jl254: nop
  jl255: nop
  jl256: nop
  jl257: nop
  jl258: nop
  jl259: nop
  jl260: nop
  jl261: nop
  jl262: nop
  jl263: nop
  jl264: nop
  jl265: nop
  jl266: nop
  jl267: nop
  jl268: nop
  jl269: nop
  jl270: nop
  jl271: nop
  jl272: nop
  jl273: nop
  jl274: nop
  jl275: nop
  jl276: nop
  jl277: nop
  jl278: nop
  jl279: nop
  jl280: nop
  jl281: nop
  jl282: nop
  jl283: nop
  jl284: nop
  jl285: nop
  jl286: nop
  jl287: nop
  jl288: nop
  jl289: nop
  jl290: nop
  jl291: nop
  jl292: nop
  jl293: nop
  jl294: nop
  jl295: nop
  jl296: nop
  jl297: nop
  jl298: nop
  jl299: nop
fwd:
  ret
END tproc
END t
