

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
0000 0000            15   wval 0 / 0
0002 0000            16   wval 0 / 1
0004 0000            17   wval 0 / 5
0006 0000            18   wval 0 / %7F
0008 0000            19   wval 0 / %FF
000A 0000            20   wval 0 / %7FFF
000C 0000            21   wval 0 / %FFFF
000E 0000            22   wval 0 / %8000
0010 0000            23   wval 0 / %12345678
0012 0000            24   wval 0 / 'A'
0014 0000            25   wval 0 / 'AB'
0016 0000            26   wval 0 / K
0018 0000            27   wval 0 / SIZEOF REC
001A 0000            28   wval 0 / back
             **** ERROR  110
001C 0000            29   wval 0 / fwd
             **** ERROR  110
001E 0000            30   wval 0 / xdat
             **** ERROR  110
0020 0000            31   wval 0 / other
             **** ERROR  110
0022 0000            32   wval 0 / 33
0024 0000            33   wval 0 / 16
0026 0000            34   wval 0 / 32
0028 0000            35   wval 1 / 0
002A 0000            36   wval 1 / 1
002C 0000            37   wval 1 / 5
002E 0000            38   wval 1 / %7F
0030 0000            39   wval 1 / %FF
0032 0000            40   wval 1 / %7FFF
0034 0000            41   wval 1 / %FFFF
0036 0000            42   wval 1 / %8000
0038 0000            43   wval 1 / %12345678
003A 0000            44   wval 1 / 'A'
003C 0000            45   wval 1 / 'AB'
003E 0000            46   wval 1 / K
0040 0000            47   wval 1 / SIZEOF REC
0042 0000            48   wval 1 / back
             **** ERROR  110
0044 0000            49   wval 1 / fwd
             **** ERROR  110
0046 0000            50   wval 1 / xdat
             **** ERROR  110
0048 0000            51   wval 1 / other
             **** ERROR  110
004A 0000            52   wval 1 / 33
004C 0000            53   wval 1 / 16
004E 0000            54   wval 1 / 32
0050 0000            55   wval 5 / 0
0052 0000            56   wval 5 / 1
0054 0000            57   wval 5 / 5
0056 0000            58   wval 5 / %7F
0058 0000            59   wval 5 / %FF
005A 0000            60   wval 5 / %7FFF
005C 0000            61   wval 5 / %FFFF
005E 0000            62   wval 5 / %8000
0060 0000            63   wval 5 / %12345678
0062 0000            64   wval 5 / 'A'
0064 0000            65   wval 5 / 'AB'
0066 0000            66   wval 5 / K
0068 0000            67   wval 5 / SIZEOF REC
006A 0000            68   wval 5 / back
             **** ERROR  110
006C 0000            69   wval 5 / fwd
             **** ERROR  110
006E 0000            70   wval 5 / xdat
             **** ERROR  110
0070 0000            71   wval 5 / other
             **** ERROR  110
0072 0000            72   wval 5 / 33
0074 0000            73   wval 5 / 16
0076 0000            74   wval 5 / 32
0078 0000            75   wval -5 / 0
007A 0000            76   wval -5 / 1
007C 0000            77   wval -5 / 5
007E 0000            78   wval -5 / %7F
0080 0000            79   wval -5 / %FF
0082 0000            80   wval -5 / %7FFF
0084 0000            81   wval -5 / %FFFF
0086 0000            82   wval -5 / %8000
0088 0000            83   wval -5 / %12345678
008A 0000            84   wval -5 / 'A'
008C 0000            85   wval -5 / 'AB'
008E 0000            86   wval -5 / K
0090 0000            87   wval -5 / SIZEOF REC
0092 0000            88   wval -5 / back
             **** ERROR  110
0094 0000            89   wval -5 / fwd
             **** ERROR  110
0096 0000            90   wval -5 / xdat
             **** ERROR  110
0098 0000            91   wval -5 / other
             **** ERROR  110
009A 0000            92   wval -5 / 33
009C 0000            93   wval -5 / 16
009E 0000            94   wval -5 / 32
00A0 0000            95   wval %7F / 0
00A2 0000            96   wval %7F / 1
00A4 0000            97   wval %7F / 5
00A6 0000            98   wval %7F / %7F
00A8 0000            99   wval %7F / %FF
00AA 0000           100   wval %7F / %7FFF
00AC 0000           101   wval %7F / %FFFF
00AE 0000           102   wval %7F / %8000
00B0 0000           103   wval %7F / %12345678
00B2 0000           104   wval %7F / 'A'
00B4 0000           105   wval %7F / 'AB'
00B6 0000           106   wval %7F / K
00B8 0000           107   wval %7F / SIZEOF REC
00BA 0000           108   wval %7F / back
             **** ERROR  110
