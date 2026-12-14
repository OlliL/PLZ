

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
0000 5E08  02AA'     15   jp lab000
0004 5E08  02AC'     16   jp lab001
0008 5E08  02AE'     17   jp lab002
000C 5E08  02B0'     18   jp lab003
0010 5E08  02B2'     19   jp lab004
0014 5E08  02B4'     20   jp lab005
0018 5E08  02B6'     21   jp lab006
001C 5E08  02B8'     22   jp lab007
0020 5E08  02BA'     23   jp lab008
0024 5E08  02BC'     24   jp lab009
0028 5E08  02BE'     25   jp lab010
002C 5E08  02C0'     26   jp lab011
0030 5E08  02C2'     27   jp lab012
0034 5E08  02C4'     28   jp lab013
0038 5E08  02C6'     29   jp lab014
003C 5E08  02C8'     30   jp lab015
0040 5E08  02CA'     31   jp lab016
0044 5E08  02CC'     32   jp lab017
0048 5E08  02CE'     33   jp lab018
004C 5E08  02D0'     34   jp lab019
0050 5E08  02D2'     35   jp lab020
0054 5E08  02D4'     36   jp lab021
0058 5E08  02D6'     37   jp lab022
005C 5E08  02D8'     38   jp lab023
0060 5E08  02DA'     39   jp lab024
0064 5E08  02DC'     40   jp lab025
0068 5E08  02DE'     41   jp lab026
006C 5E08  02E0'     42   jp lab027
0070 5E08  02E2'     43   jp lab028
0074 5E08  02E4'     44   jp lab029
0078 5E08  02E6'     45   jp lab030
007C 5E08  02E8'     46   jp lab031
0080 5E08  02EA'     47   jp lab032
0084 5E08  02EC'     48   jp lab033
0088 5E08  02EE'     49   jp lab034
008C 5E08  02F0'     50   jp lab035
0090 5E08  02F2'     51   jp lab036
0094 5E08  02F4'     52   jp lab037
0098 5E08  02F6'     53   jp lab038
009C 5E08  02F8'     54   jp lab039
00A0 5E08  02FA'     55   jp lab040
00A4 5E08  02FC'     56   jp lab041
00A8 5E08  02FE'     57   jp lab042
00AC 5E08  0300'     58   jp lab043
00B0 5E08  0302'     59   jp lab044
00B4 5E08  0304'     60   jp lab045
00B8 5E08  0306'     61   jp lab046
00BC 5E08  0308'     62   jp lab047
00C0 5E08  030A'     63   jp lab048
00C4 5E08  030C'     64   jp lab049
00C8 5E08  030E'     65   jp lab050
00CC 5E08  0310'     66   jp lab051
00D0 5E08  0312'     67   jp lab052
00D4 5E08  0314'     68   jp lab053
00D8 5E08  0316'     69   jp lab054
00DC 5E08  0318'     70   jp lab055
00E0 5E08  031A'     71   jp lab056
00E4 5E08  031C'     72   jp lab057
00E8 5E08  031E'     73   jp lab058
00EC 5E08  0320'     74   jp lab059
00F0 5E08  0322'     75   jp lab060
00F4 5E08  0324'     76   jp lab061
00F8 5E08  0326'     77   jp lab062
00FC 5E08  0328'     78   jp lab063
0100 5E08  032A'     79   jp lab064
0104 5E08  032C'     80   jp lab065
0108 5E08  032E'     81   jp lab066
010C 5E08  0330'     82   jp lab067
0110 5E08  0332'     83   jp lab068
0114 5E08  0334'     84   jp lab069
0118 5E08  0336'     85   jp lab070
011C 5E08  0338'     86   jp lab071
0120 5E08  033A'     87   jp lab072
0124 5E08  033C'     88   jp lab073
0128 5E08  033E'     89   jp lab074
012C 5E08  0340'     90   jp lab075
0130 5E08  0342'     91   jp lab076
0134 5E08  0344'     92   jp lab077
0138 5E08  0346'     93   jp lab078
013C 5E08  0348'     94   jp lab079
0140 5E08  034A'     95   jp lab080
0144 5E08  034C'     96   jp lab081
0148 5E08  034E'     97   jp lab082
014C 5E08  0350'     98   jp lab083
0150 5E08  0352'     99   jp lab084
0154 5E08  0354'    100   jp lab085
0158 5E08  0356'    101   jp lab086
015C 5E08  0358'    102   jp lab087
0160 5E08  035A'    103   jp lab088
0164 5E08  035C'    104   jp lab089
0168 5E08  035E'    105   jp lab090
016C 5E08  0360'    106   jp lab091
0170 5E08  0362'    107   jp lab092
0174 5E08  0364'    108   jp lab093
0178 5E08  0366'    109   jp lab094
017C 5E08  0368'    110   jp lab095
0180 5E08  036A'    111   jp lab096
0184 5E08  036C'    112   jp lab097
0188 5E08  036E'    113   jp lab098
018C 5E08  0370'    114   jp lab099
0190 5E08  0372'    115   jp lab100
0194 5E08  0374'    116   jp lab101
0198 5E08  0376'    117   jp lab102
019C 5E08  0378'    118   jp lab103
01A0 5E08  037A'    119   jp lab104
01A4 5E08  037C'    120   jp lab105
01A8 5E08  037E'    121   jp lab106
01AC 5E08  0380'    122   jp lab107
01B0 5E08  0382'    123   jp lab108
01B4 5E08  0384'    124   jp lab109
01B8 5E08  0386'    125   jp lab110
01BC 5E08  0388'    126   jp lab111
01C0 5E08  038A'    127   jp lab112
01C4 5E08  038C'    128   jp lab113
01C8 5E08  038E'    129   jp lab114
01CC 5E08  0390'    130   jp lab115
01D0 5E08  0392'    131   jp lab116
01D4 5E08  0394'    132   jp lab117
01D8 5E08  0396'    133   jp lab118
01DC 5E08  0398'    134   jp lab119
01E0 5E08  039A'    135   jp lab120
01E4 5E08  039C'    136   jp lab121
01E8 5E08  039E'    137   jp lab122
01EC 5E08  03A0'    138   jp lab123
01F0 5E08  03A2'    139   jp lab124
01F4 5E08  03A4'    140   jp lab125
01F8 5E08  03A6'    141   jp lab126
01FC 5E08  03A8'    142   jp lab127
0200 5E08  03AA'    143   jp lab128
0204 5E08  03AC'    144   jp lab129
0208 5E08  03AE'    145   jp lab130
020C 5E08  03B0'    146   jp lab131
0210 5E08  03B2'    147   jp lab132
0214 5E08  03B4'    148   jp lab133
0218 5E08  03B6'    149   jp lab134
021C 5E08  03B8'    150   jp lab135
0220 5E08  03BA'    151   jp lab136
0224 5E08  03BC'    152   jp lab137
0228 5E08  03BE'    153   jp lab138
022C 5E08  03C0'    154   jp lab139
0230 5E08  03C2'    155   jp lab140
0234 5E08  03C4'    156   jp lab141
0238 5E08  03C6'    157   jp lab142
023C 5E08  03C8'    158   jp lab143
0240 5E08  03CA'    159   jp lab144
0244 5E08  03CC'    160   jp lab145
0248 5E08  03CE'    161   jp lab146
024C 5E08  03D0'    162   jp lab147
0250 5E08  03D2'    163   jp lab148
0254 5E08  03D4'    164   jp lab149
0258 5E08  03D6'    165   jp lab150
025C 5E08  03D8'    166   jp lab151
0260 5E08  03DA'    167   jp lab152
0264 5E08  03DC'    168   jp lab153
0268 5E08  03DE'    169   jp lab154
026C 5E08  03E0'    170   jp lab155
0270 5E08  03E2'    171   jp lab156
0274 5E08  03E4'    172   jp lab157
0278 5E08  03E6'    173   jp lab158
027C 5E08  03E8'    174   jp lab159
0280 5E08  03EA'    175   jp lab160
0284 5E08  03EC'    176   jp lab161
0288 5E08  03EE'    177   jp lab162
028C 5E08  03F0'    178   jp lab163
0290 5E08  03F2'    179   jp lab164
0294 5E08  03F4'    180   jp lab165
0298 5E08  03F6'    181   jp lab166
029C 5E08  03F8'    182   jp lab167
02A0 5E08  03FA'    183   jp lab168
02A4 5E08  03FC'    184   jp lab169
02A8 8D07           185   nop
02AA 8D07           186   lab000: nop
02AC 8D07           187   lab001: nop
02AE 8D07           188   lab002: nop
02B0 8D07           189   lab003: nop
02B2 8D07           190   lab004: nop
02B4 8D07           191   lab005: nop
02B6 8D07           192   lab006: nop
02B8 8D07           193   lab007: nop
02BA 8D07           194   lab008: nop
02BC 8D07           195   lab009: nop
02BE 8D07           196   lab010: nop
02C0 8D07           197   lab011: nop
02C2 8D07           198   lab012: nop
02C4 8D07           199   lab013: nop
02C6 8D07           200   lab014: nop
02C8 8D07           201   lab015: nop
02CA 8D07           202   lab016: nop
02CC 8D07           203   lab017: nop
02CE 8D07           204   lab018: nop
02D0 8D07           205   lab019: nop
02D2 8D07           206   lab020: nop
02D4 8D07           207   lab021: nop
02D6 8D07           208   lab022: nop
02D8 8D07           209   lab023: nop
02DA 8D07           210   lab024: nop
02DC 8D07           211   lab025: nop
02DE 8D07           212   lab026: nop
02E0 8D07           213   lab027: nop
02E2 8D07           214   lab028: nop
02E4 8D07           215   lab029: nop
02E6 8D07           216   lab030: nop
02E8 8D07           217   lab031: nop
02EA 8D07           218   lab032: nop
02EC 8D07           219   lab033: nop
02EE 8D07           220   lab034: nop
02F0 8D07           221   lab035: nop
02F2 8D07           222   lab036: nop
02F4 8D07           223   lab037: nop
02F6 8D07           224   lab038: nop
02F8 8D07           225   lab039: nop
02FA 8D07           226   lab040: nop
02FC 8D07           227   lab041: nop
02FE 8D07           228   lab042: nop
0300 8D07           229   lab043: nop
0302 8D07           230   lab044: nop
0304 8D07           231   lab045: nop
0306 8D07           232   lab046: nop
0308 8D07           233   lab047: nop
030A 8D07           234   lab048: nop
030C 8D07           235   lab049: nop
030E 8D07           236   lab050: nop
0310 8D07           237   lab051: nop
0312 8D07           238   lab052: nop
0314 8D07           239   lab053: nop
0316 8D07           240   lab054: nop
0318 8D07           241   lab055: nop
031A 8D07           242   lab056: nop
031C 8D07           243   lab057: nop
031E 8D07           244   lab058: nop
0320 8D07           245   lab059: nop
0322 8D07           246   lab060: nop
0324 8D07           247   lab061: nop
0326 8D07           248   lab062: nop
0328 8D07           249   lab063: nop
032A 8D07           250   lab064: nop
032C 8D07           251   lab065: nop
032E 8D07           252   lab066: nop
0330 8D07           253   lab067: nop
0332 8D07           254   lab068: nop
0334 8D07           255   lab069: nop
0336 8D07           256   lab070: nop
0338 8D07           257   lab071: nop
033A 8D07           258   lab072: nop
033C 8D07           259   lab073: nop
033E 8D07           260   lab074: nop
0340 8D07           261   lab075: nop
0342 8D07           262   lab076: nop
0344 8D07           263   lab077: nop
0346 8D07           264   lab078: nop
0348 8D07           265   lab079: nop
034A 8D07           266   lab080: nop
034C 8D07           267   lab081: nop
034E 8D07           268   lab082: nop
0350 8D07           269   lab083: nop
0352 8D07           270   lab084: nop
0354 8D07           271   lab085: nop
0356 8D07           272   lab086: nop
0358 8D07           273   lab087: nop
035A 8D07           274   lab088: nop
035C 8D07           275   lab089: nop
035E 8D07           276   lab090: nop
0360 8D07           277   lab091: nop
0362 8D07           278   lab092: nop
0364 8D07           279   lab093: nop
0366 8D07           280   lab094: nop
0368 8D07           281   lab095: nop
036A 8D07           282   lab096: nop
036C 8D07           283   lab097: nop
036E 8D07           284   lab098: nop
0370 8D07           285   lab099: nop
0372 8D07           286   lab100: nop
0374 8D07           287   lab101: nop
0376 8D07           288   lab102: nop
0378 8D07           289   lab103: nop
037A 8D07           290   lab104: nop
037C 8D07           291   lab105: nop
037E 8D07           292   lab106: nop
0380 8D07           293   lab107: nop
0382 8D07           294   lab108: nop
0384 8D07           295   lab109: nop
0386 8D07           296   lab110: nop
0388 8D07           297   lab111: nop
038A 8D07           298   lab112: nop
038C 8D07           299   lab113: nop
038E 8D07           300   lab114: nop
0390 8D07           301   lab115: nop
0392 8D07           302   lab116: nop
0394 8D07           303   lab117: nop
0396 8D07           304   lab118: nop
0398 8D07           305   lab119: nop
039A 8D07           306   lab120: nop
039C 8D07           307   lab121: nop
039E 8D07           308   lab122: nop
03A0 8D07           309   lab123: nop
03A2 8D07           310   lab124: nop
03A4 8D07           311   lab125: nop
03A6 8D07           312   lab126: nop
03A8 8D07           313   lab127: nop
03AA 8D07           314   lab128: nop
03AC 8D07           315   lab129: nop
03AE 8D07           316   lab130: nop
03B0 8D07           317   lab131: nop
03B2 8D07           318   lab132: nop
03B4 8D07           319   lab133: nop
03B6 8D07           320   lab134: nop
03B8 8D07           321   lab135: nop
03BA 8D07           322   lab136: nop
03BC 8D07           323   lab137: nop
03BE 8D07           324   lab138: nop
03C0 8D07           325   lab139: nop
03C2 8D07           326   lab140: nop
03C4 8D07           327   lab141: nop
03C6 8D07           328   lab142: nop
03C8 8D07           329   lab143: nop
03CA 8D07           330   lab144: nop
03CC 8D07           331   lab145: nop
03CE 8D07           332   lab146: nop
03D0 8D07           333   lab147: nop
03D2 8D07           334   lab148: nop
03D4 8D07           335   lab149: nop
03D6 8D07           336   lab150: nop
03D8 8D07           337   lab151: nop
03DA 8D07           338   lab152: nop
03DC 8D07           339   lab153: nop
03DE 8D07           340   lab154: nop
03E0 8D07           341   lab155: nop
03E2 8D07           342   lab156: nop
03E4 8D07           343   lab157: nop
03E6 8D07           344   lab158: nop
03E8 8D07           345   lab159: nop
03EA 8D07           346   lab160: nop
03EC 8D07           347   lab161: nop
03EE 8D07           348   lab162: nop
03F0 8D07           349   lab163: nop
03F2 8D07           350   lab164: nop
03F4 8D07           351   lab165: nop
03F6 8D07           352   lab166: nop
03F8 8D07           353   lab167: nop
03FA 8D07           354   lab168: nop
03FC 8D07           355   lab169: nop
                    356 fwd:
03FE 9E08           357   ret
0400                358 END tproc
                    359 END t

   0 errors
Assembly complete
