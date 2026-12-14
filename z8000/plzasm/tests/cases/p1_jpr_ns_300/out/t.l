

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
0000 5E08  0AA8'     15   jpr jl000
0004 5F00  0AA8'     16   callr jl000
0008 5E06  0AAA'     17   jpr eq,jl001
000C 5E0E  0AAC'     18   jpr nz,jl002
0010 5E07  0AAE'     19   jpr ult,jl003
0014 5E04  0AB0'     20   jpr ov,jl004
0018 5E09  0AB2'     21   jpr ge,jl005
001C 5E08  0AB4'     22   jpr jl006
0020 5E06  0AB6'     23   jpr eq,jl007
0024 5F00  0AD2'     24   callr jl021
0028 5E0E  0AB8'     25   jpr nz,jl008
002C 5E07  0ABA'     26   jpr ult,jl009
0030 5E04  0ABC'     27   jpr ov,jl010
0034 5E09  0ABE'     28   jpr ge,jl011
0038 8D07            29   nop
003A 8D07            30   nop
003C 8D07            31   nop
003E 8D07            32   nop
0040 8D07            33   nop
0042 8D07            34   nop
0044 8D07            35   nop
0046 8D07            36   nop
0048 8D07            37   nop
004A 8D07            38   nop
004C 8D07            39   nop
004E 8D07            40   nop
0050 8D07            41   nop
0052 5E08  0AC0'     42   jpr jl012
0056 5E06  0AC2'     43   jpr eq,jl013
005A 5E0E  0AC4'     44   jpr nz,jl014
005E 5F00  0AFC'     45   callr jl042
0062 5E07  0AC6'     46   jpr ult,jl015
0066 5E04  0AC8'     47   jpr ov,jl016
006A 5E09  0ACA'     48   jpr ge,jl017
006E 5E08  0ACC'     49   jpr jl018
0072 5E06  0ACE'     50   jpr eq,jl019
0076 5E0E  0AD0'     51   jpr nz,jl020
007A 5E07  0AD2'     52   jpr ult,jl021
007E 5F00  0B26'     53   callr jl063
0082 5E04  0AD4'     54   jpr ov,jl022
0086 8D07            55   nop
0088 8D07            56   nop
008A 8D07            57   nop
008C 8D07            58   nop
008E 8D07            59   nop
0090 8D07            60   nop
0092 8D07            61   nop
0094 8D07            62   nop
0096 8D07            63   nop
0098 8D07            64   nop
009A 8D07            65   nop
009C 8D07            66   nop
009E 8D07            67   nop
00A0 8D07            68   nop
00A2 8D07            69   nop
00A4 8D07            70   nop
00A6 8D07            71   nop
00A8 8D07            72   nop
00AA 8D07            73   nop
00AC 8D07            74   nop
00AE 8D07            75   nop
00B0 8D07            76   nop
00B2 8D07            77   nop
00B4 8D07            78   nop
00B6 8D07            79   nop
00B8 8D07            80   nop
00BA 5E09  0AD6'     81   jpr ge,jl023
00BE 5E08  0AD8'     82   jpr jl024
00C2 5E06  0ADA'     83   jpr eq,jl025
00C6 5E0E  0ADC'     84   jpr nz,jl026
00CA 5E07  0ADE'     85   jpr ult,jl027
00CE 5E04  0AE0'     86   jpr ov,jl028
00D2 5F00  0B50'     87   callr jl084
00D6 5E09  0AE2'     88   jpr ge,jl029
00DA 5E08  0AE4'     89   jpr jl030
00DE 5E06  0AE6'     90   jpr eq,jl031
00E2 5E0E  0AE8'     91   jpr nz,jl032
00E6 5E07  0AEA'     92   jpr ult,jl033
00EA 8D07            93   nop
00EC 8D07            94   nop
00EE 8D07            95   nop
00F0 8D07            96   nop
00F2 8D07            97   nop
00F4 8D07            98   nop
00F6 8D07            99   nop
00F8 8D07           100   nop
00FA 8D07           101   nop
00FC 8D07           102   nop
00FE 8D07           103   nop
0100 8D07           104   nop
0102 8D07           105   nop
0104 8D07           106   nop
0106 8D07           107   nop
0108 8D07           108   nop
010A 8D07           109   nop
010C 8D07           110   nop
010E 8D07           111   nop
0110 8D07           112   nop
0112 8D07           113   nop
0114 8D07           114   nop
0116 8D07           115   nop
0118 8D07           116   nop
011A 8D07           117   nop
011C 8D07           118   nop
011E 8D07           119   nop
0120 8D07           120   nop
0122 8D07           121   nop
0124 8D07           122   nop
0126 8D07           123   nop
0128 8D07           124   nop
012A 8D07           125   nop
012C 8D07           126   nop
012E 8D07           127   nop
0130 8D07           128   nop
0132 8D07           129   nop
0134 8D07           130   nop
0136 8D07           131   nop
0138 5E04  0AEC'    132   jpr ov,jl034
013C 5E09  0AEE'    133   jpr ge,jl035
0140 5F00  0B7A'    134   callr jl105
0144 5E08  0AF0'    135   jpr jl036
0148 5E06  0AF2'    136   jpr eq,jl037
014C 5E0E  0AF4'    137   jpr nz,jl038
0150 5E07  0AF6'    138   jpr ult,jl039
0154 5E04  0AF8'    139   jpr ov,jl040
0158 5E09  0AFA'    140   jpr ge,jl041
015C 5E08  0AFC'    141   jpr jl042
0160 5F00  0BA4'    142   callr jl126
0164 5E06  0AFE'    143   jpr eq,jl043
0168 5E0E  0B00'    144   jpr nz,jl044
016C 8D07           145   nop
016E 8D07           146   nop
0170 8D07           147   nop
0172 8D07           148   nop
0174 8D07           149   nop
0176 8D07           150   nop
0178 8D07           151   nop
017A 8D07           152   nop
017C 8D07           153   nop
017E 8D07           154   nop
0180 8D07           155   nop
0182 8D07           156   nop
0184 8D07           157   nop
0186 8D07           158   nop
0188 8D07           159   nop
018A 8D07           160   nop
018C 8D07           161   nop
018E 8D07           162   nop
0190 8D07           163   nop
0192 8D07           164   nop
0194 8D07           165   nop
0196 8D07           166   nop
0198 8D07           167   nop
019A 8D07           168   nop
019C 8D07           169   nop
019E 8D07           170   nop
01A0 8D07           171   nop
01A2 8D07           172   nop
01A4 8D07           173   nop
01A6 8D07           174   nop
01A8 8D07           175   nop
01AA 8D07           176   nop
01AC 8D07           177   nop
01AE 8D07           178   nop
01B0 8D07           179   nop
01B2 8D07           180   nop
01B4 8D07           181   nop
01B6 8D07           182   nop
01B8 8D07           183   nop
01BA 8D07           184   nop
01BC 8D07           185   nop
01BE 8D07           186   nop
01C0 8D07           187   nop
01C2 8D07           188   nop
01C4 8D07           189   nop
01C6 8D07           190   nop
01C8 8D07           191   nop
01CA 8D07           192   nop
01CC 8D07           193   nop
01CE 8D07           194   nop
01D0 8D07           195   nop
01D2 8D07           196   nop
01D4 5E07  0B02'    197   jpr ult,jl045
01D8 5E04  0B04'    198   jpr ov,jl046
01DC 5E09  0B06'    199   jpr ge,jl047
01E0 5E08  0B08'    200   jpr jl048
01E4 5E06  0B0A'    201   jpr eq,jl049
01E8 5F00  0BCE'    202   callr jl147
01EC 5E0E  0B0C'    203   jpr nz,jl050
01F0 5E07  0B0E'    204   jpr ult,jl051
01F4 5E04  0B10'    205   jpr ov,jl052
01F8 5E09  0B12'    206   jpr ge,jl053
01FC 5E08  0B14'    207   jpr jl054
0200 5E06  0B16'    208   jpr eq,jl055
0204 5E0E  0B18'    209   jpr nz,jl056
0208 5F00  0BF8'    210   callr jl168
020C 5E07  0B1A'    211   jpr ult,jl057
0210 5E04  0B1C'    212   jpr ov,jl058
0214 5E09  0B1E'    213   jpr ge,jl059
0218 5E08  0B20'    214   jpr jl060
021C 5E06  0B22'    215   jpr eq,jl061
0220 5E0E  0B24'    216   jpr nz,jl062
0224 5E07  0B26'    217   jpr ult,jl063
0228 5F00  0C22'    218   callr jl189
022C 5E04  0B28'    219   jpr ov,jl064
0230 5E09  0B2A'    220   jpr ge,jl065
0234 5E08  0B2C'    221   jpr jl066
0238 8D07           222   nop
023A 8D07           223   nop
023C 8D07           224   nop
023E 8D07           225   nop
0240 8D07           226   nop
0242 8D07           227   nop
0244 8D07           228   nop
0246 8D07           229   nop
0248 8D07           230   nop
024A 8D07           231   nop
024C 8D07           232   nop
024E 8D07           233   nop
0250 8D07           234   nop
0252 5E06  0B2E'    235   jpr eq,jl067
0256 5E0E  0B30'    236   jpr nz,jl068
025A 5E07  0B32'    237   jpr ult,jl069
025E 5E04  0B34'    238   jpr ov,jl070
0262 5F00  0C4C'    239   callr jl210
0266 5E09  0B36'    240   jpr ge,jl071
026A 5E08  0B38'    241   jpr jl072
026E 5E06  0B3A'    242   jpr eq,jl073
0272 5E0E  0B3C'    243   jpr nz,jl074
0276 5E07  0B3E'    244   jpr ult,jl075
027A 5E04  0B40'    245   jpr ov,jl076
027E 5E09  0B42'    246   jpr ge,jl077
0282 5F00  0C76'    247   callr jl231
0286 8D07           248   nop
0288 8D07           249   nop
028A 8D07           250   nop
028C 8D07           251   nop
028E 8D07           252   nop
0290 8D07           253   nop
0292 8D07           254   nop
0294 8D07           255   nop
0296 8D07           256   nop
0298 8D07           257   nop
029A 8D07           258   nop
029C 8D07           259   nop
029E 8D07           260   nop
02A0 8D07           261   nop
02A2 8D07           262   nop
02A4 8D07           263   nop
02A6 8D07           264   nop
02A8 8D07           265   nop
02AA 8D07           266   nop
02AC 8D07           267   nop
02AE 8D07           268   nop
02B0 8D07           269   nop
02B2 8D07           270   nop
02B4 8D07           271   nop
02B6 8D07           272   nop
02B8 8D07           273   nop
02BA 5E08  0B44'    274   jpr jl078
02BE 5E06  0B46'    275   jpr eq,jl079
02C2 5E0E  0B48'    276   jpr nz,jl080
02C6 5E07  0B4A'    277   jpr ult,jl081
02CA 5E04  0B4C'    278   jpr ov,jl082
02CE 5E09  0B4E'    279   jpr ge,jl083
02D2 5E08  0B50'    280   jpr jl084
02D6 5F00  0CA0'    281   callr jl252
02DA 5E06  0B52'    282   jpr eq,jl085
02DE 5E0E  0B54'    283   jpr nz,jl086
02E2 5E07  0B56'    284   jpr ult,jl087
02E6 5E04  0B58'    285   jpr ov,jl088
02EA 8D07           286   nop
02EC 8D07           287   nop
02EE 8D07           288   nop
02F0 8D07           289   nop
02F2 8D07           290   nop
02F4 8D07           291   nop
02F6 8D07           292   nop
02F8 8D07           293   nop
02FA 8D07           294   nop
02FC 8D07           295   nop
02FE 8D07           296   nop
0300 8D07           297   nop
0302 8D07           298   nop
0304 8D07           299   nop
0306 8D07           300   nop
0308 8D07           301   nop
030A 8D07           302   nop
030C 8D07           303   nop
030E 8D07           304   nop
0310 8D07           305   nop
0312 8D07           306   nop
0314 8D07           307   nop
0316 8D07           308   nop
0318 8D07           309   nop
031A 8D07           310   nop
031C 8D07           311   nop
031E 8D07           312   nop
0320 8D07           313   nop
0322 8D07           314   nop
0324 8D07           315   nop
0326 8D07           316   nop
0328 8D07           317   nop
032A 8D07           318   nop
032C 8D07           319   nop
032E 8D07           320   nop
0330 8D07           321   nop
0332 8D07           322   nop
0334 8D07           323   nop
0336 8D07           324   nop
0338 5E09  0B5A'    325   jpr ge,jl089
033C 5E08  0B5C'    326   jpr jl090
0340 5E06  0B5E'    327   jpr eq,jl091
0344 5F00  0CCA'    328   callr jl273
0348 5E0E  0B60'    329   jpr nz,jl092
034C 5E07  0B62'    330   jpr ult,jl093
0350 5E04  0B64'    331   jpr ov,jl094
0354 5E09  0B66'    332   jpr ge,jl095
0358 5E08  0B68'    333   jpr jl096
035C 5E06  0B6A'    334   jpr eq,jl097
0360 5E0E  0B6C'    335   jpr nz,jl098
0364 5F00  0CF4'    336   callr jl294
0368 5E07  0B6E'    337   jpr ult,jl099
036C 8D07           338   nop
036E 8D07           339   nop
0370 8D07           340   nop
0372 8D07           341   nop
0374 8D07           342   nop
0376 8D07           343   nop
0378 8D07           344   nop
037A 8D07           345   nop
037C 8D07           346   nop
037E 8D07           347   nop
0380 8D07           348   nop
0382 8D07           349   nop
0384 8D07           350   nop
0386 8D07           351   nop
0388 8D07           352   nop
038A 8D07           353   nop
038C 8D07           354   nop
038E 8D07           355   nop
0390 8D07           356   nop
0392 8D07           357   nop
0394 8D07           358   nop
0396 8D07           359   nop
0398 8D07           360   nop
039A 8D07           361   nop
039C 8D07           362   nop
039E 8D07           363   nop
03A0 8D07           364   nop
03A2 8D07           365   nop
03A4 8D07           366   nop
03A6 8D07           367   nop
03A8 8D07           368   nop
03AA 8D07           369   nop
03AC 8D07           370   nop
03AE 8D07           371   nop
03B0 8D07           372   nop
03B2 8D07           373   nop
03B4 8D07           374   nop
03B6 8D07           375   nop
03B8 8D07           376   nop
03BA 8D07           377   nop
03BC 8D07           378   nop
03BE 8D07           379   nop
03C0 8D07           380   nop
03C2 8D07           381   nop
03C4 8D07           382   nop
03C6 8D07           383   nop
03C8 8D07           384   nop
03CA 8D07           385   nop
03CC 8D07           386   nop
03CE 8D07           387   nop
03D0 8D07           388   nop
03D2 8D07           389   nop
03D4 5E04  0B70'    390   jpr ov,jl100
03D8 5E09  0B72'    391   jpr ge,jl101
03DC 5E08  0B74'    392   jpr jl102
03E0 5E06  0B76'    393   jpr eq,jl103
03E4 5E0E  0B78'    394   jpr nz,jl104
03E8 5E07  0B7A'    395   jpr ult,jl105
03EC 5F00  0AC6'    396   callr jl015
03F0 5E04  0B7C'    397   jpr ov,jl106
03F4 5E09  0B7E'    398   jpr ge,jl107
03F8 5E08  0B80'    399   jpr jl108
03FC 5E06  0B82'    400   jpr eq,jl109
0400 5E0E  0B84'    401   jpr nz,jl110
0404 5E07  0B86'    402   jpr ult,jl111
0408 5E04  0B88'    403   jpr ov,jl112
040C 5F00  0AF0'    404   callr jl036
0410 5E09  0B8A'    405   jpr ge,jl113
0414 5E08  0B8C'    406   jpr jl114
0418 5E06  0B8E'    407   jpr eq,jl115
041C 5E0E  0B90'    408   jpr nz,jl116
0420 5E07  0B92'    409   jpr ult,jl117
0424 5E04  0B94'    410   jpr ov,jl118
0428 5E09  0B96'    411   jpr ge,jl119
042C 5F00  0B1A'    412   callr jl057
0430 5E08  0B98'    413   jpr jl120
0434 5E06  0B9A'    414   jpr eq,jl121
0438 8D07           415   nop
043A 8D07           416   nop
043C 8D07           417   nop
043E 8D07           418   nop
0440 8D07           419   nop
0442 8D07           420   nop
0444 8D07           421   nop
0446 8D07           422   nop
0448 8D07           423   nop
044A 8D07           424   nop
044C 8D07           425   nop
044E 8D07           426   nop
0450 8D07           427   nop
0452 5E0E  0B9C'    428   jpr nz,jl122
0456 5E07  0B9E'    429   jpr ult,jl123
045A 5E04  0BA0'    430   jpr ov,jl124
045E 5E09  0BA2'    431   jpr ge,jl125
0462 5E08  0BA4'    432   jpr jl126
0466 5F00  0B44'    433   callr jl078
046A 5E06  0BA6'    434   jpr eq,jl127
046E 5E0E  0BA8'    435   jpr nz,jl128
0472 5E07  0BAA'    436   jpr ult,jl129
0476 5E04  0BAC'    437   jpr ov,jl130
047A 5E09  0BAE'    438   jpr ge,jl131
047E 5E08  0BB0'    439   jpr jl132
0482 8D07           440   nop
0484 8D07           441   nop
0486 8D07           442   nop
0488 8D07           443   nop
048A 8D07           444   nop
048C 8D07           445   nop
048E 8D07           446   nop
0490 8D07           447   nop
0492 8D07           448   nop
0494 8D07           449   nop
0496 8D07           450   nop
0498 8D07           451   nop
049A 8D07           452   nop
049C 8D07           453   nop
049E 8D07           454   nop
04A0 8D07           455   nop
04A2 8D07           456   nop
04A4 8D07           457   nop
04A6 8D07           458   nop
04A8 8D07           459   nop
04AA 8D07           460   nop
04AC 8D07           461   nop
04AE 8D07           462   nop
04B0 8D07           463   nop
04B2 8D07           464   nop
04B4 8D07           465   nop
04B6 5E06  0BB2'    466   jpr eq,jl133
04BA 5F00  0B6E'    467   callr jl099
04BE 5E0E  0BB4'    468   jpr nz,jl134
04C2 5E07  0BB6'    469   jpr ult,jl135
04C6 5E04  0BB8'    470   jpr ov,jl136
04CA 5E09  0BBA'    471   jpr ge,jl137
04CE 5E08  0BBC'    472   jpr jl138
04D2 5E06  0BBE'    473   jpr eq,jl139
04D6 5E0E  0BC0'    474   jpr nz,jl140
04DA 5F00  0B98'    475   callr jl120
04DE 5E07  0BC2'    476   jpr ult,jl141
04E2 5E04  0BC4'    477   jpr ov,jl142
04E6 5E09  0BC6'    478   jpr ge,jl143
04EA 8D07           479   nop
04EC 8D07           480   nop
04EE 8D07           481   nop
04F0 8D07           482   nop
04F2 8D07           483   nop
04F4 8D07           484   nop
04F6 8D07           485   nop
04F8 8D07           486   nop
04FA 8D07           487   nop
04FC 8D07           488   nop
04FE 8D07           489   nop
0500 8D07           490   nop
0502 8D07           491   nop
0504 8D07           492   nop
0506 8D07           493   nop
0508 8D07           494   nop
050A 8D07           495   nop
050C 8D07           496   nop
050E 8D07           497   nop
0510 8D07           498   nop
0512 8D07           499   nop
0514 8D07           500   nop
0516 8D07           501   nop
0518 8D07           502   nop
051A 8D07           503   nop
051C 8D07           504   nop
051E 8D07           505   nop
0520 8D07           506   nop
0522 8D07           507   nop
0524 8D07           508   nop
0526 8D07           509   nop
0528 8D07           510   nop
052A 8D07           511   nop
052C 8D07           512   nop
052E 8D07           513   nop
0530 8D07           514   nop
0532 8D07           515   nop
0534 8D07           516   nop
0536 8D07           517   nop
0538 5E08  0BC8'    518   jpr jl144
053C 5E06  0BCA'    519   jpr eq,jl145
0540 5E0E  0BCC'    520   jpr nz,jl146
0544 5E07  0BCE'    521   jpr ult,jl147
0548 5F00  0BC2'    522   callr jl141
054C 5E04  0BD0'    523   jpr ov,jl148
0550 5E09  0BD2'    524   jpr ge,jl149
0554 5E08  0BD4'    525   jpr jl150
0558 5E06  0BD6'    526   jpr eq,jl151
055C 5E0E  0BD8'    527   jpr nz,jl152
0560 5E07  0BDA'    528   jpr ult,jl153
0564 5E04  0BDC'    529   jpr ov,jl154
0568 5F00  0BEC'    530   callr jl162
056C 8D07           531   nop
056E 8D07           532   nop
0570 8D07           533   nop
0572 8D07           534   nop
0574 8D07           535   nop
0576 8D07           536   nop
0578 8D07           537   nop
057A 8D07           538   nop
057C 8D07           539   nop
057E 8D07           540   nop
0580 8D07           541   nop
0582 8D07           542   nop
0584 8D07           543   nop
0586 8D07           544   nop
0588 8D07           545   nop
058A 8D07           546   nop
058C 8D07           547   nop
058E 8D07           548   nop
0590 8D07           549   nop
0592 8D07           550   nop
0594 8D07           551   nop
0596 8D07           552   nop
0598 8D07           553   nop
059A 8D07           554   nop
059C 8D07           555   nop
059E 8D07           556   nop
05A0 8D07           557   nop
05A2 8D07           558   nop
05A4 8D07           559   nop
05A6 8D07           560   nop
05A8 8D07           561   nop
05AA 8D07           562   nop
05AC 8D07           563   nop
05AE 8D07           564   nop
05B0 8D07           565   nop
05B2 8D07           566   nop
05B4 8D07           567   nop
05B6 8D07           568   nop
05B8 8D07           569   nop
05BA 8D07           570   nop
05BC 8D07           571   nop
05BE 8D07           572   nop
05C0 8D07           573   nop
05C2 8D07           574   nop
05C4 8D07           575   nop
05C6 8D07           576   nop
05C8 8D07           577   nop
05CA 8D07           578   nop
05CC 8D07           579   nop
05CE 8D07           580   nop
05D0 8D07           581   nop
05D2 8D07           582   nop
05D4 5E09  0BDE'    583   jpr ge,jl155
05D8 5E08  0BE0'    584   jpr jl156
05DC 5E06  0BE2'    585   jpr eq,jl157
05E0 5E0E  0BE4'    586   jpr nz,jl158
05E4 5E07  0BE6'    587   jpr ult,jl159
05E8 5E04  0BE8'    588   jpr ov,jl160
05EC 5E09  0BEA'    589   jpr ge,jl161
05F0 5F00  0C16'    590   callr jl183
05F4 5E08  0BEC'    591   jpr jl162
05F8 5E06  0BEE'    592   jpr eq,jl163
05FC 5E0E  0BF0'    593   jpr nz,jl164
0600 5E07  0BF2'    594   jpr ult,jl165
0604 5E04  0BF4'    595   jpr ov,jl166
0608 5E09  0BF6'    596   jpr ge,jl167
060C 5E08  0BF8'    597   jpr jl168
0610 5F00  0C40'    598   callr jl204
0614 5E06  0BFA'    599   jpr eq,jl169
0618 5E0E  0BFC'    600   jpr nz,jl170
061C 5E07  0BFE'    601   jpr ult,jl171
0620 5E04  0C00'    602   jpr ov,jl172
0624 5E09  0C02'    603   jpr ge,jl173
0628 5E08  0C04'    604   jpr jl174
062C 5E06  0C06'    605   jpr eq,jl175
0630 5F00  0C6A'    606   callr jl225
0634 5E0E  0C08'    607   jpr nz,jl176
0638 8D07           608   nop
063A 8D07           609   nop
063C 8D07           610   nop
063E 8D07           611   nop
0640 8D07           612   nop
0642 8D07           613   nop
0644 8D07           614   nop
0646 8D07           615   nop
0648 8D07           616   nop
064A 8D07           617   nop
064C 8D07           618   nop
064E 8D07           619   nop
0650 8D07           620   nop
0652 5E07  0C0A'    621   jpr ult,jl177
0656 5E04  0C0C'    622   jpr ov,jl178
065A 5E09  0C0E'    623   jpr ge,jl179
065E 5E08  0C10'    624   jpr jl180
0662 5E06  0C12'    625   jpr eq,jl181
0666 5E0E  0C14'    626   jpr nz,jl182
066A 5F00  0C94'    627   callr jl246
066E 5E07  0C16'    628   jpr ult,jl183
0672 5E04  0C18'    629   jpr ov,jl184
0676 5E09  0C1A'    630   jpr ge,jl185
067A 5E08  0C1C'    631   jpr jl186
067E 5E06  0C1E'    632   jpr eq,jl187
0682 8D07           633   nop
0684 8D07           634   nop
0686 8D07           635   nop
0688 8D07           636   nop
068A 8D07           637   nop
068C 8D07           638   nop
068E 8D07           639   nop
0690 8D07           640   nop
0692 8D07           641   nop
0694 8D07           642   nop
0696 8D07           643   nop
0698 8D07           644   nop
069A 8D07           645   nop
069C 8D07           646   nop
069E 8D07           647   nop
06A0 8D07           648   nop
06A2 8D07           649   nop
06A4 8D07           650   nop
06A6 8D07           651   nop
06A8 8D07           652   nop
06AA 8D07           653   nop
06AC 8D07           654   nop
06AE 8D07           655   nop
06B0 8D07           656   nop
06B2 8D07           657   nop
06B4 8D07           658   nop
06B6 5E0E  0C20'    659   jpr nz,jl188
06BA 5E07  0C22'    660   jpr ult,jl189
06BE 5F00  0CBE'    661   callr jl267
06C2 5E04  0C24'    662   jpr ov,jl190
06C6 5E09  0C26'    663   jpr ge,jl191
06CA 5E08  0C28'    664   jpr jl192
06CE 5E06  0C2A'    665   jpr eq,jl193
06D2 5E0E  0C2C'    666   jpr nz,jl194
06D6 5E07  0C2E'    667   jpr ult,jl195
06DA 5E04  0C30'    668   jpr ov,jl196
06DE 5F00  0CE8'    669   callr jl288
06E2 5E09  0C32'    670   jpr ge,jl197
06E6 5E08  0C34'    671   jpr jl198
06EA 8D07           672   nop
06EC 8D07           673   nop
06EE 8D07           674   nop
06F0 8D07           675   nop
06F2 8D07           676   nop
06F4 8D07           677   nop
06F6 8D07           678   nop
06F8 8D07           679   nop
06FA 8D07           680   nop
06FC 8D07           681   nop
06FE 8D07           682   nop
0700 8D07           683   nop
0702 8D07           684   nop
0704 8D07           685   nop
0706 8D07           686   nop
0708 8D07           687   nop
070A 8D07           688   nop
070C 8D07           689   nop
070E 8D07           690   nop
0710 8D07           691   nop
0712 8D07           692   nop
0714 8D07           693   nop
0716 8D07           694   nop
0718 8D07           695   nop
071A 8D07           696   nop
071C 8D07           697   nop
071E 8D07           698   nop
0720 8D07           699   nop
0722 8D07           700   nop
0724 8D07           701   nop
0726 8D07           702   nop
0728 8D07           703   nop
072A 8D07           704   nop
072C 8D07           705   nop
072E 8D07           706   nop
0730 8D07           707   nop
0732 8D07           708   nop
0734 8D07           709   nop
0736 8D07           710   nop
0738 5E06  0C36'    711   jpr eq,jl199
073C 5E0E  0C38'    712   jpr nz,jl200
0740 5E07  0C3A'    713   jpr ult,jl201
0744 5E04  0C3C'    714   jpr ov,jl202
0748 5E09  0C3E'    715   jpr ge,jl203
074C 5F00  0ABA'    716   callr jl009
0750 5E08  0C40'    717   jpr jl204
0754 5E06  0C42'    718   jpr eq,jl205
0758 5E0E  0C44'    719   jpr nz,jl206
075C 5E07  0C46'    720   jpr ult,jl207
0760 5E04  0C48'    721   jpr ov,jl208
0764 5E09  0C4A'    722   jpr ge,jl209
0768 8D07           723   nop
076A 8D07           724   nop
076C 8D07           725   nop
076E 8D07           726   nop
0770 8D07           727   nop
0772 8D07           728   nop
0774 8D07           729   nop
0776 8D07           730   nop
0778 8D07           731   nop
077A 8D07           732   nop
077C 8D07           733   nop
077E 8D07           734   nop
0780 8D07           735   nop
0782 8D07           736   nop
0784 8D07           737   nop
0786 8D07           738   nop
0788 8D07           739   nop
078A 8D07           740   nop
078C 8D07           741   nop
078E 8D07           742   nop
0790 8D07           743   nop
0792 8D07           744   nop
0794 8D07           745   nop
0796 8D07           746   nop
0798 8D07           747   nop
079A 8D07           748   nop
079C 8D07           749   nop
079E 8D07           750   nop
07A0 8D07           751   nop
07A2 8D07           752   nop
07A4 8D07           753   nop
07A6 8D07           754   nop
07A8 8D07           755   nop
07AA 8D07           756   nop
07AC 8D07           757   nop
07AE 8D07           758   nop
07B0 8D07           759   nop
07B2 8D07           760   nop
07B4 8D07           761   nop
07B6 8D07           762   nop
07B8 8D07           763   nop
07BA 8D07           764   nop
07BC 8D07           765   nop
07BE 8D07           766   nop
07C0 8D07           767   nop
07C2 8D07           768   nop
07C4 8D07           769   nop
07C6 8D07           770   nop
07C8 8D07           771   nop
07CA 8D07           772   nop
07CC 8D07           773   nop
07CE 8D07           774   nop
07D0 5E08  0C4C'    775   jpr jl210
07D4 5F00  0AE4'    776   callr jl030
07D8 5E06  0C4E'    777   jpr eq,jl211
07DC 5E0E  0C50'    778   jpr nz,jl212
07E0 5E07  0C52'    779   jpr ult,jl213
07E4 5E04  0C54'    780   jpr ov,jl214
07E8 5E09  0C56'    781   jpr ge,jl215
07EC 5E08  0C58'    782   jpr jl216
07F0 5E06  0C5A'    783   jpr eq,jl217
07F4 5F00  0B0E'    784   callr jl051
07F8 5E0E  0C5C'    785   jpr nz,jl218
07FC 5E07  0C5E'    786   jpr ult,jl219
0800 5E04  0C60'    787   jpr ov,jl220
0804 5E09  0C62'    788   jpr ge,jl221
0808 5E08  0C64'    789   jpr jl222
080C 5E06  0C66'    790   jpr eq,jl223
0810 5E0E  0C68'    791   jpr nz,jl224
0814 DE6F           792   callr jl072
0816 5E07  0C6A'    793   jpr ult,jl225
081A 5E04  0C6C'    794   jpr ov,jl226
081E 5E09  0C6E'    795   jpr ge,jl227
0822 5E08  0C70'    796   jpr jl228
0826 5E06  0C72'    797   jpr eq,jl229
082A 5E0E  0C74'    798   jpr nz,jl230
082E 5E07  0C76'    799   jpr ult,jl231
0832 DE69           800   callr jl093
0834 8D07           801   nop
0836 8D07           802   nop
0838 8D07           803   nop
083A 8D07           804   nop
083C 8D07           805   nop
083E 8D07           806   nop
0840 8D07           807   nop
0842 8D07           808   nop
0844 8D07           809   nop
0846 8D07           810   nop
0848 8D07           811   nop
084A 8D07           812   nop
084C 8D07           813   nop
084E 5E04  0C78'    814   jpr ov,jl232
0852 5E09  0C7A'    815   jpr ge,jl233
0856 5E08  0C7C'    816   jpr jl234
085A 5E06  0C7E'    817   jpr eq,jl235
085E 5E0E  0C80'    818   jpr nz,jl236
0862 5E07  0C82'    819   jpr ult,jl237
0866 5E04  0C84'    820   jpr ov,jl238
086A DE70           821   callr jl114
086C 5E09  0C86'    822   jpr ge,jl239
0870 5E08  0C88'    823   jpr jl240
0874 5E06  0C8A'    824   jpr eq,jl241
0878 5E0E  0C8C'    825   jpr nz,jl242
087C 8D07           826   nop
087E 8D07           827   nop
0880 8D07           828   nop
0882 8D07           829   nop
0884 8D07           830   nop
0886 8D07           831   nop
0888 8D07           832   nop
088A 8D07           833   nop
088C 8D07           834   nop
088E 8D07           835   nop
0890 8D07           836   nop
0892 8D07           837   nop
0894 8D07           838   nop
0896 8D07           839   nop
0898 8D07           840   nop
089A 8D07           841   nop
089C 8D07           842   nop
089E 8D07           843   nop
08A0 8D07           844   nop
08A2 8D07           845   nop
08A4 8D07           846   nop
08A6 8D07           847   nop
08A8 8D07           848   nop
08AA 8D07           849   nop
08AC 8D07           850   nop
08AE 8D07           851   nop
08B0 5E07  0C8E'    852   jpr ult,jl243
08B4 5E04  0C90'    853   jpr ov,jl244
08B8 5E09  0C92'    854   jpr ge,jl245
08BC DE84           855   callr jl135
08BE 5E08  0C94'    856   jpr jl246
08C2 5E06  0C96'    857   jpr eq,jl247
08C6 5E0E  0C98'    858   jpr nz,jl248
08CA 5E07  0C9A'    859   jpr ult,jl249
08CE 5E04  0C9C'    860   jpr ov,jl250
08D2 5E09  0C9E'    861   jpr ge,jl251
08D6 5E08  0CA0'    862   jpr jl252
08DA DE7E           863   callr jl156
08DC 5E06  0CA2'    864   jpr eq,jl253
08E0 8D07           865   nop
08E2 8D07           866   nop
08E4 8D07           867   nop
08E6 8D07           868   nop
08E8 8D07           869   nop
08EA 8D07           870   nop
08EC 8D07           871   nop
08EE 8D07           872   nop
08F0 8D07           873   nop
08F2 8D07           874   nop
08F4 8D07           875   nop
08F6 8D07           876   nop
08F8 8D07           877   nop
08FA 8D07           878   nop
08FC 8D07           879   nop
08FE 8D07           880   nop
0900 8D07           881   nop
0902 8D07           882   nop
0904 8D07           883   nop
0906 8D07           884   nop
0908 8D07           885   nop
090A 8D07           886   nop
090C 8D07           887   nop
090E 8D07           888   nop
0910 8D07           889   nop
0912 8D07           890   nop
0914 8D07           891   nop
0916 8D07           892   nop
0918 8D07           893   nop
091A 8D07           894   nop
091C 8D07           895   nop
091E 8D07           896   nop
0920 8D07           897   nop
0922 8D07           898   nop
0924 8D07           899   nop
0926 8D07           900   nop
0928 8D07           901   nop
092A 8D07           902   nop
092C 8D07           903   nop
092E 5E0E  0CA4'    904   jpr nz,jl254
0932 5E07  0CA6'    905   jpr ult,jl255
0936 5E04  0CA8'    906   jpr ov,jl256
093A 5E09  0CAA'    907   jpr ge,jl257
093E 5E08  0CAC'    908   jpr jl258
0942 5E06  0CAE'    909   jpr eq,jl259
0946 DE9F           910   callr jl177
0948 5E0E  0CB0'    911   jpr nz,jl260
094C 5E07  0CB2'    912   jpr ult,jl261
0950 5E04  0CB4'    913   jpr ov,jl262
0954 5E09  0CB6'    914   jpr ge,jl263
0958 5E08  0CB8'    915   jpr jl264
095C 8D07           916   nop
095E 8D07           917   nop
0960 8D07           918   nop
0962 8D07           919   nop
0964 8D07           920   nop
0966 8D07           921   nop
0968 8D07           922   nop
096A 8D07           923   nop
096C 8D07           924   nop
096E 8D07           925   nop
0970 8D07           926   nop
0972 8D07           927   nop
0974 8D07           928   nop
0976 8D07           929   nop
0978 8D07           930   nop
097A 8D07           931   nop
097C 8D07           932   nop
097E 8D07           933   nop
0980 8D07           934   nop
0982 8D07           935   nop
0984 8D07           936   nop
0986 8D07           937   nop
0988 8D07           938   nop
098A 8D07           939   nop
098C 8D07           940   nop
098E 8D07           941   nop
0990 8D07           942   nop
0992 8D07           943   nop
0994 8D07           944   nop
0996 8D07           945   nop
0998 8D07           946   nop
099A 8D07           947   nop
099C 8D07           948   nop
099E 8D07           949   nop
09A0 8D07           950   nop
09A2 8D07           951   nop
09A4 8D07           952   nop
09A6 8D07           953   nop
09A8 8D07           954   nop
09AA 8D07           955   nop
09AC 8D07           956   nop
09AE 8D07           957   nop
09B0 8D07           958   nop
09B2 8D07           959   nop
09B4 8D07           960   nop
09B6 8D07           961   nop
09B8 8D07           962   nop
09BA 8D07           963   nop
09BC 8D07           964   nop
09BE 8D07           965   nop
09C0 8D07           966   nop
09C2 8D07           967   nop
09C4 5E06  0CBA'    968   jpr eq,jl265
09C8 5E0E  0CBC'    969   jpr nz,jl266
09CC DECD           970   callr jl198
09CE 5E07  0CBE'    971   jpr ult,jl267
09D2 5E04  0CC0'    972   jpr ov,jl268
09D6 5E09  0CC2'    973   jpr ge,jl269
09DA 5E08  0CC4'    974   jpr jl270
09DE 5E06  0CC6'    975   jpr eq,jl271
09E2 5E0E  0CC8'    976   jpr nz,jl272
09E6 5E07  0CCA'    977   jpr ult,jl273
09EA DEC7           978   callr jl219
09EC 5E04  0CCC'    979   jpr ov,jl274
09F0 5E09  0CCE'    980   jpr ge,jl275
09F4 5E08  0CD0'    981   jpr jl276
09F8 5E06  0CD2'    982   jpr eq,jl277
09FC 5E0E  0CD4'    983   jpr nz,jl278
0A00 5E07  0CD6'    984   jpr ult,jl279
0A04 5E04  0CD8'    985   jpr ov,jl280
0A08 DEC1           986   callr jl240
0A0A 5E09  0CDA'    987   jpr ge,jl281
0A0E 5E08  0CDC'    988   jpr jl282
0A12 5E06  0CDE'    989   jpr eq,jl283
0A16 5E0E  0CE0'    990   jpr nz,jl284
0A1A 5E07  0CE2'    991   jpr ult,jl285
0A1E 5E04  0CE4'    992   jpr ov,jl286
0A22 8D07           993   nop
0A24 8D07           994   nop
0A26 8D07           995   nop
0A28 8D07           996   nop
0A2A 8D07           997   nop
0A2C 8D07           998   nop
0A2E 8D07           999   nop
0A30 8D07          1000   nop
0A32 8D07          1001   nop
0A34 8D07          1002   nop
0A36 8D07          1003   nop
0A38 8D07          1004   nop
0A3A 8D07          1005   nop
0A3C 5E09  0CE6'   1006   jpr ge,jl287
0A40 DEC8          1007   callr jl261
0A42 5E08  0CE8'   1008   jpr jl288
0A46 5E06  0CEA'   1009   jpr eq,jl289
0A4A 5E0E  0CEC'   1010   jpr nz,jl290
0A4E 5E07  0CEE'   1011   jpr ult,jl291
0A52 5E04  0CF0'   1012   jpr ov,jl292
0A56 5E09  0CF2'   1013   jpr ge,jl293
0A5A 5E08  0CF4'   1014   jpr jl294
0A5E DEC2          1015   callr jl282
0A60 5E06  0CF6'   1016   jpr eq,jl295
0A64 5E0E  0CF8'   1017   jpr nz,jl296
0A68 5E07  0CFA'   1018   jpr ult,jl297
0A6C 8D07          1019   nop
0A6E 8D07          1020   nop
0A70 8D07          1021   nop
0A72 8D07          1022   nop
0A74 8D07          1023   nop
0A76 8D07          1024   nop
0A78 8D07          1025   nop
0A7A 8D07          1026   nop
0A7C 8D07          1027   nop
0A7E 8D07          1028   nop
0A80 8D07          1029   nop
0A82 8D07          1030   nop
0A84 8D07          1031   nop
0A86 8D07          1032   nop
0A88 8D07          1033   nop
0A8A 8D07          1034   nop
0A8C 8D07          1035   nop
0A8E 8D07          1036   nop
0A90 8D07          1037   nop
0A92 8D07          1038   nop
0A94 8D07          1039   nop
0A96 8D07          1040   nop
0A98 8D07          1041   nop
0A9A 8D07          1042   nop
0A9C 8D07          1043   nop
0A9E 8D07          1044   nop
0AA0 5E04  0CFC'   1045   jpr ov,jl298
0AA4 5E09  0CFE'   1046   jpr ge,jl299
0AA8 8D07          1047   jl000: nop
0AAA 8D07          1048   jl001: nop
0AAC 8D07          1049   jl002: nop
0AAE 8D07          1050   jl003: nop
0AB0 8D07          1051   jl004: nop
0AB2 8D07          1052   jl005: nop
0AB4 8D07          1053   jl006: nop
0AB6 8D07          1054   jl007: nop
0AB8 8D07          1055   jl008: nop
0ABA 8D07          1056   jl009: nop
0ABC 8D07          1057   jl010: nop
0ABE 8D07          1058   jl011: nop
0AC0 8D07          1059   jl012: nop
0AC2 8D07          1060   jl013: nop
0AC4 8D07          1061   jl014: nop
0AC6 8D07          1062   jl015: nop
0AC8 8D07          1063   jl016: nop
0ACA 8D07          1064   jl017: nop
0ACC 8D07          1065   jl018: nop
0ACE 8D07          1066   jl019: nop
0AD0 8D07          1067   jl020: nop
0AD2 8D07          1068   jl021: nop
0AD4 8D07          1069   jl022: nop
0AD6 8D07          1070   jl023: nop
0AD8 8D07          1071   jl024: nop
0ADA 8D07          1072   jl025: nop
0ADC 8D07          1073   jl026: nop
0ADE 8D07          1074   jl027: nop
0AE0 8D07          1075   jl028: nop
0AE2 8D07          1076   jl029: nop
0AE4 8D07          1077   jl030: nop
0AE6 8D07          1078   jl031: nop
0AE8 8D07          1079   jl032: nop
0AEA 8D07          1080   jl033: nop
0AEC 8D07          1081   jl034: nop
0AEE 8D07          1082   jl035: nop
0AF0 8D07          1083   jl036: nop
0AF2 8D07          1084   jl037: nop
0AF4 8D07          1085   jl038: nop
0AF6 8D07          1086   jl039: nop
0AF8 8D07          1087   jl040: nop
0AFA 8D07          1088   jl041: nop
0AFC 8D07          1089   jl042: nop
0AFE 8D07          1090   jl043: nop
0B00 8D07          1091   jl044: nop
0B02 8D07          1092   jl045: nop
0B04 8D07          1093   jl046: nop
0B06 8D07          1094   jl047: nop
0B08 8D07          1095   jl048: nop
0B0A 8D07          1096   jl049: nop
0B0C 8D07          1097   jl050: nop
0B0E 8D07          1098   jl051: nop
0B10 8D07          1099   jl052: nop
0B12 8D07          1100   jl053: nop
0B14 8D07          1101   jl054: nop
0B16 8D07          1102   jl055: nop
0B18 8D07          1103   jl056: nop
0B1A 8D07          1104   jl057: nop
0B1C 8D07          1105   jl058: nop
0B1E 8D07          1106   jl059: nop
0B20 8D07          1107   jl060: nop
0B22 8D07          1108   jl061: nop
0B24 8D07          1109   jl062: nop
0B26 8D07          1110   jl063: nop
0B28 8D07          1111   jl064: nop
0B2A 8D07          1112   jl065: nop
0B2C 8D07          1113   jl066: nop
0B2E 8D07          1114   jl067: nop
0B30 8D07          1115   jl068: nop
0B32 8D07          1116   jl069: nop
0B34 8D07          1117   jl070: nop
0B36 8D07          1118   jl071: nop
0B38 8D07          1119   jl072: nop
0B3A 8D07          1120   jl073: nop
0B3C 8D07          1121   jl074: nop
0B3E 8D07          1122   jl075: nop
0B40 8D07          1123   jl076: nop
0B42 8D07          1124   jl077: nop
0B44 8D07          1125   jl078: nop
0B46 8D07          1126   jl079: nop
0B48 8D07          1127   jl080: nop
0B4A 8D07          1128   jl081: nop
0B4C 8D07          1129   jl082: nop
0B4E 8D07          1130   jl083: nop
0B50 8D07          1131   jl084: nop
0B52 8D07          1132   jl085: nop
0B54 8D07          1133   jl086: nop
0B56 8D07          1134   jl087: nop
0B58 8D07          1135   jl088: nop
0B5A 8D07          1136   jl089: nop
0B5C 8D07          1137   jl090: nop
0B5E 8D07          1138   jl091: nop
0B60 8D07          1139   jl092: nop
0B62 8D07          1140   jl093: nop
0B64 8D07          1141   jl094: nop
0B66 8D07          1142   jl095: nop
0B68 8D07          1143   jl096: nop
0B6A 8D07          1144   jl097: nop
0B6C 8D07          1145   jl098: nop
0B6E 8D07          1146   jl099: nop
0B70 8D07          1147   jl100: nop
0B72 8D07          1148   jl101: nop
0B74 8D07          1149   jl102: nop
0B76 8D07          1150   jl103: nop
0B78 8D07          1151   jl104: nop
0B7A 8D07          1152   jl105: nop
0B7C 8D07          1153   jl106: nop
0B7E 8D07          1154   jl107: nop
0B80 8D07          1155   jl108: nop
0B82 8D07          1156   jl109: nop
0B84 8D07          1157   jl110: nop
0B86 8D07          1158   jl111: nop
0B88 8D07          1159   jl112: nop
0B8A 8D07          1160   jl113: nop
0B8C 8D07          1161   jl114: nop
0B8E 8D07          1162   jl115: nop
0B90 8D07          1163   jl116: nop
0B92 8D07          1164   jl117: nop
0B94 8D07          1165   jl118: nop
0B96 8D07          1166   jl119: nop
0B98 8D07          1167   jl120: nop
0B9A 8D07          1168   jl121: nop
0B9C 8D07          1169   jl122: nop
0B9E 8D07          1170   jl123: nop
0BA0 8D07          1171   jl124: nop
0BA2 8D07          1172   jl125: nop
0BA4 8D07          1173   jl126: nop
0BA6 8D07          1174   jl127: nop
0BA8 8D07          1175   jl128: nop
0BAA 8D07          1176   jl129: nop
0BAC 8D07          1177   jl130: nop
0BAE 8D07          1178   jl131: nop
0BB0 8D07          1179   jl132: nop
0BB2 8D07          1180   jl133: nop
0BB4 8D07          1181   jl134: nop
0BB6 8D07          1182   jl135: nop
0BB8 8D07          1183   jl136: nop
0BBA 8D07          1184   jl137: nop
0BBC 8D07          1185   jl138: nop
0BBE 8D07          1186   jl139: nop
0BC0 8D07          1187   jl140: nop
0BC2 8D07          1188   jl141: nop
0BC4 8D07          1189   jl142: nop
0BC6 8D07          1190   jl143: nop
0BC8 8D07          1191   jl144: nop
0BCA 8D07          1192   jl145: nop
0BCC 8D07          1193   jl146: nop
0BCE 8D07          1194   jl147: nop
0BD0 8D07          1195   jl148: nop
0BD2 8D07          1196   jl149: nop
0BD4 8D07          1197   jl150: nop
0BD6 8D07          1198   jl151: nop
0BD8 8D07          1199   jl152: nop
0BDA 8D07          1200   jl153: nop
0BDC 8D07          1201   jl154: nop
0BDE 8D07          1202   jl155: nop
0BE0 8D07          1203   jl156: nop
0BE2 8D07          1204   jl157: nop
0BE4 8D07          1205   jl158: nop
0BE6 8D07          1206   jl159: nop
0BE8 8D07          1207   jl160: nop
0BEA 8D07          1208   jl161: nop
0BEC 8D07          1209   jl162: nop
0BEE 8D07          1210   jl163: nop
0BF0 8D07          1211   jl164: nop
0BF2 8D07          1212   jl165: nop
0BF4 8D07          1213   jl166: nop
0BF6 8D07          1214   jl167: nop
0BF8 8D07          1215   jl168: nop
0BFA 8D07          1216   jl169: nop
0BFC 8D07          1217   jl170: nop
0BFE 8D07          1218   jl171: nop
0C00 8D07          1219   jl172: nop
0C02 8D07          1220   jl173: nop
0C04 8D07          1221   jl174: nop
0C06 8D07          1222   jl175: nop
0C08 8D07          1223   jl176: nop
0C0A 8D07          1224   jl177: nop
0C0C 8D07          1225   jl178: nop
0C0E 8D07          1226   jl179: nop
0C10 8D07          1227   jl180: nop
0C12 8D07          1228   jl181: nop
0C14 8D07          1229   jl182: nop
0C16 8D07          1230   jl183: nop
0C18 8D07          1231   jl184: nop
0C1A 8D07          1232   jl185: nop
0C1C 8D07          1233   jl186: nop
0C1E 8D07          1234   jl187: nop
0C20 8D07          1235   jl188: nop
0C22 8D07          1236   jl189: nop
0C24 8D07          1237   jl190: nop
0C26 8D07          1238   jl191: nop
0C28 8D07          1239   jl192: nop
0C2A 8D07          1240   jl193: nop
0C2C 8D07          1241   jl194: nop
0C2E 8D07          1242   jl195: nop
0C30 8D07          1243   jl196: nop
0C32 8D07          1244   jl197: nop
0C34 8D07          1245   jl198: nop
0C36 8D07          1246   jl199: nop
0C38 8D07          1247   jl200: nop
0C3A 8D07          1248   jl201: nop
0C3C 8D07          1249   jl202: nop
0C3E 8D07          1250   jl203: nop
0C40 8D07          1251   jl204: nop
0C42 8D07          1252   jl205: nop
0C44 8D07          1253   jl206: nop
0C46 8D07          1254   jl207: nop
0C48 8D07          1255   jl208: nop
0C4A 8D07          1256   jl209: nop
0C4C 8D07          1257   jl210: nop
0C4E 8D07          1258   jl211: nop
0C50 8D07          1259   jl212: nop
0C52 8D07          1260   jl213: nop
0C54 8D07          1261   jl214: nop
0C56 8D07          1262   jl215: nop
0C58 8D07          1263   jl216: nop
0C5A 8D07          1264   jl217: nop
0C5C 8D07          1265   jl218: nop
0C5E 8D07          1266   jl219: nop
0C60 8D07          1267   jl220: nop
0C62 8D07          1268   jl221: nop
0C64 8D07          1269   jl222: nop
0C66 8D07          1270   jl223: nop
0C68 8D07          1271   jl224: nop
0C6A 8D07          1272   jl225: nop
0C6C 8D07          1273   jl226: nop
0C6E 8D07          1274   jl227: nop
0C70 8D07          1275   jl228: nop
0C72 8D07          1276   jl229: nop
0C74 8D07          1277   jl230: nop
0C76 8D07          1278   jl231: nop
0C78 8D07          1279   jl232: nop
0C7A 8D07          1280   jl233: nop
0C7C 8D07          1281   jl234: nop
0C7E 8D07          1282   jl235: nop
0C80 8D07          1283   jl236: nop
0C82 8D07          1284   jl237: nop
0C84 8D07          1285   jl238: nop
0C86 8D07          1286   jl239: nop
0C88 8D07          1287   jl240: nop
0C8A 8D07          1288   jl241: nop
0C8C 8D07          1289   jl242: nop
0C8E 8D07          1290   jl243: nop
0C90 8D07          1291   jl244: nop
0C92 8D07          1292   jl245: nop
0C94 8D07          1293   jl246: nop
0C96 8D07          1294   jl247: nop
0C98 8D07          1295   jl248: nop
0C9A 8D07          1296   jl249: nop
0C9C 8D07          1297   jl250: nop
0C9E 8D07          1298   jl251: nop
0CA0 8D07          1299   jl252: nop
0CA2 8D07          1300   jl253: nop
0CA4 8D07          1301   jl254: nop
0CA6 8D07          1302   jl255: nop
0CA8 8D07          1303   jl256: nop
0CAA 8D07          1304   jl257: nop
0CAC 8D07          1305   jl258: nop
0CAE 8D07          1306   jl259: nop
0CB0 8D07          1307   jl260: nop
0CB2 8D07          1308   jl261: nop
0CB4 8D07          1309   jl262: nop
0CB6 8D07          1310   jl263: nop
0CB8 8D07          1311   jl264: nop
0CBA 8D07          1312   jl265: nop
0CBC 8D07          1313   jl266: nop
0CBE 8D07          1314   jl267: nop
0CC0 8D07          1315   jl268: nop
0CC2 8D07          1316   jl269: nop
0CC4 8D07          1317   jl270: nop
0CC6 8D07          1318   jl271: nop
0CC8 8D07          1319   jl272: nop
0CCA 8D07          1320   jl273: nop
0CCC 8D07          1321   jl274: nop
0CCE 8D07          1322   jl275: nop
0CD0 8D07          1323   jl276: nop
0CD2 8D07          1324   jl277: nop
0CD4 8D07          1325   jl278: nop
0CD6 8D07          1326   jl279: nop
0CD8 8D07          1327   jl280: nop
0CDA 8D07          1328   jl281: nop
0CDC 8D07          1329   jl282: nop
0CDE 8D07          1330   jl283: nop
0CE0 8D07          1331   jl284: nop
0CE2 8D07          1332   jl285: nop
0CE4 8D07          1333   jl286: nop
0CE6 8D07          1334   jl287: nop
0CE8 8D07          1335   jl288: nop
0CEA 8D07          1336   jl289: nop
0CEC 8D07          1337   jl290: nop
0CEE 8D07          1338   jl291: nop
0CF0 8D07          1339   jl292: nop
0CF2 8D07          1340   jl293: nop
0CF4 8D07          1341   jl294: nop
0CF6 8D07          1342   jl295: nop
0CF8 8D07          1343   jl296: nop
0CFA 8D07          1344   jl297: nop
0CFC 8D07          1345   jl298: nop
0CFE 8D07          1346   jl299: nop
                   1347 fwd:
0D00 9E08          1348   ret
0D02               1349 END tproc
                   1350 END t

   0 errors
Assembly complete
