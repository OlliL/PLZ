

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 5E08  8000'     16   jpr jl000
0004 0D40' 
0006 5F00  8000'     17   callr jl000
000A 0D40' 
000C 5E06  8000'     18   jpr eq,jl001
0010 0D42' 
0012 5E0E  8000'     19   jpr nz,jl002
0016 0D44' 
0018 5E07  8000'     20   jpr ult,jl003
001C 0D46' 
001E 5E04  8000'     21   jpr ov,jl004
0022 0D48' 
0024 5E09  8000'     22   jpr ge,jl005
0028 0D4A' 
002A 5E08  8000'     23   jpr jl006
002E 0D4C' 
0030 5E06  8000'     24   jpr eq,jl007
0034 0D4E' 
0036 5F00  8000'     25   callr jl021
003A 0D6A' 
003C 5E0E  8000'     26   jpr nz,jl008
0040 0D50' 
0042 5E07  8000'     27   jpr ult,jl009
0046 0D52' 
0048 5E04  8000'     28   jpr ov,jl010
004C 0D54' 
004E 5E09  8000'     29   jpr ge,jl011
0052 0D56' 
0054 8D07            30   nop
0056 8D07            31   nop
0058 8D07            32   nop
005A 8D07            33   nop
005C 8D07            34   nop
005E 8D07            35   nop
0060 8D07            36   nop
0062 8D07            37   nop
0064 8D07            38   nop
0066 8D07            39   nop
0068 8D07            40   nop
006A 8D07            41   nop
006C 8D07            42   nop
006E 5E08  8000'     43   jpr jl012
0072 0D58' 
0074 5E06  8000'     44   jpr eq,jl013
0078 0D5A' 
007A 5E0E  8000'     45   jpr nz,jl014
007E 0D5C' 
0080 5F00  8000'     46   callr jl042
0084 0D94' 
0086 5E07  8000'     47   jpr ult,jl015
008A 0D5E' 
008C 5E04  8000'     48   jpr ov,jl016
0090 0D60' 
0092 5E09  8000'     49   jpr ge,jl017
0096 0D62' 
0098 5E08  8000'     50   jpr jl018
009C 0D64' 
009E 5E06  8000'     51   jpr eq,jl019
00A2 0D66' 
00A4 5E0E  8000'     52   jpr nz,jl020
00A8 0D68' 
00AA 5E07  8000'     53   jpr ult,jl021
00AE 0D6A' 
00B0 5F00  8000'     54   callr jl063
00B4 0DBE' 
00B6 5E04  8000'     55   jpr ov,jl022
00BA 0D6C' 
00BC 8D07            56   nop
00BE 8D07            57   nop
00C0 8D07            58   nop
00C2 8D07            59   nop
00C4 8D07            60   nop
00C6 8D07            61   nop
00C8 8D07            62   nop
00CA 8D07            63   nop
00CC 8D07            64   nop
00CE 8D07            65   nop
00D0 8D07            66   nop
00D2 8D07            67   nop
00D4 8D07            68   nop
00D6 8D07            69   nop
00D8 8D07            70   nop
00DA 8D07            71   nop
00DC 8D07            72   nop
00DE 8D07            73   nop
00E0 8D07            74   nop
00E2 8D07            75   nop
00E4 8D07            76   nop
00E6 8D07            77   nop
00E8 8D07            78   nop
00EA 8D07            79   nop
00EC 8D07            80   nop
00EE 8D07            81   nop
00F0 5E09  8000'     82   jpr ge,jl023
00F4 0D6E' 
00F6 5E08  8000'     83   jpr jl024
00FA 0D70' 
00FC 5E06  8000'     84   jpr eq,jl025
0100 0D72' 
0102 5E0E  8000'     85   jpr nz,jl026
0106 0D74' 
0108 5E07  8000'     86   jpr ult,jl027
010C 0D76' 
010E 5E04  8000'     87   jpr ov,jl028
0112 0D78' 
0114 5F00  8000'     88   callr jl084
0118 0DE8' 
011A 5E09  8000'     89   jpr ge,jl029
011E 0D7A' 
0120 5E08  8000'     90   jpr jl030
0124 0D7C' 
0126 5E06  8000'     91   jpr eq,jl031
012A 0D7E' 
012C 5E0E  8000'     92   jpr nz,jl032
0130 0D80' 
0132 5E07  8000'     93   jpr ult,jl033
0136 0D82' 
0138 8D07            94   nop
013A 8D07            95   nop
013C 8D07            96   nop
013E 8D07            97   nop
0140 8D07            98   nop
0142 8D07            99   nop
0144 8D07           100   nop
0146 8D07           101   nop
0148 8D07           102   nop
014A 8D07           103   nop
014C 8D07           104   nop
014E 8D07           105   nop
0150 8D07           106   nop
0152 8D07           107   nop
0154 8D07           108   nop
0156 8D07           109   nop
0158 8D07           110   nop
015A 8D07           111   nop
015C 8D07           112   nop
015E 8D07           113   nop
0160 8D07           114   nop
0162 8D07           115   nop
0164 8D07           116   nop
0166 8D07           117   nop
0168 8D07           118   nop
016A 8D07           119   nop
016C 8D07           120   nop
016E 8D07           121   nop
0170 8D07           122   nop
0172 8D07           123   nop
0174 8D07           124   nop
0176 8D07           125   nop
0178 8D07           126   nop
017A 8D07           127   nop
017C 8D07           128   nop
017E 8D07           129   nop
0180 8D07           130   nop
0182 8D07           131   nop
0184 8D07           132   nop
0186 5E04  8000'    133   jpr ov,jl034
018A 0D84' 
018C 5E09  8000'    134   jpr ge,jl035
0190 0D86' 
0192 5F00  8000'    135   callr jl105
0196 0E12' 
0198 5E08  8000'    136   jpr jl036
019C 0D88' 
019E 5E06  8000'    137   jpr eq,jl037
01A2 0D8A' 
01A4 5E0E  8000'    138   jpr nz,jl038
01A8 0D8C' 
01AA 5E07  8000'    139   jpr ult,jl039
01AE 0D8E' 
01B0 5E04  8000'    140   jpr ov,jl040
01B4 0D90' 
01B6 5E09  8000'    141   jpr ge,jl041
01BA 0D92' 
01BC 5E08  8000'    142   jpr jl042
01C0 0D94' 
01C2 5F00  8000'    143   callr jl126
01C6 0E3C' 
01C8 5E06  8000'    144   jpr eq,jl043
01CC 0D96' 
01CE 5E0E  8000'    145   jpr nz,jl044
01D2 0D98' 
01D4 8D07           146   nop
01D6 8D07           147   nop
01D8 8D07           148   nop
01DA 8D07           149   nop
01DC 8D07           150   nop
01DE 8D07           151   nop
01E0 8D07           152   nop
01E2 8D07           153   nop
01E4 8D07           154   nop
01E6 8D07           155   nop
01E8 8D07           156   nop
01EA 8D07           157   nop
01EC 8D07           158   nop
01EE 8D07           159   nop
01F0 8D07           160   nop
01F2 8D07           161   nop
01F4 8D07           162   nop
01F6 8D07           163   nop
01F8 8D07           164   nop
01FA 8D07           165   nop
01FC 8D07           166   nop
01FE 8D07           167   nop
0200 8D07           168   nop
0202 8D07           169   nop
0204 8D07           170   nop
0206 8D07           171   nop
0208 8D07           172   nop
020A 8D07           173   nop
020C 8D07           174   nop
020E 8D07           175   nop
0210 8D07           176   nop
0212 8D07           177   nop
0214 8D07           178   nop
0216 8D07           179   nop
0218 8D07           180   nop
021A 8D07           181   nop
021C 8D07           182   nop
021E 8D07           183   nop
0220 8D07           184   nop
0222 8D07           185   nop
0224 8D07           186   nop
0226 8D07           187   nop
0228 8D07           188   nop
022A 8D07           189   nop
022C 8D07           190   nop
022E 8D07           191   nop
0230 8D07           192   nop
0232 8D07           193   nop
0234 8D07           194   nop
0236 8D07           195   nop
0238 8D07           196   nop
023A 8D07           197   nop
023C 5E07  8000'    198   jpr ult,jl045
0240 0D9A' 
0242 5E04  8000'    199   jpr ov,jl046
0246 0D9C' 
0248 5E09  8000'    200   jpr ge,jl047
024C 0D9E' 
024E 5E08  8000'    201   jpr jl048
0252 0DA0' 
0254 5E06  8000'    202   jpr eq,jl049
0258 0DA2' 
025A 5F00  8000'    203   callr jl147
025E 0E66' 
0260 5E0E  8000'    204   jpr nz,jl050
0264 0DA4' 
0266 5E07  8000'    205   jpr ult,jl051
026A 0DA6' 
026C 5E04  8000'    206   jpr ov,jl052
0270 0DA8' 
0272 5E09  8000'    207   jpr ge,jl053
0276 0DAA' 
0278 5E08  8000'    208   jpr jl054
027C 0DAC' 
027E 5E06  8000'    209   jpr eq,jl055
0282 0DAE' 
0284 5E0E  8000'    210   jpr nz,jl056
0288 0DB0' 
028A 5F00  8000'    211   callr jl168
028E 0E90' 
0290 5E07  8000'    212   jpr ult,jl057
0294 0DB2' 
0296 5E04  8000'    213   jpr ov,jl058
029A 0DB4' 
029C 5E09  8000'    214   jpr ge,jl059
02A0 0DB6' 
02A2 5E08  8000'    215   jpr jl060
02A6 0DB8' 
02A8 5E06  8000'    216   jpr eq,jl061
02AC 0DBA' 
02AE 5E0E  8000'    217   jpr nz,jl062
02B2 0DBC' 
02B4 5E07  8000'    218   jpr ult,jl063
02B8 0DBE' 
02BA 5F00  8000'    219   callr jl189
02BE 0EBA' 
02C0 5E04  8000'    220   jpr ov,jl064
02C4 0DC0' 
02C6 5E09  8000'    221   jpr ge,jl065
02CA 0DC2' 
02CC 5E08  8000'    222   jpr jl066
02D0 0DC4' 
02D2 8D07           223   nop
02D4 8D07           224   nop
02D6 8D07           225   nop
02D8 8D07           226   nop
02DA 8D07           227   nop
02DC 8D07           228   nop
02DE 8D07           229   nop
02E0 8D07           230   nop
02E2 8D07           231   nop
02E4 8D07           232   nop
02E6 8D07           233   nop
02E8 8D07           234   nop
02EA 8D07           235   nop
02EC 5E06  8000'    236   jpr eq,jl067
02F0 0DC6' 
02F2 5E0E  8000'    237   jpr nz,jl068
02F6 0DC8' 
02F8 5E07  8000'    238   jpr ult,jl069
02FC 0DCA' 
02FE 5E04  8000'    239   jpr ov,jl070
0302 0DCC' 
0304 5F00  8000'    240   callr jl210
0308 0EE4' 
030A 5E09  8000'    241   jpr ge,jl071
030E 0DCE' 
0310 5E08  8000'    242   jpr jl072
0314 0DD0' 
0316 5E06  8000'    243   jpr eq,jl073
031A 0DD2' 
031C 5E0E  8000'    244   jpr nz,jl074
0320 0DD4' 
0322 5E07  8000'    245   jpr ult,jl075
0326 0DD6' 
0328 5E04  8000'    246   jpr ov,jl076
032C 0DD8' 
032E 5E09  8000'    247   jpr ge,jl077
0332 0DDA' 
0334 5F00  8000'    248   callr jl231
0338 0F0E' 
033A 8D07           249   nop
033C 8D07           250   nop
033E 8D07           251   nop
0340 8D07           252   nop
0342 8D07           253   nop
0344 8D07           254   nop
0346 8D07           255   nop
0348 8D07           256   nop
034A 8D07           257   nop
034C 8D07           258   nop
034E 8D07           259   nop
0350 8D07           260   nop
0352 8D07           261   nop
0354 8D07           262   nop
0356 8D07           263   nop
0358 8D07           264   nop
035A 8D07           265   nop
035C 8D07           266   nop
035E 8D07           267   nop
0360 8D07           268   nop
0362 8D07           269   nop
0364 8D07           270   nop
0366 8D07           271   nop
0368 8D07           272   nop
036A 8D07           273   nop
036C 8D07           274   nop
036E 5E08  8000'    275   jpr jl078
0372 0DDC' 
0374 5E06  8000'    276   jpr eq,jl079
0378 0DDE' 
037A 5E0E  8000'    277   jpr nz,jl080
037E 0DE0' 
0380 5E07  8000'    278   jpr ult,jl081
0384 0DE2' 
0386 5E04  8000'    279   jpr ov,jl082
038A 0DE4' 
038C 5E09  8000'    280   jpr ge,jl083
0390 0DE6' 
0392 5E08  8000'    281   jpr jl084
0396 0DE8' 
0398 5F00  8000'    282   callr jl252
039C 0F38' 
039E 5E06  8000'    283   jpr eq,jl085
03A2 0DEA' 
03A4 5E0E  8000'    284   jpr nz,jl086
03A8 0DEC' 
03AA 5E07  8000'    285   jpr ult,jl087
03AE 0DEE' 
03B0 5E04  8000'    286   jpr ov,jl088
03B4 0DF0' 
03B6 8D07           287   nop
03B8 8D07           288   nop
03BA 8D07           289   nop
03BC 8D07           290   nop
03BE 8D07           291   nop
03C0 8D07           292   nop
03C2 8D07           293   nop
03C4 8D07           294   nop
03C6 8D07           295   nop
03C8 8D07           296   nop
03CA 8D07           297   nop
03CC 8D07           298   nop
03CE 8D07           299   nop
03D0 8D07           300   nop
03D2 8D07           301   nop
03D4 8D07           302   nop
03D6 8D07           303   nop
03D8 8D07           304   nop
03DA 8D07           305   nop
03DC 8D07           306   nop
03DE 8D07           307   nop
03E0 8D07           308   nop
03E2 8D07           309   nop
03E4 8D07           310   nop
03E6 8D07           311   nop
03E8 8D07           312   nop
03EA 8D07           313   nop
03EC 8D07           314   nop
03EE 8D07           315   nop
03F0 8D07           316   nop
03F2 8D07           317   nop
03F4 8D07           318   nop
03F6 8D07           319   nop
03F8 8D07           320   nop
03FA 8D07           321   nop
03FC 8D07           322   nop
03FE 8D07           323   nop
0400 8D07           324   nop
0402 8D07           325   nop
0404 5E09  8000'    326   jpr ge,jl089
0408 0DF2' 
040A 5E08  8000'    327   jpr jl090
040E 0DF4' 
0410 5E06  8000'    328   jpr eq,jl091
0414 0DF6' 
0416 5F00  8000'    329   callr jl273
041A 0F62' 
041C 5E0E  8000'    330   jpr nz,jl092
0420 0DF8' 
0422 5E07  8000'    331   jpr ult,jl093
0426 0DFA' 
0428 5E04  8000'    332   jpr ov,jl094
042C 0DFC' 
042E 5E09  8000'    333   jpr ge,jl095
0432 0DFE' 
0434 5E08  8000'    334   jpr jl096
0438 0E00' 
043A 5E06  8000'    335   jpr eq,jl097
043E 0E02' 
0440 5E0E  8000'    336   jpr nz,jl098
0444 0E04' 
0446 5F00  8000'    337   callr jl294
044A 0F8C' 
044C 5E07  8000'    338   jpr ult,jl099
0450 0E06' 
0452 8D07           339   nop
0454 8D07           340   nop
0456 8D07           341   nop
0458 8D07           342   nop
045A 8D07           343   nop
045C 8D07           344   nop
045E 8D07           345   nop
0460 8D07           346   nop
0462 8D07           347   nop
0464 8D07           348   nop
0466 8D07           349   nop
0468 8D07           350   nop
046A 8D07           351   nop
046C 8D07           352   nop
046E 8D07           353   nop
0470 8D07           354   nop
0472 8D07           355   nop
0474 8D07           356   nop
0476 8D07           357   nop
0478 8D07           358   nop
047A 8D07           359   nop
047C 8D07           360   nop
047E 8D07           361   nop
0480 8D07           362   nop
0482 8D07           363   nop
0484 8D07           364   nop
0486 8D07           365   nop
0488 8D07           366   nop
048A 8D07           367   nop
048C 8D07           368   nop
048E 8D07           369   nop
0490 8D07           370   nop
0492 8D07           371   nop
0494 8D07           372   nop
0496 8D07           373   nop
0498 8D07           374   nop
049A 8D07           375   nop
049C 8D07           376   nop
049E 8D07           377   nop
04A0 8D07           378   nop
04A2 8D07           379   nop
04A4 8D07           380   nop
04A6 8D07           381   nop
04A8 8D07           382   nop
04AA 8D07           383   nop
04AC 8D07           384   nop
04AE 8D07           385   nop
04B0 8D07           386   nop
04B2 8D07           387   nop
04B4 8D07           388   nop
04B6 8D07           389   nop
04B8 8D07           390   nop
04BA 5E04  8000'    391   jpr ov,jl100
04BE 0E08' 
04C0 5E09  8000'    392   jpr ge,jl101
04C4 0E0A' 
04C6 5E08  8000'    393   jpr jl102
04CA 0E0C' 
04CC 5E06  8000'    394   jpr eq,jl103
04D0 0E0E' 
04D2 5E0E  8000'    395   jpr nz,jl104
04D6 0E10' 
04D8 5E07  8000'    396   jpr ult,jl105
04DC 0E12' 
04DE 5F00  8000'    397   callr jl015
04E2 0D5E' 
04E4 5E04  8000'    398   jpr ov,jl106
04E8 0E14' 
04EA 5E09  8000'    399   jpr ge,jl107
04EE 0E16' 
04F0 5E08  8000'    400   jpr jl108
04F4 0E18' 
04F6 5E06  8000'    401   jpr eq,jl109
04FA 0E1A' 
04FC 5E0E  8000'    402   jpr nz,jl110
0500 0E1C' 
0502 5E07  8000'    403   jpr ult,jl111
0506 0E1E' 
0508 5E04  8000'    404   jpr ov,jl112
050C 0E20' 
050E 5F00  8000'    405   callr jl036
0512 0D88' 
0514 5E09  8000'    406   jpr ge,jl113
0518 0E22' 
051A 5E08  8000'    407   jpr jl114
051E 0E24' 
0520 5E06  8000'    408   jpr eq,jl115
0524 0E26' 
0526 5E0E  8000'    409   jpr nz,jl116
052A 0E28' 
052C 5E07  8000'    410   jpr ult,jl117
0530 0E2A' 
0532 5E04  8000'    411   jpr ov,jl118
0536 0E2C' 
0538 5E09  8000'    412   jpr ge,jl119
053C 0E2E' 
053E 5F00  8000'    413   callr jl057
0542 0DB2' 
0544 5E08  8000'    414   jpr jl120
0548 0E30' 
054A 5E06  8000'    415   jpr eq,jl121
054E 0E32' 
0550 8D07           416   nop
0552 8D07           417   nop
0554 8D07           418   nop
0556 8D07           419   nop
0558 8D07           420   nop
055A 8D07           421   nop
055C 8D07           422   nop
055E 8D07           423   nop
0560 8D07           424   nop
0562 8D07           425   nop
0564 8D07           426   nop
0566 8D07           427   nop
0568 8D07           428   nop
056A 5E0E  8000'    429   jpr nz,jl122
056E 0E34' 
0570 5E07  8000'    430   jpr ult,jl123
0574 0E36' 
0576 5E04  8000'    431   jpr ov,jl124
057A 0E38' 
057C 5E09  8000'    432   jpr ge,jl125
0580 0E3A' 
0582 5E08  8000'    433   jpr jl126
0586 0E3C' 
0588 5F00  8000'    434   callr jl078
058C 0DDC' 
058E 5E06  8000'    435   jpr eq,jl127
0592 0E3E' 
0594 5E0E  8000'    436   jpr nz,jl128
0598 0E40' 
059A 5E07  8000'    437   jpr ult,jl129
059E 0E42' 
05A0 5E04  8000'    438   jpr ov,jl130
05A4 0E44' 
05A6 5E09  8000'    439   jpr ge,jl131
05AA 0E46' 
05AC 5E08  8000'    440   jpr jl132
05B0 0E48' 
05B2 8D07           441   nop
05B4 8D07           442   nop
05B6 8D07           443   nop
05B8 8D07           444   nop
05BA 8D07           445   nop
05BC 8D07           446   nop
05BE 8D07           447   nop
05C0 8D07           448   nop
05C2 8D07           449   nop
05C4 8D07           450   nop
05C6 8D07           451   nop
05C8 8D07           452   nop
05CA 8D07           453   nop
05CC 8D07           454   nop
05CE 8D07           455   nop
05D0 8D07           456   nop
05D2 8D07           457   nop
05D4 8D07           458   nop
05D6 8D07           459   nop
05D8 8D07           460   nop
05DA 8D07           461   nop
05DC 8D07           462   nop
05DE 8D07           463   nop
05E0 8D07           464   nop
05E2 8D07           465   nop
05E4 8D07           466   nop
05E6 5E06  8000'    467   jpr eq,jl133
05EA 0E4A' 
05EC 5F00  8000'    468   callr jl099
05F0 0E06' 
05F2 5E0E  8000'    469   jpr nz,jl134
05F6 0E4C' 
05F8 5E07  8000'    470   jpr ult,jl135
05FC 0E4E' 
05FE 5E04  8000'    471   jpr ov,jl136
0602 0E50' 
0604 5E09  8000'    472   jpr ge,jl137
0608 0E52' 
060A 5E08  8000'    473   jpr jl138
060E 0E54' 
0610 5E06  8000'    474   jpr eq,jl139
0614 0E56' 
0616 5E0E  8000'    475   jpr nz,jl140
061A 0E58' 
061C 5F00  8000'    476   callr jl120
0620 0E30' 
0622 5E07  8000'    477   jpr ult,jl141
0626 0E5A' 
0628 5E04  8000'    478   jpr ov,jl142
062C 0E5C' 
062E 5E09  8000'    479   jpr ge,jl143
0632 0E5E' 
0634 8D07           480   nop
0636 8D07           481   nop
0638 8D07           482   nop
063A 8D07           483   nop
063C 8D07           484   nop
063E 8D07           485   nop
0640 8D07           486   nop
0642 8D07           487   nop
0644 8D07           488   nop
0646 8D07           489   nop
0648 8D07           490   nop
064A 8D07           491   nop
064C 8D07           492   nop
064E 8D07           493   nop
0650 8D07           494   nop
0652 8D07           495   nop
0654 8D07           496   nop
0656 8D07           497   nop
0658 8D07           498   nop
065A 8D07           499   nop
065C 8D07           500   nop
065E 8D07           501   nop
0660 8D07           502   nop
0662 8D07           503   nop
0664 8D07           504   nop
0666 8D07           505   nop
0668 8D07           506   nop
066A 8D07           507   nop
066C 8D07           508   nop
066E 8D07           509   nop
0670 8D07           510   nop
0672 8D07           511   nop
0674 8D07           512   nop
0676 8D07           513   nop
0678 8D07           514   nop
067A 8D07           515   nop
067C 8D07           516   nop
067E 8D07           517   nop
0680 8D07           518   nop
0682 5E08  8000'    519   jpr jl144
0686 0E60' 
0688 5E06  8000'    520   jpr eq,jl145
068C 0E62' 
068E 5E0E  8000'    521   jpr nz,jl146
0692 0E64' 
0694 5E07  8000'    522   jpr ult,jl147
0698 0E66' 
069A 5F00  8000'    523   callr jl141
069E 0E5A' 
06A0 5E04  8000'    524   jpr ov,jl148
06A4 0E68' 
06A6 5E09  8000'    525   jpr ge,jl149
06AA 0E6A' 
06AC 5E08  8000'    526   jpr jl150
06B0 0E6C' 
06B2 5E06  8000'    527   jpr eq,jl151
06B6 0E6E' 
06B8 5E0E  8000'    528   jpr nz,jl152
06BC 0E70' 
06BE 5E07  8000'    529   jpr ult,jl153
06C2 0E72' 
06C4 5E04  8000'    530   jpr ov,jl154
06C8 0E74' 
06CA 5F00  8000'    531   callr jl162
06CE 0E84' 
06D0 8D07           532   nop
06D2 8D07           533   nop
06D4 8D07           534   nop
06D6 8D07           535   nop
06D8 8D07           536   nop
06DA 8D07           537   nop
06DC 8D07           538   nop
06DE 8D07           539   nop
06E0 8D07           540   nop
06E2 8D07           541   nop
06E4 8D07           542   nop
06E6 8D07           543   nop
06E8 8D07           544   nop
06EA 8D07           545   nop
06EC 8D07           546   nop
06EE 8D07           547   nop
06F0 8D07           548   nop
06F2 8D07           549   nop
06F4 8D07           550   nop
06F6 8D07           551   nop
06F8 8D07           552   nop
06FA 8D07           553   nop
06FC 8D07           554   nop
06FE 8D07           555   nop
0700 8D07           556   nop
0702 8D07           557   nop
0704 8D07           558   nop
0706 8D07           559   nop
0708 8D07           560   nop
070A 8D07           561   nop
070C 8D07           562   nop
070E 8D07           563   nop
0710 8D07           564   nop
0712 8D07           565   nop
0714 8D07           566   nop
0716 8D07           567   nop
0718 8D07           568   nop
071A 8D07           569   nop
071C 8D07           570   nop
071E 8D07           571   nop
0720 8D07           572   nop
0722 8D07           573   nop
0724 8D07           574   nop
0726 8D07           575   nop
0728 8D07           576   nop
072A 8D07           577   nop
072C 8D07           578   nop
072E 8D07           579   nop
0730 8D07           580   nop
0732 8D07           581   nop
0734 8D07           582   nop
0736 8D07           583   nop
0738 5E09  8000'    584   jpr ge,jl155
073C 0E76' 
073E 5E08  8000'    585   jpr jl156
0742 0E78' 
0744 5E06  8000'    586   jpr eq,jl157
0748 0E7A' 
074A 5E0E  8000'    587   jpr nz,jl158
074E 0E7C' 
0750 5E07  8000'    588   jpr ult,jl159
0754 0E7E' 
0756 5E04  8000'    589   jpr ov,jl160
075A 0E80' 
075C 5E09  8000'    590   jpr ge,jl161
0760 0E82' 
0762 5F00  8000'    591   callr jl183
0766 0EAE' 
0768 5E08  8000'    592   jpr jl162
076C 0E84' 
076E 5E06  8000'    593   jpr eq,jl163
0772 0E86' 
0774 5E0E  8000'    594   jpr nz,jl164
0778 0E88' 
077A 5E07  8000'    595   jpr ult,jl165
077E 0E8A' 
0780 5E04  8000'    596   jpr ov,jl166
0784 0E8C' 
0786 5E09  8000'    597   jpr ge,jl167
078A 0E8E' 
078C 5E08  8000'    598   jpr jl168
0790 0E90' 
0792 5F00  8000'    599   callr jl204
0796 0ED8' 
0798 5E06  8000'    600   jpr eq,jl169
079C 0E92' 
079E 5E0E  8000'    601   jpr nz,jl170
07A2 0E94' 
07A4 5E07  8000'    602   jpr ult,jl171
07A8 0E96' 
07AA 5E04  8000'    603   jpr ov,jl172
07AE 0E98' 
07B0 5E09  8000'    604   jpr ge,jl173
07B4 0E9A' 
07B6 5E08  8000'    605   jpr jl174
07BA 0E9C' 
07BC 5E06  8000'    606   jpr eq,jl175
07C0 0E9E' 
07C2 5F00  8000'    607   callr jl225
07C6 0F02' 
07C8 5E0E  8000'    608   jpr nz,jl176
07CC 0EA0' 
07CE 8D07           609   nop
07D0 8D07           610   nop
07D2 8D07           611   nop
07D4 8D07           612   nop
07D6 8D07           613   nop
07D8 8D07           614   nop
07DA 8D07           615   nop
07DC 8D07           616   nop
07DE 8D07           617   nop
07E0 8D07           618   nop
07E2 8D07           619   nop
07E4 8D07           620   nop
07E6 8D07           621   nop
07E8 5E07  8000'    622   jpr ult,jl177
07EC 0EA2' 
07EE 5E04  8000'    623   jpr ov,jl178
07F2 0EA4' 
07F4 5E09  8000'    624   jpr ge,jl179
07F8 0EA6' 
07FA 5E08  8000'    625   jpr jl180
07FE 0EA8' 
0800 5E06  8000'    626   jpr eq,jl181
0804 0EAA' 
0806 5E0E  8000'    627   jpr nz,jl182
080A 0EAC' 
080C 5F00  8000'    628   callr jl246
0810 0F2C' 
0812 5E07  8000'    629   jpr ult,jl183
0816 0EAE' 
0818 5E04  8000'    630   jpr ov,jl184
081C 0EB0' 
081E 5E09  8000'    631   jpr ge,jl185
0822 0EB2' 
0824 5E08  8000'    632   jpr jl186
0828 0EB4' 
082A 5E06  8000'    633   jpr eq,jl187
082E 0EB6' 
0830 8D07           634   nop
0832 8D07           635   nop
0834 8D07           636   nop
0836 8D07           637   nop
0838 8D07           638   nop
083A 8D07           639   nop
083C 8D07           640   nop
083E 8D07           641   nop
0840 8D07           642   nop
0842 8D07           643   nop
0844 8D07           644   nop
0846 8D07           645   nop
0848 8D07           646   nop
084A 8D07           647   nop
084C 8D07           648   nop
084E 8D07           649   nop
0850 8D07           650   nop
0852 8D07           651   nop
0854 8D07           652   nop
0856 8D07           653   nop
0858 8D07           654   nop
085A 8D07           655   nop
085C 8D07           656   nop
085E 8D07           657   nop
0860 8D07           658   nop
0862 8D07           659   nop
0864 5E0E  8000'    660   jpr nz,jl188
0868 0EB8' 
086A 5E07  8000'    661   jpr ult,jl189
086E 0EBA' 
0870 5F00  8000'    662   callr jl267
0874 0F56' 
0876 5E04  8000'    663   jpr ov,jl190
087A 0EBC' 
087C 5E09  8000'    664   jpr ge,jl191
0880 0EBE' 
0882 5E08  8000'    665   jpr jl192
0886 0EC0' 
0888 5E06  8000'    666   jpr eq,jl193
088C 0EC2' 
088E 5E0E  8000'    667   jpr nz,jl194
0892 0EC4' 
0894 5E07  8000'    668   jpr ult,jl195
0898 0EC6' 
089A 5E04  8000'    669   jpr ov,jl196
089E 0EC8' 
08A0 5F00  8000'    670   callr jl288
08A4 0F80' 
08A6 5E09  8000'    671   jpr ge,jl197
08AA 0ECA' 
08AC 5E08  8000'    672   jpr jl198
08B0 0ECC' 
08B2 8D07           673   nop
08B4 8D07           674   nop
08B6 8D07           675   nop
08B8 8D07           676   nop
08BA 8D07           677   nop
08BC 8D07           678   nop
08BE 8D07           679   nop
08C0 8D07           680   nop
08C2 8D07           681   nop
08C4 8D07           682   nop
08C6 8D07           683   nop
08C8 8D07           684   nop
08CA 8D07           685   nop
08CC 8D07           686   nop
08CE 8D07           687   nop
08D0 8D07           688   nop
08D2 8D07           689   nop
08D4 8D07           690   nop
08D6 8D07           691   nop
08D8 8D07           692   nop
08DA 8D07           693   nop
08DC 8D07           694   nop
08DE 8D07           695   nop
08E0 8D07           696   nop
08E2 8D07           697   nop
08E4 8D07           698   nop
08E6 8D07           699   nop
08E8 8D07           700   nop
08EA 8D07           701   nop
08EC 8D07           702   nop
08EE 8D07           703   nop
08F0 8D07           704   nop
08F2 8D07           705   nop
08F4 8D07           706   nop
08F6 8D07           707   nop
08F8 8D07           708   nop
08FA 8D07           709   nop
08FC 8D07           710   nop
08FE 8D07           711   nop
0900 5E06  8000'    712   jpr eq,jl199
0904 0ECE' 
0906 5E0E  8000'    713   jpr nz,jl200
090A 0ED0' 
090C 5E07  8000'    714   jpr ult,jl201
0910 0ED2' 
0912 5E04  8000'    715   jpr ov,jl202
0916 0ED4' 
0918 5E09  8000'    716   jpr ge,jl203
091C 0ED6' 
091E 5F00  8000'    717   callr jl009
0922 0D52' 
0924 5E08  8000'    718   jpr jl204
0928 0ED8' 
092A 5E06  8000'    719   jpr eq,jl205
092E 0EDA' 
0930 5E0E  8000'    720   jpr nz,jl206
0934 0EDC' 
0936 5E07  8000'    721   jpr ult,jl207
093A 0EDE' 
093C 5E04  8000'    722   jpr ov,jl208
0940 0EE0' 
0942 5E09  8000'    723   jpr ge,jl209
0946 0EE2' 
0948 8D07           724   nop
094A 8D07           725   nop
094C 8D07           726   nop
094E 8D07           727   nop
0950 8D07           728   nop
0952 8D07           729   nop
0954 8D07           730   nop
0956 8D07           731   nop
0958 8D07           732   nop
095A 8D07           733   nop
095C 8D07           734   nop
095E 8D07           735   nop
0960 8D07           736   nop
0962 8D07           737   nop
0964 8D07           738   nop
0966 8D07           739   nop
0968 8D07           740   nop
096A 8D07           741   nop
096C 8D07           742   nop
096E 8D07           743   nop
0970 8D07           744   nop
0972 8D07           745   nop
0974 8D07           746   nop
0976 8D07           747   nop
0978 8D07           748   nop
097A 8D07           749   nop
097C 8D07           750   nop
097E 8D07           751   nop
0980 8D07           752   nop
0982 8D07           753   nop
0984 8D07           754   nop
0986 8D07           755   nop
0988 8D07           756   nop
098A 8D07           757   nop
098C 8D07           758   nop
098E 8D07           759   nop
0990 8D07           760   nop
0992 8D07           761   nop
0994 8D07           762   nop
0996 8D07           763   nop
0998 8D07           764   nop
099A 8D07           765   nop
099C 8D07           766   nop
099E 8D07           767   nop
09A0 8D07           768   nop
09A2 8D07           769   nop
09A4 8D07           770   nop
09A6 8D07           771   nop
09A8 8D07           772   nop
09AA 8D07           773   nop
09AC 8D07           774   nop
09AE 8D07           775   nop
09B0 5E08  8000'    776   jpr jl210
09B4 0EE4' 
09B6 5F00  8000'    777   callr jl030
09BA 0D7C' 
09BC 5E06  8000'    778   jpr eq,jl211
09C0 0EE6' 
09C2 5E0E  8000'    779   jpr nz,jl212
09C6 0EE8' 
09C8 5E07  8000'    780   jpr ult,jl213
09CC 0EEA' 
09CE 5E04  8000'    781   jpr ov,jl214
09D2 0EEC' 
09D4 5E09  8000'    782   jpr ge,jl215
09D8 0EEE' 
09DA 5E08  8000'    783   jpr jl216
09DE 0EF0' 
09E0 5E06  8000'    784   jpr eq,jl217
09E4 0EF2' 
09E6 5F00  8000'    785   callr jl051
09EA 0DA6' 
09EC 5E0E  8000'    786   jpr nz,jl218
09F0 0EF4' 
09F2 5E07  8000'    787   jpr ult,jl219
09F6 0EF6' 
09F8 5E04  8000'    788   jpr ov,jl220
09FC 0EF8' 
09FE 5E09  8000'    789   jpr ge,jl221
0A02 0EFA' 
0A04 5E08  8000'    790   jpr jl222
0A08 0EFC' 
0A0A 5E06  8000'    791   jpr eq,jl223
0A0E 0EFE' 
0A10 5E0E  8000'    792   jpr nz,jl224
0A14 0F00' 
0A16 DE24           793   callr jl072
0A18 5E07  8000'    794   jpr ult,jl225
0A1C 0F02' 
0A1E 5E04  8000'    795   jpr ov,jl226
0A22 0F04' 
0A24 5E09  8000'    796   jpr ge,jl227
0A28 0F06' 
0A2A 5E08  8000'    797   jpr jl228
0A2E 0F08' 
0A30 5E06  8000'    798   jpr eq,jl229
0A34 0F0A' 
0A36 5E0E  8000'    799   jpr nz,jl230
0A3A 0F0C' 
0A3C 5E07  8000'    800   jpr ult,jl231
0A40 0F0E' 
0A42 DE25           801   callr jl093
0A44 8D07           802   nop
0A46 8D07           803   nop
0A48 8D07           804   nop
0A4A 8D07           805   nop
0A4C 8D07           806   nop
0A4E 8D07           807   nop
0A50 8D07           808   nop
0A52 8D07           809   nop
0A54 8D07           810   nop
0A56 8D07           811   nop
0A58 8D07           812   nop
0A5A 8D07           813   nop
0A5C 8D07           814   nop
0A5E 5E04  8000'    815   jpr ov,jl232
0A62 0F10' 
0A64 5E09  8000'    816   jpr ge,jl233
0A68 0F12' 
0A6A 5E08  8000'    817   jpr jl234
0A6E 0F14' 
0A70 5E06  8000'    818   jpr eq,jl235
0A74 0F16' 
0A76 5E0E  8000'    819   jpr nz,jl236
0A7A 0F18' 
0A7C 5E07  8000'    820   jpr ult,jl237
0A80 0F1A' 
0A82 5E04  8000'    821   jpr ov,jl238
0A86 0F1C' 
0A88 DE33           822   callr jl114
0A8A 5E09  8000'    823   jpr ge,jl239
0A8E 0F1E' 
0A90 5E08  8000'    824   jpr jl240
0A94 0F20' 
0A96 5E06  8000'    825   jpr eq,jl241
0A9A 0F22' 
0A9C 5E0E  8000'    826   jpr nz,jl242
0AA0 0F24' 
0AA2 8D07           827   nop
0AA4 8D07           828   nop
0AA6 8D07           829   nop
0AA8 8D07           830   nop
0AAA 8D07           831   nop
0AAC 8D07           832   nop
0AAE 8D07           833   nop
0AB0 8D07           834   nop
0AB2 8D07           835   nop
0AB4 8D07           836   nop
0AB6 8D07           837   nop
0AB8 8D07           838   nop
0ABA 8D07           839   nop
0ABC 8D07           840   nop
0ABE 8D07           841   nop
0AC0 8D07           842   nop
0AC2 8D07           843   nop
0AC4 8D07           844   nop
0AC6 8D07           845   nop
0AC8 8D07           846   nop
0ACA 8D07           847   nop
0ACC 8D07           848   nop
0ACE 8D07           849   nop
0AD0 8D07           850   nop
0AD2 8D07           851   nop
0AD4 8D07           852   nop
0AD6 5E07  8000'    853   jpr ult,jl243
0ADA 0F26' 
0ADC 5E04  8000'    854   jpr ov,jl244
0AE0 0F28' 
0AE2 5E09  8000'    855   jpr ge,jl245
0AE6 0F2A' 
0AE8 DE4E           856   callr jl135
0AEA 5E08  8000'    857   jpr jl246
0AEE 0F2C' 
0AF0 5E06  8000'    858   jpr eq,jl247
0AF4 0F2E' 
0AF6 5E0E  8000'    859   jpr nz,jl248
0AFA 0F30' 
0AFC 5E07  8000'    860   jpr ult,jl249
0B00 0F32' 
0B02 5E04  8000'    861   jpr ov,jl250
0B06 0F34' 
0B08 5E09  8000'    862   jpr ge,jl251
0B0C 0F36' 
0B0E 5E08  8000'    863   jpr jl252
0B12 0F38' 
0B14 DE4F           864   callr jl156
0B16 5E06  8000'    865   jpr eq,jl253
0B1A 0F3A' 
0B1C 8D07           866   nop
0B1E 8D07           867   nop
0B20 8D07           868   nop
0B22 8D07           869   nop
0B24 8D07           870   nop
0B26 8D07           871   nop
0B28 8D07           872   nop
0B2A 8D07           873   nop
0B2C 8D07           874   nop
0B2E 8D07           875   nop
0B30 8D07           876   nop
0B32 8D07           877   nop
0B34 8D07           878   nop
0B36 8D07           879   nop
0B38 8D07           880   nop
0B3A 8D07           881   nop
0B3C 8D07           882   nop
0B3E 8D07           883   nop
0B40 8D07           884   nop
0B42 8D07           885   nop
0B44 8D07           886   nop
0B46 8D07           887   nop
0B48 8D07           888   nop
0B4A 8D07           889   nop
0B4C 8D07           890   nop
0B4E 8D07           891   nop
0B50 8D07           892   nop
0B52 8D07           893   nop
0B54 8D07           894   nop
0B56 8D07           895   nop
0B58 8D07           896   nop
0B5A 8D07           897   nop
0B5C 8D07           898   nop
0B5E 8D07           899   nop
0B60 8D07           900   nop
0B62 8D07           901   nop
0B64 8D07           902   nop
0B66 8D07           903   nop
0B68 8D07           904   nop
0B6A 5E0E  8000'    905   jpr nz,jl254
0B6E 0F3C' 
0B70 5E07  8000'    906   jpr ult,jl255
0B74 0F3E' 
0B76 5E04  8000'    907   jpr ov,jl256
0B7A 0F40' 
0B7C 5E09  8000'    908   jpr ge,jl257
0B80 0F42' 
0B82 5E08  8000'    909   jpr jl258
0B86 0F44' 
0B88 5E06  8000'    910   jpr eq,jl259
0B8C 0F46' 
0B8E DE77           911   callr jl177
0B90 5E0E  8000'    912   jpr nz,jl260
0B94 0F48' 
0B96 5E07  8000'    913   jpr ult,jl261
0B9A 0F4A' 
0B9C 5E04  8000'    914   jpr ov,jl262
0BA0 0F4C' 
0BA2 5E09  8000'    915   jpr ge,jl263
0BA6 0F4E' 
0BA8 5E08  8000'    916   jpr jl264
0BAC 0F50' 
0BAE 8D07           917   nop
0BB0 8D07           918   nop
0BB2 8D07           919   nop
0BB4 8D07           920   nop
0BB6 8D07           921   nop
0BB8 8D07           922   nop
0BBA 8D07           923   nop
0BBC 8D07           924   nop
0BBE 8D07           925   nop
0BC0 8D07           926   nop
0BC2 8D07           927   nop
0BC4 8D07           928   nop
0BC6 8D07           929   nop
0BC8 8D07           930   nop
0BCA 8D07           931   nop
0BCC 8D07           932   nop
0BCE 8D07           933   nop
0BD0 8D07           934   nop
0BD2 8D07           935   nop
0BD4 8D07           936   nop
0BD6 8D07           937   nop
0BD8 8D07           938   nop
0BDA 8D07           939   nop
0BDC 8D07           940   nop
0BDE 8D07           941   nop
0BE0 8D07           942   nop
0BE2 8D07           943   nop
0BE4 8D07           944   nop
0BE6 8D07           945   nop
0BE8 8D07           946   nop
0BEA 8D07           947   nop
0BEC 8D07           948   nop
0BEE 8D07           949   nop
0BF0 8D07           950   nop
0BF2 8D07           951   nop
0BF4 8D07           952   nop
0BF6 8D07           953   nop
0BF8 8D07           954   nop
0BFA 8D07           955   nop
0BFC 8D07           956   nop
0BFE 8D07           957   nop
0C00 8D07           958   nop
0C02 8D07           959   nop
0C04 8D07           960   nop
0C06 8D07           961   nop
0C08 8D07           962   nop
0C0A 8D07           963   nop
0C0C 8D07           964   nop
0C0E 8D07           965   nop
0C10 8D07           966   nop
0C12 8D07           967   nop
0C14 8D07           968   nop
0C16 5E06  8000'    969   jpr eq,jl265
0C1A 0F52' 
0C1C 5E0E  8000'    970   jpr nz,jl266
0C20 0F54' 
0C22 DEAC           971   callr jl198
0C24 5E07  8000'    972   jpr ult,jl267
0C28 0F56' 
0C2A 5E04  8000'    973   jpr ov,jl268
0C2E 0F58' 
0C30 5E09  8000'    974   jpr ge,jl269
0C34 0F5A' 
0C36 5E08  8000'    975   jpr jl270
0C3A 0F5C' 
0C3C 5E06  8000'    976   jpr eq,jl271
0C40 0F5E' 
0C42 5E0E  8000'    977   jpr nz,jl272
0C46 0F60' 
0C48 5E07  8000'    978   jpr ult,jl273
0C4C 0F62' 
0C4E DEAD           979   callr jl219
0C50 5E04  8000'    980   jpr ov,jl274
0C54 0F64' 
0C56 5E09  8000'    981   jpr ge,jl275
0C5A 0F66' 
0C5C 5E08  8000'    982   jpr jl276
0C60 0F68' 
0C62 5E06  8000'    983   jpr eq,jl277
0C66 0F6A' 
0C68 5E0E  8000'    984   jpr nz,jl278
0C6C 0F6C' 
0C6E 5E07  8000'    985   jpr ult,jl279
0C72 0F6E' 
0C74 5E04  8000'    986   jpr ov,jl280
0C78 0F70' 
0C7A DEAE           987   callr jl240
0C7C 5E09  8000'    988   jpr ge,jl281
0C80 0F72' 
0C82 5E08  8000'    989   jpr jl282
0C86 0F74' 
0C88 5E06  8000'    990   jpr eq,jl283
0C8C 0F76' 
0C8E 5E0E  8000'    991   jpr nz,jl284
0C92 0F78' 
0C94 5E07  8000'    992   jpr ult,jl285
0C98 0F7A' 
0C9A 5E04  8000'    993   jpr ov,jl286
0C9E 0F7C' 
0CA0 8D07           994   nop
0CA2 8D07           995   nop
0CA4 8D07           996   nop
0CA6 8D07           997   nop
0CA8 8D07           998   nop
0CAA 8D07           999   nop
0CAC 8D07          1000   nop
0CAE 8D07          1001   nop
0CB0 8D07          1002   nop
0CB2 8D07          1003   nop
0CB4 8D07          1004   nop
0CB6 8D07          1005   nop
0CB8 8D07          1006   nop
0CBA 5E09  8000'   1007   jpr ge,jl287
0CBE 0F7E' 
0CC0 DEBC          1008   callr jl261
0CC2 5E08  8000'   1009   jpr jl288
0CC6 0F80' 
0CC8 5E06  8000'   1010   jpr eq,jl289
0CCC 0F82' 
0CCE 5E0E  8000'   1011   jpr nz,jl290
0CD2 0F84' 
0CD4 5E07  8000'   1012   jpr ult,jl291
0CD8 0F86' 
0CDA 5E04  8000'   1013   jpr ov,jl292
0CDE 0F88' 
0CE0 5E09  8000'   1014   jpr ge,jl293
0CE4 0F8A' 
0CE6 5E08  8000'   1015   jpr jl294
0CEA 0F8C' 
0CEC DEBD          1016   callr jl282
0CEE 5E06  8000'   1017   jpr eq,jl295
0CF2 0F8E' 
0CF4 5E0E  8000'   1018   jpr nz,jl296
0CF8 0F90' 
0CFA 5E07  8000'   1019   jpr ult,jl297
0CFE 0F92' 
0D00 8D07          1020   nop
0D02 8D07          1021   nop
0D04 8D07          1022   nop
0D06 8D07          1023   nop
0D08 8D07          1024   nop
0D0A 8D07          1025   nop
0D0C 8D07          1026   nop
0D0E 8D07          1027   nop
0D10 8D07          1028   nop
0D12 8D07          1029   nop
0D14 8D07          1030   nop
0D16 8D07          1031   nop
0D18 8D07          1032   nop
0D1A 8D07          1033   nop
0D1C 8D07          1034   nop
0D1E 8D07          1035   nop
0D20 8D07          1036   nop
0D22 8D07          1037   nop
0D24 8D07          1038   nop
0D26 8D07          1039   nop
0D28 8D07          1040   nop
0D2A 8D07          1041   nop
0D2C 8D07          1042   nop
0D2E 8D07          1043   nop
0D30 8D07          1044   nop
0D32 8D07          1045   nop
0D34 5E04  8000'   1046   jpr ov,jl298
0D38 0F94' 
0D3A 5E09  8000'   1047   jpr ge,jl299
0D3E 0F96' 
0D40 8D07          1048   jl000: nop
0D42 8D07          1049   jl001: nop
0D44 8D07          1050   jl002: nop
0D46 8D07          1051   jl003: nop
0D48 8D07          1052   jl004: nop
0D4A 8D07          1053   jl005: nop
0D4C 8D07          1054   jl006: nop
0D4E 8D07          1055   jl007: nop
0D50 8D07          1056   jl008: nop
0D52 8D07          1057   jl009: nop
0D54 8D07          1058   jl010: nop
0D56 8D07          1059   jl011: nop
0D58 8D07          1060   jl012: nop
0D5A 8D07          1061   jl013: nop
0D5C 8D07          1062   jl014: nop
0D5E 8D07          1063   jl015: nop
0D60 8D07          1064   jl016: nop
0D62 8D07          1065   jl017: nop
0D64 8D07          1066   jl018: nop
0D66 8D07          1067   jl019: nop
0D68 8D07          1068   jl020: nop
0D6A 8D07          1069   jl021: nop
0D6C 8D07          1070   jl022: nop
0D6E 8D07          1071   jl023: nop
0D70 8D07          1072   jl024: nop
0D72 8D07          1073   jl025: nop
0D74 8D07          1074   jl026: nop
0D76 8D07          1075   jl027: nop
0D78 8D07          1076   jl028: nop
0D7A 8D07          1077   jl029: nop
0D7C 8D07          1078   jl030: nop
0D7E 8D07          1079   jl031: nop
0D80 8D07          1080   jl032: nop
0D82 8D07          1081   jl033: nop
0D84 8D07          1082   jl034: nop
0D86 8D07          1083   jl035: nop
0D88 8D07          1084   jl036: nop
0D8A 8D07          1085   jl037: nop
0D8C 8D07          1086   jl038: nop
0D8E 8D07          1087   jl039: nop
0D90 8D07          1088   jl040: nop
0D92 8D07          1089   jl041: nop
0D94 8D07          1090   jl042: nop
0D96 8D07          1091   jl043: nop
0D98 8D07          1092   jl044: nop
0D9A 8D07          1093   jl045: nop
0D9C 8D07          1094   jl046: nop
0D9E 8D07          1095   jl047: nop
0DA0 8D07          1096   jl048: nop
0DA2 8D07          1097   jl049: nop
0DA4 8D07          1098   jl050: nop
0DA6 8D07          1099   jl051: nop
0DA8 8D07          1100   jl052: nop
0DAA 8D07          1101   jl053: nop
0DAC 8D07          1102   jl054: nop
0DAE 8D07          1103   jl055: nop
0DB0 8D07          1104   jl056: nop
0DB2 8D07          1105   jl057: nop
0DB4 8D07          1106   jl058: nop
0DB6 8D07          1107   jl059: nop
0DB8 8D07          1108   jl060: nop
0DBA 8D07          1109   jl061: nop
0DBC 8D07          1110   jl062: nop
0DBE 8D07          1111   jl063: nop
0DC0 8D07          1112   jl064: nop
0DC2 8D07          1113   jl065: nop
0DC4 8D07          1114   jl066: nop
0DC6 8D07          1115   jl067: nop
0DC8 8D07          1116   jl068: nop
0DCA 8D07          1117   jl069: nop
0DCC 8D07          1118   jl070: nop
0DCE 8D07          1119   jl071: nop
0DD0 8D07          1120   jl072: nop
0DD2 8D07          1121   jl073: nop
0DD4 8D07          1122   jl074: nop
0DD6 8D07          1123   jl075: nop
0DD8 8D07          1124   jl076: nop
0DDA 8D07          1125   jl077: nop
0DDC 8D07          1126   jl078: nop
0DDE 8D07          1127   jl079: nop
0DE0 8D07          1128   jl080: nop
0DE2 8D07          1129   jl081: nop
0DE4 8D07          1130   jl082: nop
0DE6 8D07          1131   jl083: nop
0DE8 8D07          1132   jl084: nop
0DEA 8D07          1133   jl085: nop
0DEC 8D07          1134   jl086: nop
0DEE 8D07          1135   jl087: nop
0DF0 8D07          1136   jl088: nop
0DF2 8D07          1137   jl089: nop
0DF4 8D07          1138   jl090: nop
0DF6 8D07          1139   jl091: nop
0DF8 8D07          1140   jl092: nop
0DFA 8D07          1141   jl093: nop
0DFC 8D07          1142   jl094: nop
0DFE 8D07          1143   jl095: nop
0E00 8D07          1144   jl096: nop
0E02 8D07          1145   jl097: nop
0E04 8D07          1146   jl098: nop
0E06 8D07          1147   jl099: nop
0E08 8D07          1148   jl100: nop
0E0A 8D07          1149   jl101: nop
0E0C 8D07          1150   jl102: nop
0E0E 8D07          1151   jl103: nop
0E10 8D07          1152   jl104: nop
0E12 8D07          1153   jl105: nop
0E14 8D07          1154   jl106: nop
0E16 8D07          1155   jl107: nop
0E18 8D07          1156   jl108: nop
0E1A 8D07          1157   jl109: nop
0E1C 8D07          1158   jl110: nop
0E1E 8D07          1159   jl111: nop
0E20 8D07          1160   jl112: nop
0E22 8D07          1161   jl113: nop
0E24 8D07          1162   jl114: nop
0E26 8D07          1163   jl115: nop
0E28 8D07          1164   jl116: nop
0E2A 8D07          1165   jl117: nop
0E2C 8D07          1166   jl118: nop
0E2E 8D07          1167   jl119: nop
0E30 8D07          1168   jl120: nop
0E32 8D07          1169   jl121: nop
0E34 8D07          1170   jl122: nop
0E36 8D07          1171   jl123: nop
0E38 8D07          1172   jl124: nop
0E3A 8D07          1173   jl125: nop
0E3C 8D07          1174   jl126: nop
0E3E 8D07          1175   jl127: nop
0E40 8D07          1176   jl128: nop
0E42 8D07          1177   jl129: nop
0E44 8D07          1178   jl130: nop
0E46 8D07          1179   jl131: nop
0E48 8D07          1180   jl132: nop
0E4A 8D07          1181   jl133: nop
0E4C 8D07          1182   jl134: nop
0E4E 8D07          1183   jl135: nop
0E50 8D07          1184   jl136: nop
0E52 8D07          1185   jl137: nop
0E54 8D07          1186   jl138: nop
0E56 8D07          1187   jl139: nop
0E58 8D07          1188   jl140: nop
0E5A 8D07          1189   jl141: nop
0E5C 8D07          1190   jl142: nop
0E5E 8D07          1191   jl143: nop
0E60 8D07          1192   jl144: nop
0E62 8D07          1193   jl145: nop
0E64 8D07          1194   jl146: nop
0E66 8D07          1195   jl147: nop
0E68 8D07          1196   jl148: nop
0E6A 8D07          1197   jl149: nop
0E6C 8D07          1198   jl150: nop
0E6E 8D07          1199   jl151: nop
0E70 8D07          1200   jl152: nop
0E72 8D07          1201   jl153: nop
0E74 8D07          1202   jl154: nop
0E76 8D07          1203   jl155: nop
0E78 8D07          1204   jl156: nop
0E7A 8D07          1205   jl157: nop
0E7C 8D07          1206   jl158: nop
0E7E 8D07          1207   jl159: nop
0E80 8D07          1208   jl160: nop
0E82 8D07          1209   jl161: nop
0E84 8D07          1210   jl162: nop
0E86 8D07          1211   jl163: nop
0E88 8D07          1212   jl164: nop
0E8A 8D07          1213   jl165: nop
0E8C 8D07          1214   jl166: nop
0E8E 8D07          1215   jl167: nop
0E90 8D07          1216   jl168: nop
0E92 8D07          1217   jl169: nop
0E94 8D07          1218   jl170: nop
0E96 8D07          1219   jl171: nop
0E98 8D07          1220   jl172: nop
0E9A 8D07          1221   jl173: nop
0E9C 8D07          1222   jl174: nop
0E9E 8D07          1223   jl175: nop
0EA0 8D07          1224   jl176: nop
0EA2 8D07          1225   jl177: nop
0EA4 8D07          1226   jl178: nop
0EA6 8D07          1227   jl179: nop
0EA8 8D07          1228   jl180: nop
0EAA 8D07          1229   jl181: nop
0EAC 8D07          1230   jl182: nop
0EAE 8D07          1231   jl183: nop
0EB0 8D07          1232   jl184: nop
0EB2 8D07          1233   jl185: nop
0EB4 8D07          1234   jl186: nop
0EB6 8D07          1235   jl187: nop
0EB8 8D07          1236   jl188: nop
0EBA 8D07          1237   jl189: nop
0EBC 8D07          1238   jl190: nop
0EBE 8D07          1239   jl191: nop
0EC0 8D07          1240   jl192: nop
0EC2 8D07          1241   jl193: nop
0EC4 8D07          1242   jl194: nop
0EC6 8D07          1243   jl195: nop
0EC8 8D07          1244   jl196: nop
0ECA 8D07          1245   jl197: nop
0ECC 8D07          1246   jl198: nop
0ECE 8D07          1247   jl199: nop
0ED0 8D07          1248   jl200: nop
0ED2 8D07          1249   jl201: nop
0ED4 8D07          1250   jl202: nop
0ED6 8D07          1251   jl203: nop
0ED8 8D07          1252   jl204: nop
0EDA 8D07          1253   jl205: nop
0EDC 8D07          1254   jl206: nop
0EDE 8D07          1255   jl207: nop
0EE0 8D07          1256   jl208: nop
0EE2 8D07          1257   jl209: nop
0EE4 8D07          1258   jl210: nop
0EE6 8D07          1259   jl211: nop
0EE8 8D07          1260   jl212: nop
0EEA 8D07          1261   jl213: nop
0EEC 8D07          1262   jl214: nop
0EEE 8D07          1263   jl215: nop
0EF0 8D07          1264   jl216: nop
0EF2 8D07          1265   jl217: nop
0EF4 8D07          1266   jl218: nop
0EF6 8D07          1267   jl219: nop
0EF8 8D07          1268   jl220: nop
0EFA 8D07          1269   jl221: nop
0EFC 8D07          1270   jl222: nop
0EFE 8D07          1271   jl223: nop
0F00 8D07          1272   jl224: nop
0F02 8D07          1273   jl225: nop
0F04 8D07          1274   jl226: nop
0F06 8D07          1275   jl227: nop
0F08 8D07          1276   jl228: nop
0F0A 8D07          1277   jl229: nop
0F0C 8D07          1278   jl230: nop
0F0E 8D07          1279   jl231: nop
0F10 8D07          1280   jl232: nop
0F12 8D07          1281   jl233: nop
0F14 8D07          1282   jl234: nop
0F16 8D07          1283   jl235: nop
0F18 8D07          1284   jl236: nop
0F1A 8D07          1285   jl237: nop
0F1C 8D07          1286   jl238: nop
0F1E 8D07          1287   jl239: nop
0F20 8D07          1288   jl240: nop
0F22 8D07          1289   jl241: nop
0F24 8D07          1290   jl242: nop
0F26 8D07          1291   jl243: nop
0F28 8D07          1292   jl244: nop
0F2A 8D07          1293   jl245: nop
0F2C 8D07          1294   jl246: nop
0F2E 8D07          1295   jl247: nop
0F30 8D07          1296   jl248: nop
0F32 8D07          1297   jl249: nop
0F34 8D07          1298   jl250: nop
0F36 8D07          1299   jl251: nop
0F38 8D07          1300   jl252: nop
0F3A 8D07          1301   jl253: nop
0F3C 8D07          1302   jl254: nop
0F3E 8D07          1303   jl255: nop
0F40 8D07          1304   jl256: nop
0F42 8D07          1305   jl257: nop
0F44 8D07          1306   jl258: nop
0F46 8D07          1307   jl259: nop
0F48 8D07          1308   jl260: nop
0F4A 8D07          1309   jl261: nop
0F4C 8D07          1310   jl262: nop
0F4E 8D07          1311   jl263: nop
0F50 8D07          1312   jl264: nop
0F52 8D07          1313   jl265: nop
0F54 8D07          1314   jl266: nop
0F56 8D07          1315   jl267: nop
0F58 8D07          1316   jl268: nop
0F5A 8D07          1317   jl269: nop
0F5C 8D07          1318   jl270: nop
0F5E 8D07          1319   jl271: nop
0F60 8D07          1320   jl272: nop
0F62 8D07          1321   jl273: nop
0F64 8D07          1322   jl274: nop
0F66 8D07          1323   jl275: nop
0F68 8D07          1324   jl276: nop
0F6A 8D07          1325   jl277: nop
0F6C 8D07          1326   jl278: nop
0F6E 8D07          1327   jl279: nop
0F70 8D07          1328   jl280: nop
0F72 8D07          1329   jl281: nop
0F74 8D07          1330   jl282: nop
0F76 8D07          1331   jl283: nop
0F78 8D07          1332   jl284: nop
0F7A 8D07          1333   jl285: nop
0F7C 8D07          1334   jl286: nop
0F7E 8D07          1335   jl287: nop
0F80 8D07          1336   jl288: nop
0F82 8D07          1337   jl289: nop
0F84 8D07          1338   jl290: nop
0F86 8D07          1339   jl291: nop
0F88 8D07          1340   jl292: nop
0F8A 8D07          1341   jl293: nop
0F8C 8D07          1342   jl294: nop
0F8E 8D07          1343   jl295: nop
0F90 8D07          1344   jl296: nop
0F92 8D07          1345   jl297: nop
0F94 8D07          1346   jl298: nop
0F96 8D07          1347   jl299: nop
                   1348 fwd:
0F98 9E08          1349   ret
0F9A               1350 END tproc
                   1351 END t

   0 errors
Assembly complete
