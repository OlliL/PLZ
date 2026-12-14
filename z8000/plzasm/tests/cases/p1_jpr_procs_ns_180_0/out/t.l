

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
0000                 12 pr0 PROCEDURE
                     13 ENTRY
0000 DEA1            14   callr q0_000
0002 5E0E  04BC'     15   jpr nz,q1_001
0006 5E07  0000'     16   jpr ult,pr2
000A 5E08  0000*     17   jpr xdat
000E 5E0E  02CC'     18   jpr nz,q0_004+4
0012 5E07  02CA'     19   jpr ult,q0_005
0016 5E08  04C6'     20   jpr q1_006
001A 5E0E  0000'     21   jpr nz,pr2
001E 5E07  0000*     22   jpr ult,xdat
0022 DEA7            23   callr q0_009+4
0024 5E0E  02D4'     24   jpr nz,q0_010
0028 5E07  04D0'     25   jpr ult,q1_011
002C 5E08  0000'     26   jpr pr2
0030 5E0E  0000*     27   jpr nz,xdat
0034 5E07  02E0'     28   jpr ult,q0_014+4
0038 5E08  02DE'     29   jpr q0_015
003C 5E0E  04DA'     30   jpr nz,q1_016
0040 5E07  0000'     31   jpr ult,pr2
0044 5F00  0000*     32   callr xdat
0048 5E0E  02EA'     33   jpr nz,q0_019+4
004C 5E07  02E8'     34   jpr ult,q0_020
0050 5E08  04BC'     35   jpr q1_001
0054 5E0E  0000'     36   jpr nz,pr2
0058 5E07  0000*     37   jpr ult,xdat
005C 5E08  02F4'     38   jpr q0_024+4
0060 5E0E  02F2'     39   jpr nz,q0_025
0064 5E07  04C6'     40   jpr ult,q1_006
0068 5F00  0000'     41   callr pr2
006C 5E0E  0000*     42   jpr nz,xdat
0070 5E07  02FE'     43   jpr ult,q0_029+4
0074 5E08  02FC'     44   jpr q0_030
0078 5E0E  04D0'     45   jpr nz,q1_011
007C 5E07  0000'     46   jpr ult,pr2
0080 5E08  0000*     47   jpr xdat
0084 5E0E  0308'     48   jpr nz,q0_034+4
0088 5E07  0306'     49   jpr ult,q0_035
008C 5F00  04DA'     50   callr q1_016
0090 5E0E  0000'     51   jpr nz,pr2
0094 5E07  0000*     52   jpr ult,xdat
0098 5E08  0312'     53   jpr q0_039+4
009C 5E0E  0310'     54   jpr nz,q0_040
00A0 5E07  04BC'     55   jpr ult,q1_001
00A4 5E08  0000'     56   jpr pr2
00A8 5E0E  0000*     57   jpr nz,xdat
00AC 5E07  031C'     58   jpr ult,q0_044+4
00B0 DECC            59   callr q0_045
00B2 5E0E  04C6'     60   jpr nz,q1_006
00B6 5E07  0000'     61   jpr ult,pr2
00BA 5E08  0000*     62   jpr xdat
00BE 5E0E  0326'     63   jpr nz,q0_049+4
00C2 5E07  0324'     64   jpr ult,q0_050
00C6 5E08  04D0'     65   jpr q1_011
00CA 5E0E  0000'     66   jpr nz,pr2
00CE 5E07  0000*     67   jpr ult,xdat
00D2 DED2            68   callr q0_054+4
00D4 5E0E  032E'     69   jpr nz,q0_055
00D8 5E07  04DA'     70   jpr ult,q1_016
00DC 5E08  0000'     71   jpr pr2
00E0 5E0E  0000*     72   jpr nz,xdat
00E4 5E07  033A'     73   jpr ult,q0_059+4
00E8 5E08  0338'     74   jpr q0_060
00EC 5E0E  04BC'     75   jpr nz,q1_001
00F0 5E07  0000'     76   jpr ult,pr2
00F4 5F00  0000*     77   callr xdat
00F8 5E0E  0344'     78   jpr nz,q0_064+4
00FC 5E07  0342'     79   jpr ult,q0_065
0100 5E08  04C6'     80   jpr q1_006
0104 5E0E  0000'     81   jpr nz,pr2
0108 5E07  0000*     82   jpr ult,xdat
010C 5E08  034E'     83   jpr q0_069+4
0110 5E0E  034C'     84   jpr nz,q0_070
0114 5E07  04D0'     85   jpr ult,q1_011
0118 5F00  0000'     86   callr pr2
011C 5E0E  0000*     87   jpr nz,xdat
0120 5E07  0358'     88   jpr ult,q0_074+4
0124 5E08  0356'     89   jpr q0_075
0128 5E0E  04DA'     90   jpr nz,q1_016
012C 5E07  0000'     91   jpr ult,pr2
0130 5E08  0000*     92   jpr xdat
0134 5E0E  0362'     93   jpr nz,q0_079+4
0138 5E07  0360'     94   jpr ult,q0_080
013C 5F00  04BC'     95   callr q1_001
0140 5E0E  0000'     96   jpr nz,pr2
0144 5E07  0000*     97   jpr ult,xdat
0148 5E08  036C'     98   jpr q0_084+4
014C 5E0E  036A'     99   jpr nz,q0_085
0150 5E07  04C6'    100   jpr ult,q1_006
0154 5E08  0000'    101   jpr pr2
0158 5E0E  0000*    102   jpr nz,xdat
015C 5E07  0376'    103   jpr ult,q0_089+4
0160 DEF7           104   callr q0_090
0162 5E0E  04D0'    105   jpr nz,q1_011
0166 5E07  0000'    106   jpr ult,pr2
016A 5E08  0000*    107   jpr xdat
016E 5E0E  0380'    108   jpr nz,q0_094+4
0172 5E07  037E'    109   jpr ult,q0_095
0176 5E08  04DA'    110   jpr q1_016
017A 5E0E  0000'    111   jpr nz,pr2
017E 5E07  0000*    112   jpr ult,xdat
0182 DEFD           113   callr q0_099+4
0184 5E0E  0388'    114   jpr nz,q0_100
0188 5E07  04BC'    115   jpr ult,q1_001
018C 5E08  0000'    116   jpr pr2
0190 5E0E  0000*    117   jpr nz,xdat
0194 5E07  0394'    118   jpr ult,q0_104+4
0198 5E08  0392'    119   jpr q0_105
019C 5E0E  04C6'    120   jpr nz,q1_006
01A0 5E07  0000'    121   jpr ult,pr2
01A4 5F00  0000*    122   callr xdat
01A8 5E0E  039E'    123   jpr nz,q0_109+4
01AC 5E07  039C'    124   jpr ult,q0_110
01B0 5E08  04D0'    125   jpr q1_011
01B4 5E0E  0000'    126   jpr nz,pr2
01B8 5E07  0000*    127   jpr ult,xdat
01BC 5E08  03A8'    128   jpr q0_114+4
01C0 5E0E  03A6'    129   jpr nz,q0_115
01C4 5E07  04DA'    130   jpr ult,q1_016
01C8 5F00  0000'    131   callr pr2
01CC 5E0E  0000*    132   jpr nz,xdat
01D0 5E07  03B2'    133   jpr ult,q0_119+4
01D4 5E08  03B0'    134   jpr q0_120
01D8 5E0E  04BC'    135   jpr nz,q1_001
01DC 5E07  0000'    136   jpr ult,pr2
01E0 5E08  0000*    137   jpr xdat
01E4 5E0E  03BC'    138   jpr nz,q0_124+4
01E8 5E07  03BA'    139   jpr ult,q0_125
01EC 5F00  04C6'    140   callr q1_006
01F0 5E0E  0000'    141   jpr nz,pr2
01F4 5E07  0000*    142   jpr ult,xdat
01F8 5E08  03C6'    143   jpr q0_129+4
01FC 5E0E  03C4'    144   jpr nz,q0_130
0200 5E07  04D0'    145   jpr ult,q1_011
0204 5E08  0000'    146   jpr pr2
0208 5E0E  0000*    147   jpr nz,xdat
020C 5E07  03D0'    148   jpr ult,q0_134+4
0210 DF22           149   callr q0_135
0212 5E0E  04DA'    150   jpr nz,q1_016
0216 5E07  0000'    151   jpr ult,pr2
021A 5E08  0000*    152   jpr xdat
021E 5E0E  03DA'    153   jpr nz,q0_139+4
0222 5E07  03D8'    154   jpr ult,q0_140
0226 5E08  04BC'    155   jpr q1_001
022A 5E0E  0000'    156   jpr nz,pr2
022E 5E07  0000*    157   jpr ult,xdat
0232 DF28           158   callr q0_144+4
0234 5E0E  03E2'    159   jpr nz,q0_145
0238 5E07  04C6'    160   jpr ult,q1_006
023C 5E08  0000'    161   jpr pr2
0240 5E0E  0000*    162   jpr nz,xdat
0244 5E07  03EE'    163   jpr ult,q0_149+4
0248 5E08  03EC'    164   jpr q0_150
024C 5E0E  04D0'    165   jpr nz,q1_011
0250 5E07  0000'    166   jpr ult,pr2
0254 5F00  0000*    167   callr xdat
0258 5E0E  03F8'    168   jpr nz,q0_154+4
025C 5E07  03F6'    169   jpr ult,q0_155
0260 5E08  04DA'    170   jpr q1_016
0264 5E0E  0000'    171   jpr nz,pr2
0268 5E07  0000*    172   jpr ult,xdat
026C 5E08  0402'    173   jpr q0_159+4
0270 5E0E  0400'    174   jpr nz,q0_160
0274 5E07  04BC'    175   jpr ult,q1_001
0278 5F00  0000'    176   callr pr2
027C 5E0E  0000*    177   jpr nz,xdat
0280 5E07  040C'    178   jpr ult,q0_164+4
0284 5E08  040A'    179   jpr q0_165
0288 5E0E  04C6'    180   jpr nz,q1_006
028C 5E07  0000'    181   jpr ult,pr2
0290 5E08  0000*    182   jpr xdat
0294 5E0E  0416'    183   jpr nz,q0_169+4
0298 5E07  0414'    184   jpr ult,q0_170
029C 5F00  04D0'    185   callr q1_011
02A0 5E0E  0000'    186   jpr nz,pr2
02A4 5E07  0000*    187   jpr ult,xdat
02A8 5E08  0420'    188   jpr q0_174+4
02AC 5E0E  041E'    189   jpr nz,q0_175
02B0 5E07  04DA'    190   jpr ult,q1_016
02B4 5E08  0000'    191   jpr pr2
02B8 5E0E  0000*    192   jpr nz,xdat
02BC 5E07  042A'    193   jpr ult,q0_179+4
02C0 8D07           194   q0_000: nop
02C2 8D07           195   q0_001: nop
02C4 8D07           196   q0_002: nop
02C6 8D07           197   q0_003: nop
02C8 8D07           198   q0_004: nop
02CA 8D07           199   q0_005: nop
02CC 8D07           200   q0_006: nop
02CE 8D07           201   q0_007: nop
02D0 8D07           202   q0_008: nop
02D2 8D07           203   q0_009: nop
02D4 8D07           204   q0_010: nop
02D6 8D07           205   q0_011: nop
02D8 8D07           206   q0_012: nop
02DA 8D07           207   q0_013: nop
02DC 8D07           208   q0_014: nop
02DE 8D07           209   q0_015: nop
02E0 8D07           210   q0_016: nop
02E2 8D07           211   q0_017: nop
02E4 8D07           212   q0_018: nop
02E6 8D07           213   q0_019: nop
02E8 8D07           214   q0_020: nop
02EA 8D07           215   q0_021: nop
02EC 8D07           216   q0_022: nop
02EE 8D07           217   q0_023: nop
02F0 8D07           218   q0_024: nop
02F2 8D07           219   q0_025: nop
02F4 8D07           220   q0_026: nop
02F6 8D07           221   q0_027: nop
02F8 8D07           222   q0_028: nop
02FA 8D07           223   q0_029: nop
02FC 8D07           224   q0_030: nop
02FE 8D07           225   q0_031: nop
0300 8D07           226   q0_032: nop
0302 8D07           227   q0_033: nop
0304 8D07           228   q0_034: nop
0306 8D07           229   q0_035: nop
0308 8D07           230   q0_036: nop
030A 8D07           231   q0_037: nop
030C 8D07           232   q0_038: nop
030E 8D07           233   q0_039: nop
0310 8D07           234   q0_040: nop
0312 8D07           235   q0_041: nop
0314 8D07           236   q0_042: nop
0316 8D07           237   q0_043: nop
0318 8D07           238   q0_044: nop
031A 8D07           239   q0_045: nop
031C 8D07           240   q0_046: nop
031E 8D07           241   q0_047: nop
0320 8D07           242   q0_048: nop
0322 8D07           243   q0_049: nop
0324 8D07           244   q0_050: nop
0326 8D07           245   q0_051: nop
0328 8D07           246   q0_052: nop
032A 8D07           247   q0_053: nop
032C 8D07           248   q0_054: nop
032E 8D07           249   q0_055: nop
0330 8D07           250   q0_056: nop
0332 8D07           251   q0_057: nop
0334 8D07           252   q0_058: nop
0336 8D07           253   q0_059: nop
0338 8D07           254   q0_060: nop
033A 8D07           255   q0_061: nop
033C 8D07           256   q0_062: nop
033E 8D07           257   q0_063: nop
0340 8D07           258   q0_064: nop
0342 8D07           259   q0_065: nop
0344 8D07           260   q0_066: nop
0346 8D07           261   q0_067: nop
0348 8D07           262   q0_068: nop
034A 8D07           263   q0_069: nop
034C 8D07           264   q0_070: nop
034E 8D07           265   q0_071: nop
0350 8D07           266   q0_072: nop
0352 8D07           267   q0_073: nop
0354 8D07           268   q0_074: nop
0356 8D07           269   q0_075: nop
0358 8D07           270   q0_076: nop
035A 8D07           271   q0_077: nop
035C 8D07           272   q0_078: nop
035E 8D07           273   q0_079: nop
0360 8D07           274   q0_080: nop
0362 8D07           275   q0_081: nop
0364 8D07           276   q0_082: nop
0366 8D07           277   q0_083: nop
0368 8D07           278   q0_084: nop
036A 8D07           279   q0_085: nop
036C 8D07           280   q0_086: nop
036E 8D07           281   q0_087: nop
0370 8D07           282   q0_088: nop
0372 8D07           283   q0_089: nop
0374 8D07           284   q0_090: nop
0376 8D07           285   q0_091: nop
0378 8D07           286   q0_092: nop
037A 8D07           287   q0_093: nop
037C 8D07           288   q0_094: nop
037E 8D07           289   q0_095: nop
0380 8D07           290   q0_096: nop
0382 8D07           291   q0_097: nop
0384 8D07           292   q0_098: nop
0386 8D07           293   q0_099: nop
0388 8D07           294   q0_100: nop
038A 8D07           295   q0_101: nop
038C 8D07           296   q0_102: nop
038E 8D07           297   q0_103: nop
0390 8D07           298   q0_104: nop
0392 8D07           299   q0_105: nop
0394 8D07           300   q0_106: nop
0396 8D07           301   q0_107: nop
0398 8D07           302   q0_108: nop
039A 8D07           303   q0_109: nop
039C 8D07           304   q0_110: nop
039E 8D07           305   q0_111: nop
03A0 8D07           306   q0_112: nop
03A2 8D07           307   q0_113: nop
03A4 8D07           308   q0_114: nop
03A6 8D07           309   q0_115: nop
03A8 8D07           310   q0_116: nop
03AA 8D07           311   q0_117: nop
03AC 8D07           312   q0_118: nop
03AE 8D07           313   q0_119: nop
03B0 8D07           314   q0_120: nop
03B2 8D07           315   q0_121: nop
03B4 8D07           316   q0_122: nop
03B6 8D07           317   q0_123: nop
03B8 8D07           318   q0_124: nop
03BA 8D07           319   q0_125: nop
03BC 8D07           320   q0_126: nop
03BE 8D07           321   q0_127: nop
03C0 8D07           322   q0_128: nop
03C2 8D07           323   q0_129: nop
03C4 8D07           324   q0_130: nop
03C6 8D07           325   q0_131: nop
03C8 8D07           326   q0_132: nop
03CA 8D07           327   q0_133: nop
03CC 8D07           328   q0_134: nop
03CE 8D07           329   q0_135: nop
03D0 8D07           330   q0_136: nop
03D2 8D07           331   q0_137: nop
03D4 8D07           332   q0_138: nop
03D6 8D07           333   q0_139: nop
03D8 8D07           334   q0_140: nop
03DA 8D07           335   q0_141: nop
03DC 8D07           336   q0_142: nop
03DE 8D07           337   q0_143: nop
03E0 8D07           338   q0_144: nop
03E2 8D07           339   q0_145: nop
03E4 8D07           340   q0_146: nop
03E6 8D07           341   q0_147: nop
03E8 8D07           342   q0_148: nop
03EA 8D07           343   q0_149: nop
03EC 8D07           344   q0_150: nop
03EE 8D07           345   q0_151: nop
03F0 8D07           346   q0_152: nop
03F2 8D07           347   q0_153: nop
03F4 8D07           348   q0_154: nop
03F6 8D07           349   q0_155: nop
03F8 8D07           350   q0_156: nop
03FA 8D07           351   q0_157: nop
03FC 8D07           352   q0_158: nop
03FE 8D07           353   q0_159: nop
0400 8D07           354   q0_160: nop
0402 8D07           355   q0_161: nop
0404 8D07           356   q0_162: nop
0406 8D07           357   q0_163: nop
0408 8D07           358   q0_164: nop
040A 8D07           359   q0_165: nop
040C 8D07           360   q0_166: nop
040E 8D07           361   q0_167: nop
0410 8D07           362   q0_168: nop
0412 8D07           363   q0_169: nop
0414 8D07           364   q0_170: nop
0416 8D07           365   q0_171: nop
0418 8D07           366   q0_172: nop
041A 8D07           367   q0_173: nop
041C 8D07           368   q0_174: nop
041E 8D07           369   q0_175: nop
0420 8D07           370   q0_176: nop
0422 8D07           371   q0_177: nop
0424 8D07           372   q0_178: nop
0426 8D07           373   q0_179: nop
0428 9E08           374   ret
042A                375 END pr0
042A                376 pr1 PROCEDURE
                    377 ENTRY