00BC 0000           109   wval %7F / fwd
             **** ERROR  110
00BE 0000           110   wval %7F / xdat
             **** ERROR  110
00C0 0000           111   wval %7F / other
             **** ERROR  110
00C2 0000           112   wval %7F / 33
00C4 0000           113   wval %7F / 16
00C6 0000           114   wval %7F / 32
00C8 0000           115   wval %FF / 0
00CA 0000           116   wval %FF / 1
00CC 0000           117   wval %FF / 5
00CE 0000           118   wval %FF / %7F
00D0 0000           119   wval %FF / %FF
00D2 0000           120   wval %FF / %7FFF
00D4 0000           121   wval %FF / %FFFF
00D6 0000           122   wval %FF / %8000
00D8 0000           123   wval %FF / %12345678
00DA 0000           124   wval %FF / 'A'
00DC 0000           125   wval %FF / 'AB'
00DE 0000           126   wval %FF / K
00E0 0000           127   wval %FF / SIZEOF REC
00E2 0000           128   wval %FF / back
             **** ERROR  110
00E4 0000           129   wval %FF / fwd
             **** ERROR  110
00E6 0000           130   wval %FF / xdat
             **** ERROR  110
00E8 0000           131   wval %FF / other
             **** ERROR  110
00EA 0000           132   wval %FF / 33
00EC 0000           133   wval %FF / 16
00EE 0000           134   wval %FF / 32
00F0 0000           135   wval %7FFF / 0
00F2 0000           136   wval %7FFF / 1
00F4 0000           137   wval %7FFF / 5
00F6 0000           138   wval %7FFF / %7F
00F8 0000           139   wval %7FFF / %FF
00FA 0000           140   wval %7FFF / %7FFF
00FC 0000           141   wval %7FFF / %FFFF
00FE 0000           142   wval %7FFF / %8000
0100 0000           143   wval %7FFF / %12345678
0102 0000           144   wval %7FFF / 'A'
0104 0000           145   wval %7FFF / 'AB'
0106 0000           146   wval %7FFF / K
0108 0000           147   wval %7FFF / SIZEOF REC
010A 0000           148   wval %7FFF / back
             **** ERROR  110
010C 0000           149   wval %7FFF / fwd
             **** ERROR  110
010E 0000           150   wval %7FFF / xdat
             **** ERROR  110
0110 0000           151   wval %7FFF / other
             **** ERROR  110
0112 0000           152   wval %7FFF / 33
0114 0000           153   wval %7FFF / 16
0116 0000           154   wval %7FFF / 32
0118 0000           155   wval %FFFF / 0
011A 0000           156   wval %FFFF / 1
011C 0000           157   wval %FFFF / 5
011E 0000           158   wval %FFFF / %7F
0120 0000           159   wval %FFFF / %FF
0122 0000           160   wval %FFFF / %7FFF
0124 0000           161   wval %FFFF / %FFFF
0126 0000           162   wval %FFFF / %8000
0128 0000           163   wval %FFFF / %12345678
012A 0000           164   wval %FFFF / 'A'
012C 0000           165   wval %FFFF / 'AB'
012E 0000           166   wval %FFFF / K
0130 0000           167   wval %FFFF / SIZEOF REC
0132 0000           168   wval %FFFF / back
             **** ERROR  110
0134 0000           169   wval %FFFF / fwd
             **** ERROR  110
0136 0000           170   wval %FFFF / xdat
             **** ERROR  110
0138 0000           171   wval %FFFF / other
             **** ERROR  110
