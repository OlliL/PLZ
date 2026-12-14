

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
0000 5E08  0322'     15   jp lab000
0004 5E08  0324'     16   jp lab001
0008 5E08  0326'     17   jp lab002
000C 5E08  0328'     18   jp lab003
0010 5E08  032A'     19   jp lab004
0014 5E08  032C'     20   jp lab005
0018 5E08  032E'     21   jp lab006
001C 5E08  0330'     22   jp lab007
0020 5E08  0332'     23   jp lab008
0024 5E08  0334'     24   jp lab009
0028 5E08  0336'     25   jp lab010
002C 5E08  0338'     26   jp lab011
0030 5E08  033A'     27   jp lab012
0034 5E08  033C'     28   jp lab013
0038 5E08  033E'     29   jp lab014
003C 5E08  0340'     30   jp lab015
0040 5E08  0342'     31   jp lab016
0044 5E08  0344'     32   jp lab017
0048 5E08  0346'     33   jp lab018
004C 5E08  0348'     34   jp lab019
0050 5E08  034A'     35   jp lab020
0054 5E08  034C'     36   jp lab021
0058 5E08  034E'     37   jp lab022
005C 5E08  0350'     38   jp lab023
0060 5E08  0352'     39   jp lab024
0064 5E08  0354'     40   jp lab025
0068 5E08  0356'     41   jp lab026
006C 5E08  0358'     42   jp lab027
0070 5E08  035A'     43   jp lab028
0074 5E08  035C'     44   jp lab029
0078 5E08  035E'     45   jp lab030
007C 5E08  0360'     46   jp lab031
0080 5E08  0362'     47   jp lab032
0084 5E08  0364'     48   jp lab033
0088 5E08  0366'     49   jp lab034
008C 5E08  0368'     50   jp lab035
0090 5E08  036A'     51   jp lab036
0094 5E08  036C'     52   jp lab037
0098 5E08  036E'     53   jp lab038
009C 5E08  0370'     54   jp lab039
00A0 5E08  0372'     55   jp lab040
00A4 5E08  0374'     56   jp lab041
00A8 5E08  0376'     57   jp lab042
00AC 5E08  0378'     58   jp lab043
00B0 5E08  037A'     59   jp lab044
00B4 5E08  037C'     60   jp lab045
00B8 5E08  037E'     61   jp lab046
00BC 5E08  0380'     62   jp lab047
00C0 5E08  0382'     63   jp lab048
00C4 5E08  0384'     64   jp lab049
00C8 5E08  0386'     65   jp lab050
00CC 5E08  0388'     66   jp lab051
00D0 5E08  038A'     67   jp lab052
00D4 5E08  038C'     68   jp lab053
00D8 5E08  038E'     69   jp lab054
00DC 5E08  0390'     70   jp lab055
00E0 5E08  0392'     71   jp lab056
00E4 5E08  0394'     72   jp lab057
00E8 5E08  0396'     73   jp lab058
00EC 5E08  0398'     74   jp lab059
00F0 5E08  039A'     75   jp lab060
00F4 5E08  039C'     76   jp lab061
00F8 5E08  039E'     77   jp lab062
00FC 5E08  03A0'     78   jp lab063
0100 5E08  03A2'     79   jp lab064
0104 5E08  03A4'     80   jp lab065
0108 5E08  03A6'     81   jp lab066
010C 5E08  03A8'     82   jp lab067
0110 5E08  03AA'     83   jp lab068
0114 5E08  03AC'     84   jp lab069
0118 5E08  03AE'     85   jp lab070
011C 5E08  03B0'     86   jp lab071
0120 5E08  03B2'     87   jp lab072
0124 5E08  03B4'     88   jp lab073
0128 5E08  03B6'     89   jp lab074
012C 5E08  03B8'     90   jp lab075
0130 5E08  03BA'     91   jp lab076
0134 5E08  03BC'     92   jp lab077
0138 5E08  03BE'     93   jp lab078
013C 5E08  03C0'     94   jp lab079
0140 5E08  03C2'     95   jp lab080
0144 5E08  03C4'     96   jp lab081
0148 5E08  03C6'     97   jp lab082
014C 5E08  03C8'     98   jp lab083
0150 5E08  03CA'     99   jp lab084
0154 5E08  03CC'    100   jp lab085
0158 5E08  03CE'    101   jp lab086
015C 5E08  03D0'    102   jp lab087
0160 5E08  03D2'    103   jp lab088
0164 5E08  03D4'    104   jp lab089
0168 5E08  03D6'    105   jp lab090
016C 5E08  03D8'    106   jp lab091
0170 5E08  03DA'    107   jp lab092
0174 5E08  03DC'    108   jp lab093
0178 5E08  03DE'    109   jp lab094
017C 5E08  03E0'    110   jp lab095
0180 5E08  03E2'    111   jp lab096
0184 5E08  03E4'    112   jp lab097
0188 5E08  03E6'    113   jp lab098
018C 5E08  03E8'    114   jp lab099
0190 5E08  03EA'    115   jp lab100
0194 5E08  03EC'    116   jp lab101
0198 5E08  03EE'    117   jp lab102
019C 5E08  03F0'    118   jp lab103
01A0 5E08  03F2'    119   jp lab104
01A4 5E08  03F4'    120   jp lab105
01A8 5E08  03F6'    121   jp lab106
01AC 5E08  03F8'    122   jp lab107
01B0 5E08  03FA'    123   jp lab108
01B4 5E08  03FC'    124   jp lab109
01B8 5E08  03FE'    125   jp lab110
01BC 5E08  0400'    126   jp lab111
01C0 5E08  0402'    127   jp lab112
01C4 5E08  0404'    128   jp lab113
01C8 5E08  0406'    129   jp lab114
01CC 5E08  0408'    130   jp lab115
01D0 5E08  040A'    131   jp lab116
01D4 5E08  040C'    132   jp lab117
01D8 5E08  040E'    133   jp lab118
01DC 5E08  0410'    134   jp lab119
01E0 5E08  0412'    135   jp lab120
01E4 5E08  0414'    136   jp lab121
01E8 5E08  0416'    137   jp lab122
01EC 5E08  0418'    138   jp lab123
01F0 5E08  041A'    139   jp lab124
01F4 5E08  041C'    140   jp lab125
01F8 5E08  041E'    141   jp lab126
01FC 5E08  0420'    142   jp lab127
0200 5E08  0422'    143   jp lab128
0204 5E08  0424'    144   jp lab129
0208 5E08  0426'    145   jp lab130
020C 5E08  0428'    146   jp lab131
0210 5E08  042A'    147   jp lab132
0214 5E08  042C'    148   jp lab133
0218 5E08  042E'    149   jp lab134
021C 5E08  0430'    150   jp lab135
0220 5E08  0432'    151   jp lab136
0224 5E08  0434'    152   jp lab137
0228 5E08  0436'    153   jp lab138
022C 5E08  0438'    154   jp lab139
0230 5E08  043A'    155   jp lab140
0234 5E08  043C'    156   jp lab141
0238 5E08  043E'    157   jp lab142
023C 5E08  0440'    158   jp lab143
0240 5E08  0442'    159   jp lab144
0244 5E08  0444'    160   jp lab145
0248 5E08  0446'    161   jp lab146
024C 5E08  0448'    162   jp lab147
0250 5E08  044A'    163   jp lab148
0254 5E08  044C'    164   jp lab149
0258 5E08  044E'    165   jp lab150
025C 5E08  0450'    166   jp lab151
0260 5E08  0452'    167   jp lab152
0264 5E08  0454'    168   jp lab153
0268 5E08  0456'    169   jp lab154
026C 5E08  0458'    170   jp lab155
0270 5E08  045A'    171   jp lab156
0274 5E08  045C'    172   jp lab157
0278 5E08  045E'    173   jp lab158
027C 5E08  0460'    174   jp lab159
0280 5E08  0462'    175   jp lab160
0284 5E08  0464'    176   jp lab161
0288 5E08  0466'    177   jp lab162
028C 5E08  0468'    178   jp lab163
0290 5E08  046A'    179   jp lab164
0294 5E08  046C'    180   jp lab165
0298 5E08  046E'    181   jp lab166
029C 5E08  0470'    182   jp lab167
02A0 5E08  0472'    183   jp lab168
02A4 5E08  0474'    184   jp lab169
02A8 5E08  0476'    185   jp lab170
02AC 5E08  0478'    186   jp lab171
02B0 5E08  047A'    187   jp lab172
02B4 5E08  047C'    188   jp lab173
02B8 5E08  047E'    189   jp lab174
02BC 5E08  0480'    190   jp lab175
02C0 5E08  0482'    191   jp lab176
02C4 5E08  0484'    192   jp lab177
02C8 5E08  0486'    193   jp lab178
02CC 5E08  0488'    194   jp lab179
02D0 5E08  048A'    195   jp lab180
02D4 5E08  048C'    196   jp lab181
02D8 5E08  048E'    197   jp lab182
02DC 5E08  0490'    198   jp lab183
02E0 5E08  0492'    199   jp lab184
02E4 5E08  0494'    200   jp lab185
02E8 5E08  0496'    201   jp lab186
02EC 5E08  0498'    202   jp lab187
02F0 5E08  049A'    203   jp lab188
02F4 5E08  049C'    204   jp lab189
02F8 5E08  049E'    205   jp lab190
02FC 5E08  04A0'    206   jp lab191
0300 5E08  04A2'    207   jp lab192
0304 5E08  04A4'    208   jp lab193
0308 5E08  04A6'    209   jp lab194
030C 5E08  04A8'    210   jp lab195
0310 5E08  04AA'    211   jp lab196
0314 5E08  04AC'    212   jp lab197
0318 5E08  04AE'    213   jp lab198
031C 5E08  04B0'    214   jp lab199
0320 8D07           215   nop
0322 8D07           216   lab000: nop
0324 8D07           217   lab001: nop
0326 8D07           218   lab002: nop
0328 8D07           219   lab003: nop
032A 8D07           220   lab004: nop
032C 8D07           221   lab005: nop
032E 8D07           222   lab006: nop
0330 8D07           223   lab007: nop
0332 8D07           224   lab008: nop
0334 8D07           225   lab009: nop
0336 8D07           226   lab010: nop
0338 8D07           227   lab011: nop
033A 8D07           228   lab012: nop
033C 8D07           229   lab013: nop
033E 8D07           230   lab014: nop
0340 8D07           231   lab015: nop
0342 8D07           232   lab016: nop
0344 8D07           233   lab017: nop
0346 8D07           234   lab018: nop
0348 8D07           235   lab019: nop
034A 8D07           236   lab020: nop
034C 8D07           237   lab021: nop
034E 8D07           238   lab022: nop
0350 8D07           239   lab023: nop
0352 8D07           240   lab024: nop
0354 8D07           241   lab025: nop
0356 8D07           242   lab026: nop
0358 8D07           243   lab027: nop
035A 8D07           244   lab028: nop
035C 8D07           245   lab029: nop
035E 8D07           246   lab030: nop
0360 8D07           247   lab031: nop
0362 8D07           248   lab032: nop
0364 8D07           249   lab033: nop
0366 8D07           250   lab034: nop
0368 8D07           251   lab035: nop
036A 8D07           252   lab036: nop
036C 8D07           253   lab037: nop
036E 8D07           254   lab038: nop
0370 8D07           255   lab039: nop
0372 8D07           256   lab040: nop
0374 8D07           257   lab041: nop
0376 8D07           258   lab042: nop
0378 8D07           259   lab043: nop
037A 8D07           260   lab044: nop
037C 8D07           261   lab045: nop
037E 8D07           262   lab046: nop
0380 8D07           263   lab047: nop
0382 8D07           264   lab048: nop
0384 8D07           265   lab049: nop
0386 8D07           266   lab050: nop
0388 8D07           267   lab051: nop
038A 8D07           268   lab052: nop
038C 8D07           269   lab053: nop
038E 8D07           270   lab054: nop
0390 8D07           271   lab055: nop
0392 8D07           272   lab056: nop
0394 8D07           273   lab057: nop
0396 8D07           274   lab058: nop
0398 8D07           275   lab059: nop
039A 8D07           276   lab060: nop
039C 8D07           277   lab061: nop
039E 8D07           278   lab062: nop
03A0 8D07           279   lab063: nop
03A2 8D07           280   lab064: nop
03A4 8D07           281   lab065: nop
03A6 8D07           282   lab066: nop
03A8 8D07           283   lab067: nop
03AA 8D07           284   lab068: nop
03AC 8D07           285   lab069: nop
03AE 8D07           286   lab070: nop
03B0 8D07           287   lab071: nop
03B2 8D07           288   lab072: nop
03B4 8D07           289   lab073: nop
03B6 8D07           290   lab074: nop
03B8 8D07           291   lab075: nop
03BA 8D07           292   lab076: nop
03BC 8D07           293   lab077: nop
03BE 8D07           294   lab078: nop
03C0 8D07           295   lab079: nop
03C2 8D07           296   lab080: nop
03C4 8D07           297   lab081: nop
03C6 8D07           298   lab082: nop
03C8 8D07           299   lab083: nop
03CA 8D07           300   lab084: nop
03CC 8D07           301   lab085: nop
03CE 8D07           302   lab086: nop
03D0 8D07           303   lab087: nop
03D2 8D07           304   lab088: nop
03D4 8D07           305   lab089: nop
03D6 8D07           306   lab090: nop
03D8 8D07           307   lab091: nop
03DA 8D07           308   lab092: nop
03DC 8D07           309   lab093: nop
03DE 8D07           310   lab094: nop
03E0 8D07           311   lab095: nop
03E2 8D07           312   lab096: nop
03E4 8D07           313   lab097: nop
03E6 8D07           314   lab098: nop
03E8 8D07           315   lab099: nop
03EA 8D07           316   lab100: nop
03EC 8D07           317   lab101: nop
03EE 8D07           318   lab102: nop
03F0 8D07           319   lab103: nop
03F2 8D07           320   lab104: nop
03F4 8D07           321   lab105: nop
03F6 8D07           322   lab106: nop
03F8 8D07           323   lab107: nop
03FA 8D07           324   lab108: nop
03FC 8D07           325   lab109: nop
03FE 8D07           326   lab110: nop
0400 8D07           327   lab111: nop
0402 8D07           328   lab112: nop
0404 8D07           329   lab113: nop
0406 8D07           330   lab114: nop
0408 8D07           331   lab115: nop
040A 8D07           332   lab116: nop
040C 8D07           333   lab117: nop
040E 8D07           334   lab118: nop
0410 8D07           335   lab119: nop
0412 8D07           336   lab120: nop
0414 8D07           337   lab121: nop
0416 8D07           338   lab122: nop
0418 8D07           339   lab123: nop
041A 8D07           340   lab124: nop
041C 8D07           341   lab125: nop
041E 8D07           342   lab126: nop
0420 8D07           343   lab127: nop
0422 8D07           344   lab128: nop
0424 8D07           345   lab129: nop
0426 8D07           346   lab130: nop
0428 8D07           347   lab131: nop
042A 8D07           348   lab132: nop
042C 8D07           349   lab133: nop
042E 8D07           350   lab134: nop
0430 8D07           351   lab135: nop
0432 8D07           352   lab136: nop
0434 8D07           353   lab137: nop
0436 8D07           354   lab138: nop
0438 8D07           355   lab139: nop
043A 8D07           356   lab140: nop
043C 8D07           357   lab141: nop
043E 8D07           358   lab142: nop
0440 8D07           359   lab143: nop
0442 8D07           360   lab144: nop
0444 8D07           361   lab145: nop
0446 8D07           362   lab146: nop
0448 8D07           363   lab147: nop
044A 8D07           364   lab148: nop
044C 8D07           365   lab149: nop
044E 8D07           366   lab150: nop
0450 8D07           367   lab151: nop
0452 8D07           368   lab152: nop
0454 8D07           369   lab153: nop
0456 8D07           370   lab154: nop
0458 8D07           371   lab155: nop
045A 8D07           372   lab156: nop
045C 8D07           373   lab157: nop
045E 8D07           374   lab158: nop
0460 8D07           375   lab159: nop
0462 8D07           376   lab160: nop
0464 8D07           377   lab161: nop
0466 8D07           378   lab162: nop
0468 8D07           379   lab163: nop
046A 8D07           380   lab164: nop
046C 8D07           381   lab165: nop
046E 8D07           382   lab166: nop
0470 8D07           383   lab167: nop
0472 8D07           384   lab168: nop
0474 8D07           385   lab169: nop
0476 8D07           386   lab170: nop
0478 8D07           387   lab171: nop
047A 8D07           388   lab172: nop
047C 8D07           389   lab173: nop
047E 8D07           390   lab174: nop
0480 8D07           391   lab175: nop
0482 8D07           392   lab176: nop
0484 8D07           393   lab177: nop
0486 8D07           394   lab178: nop
0488 8D07           395   lab179: nop
048A 8D07           396   lab180: nop
048C 8D07           397   lab181: nop
048E 8D07           398   lab182: nop
0490 8D07           399   lab183: nop
0492 8D07           400   lab184: nop
0494 8D07           401   lab185: nop
0496 8D07           402   lab186: nop
0498 8D07           403   lab187: nop
049A 8D07           404   lab188: nop
049C 8D07           405   lab189: nop
049E 8D07           406   lab190: nop
04A0 8D07           407   lab191: nop
04A2 8D07           408   lab192: nop
04A4 8D07           409   lab193: nop
04A6 8D07           410   lab194: nop
04A8 8D07           411   lab195: nop
04AA 8D07           412   lab196: nop
04AC 8D07           413   lab197: nop
04AE 8D07           414   lab198: nop
04B0 8D07           415   lab199: nop
                    416 fwd:
04B2 9E08           417   ret
04B4                418 END tproc
                    419 END t

   0 errors
Assembly complete