042A DFB9           378   callr q1_000
042C 5E0E  0092'    379   jpr nz,q2_001
0430 5E07  0000'    380   jpr ult,pr3
0434 5E08  0000*    381   jpr xdat
0438 EE46           382   jpr nz,q1_004+4
043A E744           383   jpr ult,q1_005
043C 5E08  009C'    384   jpr q2_006
0440 5E0E  0000'    385   jpr nz,pr3
0444 5E07  0000*    386   jpr ult,xdat
0448 DFBD           387   callr q1_009+4
044A EE41           388   jpr nz,q1_010
044C 5E07  00A6'    389   jpr ult,q2_011
0450 5E08  0000'    390   jpr pr3
0454 5E0E  0000*    391   jpr nz,xdat
0458 E740           392   jpr ult,q1_014+4
045A E83E           393   jpr q1_015
045C 5E0E  00B0'    394   jpr nz,q2_016
0460 5E07  0000'    395   jpr ult,pr3
0464 5F00  0000*    396   callr xdat
0468 EE3D           397   jpr nz,q1_019+4
046A E73B           398   jpr ult,q1_020
046C 5E08  0092'    399   jpr q2_001
0470 5E0E  0000'    400   jpr nz,pr3
0474 5E07  0000*    401   jpr ult,xdat
0478 E83A           402   jpr q1_024+4
047A EE38           403   jpr nz,q1_025
047C 5E07  009C'    404   jpr ult,q2_006
0480 5F00  0000'    405   callr pr3
0484 5E0E  0000*    406   jpr nz,xdat
0488 E737           407   jpr ult,q1_029+4
048A E835           408   jpr q1_030
048C 5E0E  00A6'    409   jpr nz,q2_011
0490 5E07  0000'    410   jpr ult,pr3
0494 5E08  0000*    411   jpr xdat
0498 EE34           412   jpr nz,q1_034+4
049A E732           413   jpr ult,q1_035
049C 5F00  00B0'    414   callr q2_016
04A0 5E0E  0000'    415   jpr nz,pr3
04A4 5E07  0000*    416   jpr ult,xdat
04A8 E831           417   jpr q1_039+4
04AA EE2F           418   jpr nz,q1_040
04AC 5E07  0092'    419   jpr ult,q2_001
04B0 5E08  0000'    420   jpr pr3
04B4 5E0E  0000*    421   jpr nz,xdat
04B8 E72E           422   jpr ult,q1_044+4
04BA 8D07           423   q1_000: nop
04BC 8D07           424   q1_001: nop
04BE 8D07           425   q1_002: nop
04C0 8D07           426   q1_003: nop
04C2 8D07           427   q1_004: nop
04C4 8D07           428   q1_005: nop
04C6 8D07           429   q1_006: nop
04C8 8D07           430   q1_007: nop
04CA 8D07           431   q1_008: nop
04CC 8D07           432   q1_009: nop
04CE 8D07           433   q1_010: nop
04D0 8D07           434   q1_011: nop
04D2 8D07           435   q1_012: nop
04D4 8D07           436   q1_013: nop
04D6 8D07           437   q1_014: nop
04D8 8D07           438   q1_015: nop
04DA 8D07           439   q1_016: nop
04DC 8D07           440   q1_017: nop
04DE 8D07           441   q1_018: nop
04E0 8D07           442   q1_019: nop
04E2 8D07           443   q1_020: nop
04E4 8D07           444   q1_021: nop
04E6 8D07           445   q1_022: nop
04E8 8D07           446   q1_023: nop
04EA 8D07           447   q1_024: nop
04EC 8D07           448   q1_025: nop
04EE 8D07           449   q1_026: nop
04F0 8D07           450   q1_027: nop
04F2 8D07           451   q1_028: nop
04F4 8D07           452   q1_029: nop
04F6 8D07           453   q1_030: nop
04F8 8D07           454   q1_031: nop
04FA 8D07           455   q1_032: nop
04FC 8D07           456   q1_033: nop
04FE 8D07           457   q1_034: nop
0500 8D07           458   q1_035: nop
0502 8D07           459   q1_036: nop
0504 8D07           460   q1_037: nop
0506 8D07           461   q1_038: nop
0508 8D07           462   q1_039: nop
050A 8D07           463   q1_040: nop
050C 8D07           464   q1_041: nop
050E 8D07           465   q1_042: nop
0510 8D07           466   q1_043: nop
0512 8D07           467   q1_044: nop
0514 8D07           468   q1_045: nop
0516 8D07           469   q1_046: nop
0518 8D07           470   q1_047: nop
051A 8D07           471   q1_048: nop
051C 8D07           472   q1_049: nop
051E 8D07           473   q1_050: nop
0520 8D07           474   q1_051: nop
0522 8D07           475   q1_052: nop
0524 8D07           476   q1_053: nop
0526 8D07           477   q1_054: nop
0528 8D07           478   q1_055: nop
052A 8D07           479   q1_056: nop
052C 8D07           480   q1_057: nop
052E 8D07           481   q1_058: nop
0530 8D07           482   q1_059: nop
0532 8D07           483   q1_060: nop
0534 8D07           484   q1_061: nop
0536 8D07           485   q1_062: nop
0538 8D07           486   q1_063: nop
053A 8D07           487   q1_064: nop
053C 8D07           488   q1_065: nop
053E 8D07           489   q1_066: nop
0540 8D07           490   q1_067: nop
0542 8D07           491   q1_068: nop
0544 8D07           492   q1_069: nop
0546 8D07           493   q1_070: nop
0548 8D07           494   q1_071: nop
054A 8D07           495   q1_072: nop
054C 8D07           496   q1_073: nop
054E 8D07           497   q1_074: nop
0550 8D07           498   q1_075: nop
0552 8D07           499   q1_076: nop
0554 8D07           500   q1_077: nop
0556 8D07           501   q1_078: nop
0558 8D07           502   q1_079: nop
055A 8D07           503   q1_080: nop
055C 8D07           504   q1_081: nop
055E 8D07           505   q1_082: nop
0560 8D07           506   q1_083: nop
0562 8D07           507   q1_084: nop
0564 8D07           508   q1_085: nop
0566 8D07           509   q1_086: nop
0568 8D07           510   q1_087: nop
056A 8D07           511   q1_088: nop
056C 8D07           512   q1_089: nop
056E 8D07           513   q1_090: nop
0570 8D07           514   q1_091: nop
0572 8D07           515   q1_092: nop
0574 8D07           516   q1_093: nop
0576 8D07           517   q1_094: nop
0578 8D07           518   q1_095: nop
057A 8D07           519   q1_096: nop
057C 8D07           520   q1_097: nop
057E 8D07           521   q1_098: nop
0580 8D07           522   q1_099: nop
0582 8D07           523   q1_100: nop
0584 8D07           524   q1_101: nop
0586 8D07           525   q1_102: nop
0588 8D07           526   q1_103: nop
058A 8D07           527   q1_104: nop
058C 8D07           528   q1_105: nop
058E 8D07           529   q1_106: nop
0590 8D07           530   q1_107: nop
0592 8D07           531   q1_108: nop
0594 8D07           532   q1_109: nop
0596 8D07           533   q1_110: nop
0598 8D07           534   q1_111: nop
059A 8D07           535   q1_112: nop
059C 8D07           536   q1_113: nop
059E 8D07           537   q1_114: nop
05A0 8D07           538   q1_115: nop
05A2 8D07           539   q1_116: nop
05A4 8D07           540   q1_117: nop
05A6 8D07           541   q1_118: nop
05A8 8D07           542   q1_119: nop
05AA 8D07           543   q1_120: nop
05AC 8D07           544   q1_121: nop
05AE 8D07           545   q1_122: nop
05B0 8D07           546   q1_123: nop
05B2 8D07           547   q1_124: nop
05B4 8D07           548   q1_125: nop
05B6 8D07           549   q1_126: nop
05B8 8D07           550   q1_127: nop
05BA 8D07           551   q1_128: nop
05BC 8D07           552   q1_129: nop
05BE 8D07           553   q1_130: nop
05C0 8D07           554   q1_131: nop
05C2 8D07           555   q1_132: nop
05C4 8D07           556   q1_133: nop
05C6 8D07           557   q1_134: nop
05C8 8D07           558   q1_135: nop
05CA 8D07           559   q1_136: nop
05CC 8D07           560   q1_137: nop
05CE 8D07           561   q1_138: nop
05D0 8D07           562   q1_139: nop
05D2 8D07           563   q1_140: nop
05D4 8D07           564   q1_141: nop
05D6 8D07           565   q1_142: nop
05D8 8D07           566   q1_143: nop
05DA 8D07           567   q1_144: nop
05DC 8D07           568   q1_145: nop
05DE 8D07           569   q1_146: nop
05E0 8D07           570   q1_147: nop
05E2 8D07           571   q1_148: nop
05E4 8D07           572   q1_149: nop
05E6 8D07           573   q1_150: nop
05E8 8D07           574   q1_151: nop
05EA 8D07           575   q1_152: nop
05EC 8D07           576   q1_153: nop
05EE 8D07           577   q1_154: nop
05F0 8D07           578   q1_155: nop
05F2 8D07           579   q1_156: nop
05F4 8D07           580   q1_157: nop
05F6 8D07           581   q1_158: nop
05F8 8D07           582   q1_159: nop
05FA 8D07           583   q1_160: nop
05FC 8D07           584   q1_161: nop
05FE 8D07           585   q1_162: nop
0600 8D07           586   q1_163: nop
0602 8D07           587   q1_164: nop
0604 8D07           588   q1_165: nop
0606 8D07           589   q1_166: nop
0608 8D07           590   q1_167: nop
060A 8D07           591   q1_168: nop
060C 8D07           592   q1_169: nop
060E 8D07           593   q1_170: nop
0610 8D07           594   q1_171: nop
0612 8D07           595   q1_172: nop
0614 8D07           596   q1_173: nop
0616 8D07           597   q1_174: nop
0618 8D07           598   q1_175: nop
061A 8D07           599   q1_176: nop
061C 8D07           600   q1_177: nop
061E 8D07           601   q1_178: nop
0620 8D07           602   q1_179: nop
0622 9E08           603   ret
0624                604 END pr1
                    605 $SECTION sec0