013A 0000           172   wval %FFFF / 33
013C 0000           173   wval %FFFF / 16
013E 0000           174   wval %FFFF / 32
0140 0000           175   wval %8000 / 0
0142 0000           176   wval %8000 / 1
0144 0000           177   wval %8000 / 5
0146 0000           178   wval %8000 / %7F
0148 0000           179   wval %8000 / %FF
014A 0000           180   wval %8000 / %7FFF
014C 0000           181   wval %8000 / %FFFF
014E 0000           182   wval %8000 / %8000
0150 0000           183   wval %8000 / %12345678
0152 0000           184   wval %8000 / 'A'
0154 0000           185   wval %8000 / 'AB'
0156 0000           186   wval %8000 / K
0158 0000           187   wval %8000 / SIZEOF REC
015A 0000           188   wval %8000 / back
             **** ERROR  110
015C 0000           189   wval %8000 / fwd
             **** ERROR  110
015E 0000           190   wval %8000 / xdat
             **** ERROR  110
0160 0000           191   wval %8000 / other
             **** ERROR  110
0162 0000           192   wval %8000 / 33
0164 0000           193   wval %8000 / 16
0166 0000           194   wval %8000 / 32
0168 0000           195   wval %12345678 / 0
016A 0000           196   wval %12345678 / 1
016C 0000           197   wval %12345678 / 5
016E 0000           198   wval %12345678 / %7F
0170 0000           199   wval %12345678 / %FF
0172 0000           200   wval %12345678 / %7FFF
0174 0000           201   wval %12345678 / %FFFF
0176 0000           202   wval %12345678 / %8000
0178 0000           203   wval %12345678 / %12345678
017A 0000           204   wval %12345678 / 'A'
017C 0000           205   wval %12345678 / 'AB'
017E 0000           206   wval %12345678 / K
0180 0000           207   wval %12345678 / SIZEOF REC
0182 0000           208   wval %12345678 / back
             **** ERROR  110
0184 0000           209   wval %12345678 / fwd
             **** ERROR  110
0186 0000           210   wval %12345678 / xdat
             **** ERROR  110
0188 0000           211   wval %12345678 / other
             **** ERROR  110
018A 0000           212   wval %12345678 / 33
018C 0000           213   wval %12345678 / 16
018E 0000           214   wval %12345678 / 32
0190 0000           215   wval %FFFFFFFF / 0
0192 0000           216   wval %FFFFFFFF / 1
0194 0000           217   wval %FFFFFFFF / 5
0196 0000           218   wval %FFFFFFFF / %7F
0198 0000           219   wval %FFFFFFFF / %FF
019A 0000           220   wval %FFFFFFFF / %7FFF
019C 0000           221   wval %FFFFFFFF / %FFFF
019E 0000           222   wval %FFFFFFFF / %8000
01A0 0000           223   wval %FFFFFFFF / %12345678
01A2 0000           224   wval %FFFFFFFF / 'A'
01A4 0000           225   wval %FFFFFFFF / 'AB'
01A6 0000           226   wval %FFFFFFFF / K
01A8 0000           227   wval %FFFFFFFF / SIZEOF REC
01AA 0000           228   wval %FFFFFFFF / back
             **** ERROR  110
01AC 0000           229   wval %FFFFFFFF / fwd
             **** ERROR  110
01AE 0000           230   wval %FFFFFFFF / xdat
             **** ERROR  110
01B0 0000           231   wval %FFFFFFFF / other
             **** ERROR  110
01B2 0000           232   wval %FFFFFFFF / 33
01B4 0000           233   wval %FFFFFFFF / 16
01B6 0000           234   wval %FFFFFFFF / 32
01B8 0000           235   wval 'A' / 0
01BA 0000           236   wval 'A' / 1
01BC 0000           237   wval 'A' / 5
01BE 0000           238   wval 'A' / %7F
01C0 0000           239   wval 'A' / %FF
01C2 0000           240   wval 'A' / %7FFF
01C4 0000           241   wval 'A' / %FFFF
01C6 0000           242   wval 'A' / %8000
01C8 0000           243   wval 'A' / %12345678
01CA 0000           244   wval 'A' / 'A'
01CC 0000           245   wval 'A' / 'AB'
01CE 0000           246   wval 'A' / K
01D0 0000           247   wval 'A' / SIZEOF REC
01D2 0000           248   wval 'A' / back
             **** ERROR  110
01D4 0000           249   wval 'A' / fwd
             **** ERROR  110
01D6 0000           250   wval 'A' / xdat
             **** ERROR  110
01D8 0000           251   wval 'A' / other
             **** ERROR  110
