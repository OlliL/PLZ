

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
0000 5E08  0600'     15   jpr jl000
0004 DD03            16   callr jl000
0006 5E06  0602'     17   jpr eq,jl001
000A 5E0E  0604'     18   jpr nz,jl002
000E 5E07  0606'     19   jpr ult,jl003
0012 5E04  0608'     20   jpr ov,jl004
0016 5E09  060A'     21   jpr ge,jl005
001A 5E08  060C'     22   jpr jl006
001E 5E06  060E'     23   jpr eq,jl007
0022 DCFD            24   callr jl021
0024 5E0E  0610'     25   jpr nz,jl008
0028 5E07  0612'     26   jpr ult,jl009
002C 5E04  0614'     27   jpr ov,jl010
0030 5E09  0616'     28   jpr ge,jl011
0034 8D07            29   nop
0036 8D07            30   nop
0038 8D07            31   nop
003A 8D07            32   nop
003C 8D07            33   nop
003E 8D07            34   nop
0040 8D07            35   nop
0042 8D07            36   nop
0044 8D07            37   nop
0046 8D07            38   nop
0048 8D07            39   nop
004A 8D07            40   nop
004C 8D07            41   nop
004E 5E08  0618'     42   jpr jl012
0052 5E06  061A'     43   jpr eq,jl013
0056 5E0E  061C'     44   jpr nz,jl014
005A DD04            45   callr jl042
005C 5E07  061E'     46   jpr ult,jl015
0060 5E04  0620'     47   jpr ov,jl016
0064 5E09  0622'     48   jpr ge,jl017
0068 5E08  0624'     49   jpr jl018
006C 5E06  0626'     50   jpr eq,jl019
0070 5E0E  0628'     51   jpr nz,jl020
0074 5E07  062A'     52   jpr ult,jl021
0078 DCFE            53   callr jl063
007A 5E04  062C'     54   jpr ov,jl022
007E 8D07            55   nop
0080 8D07            56   nop
0082 8D07            57   nop
0084 8D07            58   nop
0086 8D07            59   nop
0088 8D07            60   nop
008A 8D07            61   nop
008C 8D07            62   nop
008E 8D07            63   nop
0090 8D07            64   nop
0092 8D07            65   nop
0094 8D07            66   nop
0096 8D07            67   nop
0098 8D07            68   nop
009A 8D07            69   nop
009C 8D07            70   nop
009E 8D07            71   nop
00A0 8D07            72   nop
00A2 8D07            73   nop
00A4 8D07            74   nop
00A6 8D07            75   nop
00A8 8D07            76   nop
00AA 8D07            77   nop
00AC 8D07            78   nop
00AE 8D07            79   nop
00B0 8D07            80   nop
00B2 5E09  062E'     81   jpr ge,jl023
00B6 5E08  0630'     82   jpr jl024
00BA 5E06  0632'     83   jpr eq,jl025
00BE 5E0E  0634'     84   jpr nz,jl026
00C2 5E07  0636'     85   jpr ult,jl027
00C6 5E04  0638'     86   jpr ov,jl028
00CA DD12            87   callr jl084
00CC 5E09  063A'     88   jpr ge,jl029
00D0 5E08  063C'     89   jpr jl030
00D4 5E06  063E'     90   jpr eq,jl031
00D8 5E0E  0640'     91   jpr nz,jl032
00DC 5E07  0642'     92   jpr ult,jl033
00E0 8D07            93   nop
00E2 8D07            94   nop
00E4 8D07            95   nop
00E6 8D07            96   nop
00E8 8D07            97   nop
00EA 8D07            98   nop
00EC 8D07            99   nop
00EE 8D07           100   nop
00F0 8D07           101   nop
00F2 8D07           102   nop
00F4 8D07           103   nop
00F6 8D07           104   nop
00F8 8D07           105   nop
00FA 8D07           106   nop
00FC 8D07           107   nop
00FE 8D07           108   nop
0100 8D07           109   nop
0102 8D07           110   nop
0104 8D07           111   nop
0106 8D07           112   nop
0108 8D07           113   nop
010A 8D07           114   nop
010C 8D07           115   nop
010E 8D07           116   nop
0110 8D07           117   nop
0112 8D07           118   nop
0114 8D07           119   nop
0116 8D07           120   nop
0118 8D07           121   nop
011A 8D07           122   nop
011C 8D07           123   nop
011E 8D07           124   nop
0120 8D07           125   nop
0122 8D07           126   nop
0124 8D07           127   nop
0126 8D07           128   nop
0128 8D07           129   nop
012A 8D07           130   nop
012C 8D07           131   nop
012E 5E04  0644'    132   jpr ov,jl034
0132 5E09  0646'    133   jpr ge,jl035
0136 DD33           134   callr jl105
0138 5E08  0648'    135   jpr jl036
013C 5E06  064A'    136   jpr eq,jl037
0140 5E0E  064C'    137   jpr nz,jl038
0144 5E07  064E'    138   jpr ult,jl039
0148 5E04  0650'    139   jpr ov,jl040
014C 5E09  0652'    140   jpr ge,jl041
0150 5E08  0654'    141   jpr jl042
0154 DD2D           142   callr jl126
0156 5E06  0656'    143   jpr eq,jl043
015A 5E0E  0658'    144   jpr nz,jl044
015E 8D07           145   nop
0160 8D07           146   nop
0162 8D07           147   nop
0164 8D07           148   nop
0166 8D07           149   nop
0168 8D07           150   nop
016A 8D07           151   nop
016C 8D07           152   nop
016E 8D07           153   nop
0170 8D07           154   nop
0172 8D07           155   nop
0174 8D07           156   nop
0176 8D07           157   nop
0178 8D07           158   nop
017A 8D07           159   nop
017C 8D07           160   nop
017E 8D07           161   nop
0180 8D07           162   nop
0182 8D07           163   nop
0184 8D07           164   nop
0186 8D07           165   nop
0188 8D07           166   nop
018A 8D07           167   nop
018C 8D07           168   nop
018E 8D07           169   nop
0190 8D07           170   nop
0192 8D07           171   nop
0194 8D07           172   nop
0196 8D07           173   nop
0198 8D07           174   nop
019A 8D07           175   nop
019C 8D07           176   nop
019E 8D07           177   nop
01A0 8D07           178   nop
01A2 8D07           179   nop
01A4 8D07           180   nop
01A6 8D07           181   nop
01A8 8D07           182   nop
01AA 8D07           183   nop
01AC 8D07           184   nop
01AE 8D07           185   nop
01B0 8D07           186   nop
01B2 8D07           187   nop
01B4 8D07           188   nop
01B6 8D07           189   nop
01B8 8D07           190   nop
01BA 8D07           191   nop
01BC 8D07           192   nop
01BE 8D07           193   nop
01C0 8D07           194   nop
01C2 8D07           195   nop
01C4 8D07           196   nop
01C6 5E07  065A'    197   jpr ult,jl045
01CA 5E04  065C'    198   jpr ov,jl046
01CE 5E09  065E'    199   jpr ge,jl047
01D2 5E08  0660'    200   jpr jl048
01D6 5E06  0662'    201   jpr eq,jl049
01DA DD5B           202   callr jl147
01DC 5E0E  0664'    203   jpr nz,jl050
01E0 5E07  0666'    204   jpr ult,jl051
01E4 5E04  0668'    205   jpr ov,jl052
01E8 5E09  066A'    206   jpr ge,jl053
01EC 5E08  066C'    207   jpr jl054
01F0 5E06  066E'    208   jpr eq,jl055
01F4 5E0E  0670'    209   jpr nz,jl056
01F8 DD55           210   callr jl168
01FA 5E07  0672'    211   jpr ult,jl057
01FE 5E04  0674'    212   jpr ov,jl058
0202 5E09  0676'    213   jpr ge,jl059
0206 5E08  0678'    214   jpr jl060
020A 5E06  067A'    215   jpr eq,jl061
020E 5E0E  067C'    216   jpr nz,jl062
0212 5E07  067E'    217   jpr ult,jl063
0216 DDFF           218   callr jl013
0218 5E04  0680'    219   jpr ov,jl064
021C 5E09  0682'    220   jpr ge,jl065
0220 5E08  0684'    221   jpr jl066
0224 8D07           222   nop
0226 8D07           223   nop
0228 8D07           224   nop
022A 8D07           225   nop
022C 8D07           226   nop
022E 8D07           227   nop
0230 8D07           228   nop
0232 8D07           229   nop
0234 8D07           230   nop
0236 8D07           231   nop
0238 8D07           232   nop
023A 8D07           233   nop
023C 8D07           234   nop
023E 5E06  0686'    235   jpr eq,jl067
0242 5E0E  0688'    236   jpr nz,jl068
0246 5E07  068A'    237   jpr ult,jl069
024A 5E04  068C'    238   jpr ov,jl070
024E DE06           239   callr jl034
0250 5E09  068E'    240   jpr ge,jl071
0254 5E08  0690'    241   jpr jl072
0258 5E06  0692'    242   jpr eq,jl073
025C 5E0E  0694'    243   jpr nz,jl074
0260 5E07  0696'    244   jpr ult,jl075
0264 5E04  0698'    245   jpr ov,jl076
0268 5E09  069A'    246   jpr ge,jl077
026C DE00           247   callr jl055
026E 8D07           248   nop
0270 8D07           249   nop
0272 8D07           250   nop
0274 8D07           251   nop
0276 8D07           252   nop
0278 8D07           253   nop
027A 8D07           254   nop
027C 8D07           255   nop
027E 8D07           256   nop
0280 8D07           257   nop
0282 8D07           258   nop
0284 8D07           259   nop
0286 8D07           260   nop
0288 8D07           261   nop
028A 8D07           262   nop
028C 8D07           263   nop
028E 8D07           264   nop
0290 8D07           265   nop
0292 8D07           266   nop
0294 8D07           267   nop
0296 8D07           268   nop
0298 8D07           269   nop
029A 8D07           270   nop
029C 8D07           271   nop
029E 8D07           272   nop
02A0 8D07           273   nop
02A2 5E08  069C'    274   jpr jl078
02A6 5E06  069E'    275   jpr eq,jl079
02AA 5E0E  06A0'    276   jpr nz,jl080
02AE 5E07  06A2'    277   jpr ult,jl081
02B2 5E04  06A4'    278   jpr ov,jl082
02B6 5E09  06A6'    279   jpr ge,jl083
02BA 5E08  06A8'    280   jpr jl084
02BE DE14           281   callr jl076
02C0 5E06  06AA'    282   jpr eq,jl085
02C4 5E0E  06AC'    283   jpr nz,jl086
02C8 5E07  06AE'    284   jpr ult,jl087
02CC 5E04  06B0'    285   jpr ov,jl088
02D0 8D07           286   nop
02D2 8D07           287   nop
02D4 8D07           288   nop
02D6 8D07           289   nop
02D8 8D07           290   nop
02DA 8D07           291   nop
02DC 8D07           292   nop
02DE 8D07           293   nop
02E0 8D07           294   nop
02E2 8D07           295   nop
02E4 8D07           296   nop
02E6 8D07           297   nop
02E8 8D07           298   nop
02EA 8D07           299   nop
02EC 8D07           300   nop
02EE 8D07           301   nop
02F0 8D07           302   nop
02F2 8D07           303   nop
02F4 8D07           304   nop
02F6 8D07           305   nop
02F8 8D07           306   nop
02FA 8D07           307   nop
02FC 8D07           308   nop
02FE 8D07           309   nop
0300 8D07           310   nop
0302 8D07           311   nop
0304 8D07           312   nop
0306 8D07           313   nop
0308 8D07           314   nop
030A 8D07           315   nop
030C 8D07           316   nop
030E 8D07           317   nop
0310 8D07           318   nop
0312 8D07           319   nop
0314 8D07           320   nop
0316 8D07           321   nop
0318 8D07           322   nop
031A 8D07           323   nop
031C 8D07           324   nop
031E 5E09  06B2'    325   jpr ge,jl089
0322 5E08  06B4'    326   jpr jl090
0326 5E06  06B6'    327   jpr eq,jl091
032A DE35           328   callr jl097
032C 5E0E  06B8'    329   jpr nz,jl092
0330 5E07  06BA'    330   jpr ult,jl093
0334 5E04  06BC'    331   jpr ov,jl094
0338 5E09  06BE'    332   jpr ge,jl095
033C 5E08  06C0'    333   jpr jl096
0340 5E06  06C2'    334   jpr eq,jl097
0344 5E0E  06C4'    335   jpr nz,jl098
0348 DE2F           336   callr jl118
034A 5E07  06C6'    337   jpr ult,jl099
034E 8D07           338   nop
0350 8D07           339   nop
0352 8D07           340   nop
0354 8D07           341   nop
0356 8D07           342   nop
0358 8D07           343   nop
035A 8D07           344   nop
035C 8D07           345   nop
035E 8D07           346   nop
0360 8D07           347   nop
0362 8D07           348   nop
0364 8D07           349   nop
0366 8D07           350   nop
0368 8D07           351   nop
036A 8D07           352   nop
036C 8D07           353   nop
036E 8D07           354   nop
0370 8D07           355   nop
0372 8D07           356   nop
0374 8D07           357   nop
0376 8D07           358   nop
0378 8D07           359   nop
037A 8D07           360   nop
037C 8D07           361   nop
037E 8D07           362   nop
0380 8D07           363   nop
0382 8D07           364   nop
0384 8D07           365   nop
0386 8D07           366   nop
0388 8D07           367   nop
038A 8D07           368   nop
038C 8D07           369   nop
038E 8D07           370   nop
0390 8D07           371   nop
0392 8D07           372   nop
0394 8D07           373   nop
0396 8D07           374   nop
0398 8D07           375   nop
039A 8D07           376   nop
039C 8D07           377   nop
039E 8D07           378   nop
03A0 8D07           379   nop
03A2 8D07           380   nop
03A4 8D07           381   nop
03A6 8D07           382   nop
03A8 8D07           383   nop
03AA 8D07           384   nop
03AC 8D07           385   nop
03AE 8D07           386   nop
03B0 8D07           387   nop
03B2 8D07           388   nop
03B4 8D07           389   nop
03B6 5E04  06C8'    390   jpr ov,jl100
03BA 5E09  06CA'    391   jpr ge,jl101
03BE 5E08  06CC'    392   jpr jl102
03C2 5E06  06CE'    393   jpr eq,jl103
03C6 5E0E  06D0'    394   jpr nz,jl104
03CA 5E07  06D2'    395   jpr ult,jl105
03CE DE5D           396   callr jl139
03D0 5E04  06D4'    397   jpr ov,jl106
03D4 5E09  06D6'    398   jpr ge,jl107
03D8 5E08  06D8'    399   jpr jl108
03DC 5E06  06DA'    400   jpr eq,jl109
03E0 5E0E  06DC'    401   jpr nz,jl110
03E4 5E07  06DE'    402   jpr ult,jl111
03E8 5E04  06E0'    403   jpr ov,jl112
03EC DE57           404   callr jl160
03EE 5E09  06E2'    405   jpr ge,jl113
03F2 5E08  06E4'    406   jpr jl114
03F6 5E06  06E6'    407   jpr eq,jl115
03FA 5E0E  06E8'    408   jpr nz,jl116
03FE 5E07  06EA'    409   jpr ult,jl117
0402 5E04  06EC'    410   jpr ov,jl118
0406 5E09  06EE'    411   jpr ge,jl119
040A DF01           412   callr jl005
040C 5E08  06F0'    413   jpr jl120
0410 5E06  06F2'    414   jpr eq,jl121
0414 8D07           415   nop
0416 8D07           416   nop
0418 8D07           417   nop
041A 8D07           418   nop
041C 8D07           419   nop
041E 8D07           420   nop
0420 8D07           421   nop
0422 8D07           422   nop
0424 8D07           423   nop
0426 8D07           424   nop
0428 8D07           425   nop
042A 8D07           426   nop
042C 8D07           427   nop
042E 5E0E  06F4'    428   jpr nz,jl122
0432 5E07  06F6'    429   jpr ult,jl123
0436 5E04  06F8'    430   jpr ov,jl124
043A 5E09  06FA'    431   jpr ge,jl125
043E 5E08  06FC'    432   jpr jl126
0442 DF08           433   callr jl026
0444 5E06  06FE'    434   jpr eq,jl127
0448 5E0E  0700'    435   jpr nz,jl128
044C 5E07  0702'    436   jpr ult,jl129
0450 5E04  0704'    437   jpr ov,jl130
0454 5E09  0706'    438   jpr ge,jl131
0458 5E08  0708'    439   jpr jl132
045C 8D07           440   nop
045E 8D07           441   nop
0460 8D07           442   nop
0462 8D07           443   nop
0464 8D07           444   nop
0466 8D07           445   nop
0468 8D07           446   nop
046A 8D07           447   nop
046C 8D07           448   nop
046E 8D07           449   nop
0470 8D07           450   nop
0472 8D07           451   nop
0474 8D07           452   nop
0476 8D07           453   nop
0478 8D07           454   nop
047A 8D07           455   nop
047C 8D07           456   nop
047E 8D07           457   nop
0480 8D07           458   nop
0482 8D07           459   nop
0484 8D07           460   nop
0486 8D07           461   nop
0488 8D07           462   nop
048A 8D07           463   nop
048C 8D07           464   nop
048E 8D07           465   nop
0490 5E06  070A'    466   jpr eq,jl133
0494 DF1C           467   callr jl047
0496 5E0E  070C'    468   jpr nz,jl134
049A 5E07  070E'    469   jpr ult,jl135
049E 5E04  0710'    470   jpr ov,jl136
04A2 5E09  0712'    471   jpr ge,jl137
04A6 5E08  0714'    472   jpr jl138
04AA 5E06  0716'    473   jpr eq,jl139
04AE 5E0E  0718'    474   jpr nz,jl140
04B2 DF16           475   callr jl068
04B4 5E07  071A'    476   jpr ult,jl141
04B8 5E04  071C'    477   jpr ov,jl142
04BC 5E09  071E'    478   jpr ge,jl143
04C0 8D07           479   nop
04C2 8D07           480   nop
04C4 8D07           481   nop
04C6 8D07           482   nop
04C8 8D07           483   nop
04CA 8D07           484   nop
04CC 8D07           485   nop
04CE 8D07           486   nop
04D0 8D07           487   nop
04D2 8D07           488   nop
04D4 8D07           489   nop
04D6 8D07           490   nop
04D8 8D07           491   nop
04DA 8D07           492   nop
04DC 8D07           493   nop
04DE 8D07           494   nop
04E0 8D07           495   nop
04E2 8D07           496   nop
04E4 8D07           497   nop
04E6 8D07           498   nop
04E8 8D07           499   nop
04EA 8D07           500   nop
04EC 8D07           501   nop
04EE 8D07           502   nop
04F0 8D07           503   nop
04F2 8D07           504   nop
04F4 8D07           505   nop
04F6 8D07           506   nop
04F8 8D07           507   nop
04FA 8D07           508   nop
04FC 8D07           509   nop
04FE 8D07           510   nop
0500 8D07           511   nop
0502 8D07           512   nop
0504 8D07           513   nop
0506 8D07           514   nop
0508 8D07           515   nop
050A 8D07           516   nop
050C 8D07           517   nop
050E 5E08  0720'    518   jpr jl144
0512 5E06  0722'    519   jpr eq,jl145
0516 5E0E  0724'    520   jpr nz,jl146
051A 5E07  0726'    521   jpr ult,jl147
051E DF37           522   callr jl089
0520 5E04  0728'    523   jpr ov,jl148
0524 5E09  072A'    524   jpr ge,jl149
0528 5E08  072C'    525   jpr jl150
052C 5E06  072E'    526   jpr eq,jl151
0530 5E0E  0730'    527   jpr nz,jl152
0534 5E07  0732'    528   jpr ult,jl153
0538 5E04  0734'    529   jpr ov,jl154
053C DF31           530   callr jl110
053E 8D07           531   nop
0540 8D07           532   nop
0542 8D07           533   nop
0544 8D07           534   nop
0546 8D07           535   nop
0548 8D07           536   nop
054A 8D07           537   nop
054C 8D07           538   nop
054E 8D07           539   nop
0550 8D07           540   nop
0552 8D07           541   nop
0554 8D07           542   nop
0556 8D07           543   nop
0558 8D07           544   nop
055A 8D07           545   nop
055C 8D07           546   nop
055E 8D07           547   nop
0560 8D07           548   nop
0562 8D07           549   nop
0564 8D07           550   nop
0566 8D07           551   nop
0568 8D07           552   nop
056A 8D07           553   nop
056C 8D07           554   nop
056E 8D07           555   nop
0570 8D07           556   nop
0572 8D07           557   nop
0574 8D07           558   nop
0576 8D07           559   nop
0578 8D07           560   nop
057A 8D07           561   nop
057C 8D07           562   nop
057E 8D07           563   nop
0580 8D07           564   nop
0582 8D07           565   nop
0584 8D07           566   nop
0586 8D07           567   nop
0588 8D07           568   nop
058A 8D07           569   nop
058C 8D07           570   nop
058E 8D07           571   nop
0590 8D07           572   nop
0592 8D07           573   nop
0594 8D07           574   nop
0596 8D07           575   nop
0598 8D07           576   nop
059A 8D07           577   nop
059C 8D07           578   nop
059E 8D07           579   nop
05A0 8D07           580   nop
05A2 8D07           581   nop
05A4 8D07           582   nop
05A6 5E09  0736'    583   jpr ge,jl155
05AA 5E08  0738'    584   jpr jl156
05AE 5E06  073A'    585   jpr eq,jl157
05B2 5E0E  073C'    586   jpr nz,jl158
05B6 5E07  073E'    587   jpr ult,jl159
05BA 5E04  0740'    588   jpr ov,jl160
05BE 5E09  0742'    589   jpr ge,jl161
05C2 DF5F           590   callr jl131
05C4 5E08  0744'    591   jpr jl162
05C8 5E06  0746'    592   jpr eq,jl163
05CC 5E0E  0748'    593   jpr nz,jl164
05D0 5E07  074A'    594   jpr ult,jl165
05D4 5E04  074C'    595   jpr ov,jl166
05D8 5E09  074E'    596   jpr ge,jl167
05DC 5E08  0750'    597   jpr jl168
05E0 DF59           598   callr jl152
05E2 5E06  0752'    599   jpr eq,jl169
05E6 5E0E  0754'    600   jpr nz,jl170
05EA 5E07  0756'    601   jpr ult,jl171
05EE 5E04  0758'    602   jpr ov,jl172
05F2 5E09  075A'    603   jpr ge,jl173
05F6 5E08  075C'    604   jpr jl174
05FA 5E06  075E'    605   jpr eq,jl175
05FE DF53           606   callr jl173
0600 8D07           607   jl000: nop
0602 8D07           608   jl001: nop
0604 8D07           609   jl002: nop
0606 8D07           610   jl003: nop
0608 8D07           611   jl004: nop
060A 8D07           612   jl005: nop
060C 8D07           613   jl006: nop
060E 8D07           614   jl007: nop
0610 8D07           615   jl008: nop
0612 8D07           616   jl009: nop
0614 8D07           617   jl010: nop
0616 8D07           618   jl011: nop
0618 8D07           619   jl012: nop
061A 8D07           620   jl013: nop
061C 8D07           621   jl014: nop
061E 8D07           622   jl015: nop
0620 8D07           623   jl016: nop
0622 8D07           624   jl017: nop
0624 8D07           625   jl018: nop
0626 8D07           626   jl019: nop
0628 8D07           627   jl020: nop
062A 8D07           628   jl021: nop
062C 8D07           629   jl022: nop
062E 8D07           630   jl023: nop
0630 8D07           631   jl024: nop
0632 8D07           632   jl025: nop
0634 8D07           633   jl026: nop
0636 8D07           634   jl027: nop
0638 8D07           635   jl028: nop
063A 8D07           636   jl029: nop
063C 8D07           637   jl030: nop
063E 8D07           638   jl031: nop
0640 8D07           639   jl032: nop
0642 8D07           640   jl033: nop
0644 8D07           641   jl034: nop
0646 8D07           642   jl035: nop
0648 8D07           643   jl036: nop
064A 8D07           644   jl037: nop
064C 8D07           645   jl038: nop
064E 8D07           646   jl039: nop
0650 8D07           647   jl040: nop
0652 8D07           648   jl041: nop
0654 8D07           649   jl042: nop
0656 8D07           650   jl043: nop
0658 8D07           651   jl044: nop
065A 8D07           652   jl045: nop
065C 8D07           653   jl046: nop
065E 8D07           654   jl047: nop
0660 8D07           655   jl048: nop
0662 8D07           656   jl049: nop
0664 8D07           657   jl050: nop
0666 8D07           658   jl051: nop
0668 8D07           659   jl052: nop
066A 8D07           660   jl053: nop
066C 8D07           661   jl054: nop
066E 8D07           662   jl055: nop
0670 8D07           663   jl056: nop
0672 8D07           664   jl057: nop
0674 8D07           665   jl058: nop
0676 8D07           666   jl059: nop
0678 8D07           667   jl060: nop
067A 8D07           668   jl061: nop
067C 8D07           669   jl062: nop
067E 8D07           670   jl063: nop
0680 8D07           671   jl064: nop
0682 8D07           672   jl065: nop
0684 8D07           673   jl066: nop
0686 8D07           674   jl067: nop
0688 8D07           675   jl068: nop
068A 8D07           676   jl069: nop
068C 8D07           677   jl070: nop
068E 8D07           678   jl071: nop
0690 8D07           679   jl072: nop
0692 8D07           680   jl073: nop
0694 8D07           681   jl074: nop
0696 8D07           682   jl075: nop
0698 8D07           683   jl076: nop
069A 8D07           684   jl077: nop
069C 8D07           685   jl078: nop
069E 8D07           686   jl079: nop
06A0 8D07           687   jl080: nop
06A2 8D07           688   jl081: nop
06A4 8D07           689   jl082: nop
06A6 8D07           690   jl083: nop
06A8 8D07           691   jl084: nop
06AA 8D07           692   jl085: nop
06AC 8D07           693   jl086: nop
06AE 8D07           694   jl087: nop
06B0 8D07           695   jl088: nop
06B2 8D07           696   jl089: nop
06B4 8D07           697   jl090: nop
06B6 8D07           698   jl091: nop
06B8 8D07           699   jl092: nop
06BA 8D07           700   jl093: nop
06BC 8D07           701   jl094: nop
06BE 8D07           702   jl095: nop
06C0 8D07           703   jl096: nop
06C2 8D07           704   jl097: nop
06C4 8D07           705   jl098: nop
06C6 8D07           706   jl099: nop
06C8 8D07           707   jl100: nop
06CA 8D07           708   jl101: nop
06CC 8D07           709   jl102: nop
06CE 8D07           710   jl103: nop
06D0 8D07           711   jl104: nop
06D2 8D07           712   jl105: nop
06D4 8D07           713   jl106: nop
06D6 8D07           714   jl107: nop
06D8 8D07           715   jl108: nop
06DA 8D07           716   jl109: nop
06DC 8D07           717   jl110: nop
06DE 8D07           718   jl111: nop
06E0 8D07           719   jl112: nop
06E2 8D07           720   jl113: nop
06E4 8D07           721   jl114: nop
06E6 8D07           722   jl115: nop
06E8 8D07           723   jl116: nop
06EA 8D07           724   jl117: nop
06EC 8D07           725   jl118: nop
06EE 8D07           726   jl119: nop
06F0 8D07           727   jl120: nop
06F2 8D07           728   jl121: nop
06F4 8D07           729   jl122: nop
06F6 8D07           730   jl123: nop
06F8 8D07           731   jl124: nop
06FA 8D07           732   jl125: nop
06FC 8D07           733   jl126: nop
06FE 8D07           734   jl127: nop
0700 8D07           735   jl128: nop
0702 8D07           736   jl129: nop
0704 8D07           737   jl130: nop
0706 8D07           738   jl131: nop
0708 8D07           739   jl132: nop
070A 8D07           740   jl133: nop
070C 8D07           741   jl134: nop
070E 8D07           742   jl135: nop
0710 8D07           743   jl136: nop
0712 8D07           744   jl137: nop
0714 8D07           745   jl138: nop
0716 8D07           746   jl139: nop
0718 8D07           747   jl140: nop
071A 8D07           748   jl141: nop
071C 8D07           749   jl142: nop
071E 8D07           750   jl143: nop
0720 8D07           751   jl144: nop
0722 8D07           752   jl145: nop
0724 8D07           753   jl146: nop
0726 8D07           754   jl147: nop
0728 8D07           755   jl148: nop
072A 8D07           756   jl149: nop
072C 8D07           757   jl150: nop
072E 8D07           758   jl151: nop
0730 8D07           759   jl152: nop
0732 8D07           760   jl153: nop
0734 8D07           761   jl154: nop
0736 8D07           762   jl155: nop
0738 8D07           763   jl156: nop
073A 8D07           764   jl157: nop
073C 8D07           765   jl158: nop
073E 8D07           766   jl159: nop
0740 8D07           767   jl160: nop
0742 8D07           768   jl161: nop
0744 8D07           769   jl162: nop
0746 8D07           770   jl163: nop
0748 8D07           771   jl164: nop
074A 8D07           772   jl165: nop
074C 8D07           773   jl166: nop
074E 8D07           774   jl167: nop
0750 8D07           775   jl168: nop
0752 8D07           776   jl169: nop
0754 8D07           777   jl170: nop
0756 8D07           778   jl171: nop
0758 8D07           779   jl172: nop
075A 8D07           780   jl173: nop
075C 8D07           781   jl174: nop
075E 8D07           782   jl175: nop
                    783 fwd:
0760 9E08           784   ret
0762                785 END tproc
                    786 END t

   0 errors
Assembly complete