0000                606 pr2 PROCEDURE
                    607 ENTRY
0000 DFB9           608   callr q2_000
0002 5E0E  0092'    609   jpr nz,q3_001
0006 5E07  0000'    610   jpr ult,pr0
000A 5E08  0000*    611   jpr xdat
000E EE46           612   jpr nz,q2_004+4
0010 E744           613   jpr ult,q2_005
0012 5E08  009C'    614   jpr q3_006
0016 5E0E  0000'    615   jpr nz,pr0
001A 5E07  0000*    616   jpr ult,xdat
001E DFBD           617   callr q2_009+4
0020 EE41           618   jpr nz,q2_010
0022 5E07  00A6'    619   jpr ult,q3_011
0026 5E08  0000'    620   jpr pr0
002A 5E0E  0000*    621   jpr nz,xdat
002E E740           622   jpr ult,q2_014+4
0030 E83E           623   jpr q2_015
0032 5E0E  00B0'    624   jpr nz,q3_016
0036 5E07  0000'    625   jpr ult,pr0
003A 5F00  0000*    626   callr xdat
003E EE3D           627   jpr nz,q2_019+4
0040 E73B           628   jpr ult,q2_020
0042 5E08  0092'    629   jpr q3_001
0046 5E0E  0000'    630   jpr nz,pr0
004A 5E07  0000*    631   jpr ult,xdat
004E E83A           632   jpr q2_024+4
0050 EE38           633   jpr nz,q2_025
0052 5E07  009C'    634   jpr ult,q3_006
0056 5F00  0000'    635   callr pr0
005A 5E0E  0000*    636   jpr nz,xdat
005E E737           637   jpr ult,q2_029+4
0060 E835           638   jpr q2_030
0062 5E0E  00A6'    639   jpr nz,q3_011
0066 5E07  0000'    640   jpr ult,pr0
006A 5E08  0000*    641   jpr xdat
006E EE34           642   jpr nz,q2_034+4
0070 E732           643   jpr ult,q2_035
0072 5F00  00B0'    644   callr q3_016
0076 5E0E  0000'    645   jpr nz,pr0
007A 5E07  0000*    646   jpr ult,xdat
007E E831           647   jpr q2_039+4
0080 EE2F           648   jpr nz,q2_040
0082 5E07  0092'    649   jpr ult,q3_001
0086 5E08  0000'    650   jpr pr0
008A 5E0E  0000*    651   jpr nz,xdat
008E E72E           652   jpr ult,q2_044+4
0090 8D07           653   q2_000: nop
0092 8D07           654   q2_001: nop
0094 8D07           655   q2_002: nop
0096 8D07           656   q2_003: nop
0098 8D07           657   q2_004: nop
009A 8D07           658   q2_005: nop
009C 8D07           659   q2_006: nop
009E 8D07           660   q2_007: nop
00A0 8D07           661   q2_008: nop
00A2 8D07           662   q2_009: nop
00A4 8D07           663   q2_010: nop
00A6 8D07           664   q2_011: nop
00A8 8D07           665   q2_012: nop
00AA 8D07           666   q2_013: nop
00AC 8D07           667   q2_014: nop
00AE 8D07           668   q2_015: nop
00B0 8D07           669   q2_016: nop
00B2 8D07           670   q2_017: nop
00B4 8D07           671   q2_018: nop
00B6 8D07           672   q2_019: nop
00B8 8D07           673   q2_020: nop
00BA 8D07           674   q2_021: nop
00BC 8D07           675   q2_022: nop
00BE 8D07           676   q2_023: nop
00C0 8D07           677   q2_024: nop
00C2 8D07           678   q2_025: nop
00C4 8D07           679   q2_026: nop
00C6 8D07           680   q2_027: nop
00C8 8D07           681   q2_028: nop
00CA 8D07           682   q2_029: nop
00CC 8D07           683   q2_030: nop
00CE 8D07           684   q2_031: nop
00D0 8D07           685   q2_032: nop
00D2 8D07           686   q2_033: nop
00D4 8D07           687   q2_034: nop
00D6 8D07           688   q2_035: nop
00D8 8D07           689   q2_036: nop
00DA 8D07           690   q2_037: nop
00DC 8D07           691   q2_038: nop
00DE 8D07           692   q2_039: nop
00E0 8D07           693   q2_040: nop
00E2 8D07           694   q2_041: nop
00E4 8D07           695   q2_042: nop
00E6 8D07           696   q2_043: nop
00E8 8D07           697   q2_044: nop
00EA 8D07           698   q2_045: nop
00EC 8D07           699   q2_046: nop
00EE 8D07           700   q2_047: nop
00F0 8D07           701   q2_048: nop
00F2 8D07           702   q2_049: nop
00F4 8D07           703   q2_050: nop
00F6 8D07           704   q2_051: nop
00F8 8D07           705   q2_052: nop
00FA 8D07           706   q2_053: nop
00FC 8D07           707   q2_054: nop
00FE 8D07           708   q2_055: nop
0100 8D07           709   q2_056: nop
0102 8D07           710   q2_057: nop
0104 8D07           711   q2_058: nop
0106 8D07           712   q2_059: nop
0108 8D07           713   q2_060: nop
010A 8D07           714   q2_061: nop
010C 8D07           715   q2_062: nop
010E 8D07           716   q2_063: nop
0110 8D07           717   q2_064: nop
0112 8D07           718   q2_065: nop
0114 8D07           719   q2_066: nop
0116 8D07           720   q2_067: nop
0118 8D07           721   q2_068: nop
011A 8D07           722   q2_069: nop
011C 8D07           723   q2_070: nop
011E 8D07           724   q2_071: nop
0120 8D07           725   q2_072: nop
0122 8D07           726   q2_073: nop
0124 8D07           727   q2_074: nop
0126 8D07           728   q2_075: nop
0128 8D07           729   q2_076: nop
012A 8D07           730   q2_077: nop
012C 8D07           731   q2_078: nop
012E 8D07           732   q2_079: nop
0130 8D07           733   q2_080: nop
0132 8D07           734   q2_081: nop
0134 8D07           735   q2_082: nop
0136 8D07           736   q2_083: nop
0138 8D07           737   q2_084: nop
013A 8D07           738   q2_085: nop
013C 8D07           739   q2_086: nop
013E 8D07           740   q2_087: nop
0140 8D07           741   q2_088: nop
0142 8D07           742   q2_089: nop
0144 8D07           743   q2_090: nop
0146 8D07           744   q2_091: nop
0148 8D07           745   q2_092: nop
014A 8D07           746   q2_093: nop
014C 8D07           747   q2_094: nop
014E 8D07           748   q2_095: nop
0150 8D07           749   q2_096: nop
0152 8D07           750   q2_097: nop
0154 8D07           751   q2_098: nop
0156 8D07           752   q2_099: nop
0158 8D07           753   q2_100: nop
015A 8D07           754   q2_101: nop
015C 8D07           755   q2_102: nop
015E 8D07           756   q2_103: nop
0160 8D07           757   q2_104: nop
0162 8D07           758   q2_105: nop
0164 8D07           759   q2_106: nop
0166 8D07           760   q2_107: nop
0168 8D07           761   q2_108: nop
016A 8D07           762   q2_109: nop
016C 8D07           763   q2_110: nop
016E 8D07           764   q2_111: nop
0170 8D07           765   q2_112: nop
0172 8D07           766   q2_113: nop
0174 8D07           767   q2_114: nop
0176 8D07           768   q2_115: nop
0178 8D07           769   q2_116: nop
017A 8D07           770   q2_117: nop
017C 8D07           771   q2_118: nop
017E 8D07           772   q2_119: nop
0180 8D07           773   q2_120: nop
0182 8D07           774   q2_121: nop
0184 8D07           775   q2_122: nop
0186 8D07           776   q2_123: nop
0188 8D07           777   q2_124: nop
018A 8D07           778   q2_125: nop
018C 8D07           779   q2_126: nop
018E 8D07           780   q2_127: nop
0190 8D07           781   q2_128: nop
0192 8D07           782   q2_129: nop
0194 8D07           783   q2_130: nop
0196 8D07           784   q2_131: nop
0198 8D07           785   q2_132: nop
019A 8D07           786   q2_133: nop
019C 8D07           787   q2_134: nop
019E 8D07           788   q2_135: nop
01A0 8D07           789   q2_136: nop
01A2 8D07           790   q2_137: nop
01A4 8D07           791   q2_138: nop
01A6 8D07           792   q2_139: nop
01A8 8D07           793   q2_140: nop
01AA 8D07           794   q2_141: nop
01AC 8D07           795   q2_142: nop
01AE 8D07           796   q2_143: nop
01B0 8D07           797   q2_144: nop
01B2 8D07           798   q2_145: nop
01B4 8D07           799   q2_146: nop
01B6 8D07           800   q2_147: nop
01B8 8D07           801   q2_148: nop
01BA 8D07           802   q2_149: nop
01BC 8D07           803   q2_150: nop
01BE 8D07           804   q2_151: nop
01C0 8D07           805   q2_152: nop
01C2 8D07           806   q2_153: nop
01C4 8D07           807   q2_154: nop
01C6 8D07           808   q2_155: nop
01C8 8D07           809   q2_156: nop
01CA 8D07           810   q2_157: nop
01CC 8D07           811   q2_158: nop
01CE 8D07           812   q2_159: nop
01D0 8D07           813   q2_160: nop
01D2 8D07           814   q2_161: nop
01D4 8D07           815   q2_162: nop
01D6 8D07           816   q2_163: nop
01D8 8D07           817   q2_164: nop
01DA 8D07           818   q2_165: nop
01DC 8D07           819   q2_166: nop
01DE 8D07           820   q2_167: nop
01E0 8D07           821   q2_168: nop
01E2 8D07           822   q2_169: nop
01E4 8D07           823   q2_170: nop
01E6 8D07           824   q2_171: nop
01E8 8D07           825   q2_172: nop
01EA 8D07           826   q2_173: nop
01EC 8D07           827   q2_174: nop
01EE 8D07           828   q2_175: nop
01F0 8D07           829   q2_176: nop
01F2 8D07           830   q2_177: nop
01F4 8D07           831   q2_178: nop
01F6 8D07           832   q2_179: nop
01F8 9E08           833   ret
01FA                834 END pr2
                    835 $SECTION sec1