01DA 0000           252   wval 'A' / 33
01DC 0000           253   wval 'A' / 16
01DE 0000           254   wval 'A' / 32
01E0 0000           255   wval 'AB' / 0
01E2 0000           256   wval 'AB' / 1
01E4 0000           257   wval 'AB' / 5
01E6 0000           258   wval 'AB' / %7F
01E8 0000           259   wval 'AB' / %FF
01EA 0000           260   wval 'AB' / %7FFF
01EC 0000           261   wval 'AB' / %FFFF
01EE 0000           262   wval 'AB' / %8000
01F0 0000           263   wval 'AB' / %12345678
01F2 0000           264   wval 'AB' / 'A'
01F4 0000           265   wval 'AB' / 'AB'
01F6 0000           266   wval 'AB' / K
01F8 0000           267   wval 'AB' / SIZEOF REC
01FA 0000           268   wval 'AB' / back
             **** ERROR  110
01FC 0000           269   wval 'AB' / fwd
             **** ERROR  110
01FE 0000           270   wval 'AB' / xdat
             **** ERROR  110
0200 0000           271   wval 'AB' / other
             **** ERROR  110
0202 0000           272   wval 'AB' / 33
0204 0000           273   wval 'AB' / 16
0206 0000           274   wval 'AB' / 32
0208 0000           275   wval K / 0
020A 0000           276   wval K / 1
020C 0000           277   wval K / 5
020E 0000           278   wval K / %7F
0210 0000           279   wval K / %FF
0212 0000           280   wval K / %7FFF
0214 0000           281   wval K / %FFFF
0216 0000           282   wval K / %8000
0218 0000           283   wval K / %12345678
021A 0000           284   wval K / 'A'
021C 0000           285   wval K / 'AB'
021E 0000           286   wval K / K
0220 0000           287   wval K / SIZEOF REC
0222 0000           288   wval K / back
             **** ERROR  110
0224 0000           289   wval K / fwd
             **** ERROR  110
0226 0000           290   wval K / xdat
             **** ERROR  110
0228 0000           291   wval K / other
             **** ERROR  110
022A 0000           292   wval K / 33
022C 0000           293   wval K / 16
022E 0000           294   wval K / 32
0230 0000           295   wval KN / 0
0232 0000           296   wval KN / 1
0234 0000           297   wval KN / 5
0236 0000           298   wval KN / %7F
0238 0000           299   wval KN / %FF
023A 0000           300   wval KN / %7FFF
023C 0000           301   wval KN / %FFFF
023E 0000           302   wval KN / %8000
0240 0000           303   wval KN / %12345678
0242 0000           304   wval KN / 'A'
0244 0000           305   wval KN / 'AB'
0246 0000           306   wval KN / K
0248 0000           307   wval KN / SIZEOF REC
024A 0000           308   wval KN / back
             **** ERROR  110
024C 0000           309   wval KN / fwd
             **** ERROR  110
024E 0000           310   wval KN / xdat
             **** ERROR  110
0250 0000           311   wval KN / other
             **** ERROR  110
0252 0000           312   wval KN / 33
0254 0000           313   wval KN / 16
0256 0000           314   wval KN / 32
0258 0000           315   wval SIZEOF REC / 0
025A 0000           316   wval SIZEOF REC / 1
025C 0000           317   wval SIZEOF REC / 5
025E 0000           318   wval SIZEOF REC / %7F
0260 0000           319   wval SIZEOF REC / %FF
0262 0000           320   wval SIZEOF REC / %7FFF
0264 0000           321   wval SIZEOF REC / %FFFF
0266 0000           322   wval SIZEOF REC / %8000
0268 0000           323   wval SIZEOF REC / %12345678
026A 0000           324   wval SIZEOF REC / 'A'
026C 0000           325   wval SIZEOF REC / 'AB'
026E 0000           326   wval SIZEOF REC / K
0270 0000           327   wval SIZEOF REC / SIZEOF REC
0272 0000           328   wval SIZEOF REC / back
             **** ERROR  110
0274 0000           329   wval SIZEOF REC / fwd
             **** ERROR  110
0276 0000           330   wval SIZEOF REC / xdat
             **** ERROR  110
0278 0000           331   wval SIZEOF REC / other
             **** ERROR  110
027A 0000           332   wval SIZEOF REC / 33
027C 0000           333   wval SIZEOF REC / 16
027E 0000           334   wval SIZEOF REC / 32
0280 0000           335   wval back / 0
             **** ERROR  110
