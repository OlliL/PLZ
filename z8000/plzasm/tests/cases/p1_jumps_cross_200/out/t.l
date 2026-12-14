

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4   KN := -3
                      5 TYPE
                      6   REC RECORD [a b BYTE w WORD l LONG]
                      7 EXTERNAL
                      8   xdat WORD
                      9 GLOBAL
0000                 10   other WORD
                     11 GLOBAL
0000                 12 tproc PROCEDURE
                     13 ENTRY
                     14 back:
0000 5E08  031C'     15   lab000: jp lab199
0004 5E08  0318'     16   lab001: jp lab198
0008 5E08  0314'     17   lab002: jp lab197
000C 5E08  0310'     18   lab003: jp lab196
0010 5E08  030C'     19   lab004: jp lab195
0014 5E08  0308'     20   lab005: jp lab194
0018 5E08  0304'     21   lab006: jp lab193
001C 5E08  0300'     22   lab007: jp lab192
0020 5E08  02FC'     23   lab008: jp lab191
0024 5E08  02F8'     24   lab009: jp lab190
0028 5E08  02F4'     25   lab010: jp lab189
002C 5E08  02F0'     26   lab011: jp lab188
0030 5E08  02EC'     27   lab012: jp lab187
0034 5E08  02E8'     28   lab013: jp lab186
0038 5E08  02E4'     29   lab014: jp lab185
003C 5E08  02E0'     30   lab015: jp lab184
0040 5E08  02DC'     31   lab016: jp lab183
0044 5E08  02D8'     32   lab017: jp lab182
0048 5E08  02D4'     33   lab018: jp lab181
004C 5E08  02D0'     34   lab019: jp lab180
0050 5E08  02CC'     35   lab020: jp lab179
0054 5E08  02C8'     36   lab021: jp lab178
0058 5E08  02C4'     37   lab022: jp lab177
005C 5E08  02C0'     38   lab023: jp lab176
0060 5E08  02BC'     39   lab024: jp lab175
0064 5E08  02B8'     40   lab025: jp lab174
0068 5E08  02B4'     41   lab026: jp lab173
006C 5E08  02B0'     42   lab027: jp lab172
0070 5E08  02AC'     43   lab028: jp lab171
0074 5E08  02A8'     44   lab029: jp lab170
0078 5E08  02A4'     45   lab030: jp lab169
007C 5E08  02A0'     46   lab031: jp lab168
0080 5E08  029C'     47   lab032: jp lab167
0084 5E08  0298'     48   lab033: jp lab166
0088 5E08  0294'     49   lab034: jp lab165
008C 5E08  0290'     50   lab035: jp lab164
0090 5E08  028C'     51   lab036: jp lab163
0094 5E08  0288'     52   lab037: jp lab162
0098 5E08  0284'     53   lab038: jp lab161
009C 5E08  0280'     54   lab039: jp lab160
00A0 5E08  027C'     55   lab040: jp lab159
00A4 5E08  0278'     56   lab041: jp lab158
00A8 5E08  0274'     57   lab042: jp lab157
00AC 5E08  0270'     58   lab043: jp lab156
00B0 5E08  026C'     59   lab044: jp lab155
00B4 5E08  0268'     60   lab045: jp lab154
00B8 5E08  0264'     61   lab046: jp lab153
00BC 5E08  0260'     62   lab047: jp lab152
00C0 5E08  025C'     63   lab048: jp lab151
00C4 5E08  0258'     64   lab049: jp lab150
00C8 5E08  0254'     65   lab050: jp lab149
00CC 5E08  0250'     66   lab051: jp lab148
00D0 5E08  024C'     67   lab052: jp lab147
00D4 5E08  0248'     68   lab053: jp lab146
00D8 5E08  0244'     69   lab054: jp lab145
00DC 5E08  0240'     70   lab055: jp lab144
00E0 5E08  023C'     71   lab056: jp lab143
00E4 5E08  0238'     72   lab057: jp lab142
00E8 5E08  0234'     73   lab058: jp lab141
00EC 5E08  0230'     74   lab059: jp lab140
00F0 5E08  022C'     75   lab060: jp lab139
00F4 5E08  0228'     76   lab061: jp lab138
00F8 5E08  0224'     77   lab062: jp lab137
00FC 5E08  0220'     78   lab063: jp lab136
0100 5E08  021C'     79   lab064: jp lab135
0104 5E08  0218'     80   lab065: jp lab134
0108 5E08  0214'     81   lab066: jp lab133
010C 5E08  0210'     82   lab067: jp lab132
0110 5E08  020C'     83   lab068: jp lab131
0114 5E08  0208'     84   lab069: jp lab130
0118 5E08  0204'     85   lab070: jp lab129
011C 5E08  0200'     86   lab071: jp lab128
0120 5E08  01FC'     87   lab072: jp lab127
0124 5E08  01F8'     88   lab073: jp lab126
0128 5E08  01F4'     89   lab074: jp lab125
012C 5E08  01F0'     90   lab075: jp lab124
0130 5E08  01EC'     91   lab076: jp lab123
0134 5E08  01E8'     92   lab077: jp lab122
0138 5E08  01E4'     93   lab078: jp lab121
013C 5E08  01E0'     94   lab079: jp lab120
0140 5E08  01DC'     95   lab080: jp lab119
0144 5E08  01D8'     96   lab081: jp lab118
0148 5E08  01D4'     97   lab082: jp lab117
014C 5E08  01D0'     98   lab083: jp lab116
0150 5E08  01CC'     99   lab084: jp lab115
0154 5E08  01C8'    100   lab085: jp lab114
0158 5E08  01C4'    101   lab086: jp lab113
015C 5E08  01C0'    102   lab087: jp lab112
0160 5E08  01BC'    103   lab088: jp lab111
0164 5E08  01B8'    104   lab089: jp lab110
0168 5E08  01B4'    105   lab090: jp lab109
016C 5E08  01B0'    106   lab091: jp lab108
0170 5E08  01AC'    107   lab092: jp lab107
0174 5E08  01A8'    108   lab093: jp lab106
0178 5E08  01A4'    109   lab094: jp lab105
017C 5E08  01A0'    110   lab095: jp lab104
0180 5E08  019C'    111   lab096: jp lab103
0184 5E08  0198'    112   lab097: jp lab102
0188 5E08  0194'    113   lab098: jp lab101
018C 5E08  0190'    114   lab099: jp lab100
0190 5E08  018C'    115   lab100: jp lab099
0194 5E08  0188'    116   lab101: jp lab098
0198 5E08  0184'    117   lab102: jp lab097
019C 5E08  0180'    118   lab103: jp lab096
01A0 5E08  017C'    119   lab104: jp lab095
01A4 5E08  0178'    120   lab105: jp lab094
01A8 5E08  0174'    121   lab106: jp lab093
01AC 5E08  0170'    122   lab107: jp lab092
01B0 5E08  016C'    123   lab108: jp lab091
01B4 5E08  0168'    124   lab109: jp lab090
01B8 5E08  0164'    125   lab110: jp lab089
01BC 5E08  0160'    126   lab111: jp lab088
01C0 5E08  015C'    127   lab112: jp lab087
01C4 5E08  0158'    128   lab113: jp lab086
01C8 5E08  0154'    129   lab114: jp lab085
01CC 5E08  0150'    130   lab115: jp lab084
01D0 5E08  014C'    131   lab116: jp lab083
01D4 5E08  0148'    132   lab117: jp lab082
01D8 5E08  0144'    133   lab118: jp lab081
01DC 5E08  0140'    134   lab119: jp lab080
01E0 5E08  013C'    135   lab120: jp lab079
01E4 5E08  0138'    136   lab121: jp lab078
01E8 5E08  0134'    137   lab122: jp lab077
01EC 5E08  0130'    138   lab123: jp lab076
01F0 5E08  012C'    139   lab124: jp lab075
01F4 5E08  0128'    140   lab125: jp lab074
01F8 5E08  0124'    141   lab126: jp lab073
01FC 5E08  0120'    142   lab127: jp lab072
0200 5E08  011C'    143   lab128: jp lab071
0204 5E08  0118'    144   lab129: jp lab070
0208 5E08  0114'    145   lab130: jp lab069
020C 5E08  0110'    146   lab131: jp lab068
0210 5E08  010C'    147   lab132: jp lab067
0214 5E08  0108'    148   lab133: jp lab066
0218 5E08  0104'    149   lab134: jp lab065
021C 5E08  0100'    150   lab135: jp lab064
0220 5E08  00FC'    151   lab136: jp lab063
0224 5E08  00F8'    152   lab137: jp lab062
0228 5E08  00F4'    153   lab138: jp lab061
022C 5E08  00F0'    154   lab139: jp lab060
0230 5E08  00EC'    155   lab140: jp lab059
0234 5E08  00E8'    156   lab141: jp lab058
0238 5E08  00E4'    157   lab142: jp lab057
023C 5E08  00E0'    158   lab143: jp lab056
0240 5E08  00DC'    159   lab144: jp lab055
0244 5E08  00D8'    160   lab145: jp lab054
0248 5E08  00D4'    161   lab146: jp lab053
024C 5E08  00D0'    162   lab147: jp lab052
0250 5E08  00CC'    163   lab148: jp lab051
0254 5E08  00C8'    164   lab149: jp lab050
0258 5E08  00C4'    165   lab150: jp lab049
025C 5E08  00C0'    166   lab151: jp lab048
0260 5E08  00BC'    167   lab152: jp lab047
0264 5E08  00B8'    168   lab153: jp lab046
0268 5E08  00B4'    169   lab154: jp lab045
026C 5E08  00B0'    170   lab155: jp lab044
0270 5E08  00AC'    171   lab156: jp lab043
0274 5E08  00A8'    172   lab157: jp lab042
0278 5E08  00A4'    173   lab158: jp lab041
027C 5E08  00A0'    174   lab159: jp lab040
0280 5E08  009C'    175   lab160: jp lab039
0284 5E08  0098'    176   lab161: jp lab038
0288 5E08  0094'    177   lab162: jp lab037
028C 5E08  0090'    178   lab163: jp lab036
0290 5E08  008C'    179   lab164: jp lab035
0294 5E08  0088'    180   lab165: jp lab034
0298 5E08  0084'    181   lab166: jp lab033
029C 5E08  0080'    182   lab167: jp lab032
02A0 5E08  007C'    183   lab168: jp lab031
02A4 5E08  0078'    184   lab169: jp lab030
02A8 5E08  0074'    185   lab170: jp lab029
02AC 5E08  0070'    186   lab171: jp lab028
02B0 5E08  006C'    187   lab172: jp lab027
02B4 5E08  0068'    188   lab173: jp lab026
02B8 5E08  0064'    189   lab174: jp lab025
02BC 5E08  0060'    190   lab175: jp lab024
02C0 5E08  005C'    191   lab176: jp lab023
02C4 5E08  0058'    192   lab177: jp lab022
02C8 5E08  0054'    193   lab178: jp lab021
02CC 5E08  0050'    194   lab179: jp lab020
02D0 5E08  004C'    195   lab180: jp lab019
02D4 5E08  0048'    196   lab181: jp lab018
02D8 5E08  0044'    197   lab182: jp lab017
02DC 5E08  0040'    198   lab183: jp lab016
02E0 5E08  003C'    199   lab184: jp lab015
02E4 5E08  0038'    200   lab185: jp lab014
02E8 5E08  0034'    201   lab186: jp lab013
02EC 5E08  0030'    202   lab187: jp lab012
02F0 5E08  002C'    203   lab188: jp lab011
02F4 5E08  0028'    204   lab189: jp lab010
02F8 5E08  0024'    205   lab190: jp lab009
02FC 5E08  0020'    206   lab191: jp lab008
0300 5E08  001C'    207   lab192: jp lab007
0304 5E08  0018'    208   lab193: jp lab006
0308 5E08  0014'    209   lab194: jp lab005
030C 5E08  0010'    210   lab195: jp lab004
0310 5E08  000C'    211   lab196: jp lab003
0314 5E08  0008'    212   lab197: jp lab002
0318 5E08  0004'    213   lab198: jp lab001
031C 5E08  0000'    214   lab199: jp lab000
                    215 fwd:
0320 9E08           216   ret
0322                217 END tproc
                    218 END t

   0 errors
Assembly complete