0000                836 pr3 PROCEDURE
                    837 ENTRY
0000 DFB9           838   callr q3_000
0002 5E0E  02C2'    839   jpr nz,q0_001
0006 5E07  042A'    840   jpr ult,pr1
000A 5E08  0000*    841   jpr xdat
000E EE46           842   jpr nz,q3_004+4
0010 E744           843   jpr ult,q3_005
0012 5E08  02CC'    844   jpr q0_006
0016 5E0E  042A'    845   jpr nz,pr1
001A 5E07  0000*    846   jpr ult,xdat
001E DFBD           847   callr q3_009+4
0020 EE41           848   jpr nz,q3_010
0022 5E07  02D6'    849   jpr ult,q0_011
0026 5E08  042A'    850   jpr pr1
002A 5E0E  0000*    851   jpr nz,xdat
002E E740           852   jpr ult,q3_014+4
0030 E83E           853   jpr q3_015
0032 5E0E  02E0'    854   jpr nz,q0_016
0036 5E07  042A'    855   jpr ult,pr1
003A 5F00  0000*    856   callr xdat
003E EE3D           857   jpr nz,q3_019+4
0040 E73B           858   jpr ult,q3_020
0042 5E08  02C2'    859   jpr q0_001
0046 5E0E  042A'    860   jpr nz,pr1
004A 5E07  0000*    861   jpr ult,xdat
004E E83A           862   jpr q3_024+4
0050 EE38           863   jpr nz,q3_025
0052 5E07  02CC'    864   jpr ult,q0_006
0056 5F00  042A'    865   callr pr1
005A 5E0E  0000*    866   jpr nz,xdat
005E E737           867   jpr ult,q3_029+4
0060 E835           868   jpr q3_030
0062 5E0E  02D6'    869   jpr nz,q0_011
0066 5E07  042A'    870   jpr ult,pr1
006A 5E08  0000*    871   jpr xdat
006E EE34           872   jpr nz,q3_034+4
0070 E732           873   jpr ult,q3_035
0072 5F00  02E0'    874   callr q0_016
0076 5E0E  042A'    875   jpr nz,pr1
007A 5E07  0000*    876   jpr ult,xdat
007E E831           877   jpr q3_039+4
0080 EE2F           878   jpr nz,q3_040
0082 5E07  02C2'    879   jpr ult,q0_001
0086 5E08  042A'    880   jpr pr1
008A 5E0E  0000*    881   jpr nz,xdat
008E E72E           882   jpr ult,q3_044+4
0090 8D07           883   q3_000: nop
0092 8D07           884   q3_001: nop
0094 8D07           885   q3_002: nop
0096 8D07           886   q3_003: nop
0098 8D07           887   q3_004: nop
009A 8D07           888   q3_005: nop
009C 8D07           889   q3_006: nop
009E 8D07           890   q3_007: nop
00A0 8D07           891   q3_008: nop
00A2 8D07           892   q3_009: nop
00A4 8D07           893   q3_010: nop
00A6 8D07           894   q3_011: nop
00A8 8D07           895   q3_012: nop
00AA 8D07           896   q3_013: nop
00AC 8D07           897   q3_014: nop
00AE 8D07           898   q3_015: nop
00B0 8D07           899   q3_016: nop
00B2 8D07           900   q3_017: nop
00B4 8D07           901   q3_018: nop
00B6 8D07           902   q3_019: nop
00B8 8D07           903   q3_020: nop
00BA 8D07           904   q3_021: nop
00BC 8D07           905   q3_022: nop
00BE 8D07           906   q3_023: nop
00C0 8D07           907   q3_024: nop
00C2 8D07           908   q3_025: nop
00C4 8D07           909   q3_026: nop
00C6 8D07           910   q3_027: nop
00C8 8D07           911   q3_028: nop
00CA 8D07           912   q3_029: nop
00CC 8D07           913   q3_030: nop
00CE 8D07           914   q3_031: nop
00D0 8D07           915   q3_032: nop
00D2 8D07           916   q3_033: nop
00D4 8D07           917   q3_034: nop
00D6 8D07           918   q3_035: nop
00D8 8D07           919   q3_036: nop
00DA 8D07           920   q3_037: nop
00DC 8D07           921   q3_038: nop
00DE 8D07           922   q3_039: nop
00E0 8D07           923   q3_040: nop
00E2 8D07           924   q3_041: nop
00E4 8D07           925   q3_042: nop
00E6 8D07           926   q3_043: nop
00E8 8D07           927   q3_044: nop
00EA 8D07           928   q3_045: nop
00EC 8D07           929   q3_046: nop
00EE 8D07           930   q3_047: nop
00F0 8D07           931   q3_048: nop
00F2 8D07           932   q3_049: nop
00F4 8D07           933   q3_050: nop
00F6 8D07           934   q3_051: nop
00F8 8D07           935   q3_052: nop
00FA 8D07           936   q3_053: nop
00FC 8D07           937   q3_054: nop
00FE 8D07           938   q3_055: nop
0100 8D07           939   q3_056: nop
0102 8D07           940   q3_057: nop
0104 8D07           941   q3_058: nop
0106 8D07           942   q3_059: nop
0108 8D07           943   q3_060: nop
010A 8D07           944   q3_061: nop
010C 8D07           945   q3_062: nop
010E 8D07           946   q3_063: nop
0110 8D07           947   q3_064: nop
0112 8D07           948   q3_065: nop
0114 8D07           949   q3_066: nop
0116 8D07           950   q3_067: nop
0118 8D07           951   q3_068: nop
011A 8D07           952   q3_069: nop
011C 8D07           953   q3_070: nop
011E 8D07           954   q3_071: nop
0120 8D07           955   q3_072: nop
0122 8D07           956   q3_073: nop
0124 8D07           957   q3_074: nop
0126 8D07           958   q3_075: nop
0128 8D07           959   q3_076: nop
012A 8D07           960   q3_077: nop
012C 8D07           961   q3_078: nop
012E 8D07           962   q3_079: nop
0130 8D07           963   q3_080: nop
0132 8D07           964   q3_081: nop
0134 8D07           965   q3_082: nop
0136 8D07           966   q3_083: nop
0138 8D07           967   q3_084: nop
013A 8D07           968   q3_085: nop
013C 8D07           969   q3_086: nop
013E 8D07           970   q3_087: nop
0140 8D07           971   q3_088: nop
0142 8D07           972   q3_089: nop
0144 8D07           973   q3_090: nop
0146 8D07           974   q3_091: nop
0148 8D07           975   q3_092: nop
014A 8D07           976   q3_093: nop
014C 8D07           977   q3_094: nop
014E 8D07           978   q3_095: nop
0150 8D07           979   q3_096: nop
0152 8D07           980   q3_097: nop
0154 8D07           981   q3_098: nop
0156 8D07           982   q3_099: nop
0158 8D07           983   q3_100: nop
015A 8D07           984   q3_101: nop
015C 8D07           985   q3_102: nop
015E 8D07           986   q3_103: nop
0160 8D07           987   q3_104: nop
0162 8D07           988   q3_105: nop
0164 8D07           989   q3_106: nop
0166 8D07           990   q3_107: nop
0168 8D07           991   q3_108: nop
016A 8D07           992   q3_109: nop
016C 8D07           993   q3_110: nop
016E 8D07           994   q3_111: nop
0170 8D07           995   q3_112: nop
0172 8D07           996   q3_113: nop
0174 8D07           997   q3_114: nop
0176 8D07           998   q3_115: nop
0178 8D07           999   q3_116: nop
017A 8D07          1000   q3_117: nop
017C 8D07          1001   q3_118: nop
017E 8D07          1002   q3_119: nop
0180 8D07          1003   q3_120: nop
0182 8D07          1004   q3_121: nop
0184 8D07          1005   q3_122: nop
0186 8D07          1006   q3_123: nop
0188 8D07          1007   q3_124: nop
018A 8D07          1008   q3_125: nop
018C 8D07          1009   q3_126: nop
018E 8D07          1010   q3_127: nop
0190 8D07          1011   q3_128: nop
0192 8D07          1012   q3_129: nop
0194 8D07          1013   q3_130: nop
0196 8D07          1014   q3_131: nop
0198 8D07          1015   q3_132: nop
019A 8D07          1016   q3_133: nop
019C 8D07          1017   q3_134: nop
019E 8D07          1018   q3_135: nop
01A0 8D07          1019   q3_136: nop
01A2 8D07          1020   q3_137: nop
01A4 8D07          1021   q3_138: nop
01A6 8D07          1022   q3_139: nop
01A8 8D07          1023   q3_140: nop
01AA 8D07          1024   q3_141: nop
01AC 8D07          1025   q3_142: nop
01AE 8D07          1026   q3_143: nop
01B0 8D07          1027   q3_144: nop
01B2 8D07          1028   q3_145: nop
01B4 8D07          1029   q3_146: nop
01B6 8D07          1030   q3_147: nop
01B8 8D07          1031   q3_148: nop
01BA 8D07          1032   q3_149: nop
01BC 8D07          1033   q3_150: nop
01BE 8D07          1034   q3_151: nop
01C0 8D07          1035   q3_152: nop
01C2 8D07          1036   q3_153: nop
01C4 8D07          1037   q3_154: nop
01C6 8D07          1038   q3_155: nop
01C8 8D07          1039   q3_156: nop
01CA 8D07          1040   q3_157: nop
01CC 8D07          1041   q3_158: nop
01CE 8D07          1042   q3_159: nop
01D0 8D07          1043   q3_160: nop
01D2 8D07          1044   q3_161: nop
01D4 8D07          1045   q3_162: nop
01D6 8D07          1046   q3_163: nop
01D8 8D07          1047   q3_164: nop
01DA 8D07          1048   q3_165: nop
01DC 8D07          1049   q3_166: nop
01DE 8D07          1050   q3_167: nop
01E0 8D07          1051   q3_168: nop
01E2 8D07          1052   q3_169: nop
01E4 8D07          1053   q3_170: nop
01E6 8D07          1054   q3_171: nop
01E8 8D07          1055   q3_172: nop
01EA 8D07          1056   q3_173: nop
01EC 8D07          1057   q3_174: nop
01EE 8D07          1058   q3_175: nop
01F0 8D07          1059   q3_176: nop
01F2 8D07          1060   q3_177: nop
01F4 8D07          1061   q3_178: nop
01F6 8D07          1062   q3_179: nop
01F8 9E08          1063   ret
01FA               1064 END pr3
                   1065 END t

   0 errors
Assembly complete