0282 0000           336   wval back / 1
             **** ERROR  110
0284 0000           337   wval back / 5
             **** ERROR  110
0286 0000           338   wval back / %7F
             **** ERROR  110
0288 0000           339   wval back / %FF
             **** ERROR  110
028A 0000           340   wval back / %7FFF
             **** ERROR  110
028C 0000           341   wval back / %FFFF
             **** ERROR  110
028E 0000           342   wval back / %8000
             **** ERROR  110
0290 0000           343   wval back / %12345678
             **** ERROR  110
0292 0000           344   wval back / 'A'
             **** ERROR  110
0294 0000           345   wval back / 'AB'
             **** ERROR  110
0296 0000           346   wval back / K
             **** ERROR  110
0298 0000           347   wval back / SIZEOF REC
             **** ERROR  110
029A 0000           348   wval back / back
             **** ERROR  110
029C 0000           349   wval back / fwd
             **** ERROR  110
029E 0000           350   wval back / xdat
             **** ERROR  110
02A0 0000           351   wval back / other
             **** ERROR  110
02A2 0000           352   wval back / 33
             **** ERROR  110
02A4 0000           353   wval back / 16
             **** ERROR  110
02A6 0000           354   wval back / 32
             **** ERROR  110
02A8 0000           355   wval fwd / 0
             **** ERROR  110
02AA 0000           356   wval fwd / 1
             **** ERROR  110
02AC 0000           357   wval fwd / 5
             **** ERROR  110
02AE 0000           358   wval fwd / %7F
             **** ERROR  110
02B0 0000           359   wval fwd / %FF
             **** ERROR  110
02B2 0000           360   wval fwd / %7FFF
             **** ERROR  110
02B4 0000           361   wval fwd / %FFFF
             **** ERROR  110
02B6 0000           362   wval fwd / %8000
             **** ERROR  110
02B8 0000           363   wval fwd / %12345678
             **** ERROR  110
02BA 0000           364   wval fwd / 'A'
             **** ERROR  110
02BC 0000           365   wval fwd / 'AB'
             **** ERROR  110
02BE 0000           366   wval fwd / K
             **** ERROR  110
02C0 0000           367   wval fwd / SIZEOF REC
             **** ERROR  110
02C2 0000           368   wval fwd / back
             **** ERROR  110
02C4 0000           369   wval fwd / fwd
             **** ERROR  110
02C6 0000           370   wval fwd / xdat
             **** ERROR  110
02C8 0000           371   wval fwd / other
             **** ERROR  110
02CA 0000           372   wval fwd / 33
             **** ERROR  110
02CC 0000           373   wval fwd / 16
             **** ERROR  110
02CE 0000           374   wval fwd / 32
             **** ERROR  110
02D0 0000           375   wval xdat / 0
             **** ERROR  110
02D2 0000           376   wval xdat / 1
             **** ERROR  110
02D4 0000           377   wval xdat / 5
             **** ERROR  110
02D6 0000           378   wval xdat / %7F
             **** ERROR  110
02D8 0000           379   wval xdat / %FF
             **** ERROR  110
02DA 0000           380   wval xdat / %7FFF
             **** ERROR  110
02DC 0000           381   wval xdat / %FFFF
             **** ERROR  110
02DE 0000           382   wval xdat / %8000
             **** ERROR  110
02E0 0000           383   wval xdat / %12345678
             **** ERROR  110
02E2 0000           384   wval xdat / 'A'
             **** ERROR  110
02E4 0000           385   wval xdat / 'AB'
             **** ERROR  110
02E6 0000           386   wval xdat / K
             **** ERROR  110
02E8 0000           387   wval xdat / SIZEOF REC
             **** ERROR  110
02EA 0000           388   wval xdat / back
             **** ERROR  110
02EC 0000           389   wval xdat / fwd
             **** ERROR  110
02EE 0000           390   wval xdat / xdat
             **** ERROR  110
02F0 0000           391   wval xdat / other
             **** ERROR  110
02F2 0000           392   wval xdat / 33
             **** ERROR  110
02F4 0000           393   wval xdat / 16
             **** ERROR  110
02F6 0000           394   wval xdat / 32
             **** ERROR  110
02F8 0000           395   wval other / 0
             **** ERROR  110
02FA 0000           396   wval other / 1
             **** ERROR  110
