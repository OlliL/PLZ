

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
0000 5E08  02BC'     15   lab000: jp lab175
0004 5E08  02B8'     16   lab001: jp lab174
0008 5E08  02B4'     17   lab002: jp lab173
000C 5E08  02B0'     18   lab003: jp lab172
0010 5E08  02AC'     19   lab004: jp lab171
0014 5E08  02A8'     20   lab005: jp lab170
0018 5E08  02A4'     21   lab006: jp lab169
001C 5E08  02A0'     22   lab007: jp lab168
0020 5E08  029C'     23   lab008: jp lab167
0024 5E08  0298'     24   lab009: jp lab166
0028 5E08  0294'     25   lab010: jp lab165
002C 5E08  0290'     26   lab011: jp lab164
0030 5E08  028C'     27   lab012: jp lab163
0034 5E08  0288'     28   lab013: jp lab162
0038 5E08  0284'     29   lab014: jp lab161
003C 5E08  0280'     30   lab015: jp lab160
0040 5E08  027C'     31   lab016: jp lab159
0044 5E08  0278'     32   lab017: jp lab158
0048 5E08  0274'     33   lab018: jp lab157
004C 5E08  0270'     34   lab019: jp lab156
0050 5E08  026C'     35   lab020: jp lab155
0054 5E08  0268'     36   lab021: jp lab154
0058 5E08  0264'     37   lab022: jp lab153
005C 5E08  0260'     38   lab023: jp lab152
0060 5E08  025C'     39   lab024: jp lab151
0064 5E08  0258'     40   lab025: jp lab150
0068 5E08  0254'     41   lab026: jp lab149
006C 5E08  0250'     42   lab027: jp lab148
0070 5E08  024C'     43   lab028: jp lab147
0074 5E08  0248'     44   lab029: jp lab146
0078 5E08  0244'     45   lab030: jp lab145
007C 5E08  0240'     46   lab031: jp lab144
0080 5E08  023C'     47   lab032: jp lab143
0084 5E08  0238'     48   lab033: jp lab142
0088 5E08  0234'     49   lab034: jp lab141
008C 5E08  0230'     50   lab035: jp lab140
0090 5E08  022C'     51   lab036: jp lab139
0094 5E08  0228'     52   lab037: jp lab138
0098 5E08  0224'     53   lab038: jp lab137
009C 5E08  0220'     54   lab039: jp lab136
00A0 5E08  021C'     55   lab040: jp lab135
00A4 5E08  0218'     56   lab041: jp lab134
00A8 5E08  0214'     57   lab042: jp lab133
00AC 5E08  0210'     58   lab043: jp lab132
00B0 5E08  020C'     59   lab044: jp lab131
00B4 5E08  0208'     60   lab045: jp lab130
00B8 5E08  0204'     61   lab046: jp lab129
00BC 5E08  0200'     62   lab047: jp lab128
00C0 5E08  01FC'     63   lab048: jp lab127
00C4 5E08  01F8'     64   lab049: jp lab126
00C8 5E08  01F4'     65   lab050: jp lab125
00CC 5E08  01F0'     66   lab051: jp lab124
00D0 5E08  01EC'     67   lab052: jp lab123
00D4 5E08  01E8'     68   lab053: jp lab122
00D8 5E08  01E4'     69   lab054: jp lab121
00DC 5E08  01E0'     70   lab055: jp lab120
00E0 5E08  01DC'     71   lab056: jp lab119
00E4 5E08  01D8'     72   lab057: jp lab118
00E8 5E08  01D4'     73   lab058: jp lab117
00EC 5E08  01D0'     74   lab059: jp lab116
00F0 5E08  01CC'     75   lab060: jp lab115
00F4 5E08  01C8'     76   lab061: jp lab114
00F8 5E08  01C4'     77   lab062: jp lab113
00FC 5E08  01C0'     78   lab063: jp lab112
0100 5E08  01BC'     79   lab064: jp lab111
0104 5E08  01B8'     80   lab065: jp lab110
0108 5E08  01B4'     81   lab066: jp lab109
010C 5E08  01B0'     82   lab067: jp lab108
0110 5E08  01AC'     83   lab068: jp lab107
0114 5E08  01A8'     84   lab069: jp lab106
0118 5E08  01A4'     85   lab070: jp lab105
011C 5E08  01A0'     86   lab071: jp lab104
0120 5E08  019C'     87   lab072: jp lab103
0124 5E08  0198'     88   lab073: jp lab102
0128 5E08  0194'     89   lab074: jp lab101
012C 5E08  0190'     90   lab075: jp lab100
0130 5E08  018C'     91   lab076: jp lab099
0134 5E08  0188'     92   lab077: jp lab098
0138 5E08  0184'     93   lab078: jp lab097
013C 5E08  0180'     94   lab079: jp lab096
0140 5E08  017C'     95   lab080: jp lab095
0144 5E08  0178'     96   lab081: jp lab094
0148 5E08  0174'     97   lab082: jp lab093
014C 5E08  0170'     98   lab083: jp lab092
0150 5E08  016C'     99   lab084: jp lab091
0154 5E08  0168'    100   lab085: jp lab090
0158 5E08  0164'    101   lab086: jp lab089
015C 5E08  0160'    102   lab087: jp lab088
0160 5E08  015C'    103   lab088: jp lab087
0164 5E08  0158'    104   lab089: jp lab086
0168 5E08  0154'    105   lab090: jp lab085
016C 5E08  0150'    106   lab091: jp lab084
0170 5E08  014C'    107   lab092: jp lab083
0174 5E08  0148'    108   lab093: jp lab082
0178 5E08  0144'    109   lab094: jp lab081
017C 5E08  0140'    110   lab095: jp lab080
0180 5E08  013C'    111   lab096: jp lab079
0184 5E08  0138'    112   lab097: jp lab078
0188 5E08  0134'    113   lab098: jp lab077
018C 5E08  0130'    114   lab099: jp lab076
0190 5E08  012C'    115   lab100: jp lab075
0194 5E08  0128'    116   lab101: jp lab074
0198 5E08  0124'    117   lab102: jp lab073
019C 5E08  0120'    118   lab103: jp lab072
01A0 5E08  011C'    119   lab104: jp lab071
01A4 5E08  0118'    120   lab105: jp lab070
01A8 5E08  0114'    121   lab106: jp lab069
01AC 5E08  0110'    122   lab107: jp lab068
01B0 5E08  010C'    123   lab108: jp lab067
01B4 5E08  0108'    124   lab109: jp lab066
01B8 5E08  0104'    125   lab110: jp lab065
01BC 5E08  0100'    126   lab111: jp lab064
01C0 5E08  00FC'    127   lab112: jp lab063
01C4 5E08  00F8'    128   lab113: jp lab062
01C8 5E08  00F4'    129   lab114: jp lab061
01CC 5E08  00F0'    130   lab115: jp lab060
01D0 5E08  00EC'    131   lab116: jp lab059
01D4 5E08  00E8'    132   lab117: jp lab058
01D8 5E08  00E4'    133   lab118: jp lab057
01DC 5E08  00E0'    134   lab119: jp lab056
01E0 5E08  00DC'    135   lab120: jp lab055
01E4 5E08  00D8'    136   lab121: jp lab054
01E8 5E08  00D4'    137   lab122: jp lab053
01EC 5E08  00D0'    138   lab123: jp lab052
01F0 5E08  00CC'    139   lab124: jp lab051
01F4 5E08  00C8'    140   lab125: jp lab050
01F8 5E08  00C4'    141   lab126: jp lab049
01FC 5E08  00C0'    142   lab127: jp lab048
0200 5E08  00BC'    143   lab128: jp lab047
0204 5E08  00B8'    144   lab129: jp lab046
0208 5E08  00B4'    145   lab130: jp lab045
020C 5E08  00B0'    146   lab131: jp lab044
0210 5E08  00AC'    147   lab132: jp lab043
0214 5E08  00A8'    148   lab133: jp lab042
0218 5E08  00A4'    149   lab134: jp lab041
021C 5E08  00A0'    150   lab135: jp lab040
0220 5E08  009C'    151   lab136: jp lab039
0224 5E08  0098'    152   lab137: jp lab038
0228 5E08  0094'    153   lab138: jp lab037
022C 5E08  0090'    154   lab139: jp lab036
0230 5E08  008C'    155   lab140: jp lab035
0234 5E08  0088'    156   lab141: jp lab034
0238 5E08  0084'    157   lab142: jp lab033
023C 5E08  0080'    158   lab143: jp lab032
0240 5E08  007C'    159   lab144: jp lab031
0244 5E08  0078'    160   lab145: jp lab030
0248 5E08  0074'    161   lab146: jp lab029
024C 5E08  0070'    162   lab147: jp lab028
0250 5E08  006C'    163   lab148: jp lab027
0254 5E08  0068'    164   lab149: jp lab026
0258 5E08  0064'    165   lab150: jp lab025
025C 5E08  0060'    166   lab151: jp lab024
0260 5E08  005C'    167   lab152: jp lab023
0264 5E08  0058'    168   lab153: jp lab022
0268 5E08  0054'    169   lab154: jp lab021
026C 5E08  0050'    170   lab155: jp lab020
0270 5E08  004C'    171   lab156: jp lab019
0274 5E08  0048'    172   lab157: jp lab018
0278 5E08  0044'    173   lab158: jp lab017
027C 5E08  0040'    174   lab159: jp lab016
0280 5E08  003C'    175   lab160: jp lab015
0284 5E08  0038'    176   lab161: jp lab014
0288 5E08  0034'    177   lab162: jp lab013
028C 5E08  0030'    178   lab163: jp lab012
0290 5E08  002C'    179   lab164: jp lab011
0294 5E08  0028'    180   lab165: jp lab010
0298 5E08  0024'    181   lab166: jp lab009
029C 5E08  0020'    182   lab167: jp lab008
02A0 5E08  001C'    183   lab168: jp lab007
02A4 5E08  0018'    184   lab169: jp lab006
02A8 5E08  0014'    185   lab170: jp lab005
02AC 5E08  0010'    186   lab171: jp lab004
02B0 5E08  000C'    187   lab172: jp lab003
02B4 5E08  0008'    188   lab173: jp lab002
02B8 5E08  0004'    189   lab174: jp lab001
02BC 5E08  0000'    190   lab175: jp lab000
                    191 fwd:
02C0 9E08           192   ret
02C2                193 END tproc
                    194 END t

   0 errors
Assembly complete
