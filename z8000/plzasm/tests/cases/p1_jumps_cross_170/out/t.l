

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
0000 5E08  02A4'     15   lab000: jp lab169
0004 5E08  02A0'     16   lab001: jp lab168
0008 5E08  029C'     17   lab002: jp lab167
000C 5E08  0298'     18   lab003: jp lab166
0010 5E08  0294'     19   lab004: jp lab165
0014 5E08  0290'     20   lab005: jp lab164
0018 5E08  028C'     21   lab006: jp lab163
001C 5E08  0288'     22   lab007: jp lab162
0020 5E08  0284'     23   lab008: jp lab161
0024 5E08  0280'     24   lab009: jp lab160
0028 5E08  027C'     25   lab010: jp lab159
002C 5E08  0278'     26   lab011: jp lab158
0030 5E08  0274'     27   lab012: jp lab157
0034 5E08  0270'     28   lab013: jp lab156
0038 5E08  026C'     29   lab014: jp lab155
003C 5E08  0268'     30   lab015: jp lab154
0040 5E08  0264'     31   lab016: jp lab153
0044 5E08  0260'     32   lab017: jp lab152
0048 5E08  025C'     33   lab018: jp lab151
004C 5E08  0258'     34   lab019: jp lab150
0050 5E08  0254'     35   lab020: jp lab149
0054 5E08  0250'     36   lab021: jp lab148
0058 5E08  024C'     37   lab022: jp lab147
005C 5E08  0248'     38   lab023: jp lab146
0060 5E08  0244'     39   lab024: jp lab145
0064 5E08  0240'     40   lab025: jp lab144
0068 5E08  023C'     41   lab026: jp lab143
006C 5E08  0238'     42   lab027: jp lab142
0070 5E08  0234'     43   lab028: jp lab141
0074 5E08  0230'     44   lab029: jp lab140
0078 5E08  022C'     45   lab030: jp lab139
007C 5E08  0228'     46   lab031: jp lab138
0080 5E08  0224'     47   lab032: jp lab137
0084 5E08  0220'     48   lab033: jp lab136
0088 5E08  021C'     49   lab034: jp lab135
008C 5E08  0218'     50   lab035: jp lab134
0090 5E08  0214'     51   lab036: jp lab133
0094 5E08  0210'     52   lab037: jp lab132
0098 5E08  020C'     53   lab038: jp lab131
009C 5E08  0208'     54   lab039: jp lab130
00A0 5E08  0204'     55   lab040: jp lab129
00A4 5E08  0200'     56   lab041: jp lab128
00A8 5E08  01FC'     57   lab042: jp lab127
00AC 5E08  01F8'     58   lab043: jp lab126
00B0 5E08  01F4'     59   lab044: jp lab125
00B4 5E08  01F0'     60   lab045: jp lab124
00B8 5E08  01EC'     61   lab046: jp lab123
00BC 5E08  01E8'     62   lab047: jp lab122
00C0 5E08  01E4'     63   lab048: jp lab121
00C4 5E08  01E0'     64   lab049: jp lab120
00C8 5E08  01DC'     65   lab050: jp lab119
00CC 5E08  01D8'     66   lab051: jp lab118
00D0 5E08  01D4'     67   lab052: jp lab117
00D4 5E08  01D0'     68   lab053: jp lab116
00D8 5E08  01CC'     69   lab054: jp lab115
00DC 5E08  01C8'     70   lab055: jp lab114
00E0 5E08  01C4'     71   lab056: jp lab113
00E4 5E08  01C0'     72   lab057: jp lab112
00E8 5E08  01BC'     73   lab058: jp lab111
00EC 5E08  01B8'     74   lab059: jp lab110
00F0 5E08  01B4'     75   lab060: jp lab109
00F4 5E08  01B0'     76   lab061: jp lab108
00F8 5E08  01AC'     77   lab062: jp lab107
00FC 5E08  01A8'     78   lab063: jp lab106
0100 5E08  01A4'     79   lab064: jp lab105
0104 5E08  01A0'     80   lab065: jp lab104
0108 5E08  019C'     81   lab066: jp lab103
010C 5E08  0198'     82   lab067: jp lab102
0110 5E08  0194'     83   lab068: jp lab101
0114 5E08  0190'     84   lab069: jp lab100
0118 5E08  018C'     85   lab070: jp lab099
011C 5E08  0188'     86   lab071: jp lab098
0120 5E08  0184'     87   lab072: jp lab097
0124 5E08  0180'     88   lab073: jp lab096
0128 5E08  017C'     89   lab074: jp lab095
012C 5E08  0178'     90   lab075: jp lab094
0130 5E08  0174'     91   lab076: jp lab093
0134 5E08  0170'     92   lab077: jp lab092
0138 5E08  016C'     93   lab078: jp lab091
013C 5E08  0168'     94   lab079: jp lab090
0140 5E08  0164'     95   lab080: jp lab089
0144 5E08  0160'     96   lab081: jp lab088
0148 5E08  015C'     97   lab082: jp lab087
014C 5E08  0158'     98   lab083: jp lab086
0150 5E08  0154'     99   lab084: jp lab085
0154 5E08  0150'    100   lab085: jp lab084
0158 5E08  014C'    101   lab086: jp lab083
015C 5E08  0148'    102   lab087: jp lab082
0160 5E08  0144'    103   lab088: jp lab081
0164 5E08  0140'    104   lab089: jp lab080
0168 5E08  013C'    105   lab090: jp lab079
016C 5E08  0138'    106   lab091: jp lab078
0170 5E08  0134'    107   lab092: jp lab077
0174 5E08  0130'    108   lab093: jp lab076
0178 5E08  012C'    109   lab094: jp lab075
017C 5E08  0128'    110   lab095: jp lab074
0180 5E08  0124'    111   lab096: jp lab073
0184 5E08  0120'    112   lab097: jp lab072
0188 5E08  011C'    113   lab098: jp lab071
018C 5E08  0118'    114   lab099: jp lab070
0190 5E08  0114'    115   lab100: jp lab069
0194 5E08  0110'    116   lab101: jp lab068
0198 5E08  010C'    117   lab102: jp lab067
019C 5E08  0108'    118   lab103: jp lab066
01A0 5E08  0104'    119   lab104: jp lab065
01A4 5E08  0100'    120   lab105: jp lab064
01A8 5E08  00FC'    121   lab106: jp lab063
01AC 5E08  00F8'    122   lab107: jp lab062
01B0 5E08  00F4'    123   lab108: jp lab061
01B4 5E08  00F0'    124   lab109: jp lab060
01B8 5E08  00EC'    125   lab110: jp lab059
01BC 5E08  00E8'    126   lab111: jp lab058
01C0 5E08  00E4'    127   lab112: jp lab057
01C4 5E08  00E0'    128   lab113: jp lab056
01C8 5E08  00DC'    129   lab114: jp lab055
01CC 5E08  00D8'    130   lab115: jp lab054
01D0 5E08  00D4'    131   lab116: jp lab053
01D4 5E08  00D0'    132   lab117: jp lab052
01D8 5E08  00CC'    133   lab118: jp lab051
01DC 5E08  00C8'    134   lab119: jp lab050
01E0 5E08  00C4'    135   lab120: jp lab049
01E4 5E08  00C0'    136   lab121: jp lab048
01E8 5E08  00BC'    137   lab122: jp lab047
01EC 5E08  00B8'    138   lab123: jp lab046
01F0 5E08  00B4'    139   lab124: jp lab045
01F4 5E08  00B0'    140   lab125: jp lab044
01F8 5E08  00AC'    141   lab126: jp lab043
01FC 5E08  00A8'    142   lab127: jp lab042
0200 5E08  00A4'    143   lab128: jp lab041
0204 5E08  00A0'    144   lab129: jp lab040
0208 5E08  009C'    145   lab130: jp lab039
020C 5E08  0098'    146   lab131: jp lab038
0210 5E08  0094'    147   lab132: jp lab037
0214 5E08  0090'    148   lab133: jp lab036
0218 5E08  008C'    149   lab134: jp lab035
021C 5E08  0088'    150   lab135: jp lab034
0220 5E08  0084'    151   lab136: jp lab033
0224 5E08  0080'    152   lab137: jp lab032
0228 5E08  007C'    153   lab138: jp lab031
022C 5E08  0078'    154   lab139: jp lab030
0230 5E08  0074'    155   lab140: jp lab029
0234 5E08  0070'    156   lab141: jp lab028
0238 5E08  006C'    157   lab142: jp lab027
023C 5E08  0068'    158   lab143: jp lab026
0240 5E08  0064'    159   lab144: jp lab025
0244 5E08  0060'    160   lab145: jp lab024
0248 5E08  005C'    161   lab146: jp lab023
024C 5E08  0058'    162   lab147: jp lab022
0250 5E08  0054'    163   lab148: jp lab021
0254 5E08  0050'    164   lab149: jp lab020
0258 5E08  004C'    165   lab150: jp lab019
025C 5E08  0048'    166   lab151: jp lab018
0260 5E08  0044'    167   lab152: jp lab017
0264 5E08  0040'    168   lab153: jp lab016
0268 5E08  003C'    169   lab154: jp lab015
026C 5E08  0038'    170   lab155: jp lab014
0270 5E08  0034'    171   lab156: jp lab013
0274 5E08  0030'    172   lab157: jp lab012
0278 5E08  002C'    173   lab158: jp lab011
027C 5E08  0028'    174   lab159: jp lab010
0280 5E08  0024'    175   lab160: jp lab009
0284 5E08  0020'    176   lab161: jp lab008
0288 5E08  001C'    177   lab162: jp lab007
028C 5E08  0018'    178   lab163: jp lab006
0290 5E08  0014'    179   lab164: jp lab005
0294 5E08  0010'    180   lab165: jp lab004
0298 5E08  000C'    181   lab166: jp lab003
029C 5E08  0008'    182   lab167: jp lab002
02A0 5E08  0004'    183   lab168: jp lab001
02A4 5E08  0000'    184   lab169: jp lab000
                    185 fwd:
02A8 9E08           186   ret
02AA                187 END tproc
                    188 END t

   0 errors
Assembly complete