02FC 0000           397   wval other / 5
             **** ERROR  110
02FE 0000           398   wval other / %7F
             **** ERROR  110
0300 0000           399   wval other / %FF
             **** ERROR  110
0302 0000           400   wval other / %7FFF
             **** ERROR  110
0304 0000           401   wval other / %FFFF
             **** ERROR  110
0306 0000           402   wval other / %8000
             **** ERROR  110
0308 0000           403   wval other / %12345678
             **** ERROR  110
030A 0000           404   wval other / 'A'
             **** ERROR  110
030C 0000           405   wval other / 'AB'
             **** ERROR  110
030E 0000           406   wval other / K
             **** ERROR  110
0310 0000           407   wval other / SIZEOF REC
             **** ERROR  110
0312 0000           408   wval other / back
             **** ERROR  110
0314 0000           409   wval other / fwd
             **** ERROR  110
0316 0000           410   wval other / xdat
             **** ERROR  110
0318 0000           411   wval other / other
             **** ERROR  110
031A 0000           412   wval other / 33
             **** ERROR  110
031C 0000           413   wval other / 16
             **** ERROR  110
031E 0000           414   wval other / 32
             **** ERROR  110
0320 0000           415   wval 33 / 0
0322 0000           416   wval 33 / 1
0324 0000           417   wval 33 / 5
0326 0000           418   wval 33 / %7F
0328 0000           419   wval 33 / %FF
032A 0000           420   wval 33 / %7FFF
032C 0000           421   wval 33 / %FFFF
032E 0000           422   wval 33 / %8000
0330 0000           423   wval 33 / %12345678
0332 0000           424   wval 33 / 'A'
0334 0000           425   wval 33 / 'AB'
0336 0000           426   wval 33 / K
0338 0000           427   wval 33 / SIZEOF REC
033A 0000           428   wval 33 / back
             **** ERROR  110
033C 0000           429   wval 33 / fwd
             **** ERROR  110
033E 0000           430   wval 33 / xdat
             **** ERROR  110
0340 0000           431   wval 33 / other
             **** ERROR  110
0342 0000           432   wval 33 / 33
0344 0000           433   wval 33 / 16
0346 0000           434   wval 33 / 32
0348 0000           435   wval 16 / 0
034A 0000           436   wval 16 / 1
034C 0000           437   wval 16 / 5
034E 0000           438   wval 16 / %7F
0350 0000           439   wval 16 / %FF
0352 0000           440   wval 16 / %7FFF
0354 0000           441   wval 16 / %FFFF
0356 0000           442   wval 16 / %8000
0358 0000           443   wval 16 / %12345678
035A 0000           444   wval 16 / 'A'
035C 0000           445   wval 16 / 'AB'
035E 0000           446   wval 16 / K
0360 0000           447   wval 16 / SIZEOF REC
0362 0000           448   wval 16 / back
             **** ERROR  110
0364 0000           449   wval 16 / fwd
             **** ERROR  110
0366 0000           450   wval 16 / xdat
             **** ERROR  110
0368 0000           451   wval 16 / other
             **** ERROR  110
036A 0000           452   wval 16 / 33
036C 0000           453   wval 16 / 16
036E 0000           454   wval 16 / 32
0370 0000           455   wval 32 / 0
0372 0000           456   wval 32 / 1
0374 0000           457   wval 32 / 5
0376 0000           458   wval 32 / %7F
0378 0000           459   wval 32 / %FF
037A 0000           460   wval 32 / %7FFF
037C 0000           461   wval 32 / %FFFF
037E 0000           462   wval 32 / %8000
0380 0000           463   wval 32 / %12345678
0382 0000           464   wval 32 / 'A'
0384 0000           465   wval 32 / 'AB'
0386 0000           466   wval 32 / K
0388 0000           467   wval 32 / SIZEOF REC
038A 0000           468   wval 32 / back
             **** ERROR  110
038C 0000           469   wval 32 / fwd
             **** ERROR  110
038E 0000           470   wval 32 / xdat
             **** ERROR  110
0390 0000           471   wval 32 / other
             **** ERROR  110
0392 0000           472   wval 32 / 33
0394 0000           473   wval 32 / 16
0396 0000           474   wval 32 / 32
                    475 fwd:
0398 9E08           476   ret
039A                477 END tproc
                    478 END t

 156 errors
Assembly complete
