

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
0004 0760' 
0006 DC54            17   callr jl000
0008 5E06  8000'     18   jpr eq,jl001
000C 0762' 
000E 5E0E  8000'     19   jpr nz,jl002
0012 0764' 
0014 5E07  8000'     20   jpr ult,jl003
0018 0766' 
001A 5E04  8000'     21   jpr ov,jl004
001E 0768' 
0020 5E09  8000'     22   jpr ge,jl005
0024 076A' 
0026 5E08  8000'     23   jpr jl006
002A 076C' 
002C 5E06  8000'     24   jpr eq,jl007
0030 076E' 
0032 DC55            25   callr jl021
0034 5E0E  8000'     26   jpr nz,jl008
0038 0770' 
003A 5E07  8000'     27   jpr ult,jl009
003E 0772' 
0040 5E04  8000'     28   jpr ov,jl010
0044 0774' 
0046 5E09  8000'     29   jpr ge,jl011
004A 0776' 
004C 8D07            30   nop
004E 8D07            31   nop
0050 8D07            32   nop
0052 8D07            33   nop
0054 8D07            34   nop
0056 8D07            35   nop
0058 8D07            36   nop
005A 8D07            37   nop
005C 8D07            38   nop
005E 8D07            39   nop
0060 8D07            40   nop
0062 8D07            41   nop
0064 8D07            42   nop
0066 5E08  8000'     43   jpr jl012
006A 0778' 
006C 5E06  8000'     44   jpr eq,jl013
0070 077A' 
0072 5E0E  8000'     45   jpr nz,jl014
0076 077C' 
0078 DC63            46   callr jl042
007A 5E07  8000'     47   jpr ult,jl015
007E 077E' 
0080 5E04  8000'     48   jpr ov,jl016
0084 0780' 
0086 5E09  8000'     49   jpr ge,jl017
008A 0782' 
008C 5E08  8000'     50   jpr jl018
0090 0784' 
0092 5E06  8000'     51   jpr eq,jl019
0096 0786' 
0098 5E0E  8000'     52   jpr nz,jl020
009C 0788' 
009E 5E07  8000'     53   jpr ult,jl021
00A2 078A' 
00A4 DC64            54   callr jl063
00A6 5E04  8000'     55   jpr ov,jl022
00AA 078C' 
00AC 8D07            56   nop
00AE 8D07            57   nop
00B0 8D07            58   nop
00B2 8D07            59   nop
00B4 8D07            60   nop
00B6 8D07            61   nop
00B8 8D07            62   nop
00BA 8D07            63   nop
00BC 8D07            64   nop
00BE 8D07            65   nop
00C0 8D07            66   nop
00C2 8D07            67   nop
00C4 8D07            68   nop
00C6 8D07            69   nop
00C8 8D07            70   nop
00CA 8D07            71   nop
00CC 8D07            72   nop
00CE 8D07            73   nop
00D0 8D07            74   nop
00D2 8D07            75   nop
00D4 8D07            76   nop
00D6 8D07            77   nop
00D8 8D07            78   nop
00DA 8D07            79   nop
00DC 8D07            80   nop
00DE 8D07            81   nop
00E0 5E09  8000'     82   jpr ge,jl023
00E4 078E' 
00E6 5E08  8000'     83   jpr jl024
00EA 0790' 
00EC 5E06  8000'     84   jpr eq,jl025
00F0 0792' 
00F2 5E0E  8000'     85   jpr nz,jl026
00F6 0794' 
00F8 5E07  8000'     86   jpr ult,jl027
00FC 0796' 
00FE 5E04  8000'     87   jpr ov,jl028
0102 0798' 
0104 DC7F            88   callr jl084
0106 5E09  8000'     89   jpr ge,jl029
010A 079A' 
010C 5E08  8000'     90   jpr jl030
0110 079C' 
0112 5E06  8000'     91   jpr eq,jl031
0116 079E' 
0118 5E0E  8000'     92   jpr nz,jl032
011C 07A0' 
011E 5E07  8000'     93   jpr ult,jl033
0122 07A2' 
0124 8D07            94   nop
0126 8D07            95   nop
0128 8D07            96   nop
012A 8D07            97   nop
012C 8D07            98   nop
012E 8D07            99   nop
0130 8D07           100   nop
0132 8D07           101   nop
0134 8D07           102   nop
0136 8D07           103   nop
0138 8D07           104   nop
013A 8D07           105   nop
013C 8D07           106   nop
013E 8D07           107   nop
0140 8D07           108   nop
0142 8D07           109   nop
0144 8D07           110   nop
0146 8D07           111   nop
0148 8D07           112   nop
014A 8D07           113   nop
014C 8D07           114   nop
014E 8D07           115   nop
0150 8D07           116   nop
0152 8D07           117   nop
0154 8D07           118   nop
0156 8D07           119   nop
0158 8D07           120   nop
015A 8D07           121   nop
015C 8D07           122   nop
015E 8D07           123   nop
0160 8D07           124   nop
0162 8D07           125   nop
0164 8D07           126   nop
0166 8D07           127   nop
0168 8D07           128   nop
016A 8D07           129   nop
016C 8D07           130   nop
016E 8D07           131   nop
0170 8D07           132   nop
0172 5E04  8000'    133   jpr ov,jl034
0176 07A4' 
0178 5E09  8000'    134   jpr ge,jl035
017C 07A6' 
017E DCA7           135   callr jl105
0180 5E08  8000'    136   jpr jl036
0184 07A8' 
0186 5E06  8000'    137   jpr eq,jl037
018A 07AA' 
018C 5E0E  8000'    138   jpr nz,jl038
0190 07AC' 
0192 5E07  8000'    139   jpr ult,jl039
0196 07AE' 
0198 5E04  8000'    140   jpr ov,jl040
019C 07B0' 
019E 5E09  8000'    141   jpr ge,jl041
01A2 07B2' 
01A4 5E08  8000'    142   jpr jl042
01A8 07B4' 
01AA DCA8           143   callr jl126
01AC 5E06  8000'    144   jpr eq,jl043
01B0 07B6' 
01B2 5E0E  8000'    145   jpr nz,jl044
01B6 07B8' 
01B8 8D07           146   nop
01BA 8D07           147   nop
01BC 8D07           148   nop
01BE 8D07           149   nop
01C0 8D07           150   nop
01C2 8D07           151   nop
01C4 8D07           152   nop
01C6 8D07           153   nop
01C8 8D07           154   nop
01CA 8D07           155   nop
01CC 8D07           156   nop
01CE 8D07           157   nop
01D0 8D07           158   nop
01D2 8D07           159   nop
01D4 8D07           160   nop
01D6 8D07           161   nop
01D8 8D07           162   nop
01DA 8D07           163   nop
01DC 8D07           164   nop
01DE 8D07           165   nop
01E0 8D07           166   nop
01E2 8D07           167   nop
01E4 8D07           168   nop
01E6 8D07           169   nop
01E8 8D07           170   nop
01EA 8D07           171   nop
01EC 8D07           172   nop
01EE 8D07           173   nop
01F0 8D07           174   nop
01F2 8D07           175   nop
01F4 8D07           176   nop
01F6 8D07           177   nop
01F8 8D07           178   nop
01FA 8D07           179   nop
01FC 8D07           180   nop
01FE 8D07           181   nop
0200 8D07           182   nop
0202 8D07           183   nop
0204 8D07           184   nop
0206 8D07           185   nop
0208 8D07           186   nop
020A 8D07           187   nop
020C 8D07           188   nop
020E 8D07           189   nop
0210 8D07           190   nop
0212 8D07           191   nop
0214 8D07           192   nop
0216 8D07           193   nop
0218 8D07           194   nop
021A 8D07           195   nop
021C 8D07           196   nop
021E 8D07           197   nop
0220 5E07  8000'    198   jpr ult,jl045
0224 07BA' 
0226 5E04  8000'    199   jpr ov,jl046
022A 07BC' 
022C 5E09  8000'    200   jpr ge,jl047
0230 07BE' 
0232 5E08  8000'    201   jpr jl048
0236 07C0' 
0238 5E06  8000'    202   jpr eq,jl049
023C 07C2' 
023E DCDD           203   callr jl147
0240 5E0E  8000'    204   jpr nz,jl050
0244 07C4' 
0246 5E07  8000'    205   jpr ult,jl051
024A 07C6' 
024C 5E04  8000'    206   jpr ov,jl052
0250 07C8' 
0252 5E09  8000'    207   jpr ge,jl053
0256 07CA' 
0258 5E08  8000'    208   jpr jl054
025C 07CC' 
025E 5E06  8000'    209   jpr eq,jl055
0262 07CE' 
0264 5E0E  8000'    210   jpr nz,jl056
0268 07D0' 
026A DCDE           211   callr jl168
026C 5E07  8000'    212   jpr ult,jl057
0270 07D2' 
0272 5E04  8000'    213   jpr ov,jl058
0276 07D4' 
0278 5E09  8000'    214   jpr ge,jl059
027C 07D6' 
027E 5E08  8000'    215   jpr jl060
0282 07D8' 
0284 5E06  8000'    216   jpr eq,jl061
0288 07DA' 
028A 5E0E  8000'    217   jpr nz,jl062
028E 07DC' 
0290 5E07  8000'    218   jpr ult,jl063
0294 07DE' 
0296 DD8F           219   callr jl013
0298 5E04  8000'    220   jpr ov,jl064
029C 07E0' 
029E 5E09  8000'    221   jpr ge,jl065
02A2 07E2' 
02A4 5E08  8000'    222   jpr jl066
02A8 07E4' 
02AA 8D07           223   nop
02AC 8D07           224   nop
02AE 8D07           225   nop
02B0 8D07           226   nop
02B2 8D07           227   nop
02B4 8D07           228   nop
02B6 8D07           229   nop
02B8 8D07           230   nop
02BA 8D07           231   nop
02BC 8D07           232   nop
02BE 8D07           233   nop
02C0 8D07           234   nop
02C2 8D07           235   nop
02C4 5E06  8000'    236   jpr eq,jl067
02C8 07E6' 
02CA 5E0E  8000'    237   jpr nz,jl068
02CE 07E8' 
02D0 5E07  8000'    238   jpr ult,jl069
02D4 07EA' 
02D6 5E04  8000'    239   jpr ov,jl070
02DA 07EC' 
02DC DD9D           240   callr jl034
02DE 5E09  8000'    241   jpr ge,jl071
02E2 07EE' 
02E4 5E08  8000'    242   jpr jl072
02E8 07F0' 
02EA 5E06  8000'    243   jpr eq,jl073
02EE 07F2' 
02F0 5E0E  8000'    244   jpr nz,jl074
02F4 07F4' 
02F6 5E07  8000'    245   jpr ult,jl075
02FA 07F6' 
02FC 5E04  8000'    246   jpr ov,jl076
0300 07F8' 
0302 5E09  8000'    247   jpr ge,jl077
0306 07FA' 
0308 DD9E           248   callr jl055
030A 8D07           249   nop
030C 8D07           250   nop
030E 8D07           251   nop
0310 8D07           252   nop
0312 8D07           253   nop
0314 8D07           254   nop
0316 8D07           255   nop
0318 8D07           256   nop
031A 8D07           257   nop
031C 8D07           258   nop
031E 8D07           259   nop
0320 8D07           260   nop
0322 8D07           261   nop
0324 8D07           262   nop
0326 8D07           263   nop
0328 8D07           264   nop
032A 8D07           265   nop
032C 8D07           266   nop
032E 8D07           267   nop
0330 8D07           268   nop
0332 8D07           269   nop
0334 8D07           270   nop
0336 8D07           271   nop
0338 8D07           272   nop
033A 8D07           273   nop
033C 8D07           274   nop
033E 5E08  8000'    275   jpr jl078
0342 07FC' 
0344 5E06  8000'    276   jpr eq,jl079
0348 07FE' 
034A 5E0E  8000'    277   jpr nz,jl080
034E 0800' 
0350 5E07  8000'    278   jpr ult,jl081
0354 0802' 
0356 5E04  8000'    279   jpr ov,jl082
035A 0804' 
035C 5E09  8000'    280   jpr ge,jl083
0360 0806' 
0362 5E08  8000'    281   jpr jl084
0366 0808' 
0368 DDB9           282   callr jl076
036A 5E06  8000'    283   jpr eq,jl085
036E 080A' 
0370 5E0E  8000'    284   jpr nz,jl086
0374 080C' 
0376 5E07  8000'    285   jpr ult,jl087
037A 080E' 
037C 5E04  8000'    286   jpr ov,jl088
0380 0810' 
0382 8D07           287   nop
0384 8D07           288   nop
0386 8D07           289   nop
0388 8D07           290   nop
038A 8D07           291   nop
038C 8D07           292   nop
038E 8D07           293   nop
0390 8D07           294   nop
0392 8D07           295   nop
0394 8D07           296   nop
0396 8D07           297   nop
0398 8D07           298   nop
039A 8D07           299   nop
039C 8D07           300   nop
039E 8D07           301   nop
03A0 8D07           302   nop
03A2 8D07           303   nop
03A4 8D07           304   nop
03A6 8D07           305   nop
03A8 8D07           306   nop
03AA 8D07           307   nop
03AC 8D07           308   nop
03AE 8D07           309   nop
03B0 8D07           310   nop
03B2 8D07           311   nop
03B4 8D07           312   nop
03B6 8D07           313   nop
03B8 8D07           314   nop
03BA 8D07           315   nop
03BC 8D07           316   nop
03BE 8D07           317   nop
03C0 8D07           318   nop
03C2 8D07           319   nop
03C4 8D07           320   nop
03C6 8D07           321   nop
03C8 8D07           322   nop
03CA 8D07           323   nop
03CC 8D07           324   nop
03CE 8D07           325   nop
03D0 5E09  8000'    326   jpr ge,jl089
03D4 0812' 
03D6 5E08  8000'    327   jpr jl090
03DA 0814' 
03DC 5E06  8000'    328   jpr eq,jl091
03E0 0816' 
03E2 DDE1           329   callr jl097
03E4 5E0E  8000'    330   jpr nz,jl092
03E8 0818' 
03EA 5E07  8000'    331   jpr ult,jl093
03EE 081A' 
03F0 5E04  8000'    332   jpr ov,jl094
03F4 081C' 
03F6 5E09  8000'    333   jpr ge,jl095
03FA 081E' 
03FC 5E08  8000'    334   jpr jl096
0400 0820' 
0402 5E06  8000'    335   jpr eq,jl097
0406 0822' 
0408 5E0E  8000'    336   jpr nz,jl098
040C 0824' 
040E DDE2           337   callr jl118
0410 5E07  8000'    338   jpr ult,jl099
0414 0826' 
0416 8D07           339   nop
0418 8D07           340   nop
041A 8D07           341   nop
041C 8D07           342   nop
041E 8D07           343   nop
0420 8D07           344   nop
0422 8D07           345   nop
0424 8D07           346   nop
0426 8D07           347   nop
0428 8D07           348   nop
042A 8D07           349   nop
042C 8D07           350   nop
042E 8D07           351   nop
0430 8D07           352   nop
0432 8D07           353   nop
0434 8D07           354   nop
0436 8D07           355   nop
0438 8D07           356   nop
043A 8D07           357   nop
043C 8D07           358   nop
043E 8D07           359   nop
0440 8D07           360   nop
0442 8D07           361   nop
0444 8D07           362   nop
0446 8D07           363   nop
0448 8D07           364   nop
044A 8D07           365   nop
044C 8D07           366   nop
044E 8D07           367   nop
0450 8D07           368   nop
0452 8D07           369   nop
0454 8D07           370   nop
0456 8D07           371   nop
0458 8D07           372   nop
045A 8D07           373   nop
045C 8D07           374   nop
045E 8D07           375   nop
0460 8D07           376   nop
0462 8D07           377   nop
0464 8D07           378   nop
0466 8D07           379   nop
0468 8D07           380   nop
046A 8D07           381   nop
046C 8D07           382   nop
046E 8D07           383   nop
0470 8D07           384   nop
0472 8D07           385   nop
0474 8D07           386   nop
0476 8D07           387   nop
0478 8D07           388   nop
047A 8D07           389   nop
047C 8D07           390   nop
047E 5E04  8000'    391   jpr ov,jl100
0482 0828' 
0484 5E09  8000'    392   jpr ge,jl101
0488 082A' 
048A 5E08  8000'    393   jpr jl102
048E 082C' 
0490 5E06  8000'    394   jpr eq,jl103
0494 082E' 
0496 5E0E  8000'    395   jpr nz,jl104
049A 0830' 
049C 5E07  8000'    396   jpr ult,jl105
04A0 0832' 
04A2 DE17           397   callr jl139
04A4 5E04  8000'    398   jpr ov,jl106
04A8 0834' 
04AA 5E09  8000'    399   jpr ge,jl107
04AE 0836' 
04B0 5E08  8000'    400   jpr jl108
04B4 0838' 
04B6 5E06  8000'    401   jpr eq,jl109
04BA 083A' 
04BC 5E0E  8000'    402   jpr nz,jl110
04C0 083C' 
04C2 5E07  8000'    403   jpr ult,jl111
04C6 083E' 
04C8 5E04  8000'    404   jpr ov,jl112
04CC 0840' 
04CE DE18           405   callr jl160
04D0 5E09  8000'    406   jpr ge,jl113
04D4 0842' 
04D6 5E08  8000'    407   jpr jl114
04DA 0844' 
04DC 5E06  8000'    408   jpr eq,jl115
04E0 0846' 
04E2 5E0E  8000'    409   jpr nz,jl116
04E6 0848' 
04E8 5E07  8000'    410   jpr ult,jl117
04EC 084A' 
04EE 5E04  8000'    411   jpr ov,jl118
04F2 084C' 
04F4 5E09  8000'    412   jpr ge,jl119
04F8 084E' 
04FA DEC9           413   callr jl005
04FC 5E08  8000'    414   jpr jl120
0500 0850' 
0502 5E06  8000'    415   jpr eq,jl121
0506 0852' 
0508 8D07           416   nop
050A 8D07           417   nop
050C 8D07           418   nop
050E 8D07           419   nop
0510 8D07           420   nop
0512 8D07           421   nop
0514 8D07           422   nop
0516 8D07           423   nop
0518 8D07           424   nop
051A 8D07           425   nop
051C 8D07           426   nop
051E 8D07           427   nop
0520 8D07           428   nop
0522 5E0E  8000'    429   jpr nz,jl122
0526 0854' 
0528 5E07  8000'    430   jpr ult,jl123
052C 0856' 
052E 5E04  8000'    431   jpr ov,jl124
0532 0858' 
0534 5E09  8000'    432   jpr ge,jl125
0538 085A' 
053A 5E08  8000'    433   jpr jl126
053E 085C' 
0540 DED7           434   callr jl026
0542 5E06  8000'    435   jpr eq,jl127
0546 085E' 
0548 5E0E  8000'    436   jpr nz,jl128
054C 0860' 
054E 5E07  8000'    437   jpr ult,jl129
0552 0862' 
0554 5E04  8000'    438   jpr ov,jl130
0558 0864' 
055A 5E09  8000'    439   jpr ge,jl131
055E 0866' 
0560 5E08  8000'    440   jpr jl132
0564 0868' 
0566 8D07           441   nop
0568 8D07           442   nop
056A 8D07           443   nop
056C 8D07           444   nop
056E 8D07           445   nop
0570 8D07           446   nop
0572 8D07           447   nop
0574 8D07           448   nop
0576 8D07           449   nop
0578 8D07           450   nop
057A 8D07           451   nop
057C 8D07           452   nop
057E 8D07           453   nop
0580 8D07           454   nop
0582 8D07           455   nop
0584 8D07           456   nop
0586 8D07           457   nop
0588 8D07           458   nop
058A 8D07           459   nop
058C 8D07           460   nop
058E 8D07           461   nop
0590 8D07           462   nop
0592 8D07           463   nop
0594 8D07           464   nop
0596 8D07           465   nop
0598 8D07           466   nop
059A 5E06  8000'    467   jpr eq,jl133
059E 086A' 
05A0 DEF2           468   callr jl047
05A2 5E0E  8000'    469   jpr nz,jl134
05A6 086C' 
05A8 5E07  8000'    470   jpr ult,jl135
05AC 086E' 
05AE 5E04  8000'    471   jpr ov,jl136
05B2 0870' 
05B4 5E09  8000'    472   jpr ge,jl137
05B8 0872' 
05BA 5E08  8000'    473   jpr jl138
05BE 0874' 
05C0 5E06  8000'    474   jpr eq,jl139
05C4 0876' 
05C6 5E0E  8000'    475   jpr nz,jl140
05CA 0878' 
05CC DEF3           476   callr jl068
05CE 5E07  8000'    477   jpr ult,jl141
05D2 087A' 
05D4 5E04  8000'    478   jpr ov,jl142
05D8 087C' 
05DA 5E09  8000'    479   jpr ge,jl143
05DE 087E' 
05E0 8D07           480   nop
05E2 8D07           481   nop
05E4 8D07           482   nop
05E6 8D07           483   nop
05E8 8D07           484   nop
05EA 8D07           485   nop
05EC 8D07           486   nop
05EE 8D07           487   nop
05F0 8D07           488   nop
05F2 8D07           489   nop
05F4 8D07           490   nop
05F6 8D07           491   nop
05F8 8D07           492   nop
05FA 8D07           493   nop
05FC 8D07           494   nop
05FE 8D07           495   nop
0600 8D07           496   nop
0602 8D07           497   nop
0604 8D07           498   nop
0606 8D07           499   nop
0608 8D07           500   nop
060A 8D07           501   nop
060C 8D07           502   nop
060E 8D07           503   nop
0610 8D07           504   nop
0612 8D07           505   nop
0614 8D07           506   nop
0616 8D07           507   nop
0618 8D07           508   nop
061A 8D07           509   nop
061C 8D07           510   nop
061E 8D07           511   nop
0620 8D07           512   nop
0622 8D07           513   nop
0624 8D07           514   nop
0626 8D07           515   nop
0628 8D07           516   nop
062A 8D07           517   nop
062C 8D07           518   nop
062E 5E08  8000'    519   jpr jl144
0632 0880' 
0634 5E06  8000'    520   jpr eq,jl145
0638 0882' 
063A 5E0E  8000'    521   jpr nz,jl146
063E 0884' 
0640 5E07  8000'    522   jpr ult,jl147
0644 0886' 
0646 DF1B           523   callr jl089
0648 5E04  8000'    524   jpr ov,jl148
064C 0888' 
064E 5E09  8000'    525   jpr ge,jl149
0652 088A' 
0654 5E08  8000'    526   jpr jl150
0658 088C' 
065A 5E06  8000'    527   jpr eq,jl151
065E 088E' 
0660 5E0E  8000'    528   jpr nz,jl152
0664 0890' 
0666 5E07  8000'    529   jpr ult,jl153
066A 0892' 
066C 5E04  8000'    530   jpr ov,jl154
0670 0894' 
0672 DF1C           531   callr jl110
0674 8D07           532   nop
0676 8D07           533   nop
0678 8D07           534   nop
067A 8D07           535   nop
067C 8D07           536   nop
067E 8D07           537   nop
0680 8D07           538   nop
0682 8D07           539   nop
0684 8D07           540   nop
0686 8D07           541   nop
0688 8D07           542   nop
068A 8D07           543   nop
068C 8D07           544   nop
068E 8D07           545   nop
0690 8D07           546   nop
0692 8D07           547   nop
0694 8D07           548   nop
0696 8D07           549   nop
0698 8D07           550   nop
069A 8D07           551   nop
069C 8D07           552   nop
069E 8D07           553   nop
06A0 8D07           554   nop
06A2 8D07           555   nop
06A4 8D07           556   nop
06A6 8D07           557   nop
06A8 8D07           558   nop
06AA 8D07           559   nop
06AC 8D07           560   nop
06AE 8D07           561   nop
06B0 8D07           562   nop
06B2 8D07           563   nop
06B4 8D07           564   nop
06B6 8D07           565   nop
06B8 8D07           566   nop
06BA 8D07           567   nop
06BC 8D07           568   nop
06BE 8D07           569   nop
06C0 8D07           570   nop
06C2 8D07           571   nop
06C4 8D07           572   nop
06C6 8D07           573   nop
06C8 8D07           574   nop
06CA 8D07           575   nop
06CC 8D07           576   nop
06CE 8D07           577   nop
06D0 8D07           578   nop
06D2 8D07           579   nop
06D4 8D07           580   nop
06D6 8D07           581   nop
06D8 8D07           582   nop
06DA 8D07           583   nop
06DC 5E09  8000'    584   jpr ge,jl155
06E0 0896' 
06E2 5E08  8000'    585   jpr jl156
06E6 0898' 
06E8 5E06  8000'    586   jpr eq,jl157
06EC 089A' 
06EE 5E0E  8000'    587   jpr nz,jl158
06F2 089C' 
06F4 5E07  8000'    588   jpr ult,jl159
06F8 089E' 
06FA 5E04  8000'    589   jpr ov,jl160
06FE 08A0' 
0700 5E09  8000'    590   jpr ge,jl161
0704 08A2' 
0706 DF51           591   callr jl131
0708 5E08  8000'    592   jpr jl162
070C 08A4' 
070E 5E06  8000'    593   jpr eq,jl163
0712 08A6' 
0714 5E0E  8000'    594   jpr nz,jl164
0718 08A8' 
071A 5E07  8000'    595   jpr ult,jl165
071E 08AA' 
0720 5E04  8000'    596   jpr ov,jl166
0724 08AC' 
0726 5E09  8000'    597   jpr ge,jl167
072A 08AE' 
072C 5E08  8000'    598   jpr jl168
0730 08B0' 
0732 DF52           599   callr jl152
0734 5E06  8000'    600   jpr eq,jl169
0738 08B2' 
073A 5E0E  8000'    601   jpr nz,jl170
073E 08B4' 
0740 5E07  8000'    602   jpr ult,jl171
0744 08B6' 
0746 5E04  8000'    603   jpr ov,jl172
074A 08B8' 
074C 5E09  8000'    604   jpr ge,jl173
0750 08BA' 
0752 5E08  8000'    605   jpr jl174
0756 08BC' 
0758 5E06  8000'    606   jpr eq,jl175
075C 08BE' 
075E DF53           607   callr jl173
0760 8D07           608   jl000: nop
0762 8D07           609   jl001: nop
0764 8D07           610   jl002: nop
0766 8D07           611   jl003: nop
0768 8D07           612   jl004: nop
076A 8D07           613   jl005: nop
076C 8D07           614   jl006: nop
076E 8D07           615   jl007: nop
0770 8D07           616   jl008: nop
0772 8D07           617   jl009: nop
0774 8D07           618   jl010: nop
0776 8D07           619   jl011: nop
0778 8D07           620   jl012: nop
077A 8D07           621   jl013: nop
077C 8D07           622   jl014: nop
077E 8D07           623   jl015: nop
0780 8D07           624   jl016: nop
0782 8D07           625   jl017: nop
0784 8D07           626   jl018: nop
0786 8D07           627   jl019: nop
0788 8D07           628   jl020: nop
078A 8D07           629   jl021: nop
078C 8D07           630   jl022: nop
078E 8D07           631   jl023: nop
0790 8D07           632   jl024: nop
0792 8D07           633   jl025: nop
0794 8D07           634   jl026: nop
0796 8D07           635   jl027: nop
0798 8D07           636   jl028: nop
079A 8D07           637   jl029: nop
079C 8D07           638   jl030: nop
079E 8D07           639   jl031: nop
07A0 8D07           640   jl032: nop
07A2 8D07           641   jl033: nop
07A4 8D07           642   jl034: nop
07A6 8D07           643   jl035: nop
07A8 8D07           644   jl036: nop
07AA 8D07           645   jl037: nop
07AC 8D07           646   jl038: nop
07AE 8D07           647   jl039: nop
07B0 8D07           648   jl040: nop
07B2 8D07           649   jl041: nop
07B4 8D07           650   jl042: nop
07B6 8D07           651   jl043: nop
07B8 8D07           652   jl044: nop
07BA 8D07           653   jl045: nop
07BC 8D07           654   jl046: nop
07BE 8D07           655   jl047: nop
07C0 8D07           656   jl048: nop
07C2 8D07           657   jl049: nop
07C4 8D07           658   jl050: nop
07C6 8D07           659   jl051: nop
07C8 8D07           660   jl052: nop
07CA 8D07           661   jl053: nop
07CC 8D07           662   jl054: nop
07CE 8D07           663   jl055: nop
07D0 8D07           664   jl056: nop
07D2 8D07           665   jl057: nop
07D4 8D07           666   jl058: nop
07D6 8D07           667   jl059: nop
07D8 8D07           668   jl060: nop
07DA 8D07           669   jl061: nop
07DC 8D07           670   jl062: nop
07DE 8D07           671   jl063: nop
07E0 8D07           672   jl064: nop
07E2 8D07           673   jl065: nop
07E4 8D07           674   jl066: nop
07E6 8D07           675   jl067: nop
07E8 8D07           676   jl068: nop
07EA 8D07           677   jl069: nop
07EC 8D07           678   jl070: nop
07EE 8D07           679   jl071: nop
07F0 8D07           680   jl072: nop
07F2 8D07           681   jl073: nop
07F4 8D07           682   jl074: nop
07F6 8D07           683   jl075: nop
07F8 8D07           684   jl076: nop
07FA 8D07           685   jl077: nop
07FC 8D07           686   jl078: nop
07FE 8D07           687   jl079: nop
0800 8D07           688   jl080: nop
0802 8D07           689   jl081: nop
0804 8D07           690   jl082: nop
0806 8D07           691   jl083: nop
0808 8D07           692   jl084: nop
080A 8D07           693   jl085: nop
080C 8D07           694   jl086: nop
080E 8D07           695   jl087: nop
0810 8D07           696   jl088: nop
0812 8D07           697   jl089: nop
0814 8D07           698   jl090: nop
0816 8D07           699   jl091: nop
0818 8D07           700   jl092: nop
081A 8D07           701   jl093: nop
081C 8D07           702   jl094: nop
081E 8D07           703   jl095: nop
0820 8D07           704   jl096: nop
0822 8D07           705   jl097: nop
0824 8D07           706   jl098: nop
0826 8D07           707   jl099: nop
0828 8D07           708   jl100: nop
082A 8D07           709   jl101: nop
082C 8D07           710   jl102: nop
082E 8D07           711   jl103: nop
0830 8D07           712   jl104: nop
0832 8D07           713   jl105: nop
0834 8D07           714   jl106: nop
0836 8D07           715   jl107: nop
0838 8D07           716   jl108: nop
083A 8D07           717   jl109: nop
083C 8D07           718   jl110: nop
083E 8D07           719   jl111: nop
0840 8D07           720   jl112: nop
0842 8D07           721   jl113: nop
0844 8D07           722   jl114: nop
0846 8D07           723   jl115: nop
0848 8D07           724   jl116: nop
084A 8D07           725   jl117: nop
084C 8D07           726   jl118: nop
084E 8D07           727   jl119: nop
0850 8D07           728   jl120: nop
0852 8D07           729   jl121: nop
0854 8D07           730   jl122: nop
0856 8D07           731   jl123: nop
0858 8D07           732   jl124: nop
085A 8D07           733   jl125: nop
085C 8D07           734   jl126: nop
085E 8D07           735   jl127: nop
0860 8D07           736   jl128: nop
0862 8D07           737   jl129: nop
0864 8D07           738   jl130: nop
0866 8D07           739   jl131: nop
0868 8D07           740   jl132: nop
086A 8D07           741   jl133: nop
086C 8D07           742   jl134: nop
086E 8D07           743   jl135: nop
0870 8D07           744   jl136: nop
0872 8D07           745   jl137: nop
0874 8D07           746   jl138: nop
0876 8D07           747   jl139: nop
0878 8D07           748   jl140: nop
087A 8D07           749   jl141: nop
087C 8D07           750   jl142: nop
087E 8D07           751   jl143: nop
0880 8D07           752   jl144: nop
0882 8D07           753   jl145: nop
0884 8D07           754   jl146: nop
0886 8D07           755   jl147: nop
0888 8D07           756   jl148: nop
088A 8D07           757   jl149: nop
088C 8D07           758   jl150: nop
088E 8D07           759   jl151: nop
0890 8D07           760   jl152: nop
0892 8D07           761   jl153: nop
0894 8D07           762   jl154: nop
0896 8D07           763   jl155: nop
0898 8D07           764   jl156: nop
089A 8D07           765   jl157: nop
089C 8D07           766   jl158: nop
089E 8D07           767   jl159: nop
08A0 8D07           768   jl160: nop
08A2 8D07           769   jl161: nop
08A4 8D07           770   jl162: nop
08A6 8D07           771   jl163: nop
08A8 8D07           772   jl164: nop
08AA 8D07           773   jl165: nop
08AC 8D07           774   jl166: nop
08AE 8D07           775   jl167: nop
08B0 8D07           776   jl168: nop
08B2 8D07           777   jl169: nop
08B4 8D07           778   jl170: nop
08B6 8D07           779   jl171: nop
08B8 8D07           780   jl172: nop
08BA 8D07           781   jl173: nop
08BC 8D07           782   jl174: nop
08BE 8D07           783   jl175: nop
                    784 fwd:
08C0 9E08           785   ret
08C2                786 END tproc
                    787 END t

   0 errors
Assembly complete
