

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
0000 0000            15   wval 0 MOD 0
0002 0000            16   wval 0 MOD 1
0004 0000            17   wval 0 MOD 5
0006 0000            18   wval 0 MOD -5
0008 0000            19   wval 0 MOD %7F
000A 0000            20   wval 0 MOD %FF
000C 0000            21   wval 0 MOD %7FFF
000E 0000            22   wval 0 MOD %FFFF
0010 0000            23   wval 0 MOD %8000
0012 0000            24   wval 0 MOD %12345678
0014 0000            25   wval 0 MOD %FFFFFFFF
0016 0000            26   wval 0 MOD 'A'
0018 0000            27   wval 0 MOD 'AB'
001A 0000            28   wval 0 MOD K
001C 0000            29   wval 0 MOD KN
001E 0000            30   wval 0 MOD SIZEOF REC
0020 0000            31   wval 0 MOD back
             **** ERROR  110
0022 0000            32   wval 0 MOD fwd
             **** ERROR  110
0024 0000            33   wval 0 MOD xdat
             **** ERROR  110
0026 0000            34   wval 0 MOD other
             **** ERROR  110
0028 0000            35   wval 0 MOD 33
002A 0000            36   wval 0 MOD 16
002C 0000            37   wval 0 MOD 32
002E 0000            38   wval 1 MOD 0
0030 0000            39   wval 1 MOD 1
0032 0000            40   wval 1 MOD 5
0034 0000            41   wval 1 MOD -5
0036 0000            42   wval 1 MOD %7F
0038 0000            43   wval 1 MOD %FF
003A 0000            44   wval 1 MOD %7FFF
003C 0000            45   wval 1 MOD %FFFF
003E 0000            46   wval 1 MOD %8000
0040 0000            47   wval 1 MOD %12345678
0042 0000            48   wval 1 MOD %FFFFFFFF
0044 0000            49   wval 1 MOD 'A'
0046 0000            50   wval 1 MOD 'AB'
0048 0000            51   wval 1 MOD K
004A 0000            52   wval 1 MOD KN
004C 0000            53   wval 1 MOD SIZEOF REC
004E 0000            54   wval 1 MOD back
             **** ERROR  110
0050 0000            55   wval 1 MOD fwd
             **** ERROR  110
0052 0000            56   wval 1 MOD xdat
             **** ERROR  110
0054 0000            57   wval 1 MOD other
             **** ERROR  110
0056 0000            58   wval 1 MOD 33
0058 0000            59   wval 1 MOD 16
005A 0000            60   wval 1 MOD 32
005C 0000            61   wval 5 MOD 0
005E 0000            62   wval 5 MOD 1
0060 0000            63   wval 5 MOD 5
0062 0000            64   wval 5 MOD -5
0064 0000            65   wval 5 MOD %7F
0066 0000            66   wval 5 MOD %FF
0068 0000            67   wval 5 MOD %7FFF
006A 0000            68   wval 5 MOD %FFFF
006C 0000            69   wval 5 MOD %8000
006E 0000            70   wval 5 MOD %12345678
0070 0000            71   wval 5 MOD %FFFFFFFF
0072 0000            72   wval 5 MOD 'A'
0074 0000            73   wval 5 MOD 'AB'
0076 0000            74   wval 5 MOD K
0078 0000            75   wval 5 MOD KN
007A 0000            76   wval 5 MOD SIZEOF REC
007C 0000            77   wval 5 MOD back
             **** ERROR  110
007E 0000            78   wval 5 MOD fwd
             **** ERROR  110
0080 0000            79   wval 5 MOD xdat
             **** ERROR  110
0082 0000            80   wval 5 MOD other
             **** ERROR  110
0084 0000            81   wval 5 MOD 33
0086 0000            82   wval 5 MOD 16
0088 0000            83   wval 5 MOD 32
008A 0000            84   wval -5 MOD 0
008C 0000            85   wval -5 MOD 1
008E 0000            86   wval -5 MOD 5
0090 0000            87   wval -5 MOD -5
0092 0000            88   wval -5 MOD %7F
0094 0000            89   wval -5 MOD %FF
0096 0000            90   wval -5 MOD %7FFF
0098 0000            91   wval -5 MOD %FFFF
009A 0000            92   wval -5 MOD %8000
009C 0000            93   wval -5 MOD %12345678
009E 0000            94   wval -5 MOD %FFFFFFFF
00A0 0000            95   wval -5 MOD 'A'
00A2 0000            96   wval -5 MOD 'AB'
00A4 0000            97   wval -5 MOD K
00A6 0000            98   wval -5 MOD KN
00A8 0000            99   wval -5 MOD SIZEOF REC
00AA 0000           100   wval -5 MOD back
             **** ERROR  110
00AC 0000           101   wval -5 MOD fwd
             **** ERROR  110
00AE 0000           102   wval -5 MOD xdat
             **** ERROR  110
00B0 0000           103   wval -5 MOD other
             **** ERROR  110
00B2 0000           104   wval -5 MOD 33
00B4 0000           105   wval -5 MOD 16
00B6 0000           106   wval -5 MOD 32
00B8 0000           107   wval %7F MOD 0
00BA 0000           108   wval %7F MOD 1
00BC 0000           109   wval %7F MOD 5
00BE 0000           110   wval %7F MOD -5
00C0 0000           111   wval %7F MOD %7F
00C2 0000           112   wval %7F MOD %FF
00C4 0000           113   wval %7F MOD %7FFF
00C6 0000           114   wval %7F MOD %FFFF
00C8 0000           115   wval %7F MOD %8000
00CA 0000           116   wval %7F MOD %12345678
00CC 0000           117   wval %7F MOD %FFFFFFFF
00CE 0000           118   wval %7F MOD 'A'
00D0 0000           119   wval %7F MOD 'AB'
00D2 0000           120   wval %7F MOD K
00D4 0000           121   wval %7F MOD KN
00D6 0000           122   wval %7F MOD SIZEOF REC
00D8 0000           123   wval %7F MOD back
             **** ERROR  110
00DA 0000           124   wval %7F MOD fwd
             **** ERROR  110
00DC 0000           125   wval %7F MOD xdat
             **** ERROR  110
00DE 0000           126   wval %7F MOD other
             **** ERROR  110
00E0 0000           127   wval %7F MOD 33
00E2 0000           128   wval %7F MOD 16
00E4 0000           129   wval %7F MOD 32
00E6 0000           130   wval %FF MOD 0
00E8 0000           131   wval %FF MOD 1
00EA 0000           132   wval %FF MOD 5
00EC 0000           133   wval %FF MOD -5
00EE 0000           134   wval %FF MOD %7F
00F0 0000           135   wval %FF MOD %FF
00F2 0000           136   wval %FF MOD %7FFF
00F4 0000           137   wval %FF MOD %FFFF
00F6 0000           138   wval %FF MOD %8000
00F8 0000           139   wval %FF MOD %12345678
00FA 0000           140   wval %FF MOD %FFFFFFFF
00FC 0000           141   wval %FF MOD 'A'
00FE 0000           142   wval %FF MOD 'AB'
0100 0000           143   wval %FF MOD K
0102 0000           144   wval %FF MOD KN
0104 0000           145   wval %FF MOD SIZEOF REC
0106 0000           146   wval %FF MOD back
             **** ERROR  110
0108 0000           147   wval %FF MOD fwd
             **** ERROR  110
010A 0000           148   wval %FF MOD xdat
             **** ERROR  110
010C 0000           149   wval %FF MOD other
             **** ERROR  110
010E 0000           150   wval %FF MOD 33
0110 0000           151   wval %FF MOD 16
0112 0000           152   wval %FF MOD 32
0114 0000           153   wval %7FFF MOD 0
0116 0000           154   wval %7FFF MOD 1
0118 0000           155   wval %7FFF MOD 5
011A 0000           156   wval %7FFF MOD -5
011C 0000           157   wval %7FFF MOD %7F
011E 0000           158   wval %7FFF MOD %FF
0120 0000           159   wval %7FFF MOD %7FFF
0122 0000           160   wval %7FFF MOD %FFFF
0124 0000           161   wval %7FFF MOD %8000
0126 0000           162   wval %7FFF MOD %12345678
0128 0000           163   wval %7FFF MOD %FFFFFFFF
012A 0000           164   wval %7FFF MOD 'A'
012C 0000           165   wval %7FFF MOD 'AB'
012E 0000           166   wval %7FFF MOD K
0130 0000           167   wval %7FFF MOD KN
0132 0000           168   wval %7FFF MOD SIZEOF REC
0134 0000           169   wval %7FFF MOD back
             **** ERROR  110
0136 0000           170   wval %7FFF MOD fwd
             **** ERROR  110
0138 0000           171   wval %7FFF MOD xdat
             **** ERROR  110
013A 0000           172   wval %7FFF MOD other
             **** ERROR  110
013C 0000           173   wval %7FFF MOD 33
013E 0000           174   wval %7FFF MOD 16
0140 0000           175   wval %7FFF MOD 32
0142 0000           176   wval %FFFF MOD 0
0144 0000           177   wval %FFFF MOD 1
0146 0000           178   wval %FFFF MOD 5
0148 0000           179   wval %FFFF MOD -5
014A 0000           180   wval %FFFF MOD %7F
014C 0000           181   wval %FFFF MOD %FF
014E 0000           182   wval %FFFF MOD %7FFF
0150 0000           183   wval %FFFF MOD %FFFF
0152 0000           184   wval %FFFF MOD %8000
0154 0000           185   wval %FFFF MOD %12345678
0156 0000           186   wval %FFFF MOD %FFFFFFFF
0158 0000           187   wval %FFFF MOD 'A'
015A 0000           188   wval %FFFF MOD 'AB'
015C 0000           189   wval %FFFF MOD K
015E 0000           190   wval %FFFF MOD KN
0160 0000           191   wval %FFFF MOD SIZEOF REC
0162 0000           192   wval %FFFF MOD back
             **** ERROR  110
0164 0000           193   wval %FFFF MOD fwd
             **** ERROR  110
0166 0000           194   wval %FFFF MOD xdat
             **** ERROR  110
0168 0000           195   wval %FFFF MOD other
             **** ERROR  110
016A 0000           196   wval %FFFF MOD 33
016C 0000           197   wval %FFFF MOD 16
016E 0000           198   wval %FFFF MOD 32
0170 0000           199   wval %8000 MOD 0
0172 0000           200   wval %8000 MOD 1
0174 0000           201   wval %8000 MOD 5
0176 0000           202   wval %8000 MOD -5
0178 0000           203   wval %8000 MOD %7F
017A 0000           204   wval %8000 MOD %FF
017C 0000           205   wval %8000 MOD %7FFF
017E 0000           206   wval %8000 MOD %FFFF
0180 0000           207   wval %8000 MOD %8000
0182 0000           208   wval %8000 MOD %12345678
0184 0000           209   wval %8000 MOD %FFFFFFFF
0186 0000           210   wval %8000 MOD 'A'
0188 0000           211   wval %8000 MOD 'AB'
018A 0000           212   wval %8000 MOD K
018C 0000           213   wval %8000 MOD KN
018E 0000           214   wval %8000 MOD SIZEOF REC
0190 0000           215   wval %8000 MOD back
             **** ERROR  110
0192 0000           216   wval %8000 MOD fwd
             **** ERROR  110
0194 0000           217   wval %8000 MOD xdat
             **** ERROR  110
0196 0000           218   wval %8000 MOD other
             **** ERROR  110
0198 0000           219   wval %8000 MOD 33
019A 0000           220   wval %8000 MOD 16
019C 0000           221   wval %8000 MOD 32
019E 0000           222   wval %12345678 MOD 0
01A0 0000           223   wval %12345678 MOD 1
01A2 0000           224   wval %12345678 MOD 5
01A4 0000           225   wval %12345678 MOD -5
01A6 0000           226   wval %12345678 MOD %7F
01A8 0000           227   wval %12345678 MOD %FF
01AA 0000           228   wval %12345678 MOD %7FFF
01AC 0000           229   wval %12345678 MOD %FFFF
01AE 0000           230   wval %12345678 MOD %8000
01B0 0000           231   wval %12345678 MOD %12345678
01B2 0000           232   wval %12345678 MOD %FFFFFFFF
01B4 0000           233   wval %12345678 MOD 'A'
01B6 0000           234   wval %12345678 MOD 'AB'
01B8 0000           235   wval %12345678 MOD K
01BA 0000           236   wval %12345678 MOD KN
01BC 0000           237   wval %12345678 MOD SIZEOF REC
01BE 0000           238   wval %12345678 MOD back
             **** ERROR  110
01C0 0000           239   wval %12345678 MOD fwd
             **** ERROR  110
01C2 0000           240   wval %12345678 MOD xdat
             **** ERROR  110
01C4 0000           241   wval %12345678 MOD other
             **** ERROR  110
01C6 0000           242   wval %12345678 MOD 33
01C8 0000           243   wval %12345678 MOD 16
01CA 0000           244   wval %12345678 MOD 32
01CC 0000           245   wval %FFFFFFFF MOD 0
01CE 0000           246   wval %FFFFFFFF MOD 1
01D0 0000           247   wval %FFFFFFFF MOD 5
01D2 0000           248   wval %FFFFFFFF MOD -5
01D4 0000           249   wval %FFFFFFFF MOD %7F
01D6 0000           250   wval %FFFFFFFF MOD %FF
01D8 0000           251   wval %FFFFFFFF MOD %7FFF
01DA 0000           252   wval %FFFFFFFF MOD %FFFF
01DC 0000           253   wval %FFFFFFFF MOD %8000
01DE 0000           254   wval %FFFFFFFF MOD %12345678
01E0 0000           255   wval %FFFFFFFF MOD %FFFFFFFF
01E2 0000           256   wval %FFFFFFFF MOD 'A'
01E4 0000           257   wval %FFFFFFFF MOD 'AB'
01E6 0000           258   wval %FFFFFFFF MOD K
01E8 0000           259   wval %FFFFFFFF MOD KN
01EA 0000           260   wval %FFFFFFFF MOD SIZEOF REC
01EC 0000           261   wval %FFFFFFFF MOD back
             **** ERROR  110
01EE 0000           262   wval %FFFFFFFF MOD fwd
             **** ERROR  110
01F0 0000           263   wval %FFFFFFFF MOD xdat
             **** ERROR  110
01F2 0000           264   wval %FFFFFFFF MOD other
             **** ERROR  110
01F4 0000           265   wval %FFFFFFFF MOD 33
01F6 0000           266   wval %FFFFFFFF MOD 16
01F8 0000           267   wval %FFFFFFFF MOD 32
01FA 0000           268   wval 'A' MOD 0
01FC 0000           269   wval 'A' MOD 1
01FE 0000           270   wval 'A' MOD 5
0200 0000           271   wval 'A' MOD -5
0202 0000           272   wval 'A' MOD %7F
0204 0000           273   wval 'A' MOD %FF
0206 0000           274   wval 'A' MOD %7FFF
0208 0000           275   wval 'A' MOD %FFFF
020A 0000           276   wval 'A' MOD %8000
020C 0000           277   wval 'A' MOD %12345678
020E 0000           278   wval 'A' MOD %FFFFFFFF
0210 0000           279   wval 'A' MOD 'A'
0212 0000           280   wval 'A' MOD 'AB'
0214 0000           281   wval 'A' MOD K
0216 0000           282   wval 'A' MOD KN
0218 0000           283   wval 'A' MOD SIZEOF REC
021A 0000           284   wval 'A' MOD back
             **** ERROR  110
021C 0000           285   wval 'A' MOD fwd
             **** ERROR  110
021E 0000           286   wval 'A' MOD xdat
             **** ERROR  110
0220 0000           287   wval 'A' MOD other
             **** ERROR  110
0222 0000           288   wval 'A' MOD 33
0224 0000           289   wval 'A' MOD 16
0226 0000           290   wval 'A' MOD 32
0228 0000           291   wval 'AB' MOD 0
022A 0000           292   wval 'AB' MOD 1
022C 0000           293   wval 'AB' MOD 5
022E 0000           294   wval 'AB' MOD -5
0230 0000           295   wval 'AB' MOD %7F
0232 0000           296   wval 'AB' MOD %FF
0234 0000           297   wval 'AB' MOD %7FFF
0236 0000           298   wval 'AB' MOD %FFFF
0238 0000           299   wval 'AB' MOD %8000
023A 0000           300   wval 'AB' MOD %12345678
023C 0000           301   wval 'AB' MOD %FFFFFFFF
023E 0000           302   wval 'AB' MOD 'A'
0240 0000           303   wval 'AB' MOD 'AB'
0242 0000           304   wval 'AB' MOD K
0244 0000           305   wval 'AB' MOD KN
0246 0000           306   wval 'AB' MOD SIZEOF REC
0248 0000           307   wval 'AB' MOD back
             **** ERROR  110
024A 0000           308   wval 'AB' MOD fwd
             **** ERROR  110
024C 0000           309   wval 'AB' MOD xdat
             **** ERROR  110
024E 0000           310   wval 'AB' MOD other
             **** ERROR  110
0250 0000           311   wval 'AB' MOD 33
0252 0000           312   wval 'AB' MOD 16
0254 0000           313   wval 'AB' MOD 32
0256 0000           314   wval K MOD 0
0258 0000           315   wval K MOD 1
025A 0000           316   wval K MOD 5
025C 0000           317   wval K MOD -5
025E 0000           318   wval K MOD %7F
0260 0000           319   wval K MOD %FF
0262 0000           320   wval K MOD %7FFF
0264 0000           321   wval K MOD %FFFF
0266 0000           322   wval K MOD %8000
0268 0000           323   wval K MOD %12345678
026A 0000           324   wval K MOD %FFFFFFFF
026C 0000           325   wval K MOD 'A'
026E 0000           326   wval K MOD 'AB'
0270 0000           327   wval K MOD K
0272 0000           328   wval K MOD KN
0274 0000           329   wval K MOD SIZEOF REC
0276 0000           330   wval K MOD back
             **** ERROR  110
0278 0000           331   wval K MOD fwd
             **** ERROR  110
027A 0000           332   wval K MOD xdat
             **** ERROR  110
027C 0000           333   wval K MOD other
             **** ERROR  110
027E 0000           334   wval K MOD 33
0280 0000           335   wval K MOD 16
0282 0000           336   wval K MOD 32
0284 0000           337   wval KN MOD 0
0286 0000           338   wval KN MOD 1
0288 0000           339   wval KN MOD 5
028A 0000           340   wval KN MOD -5
028C 0000           341   wval KN MOD %7F
028E 0000           342   wval KN MOD %FF
0290 0000           343   wval KN MOD %7FFF
0292 0000           344   wval KN MOD %FFFF
0294 0000           345   wval KN MOD %8000
0296 0000           346   wval KN MOD %12345678
0298 0000           347   wval KN MOD %FFFFFFFF
029A 0000           348   wval KN MOD 'A'
029C 0000           349   wval KN MOD 'AB'
029E 0000           350   wval KN MOD K
02A0 0000           351   wval KN MOD KN
02A2 0000           352   wval KN MOD SIZEOF REC
02A4 0000           353   wval KN MOD back
             **** ERROR  110
02A6 0000           354   wval KN MOD fwd
             **** ERROR  110
02A8 0000           355   wval KN MOD xdat
             **** ERROR  110
02AA 0000           356   wval KN MOD other
             **** ERROR  110
02AC 0000           357   wval KN MOD 33
02AE 0000           358   wval KN MOD 16
02B0 0000           359   wval KN MOD 32
02B2 0000           360   wval SIZEOF REC MOD 0
02B4 0000           361   wval SIZEOF REC MOD 1
02B6 0000           362   wval SIZEOF REC MOD 5
02B8 0000           363   wval SIZEOF REC MOD -5
02BA 0000           364   wval SIZEOF REC MOD %7F
02BC 0000           365   wval SIZEOF REC MOD %FF
02BE 0000           366   wval SIZEOF REC MOD %7FFF
02C0 0000           367   wval SIZEOF REC MOD %FFFF
02C2 0000           368   wval SIZEOF REC MOD %8000
02C4 0000           369   wval SIZEOF REC MOD %12345678
02C6 0000           370   wval SIZEOF REC MOD %FFFFFFFF
02C8 0000           371   wval SIZEOF REC MOD 'A'
02CA 0000           372   wval SIZEOF REC MOD 'AB'
02CC 0000           373   wval SIZEOF REC MOD K
02CE 0000           374   wval SIZEOF REC MOD KN
02D0 0000           375   wval SIZEOF REC MOD SIZEOF REC
02D2 0000           376   wval SIZEOF REC MOD back
             **** ERROR  110
02D4 0000           377   wval SIZEOF REC MOD fwd
             **** ERROR  110
02D6 0000           378   wval SIZEOF REC MOD xdat
             **** ERROR  110
02D8 0000           379   wval SIZEOF REC MOD other
             **** ERROR  110
02DA 0000           380   wval SIZEOF REC MOD 33
02DC 0000           381   wval SIZEOF REC MOD 16
02DE 0000           382   wval SIZEOF REC MOD 32
02E0 0000           383   wval back MOD 0
             **** ERROR  110
02E2 0000           384   wval back MOD 1
             **** ERROR  110
02E4 0000           385   wval back MOD 5
             **** ERROR  110
02E6 0000           386   wval back MOD -5
             **** ERROR  110
02E8 0000           387   wval back MOD %7F
             **** ERROR  110
02EA 0000           388   wval back MOD %FF
             **** ERROR  110
02EC 0000           389   wval back MOD %7FFF
             **** ERROR  110
02EE 0000           390   wval back MOD %FFFF
             **** ERROR  110
02F0 0000           391   wval back MOD %8000
             **** ERROR  110
02F2 0000           392   wval back MOD %12345678
             **** ERROR  110
02F4 0000           393   wval back MOD %FFFFFFFF
             **** ERROR  110
02F6 0000           394   wval back MOD 'A'
             **** ERROR  110
02F8 0000           395   wval back MOD 'AB'
             **** ERROR  110
02FA 0000           396   wval back MOD K
             **** ERROR  110
02FC 0000           397   wval back MOD KN
             **** ERROR  110
02FE 0000           398   wval back MOD SIZEOF REC
             **** ERROR  110
0300 0000           399   wval back MOD back
             **** ERROR  110
0302 0000           400   wval back MOD fwd
             **** ERROR  110
0304 0000           401   wval back MOD xdat
             **** ERROR  110
0306 0000           402   wval back MOD other
             **** ERROR  110
0308 0000           403   wval back MOD 33
             **** ERROR  110
030A 0000           404   wval back MOD 16
             **** ERROR  110
030C 0000           405   wval back MOD 32
             **** ERROR  110
030E 0000           406   wval fwd MOD 0
             **** ERROR  110
0310 0000           407   wval fwd MOD 1
             **** ERROR  110
0312 0000           408   wval fwd MOD 5
             **** ERROR  110
0314 0000           409   wval fwd MOD -5
             **** ERROR  110
0316 0000           410   wval fwd MOD %7F
             **** ERROR  110
0318 0000           411   wval fwd MOD %FF
             **** ERROR  110
031A 0000           412   wval fwd MOD %7FFF
             **** ERROR  110
031C 0000           413   wval fwd MOD %FFFF
             **** ERROR  110
031E 0000           414   wval fwd MOD %8000
             **** ERROR  110
0320 0000           415   wval fwd MOD %12345678
             **** ERROR  110
0322 0000           416   wval fwd MOD %FFFFFFFF
             **** ERROR  110
0324 0000           417   wval fwd MOD 'A'
             **** ERROR  110
0326 0000           418   wval fwd MOD 'AB'
             **** ERROR  110
0328 0000           419   wval fwd MOD K
             **** ERROR  110
032A 0000           420   wval fwd MOD KN
             **** ERROR  110
032C 0000           421   wval fwd MOD SIZEOF REC
             **** ERROR  110
032E 0000           422   wval fwd MOD back
             **** ERROR  110
0330 0000           423   wval fwd MOD fwd
             **** ERROR  110
0332 0000           424   wval fwd MOD xdat
             **** ERROR  110
0334 0000           425   wval fwd MOD other
             **** ERROR  110
0336 0000           426   wval fwd MOD 33
             **** ERROR  110
0338 0000           427   wval fwd MOD 16
             **** ERROR  110
033A 0000           428   wval fwd MOD 32
             **** ERROR  110
033C 0000           429   wval xdat MOD 0
             **** ERROR  110
033E 0000           430   wval xdat MOD 1
             **** ERROR  110
0340 0000           431   wval xdat MOD 5
             **** ERROR  110
0342 0000           432   wval xdat MOD -5
             **** ERROR  110
0344 0000           433   wval xdat MOD %7F
             **** ERROR  110
0346 0000           434   wval xdat MOD %FF
             **** ERROR  110
0348 0000           435   wval xdat MOD %7FFF
             **** ERROR  110
034A 0000           436   wval xdat MOD %FFFF
             **** ERROR  110
034C 0000           437   wval xdat MOD %8000
             **** ERROR  110
034E 0000           438   wval xdat MOD %12345678
             **** ERROR  110
0350 0000           439   wval xdat MOD %FFFFFFFF
             **** ERROR  110
0352 0000           440   wval xdat MOD 'A'
             **** ERROR  110
0354 0000           441   wval xdat MOD 'AB'
             **** ERROR  110
0356 0000           442   wval xdat MOD K
             **** ERROR  110
0358 0000           443   wval xdat MOD KN
             **** ERROR  110
035A 0000           444   wval xdat MOD SIZEOF REC
             **** ERROR  110
035C 0000           445   wval xdat MOD back
             **** ERROR  110
035E 0000           446   wval xdat MOD fwd
             **** ERROR  110
0360 0000           447   wval xdat MOD xdat
             **** ERROR  110
0362 0000           448   wval xdat MOD other
             **** ERROR  110
0364 0000           449   wval xdat MOD 33
             **** ERROR  110
0366 0000           450   wval xdat MOD 16
             **** ERROR  110
0368 0000           451   wval xdat MOD 32
             **** ERROR  110
036A 0000           452   wval other MOD 0
             **** ERROR  110
036C 0000           453   wval other MOD 1
             **** ERROR  110
036E 0000           454   wval other MOD 5
             **** ERROR  110
0370 0000           455   wval other MOD -5
             **** ERROR  110
0372 0000           456   wval other MOD %7F
             **** ERROR  110
0374 0000           457   wval other MOD %FF
             **** ERROR  110
0376 0000           458   wval other MOD %7FFF
             **** ERROR  110
0378 0000           459   wval other MOD %FFFF
             **** ERROR  110
037A 0000           460   wval other MOD %8000
             **** ERROR  110
037C 0000           461   wval other MOD %12345678
             **** ERROR  110
037E 0000           462   wval other MOD %FFFFFFFF
             **** ERROR  110
0380 0000           463   wval other MOD 'A'
             **** ERROR  110
0382 0000           464   wval other MOD 'AB'
             **** ERROR  110
0384 0000           465   wval other MOD K
             **** ERROR  110
0386 0000           466   wval other MOD KN
             **** ERROR  110
0388 0000           467   wval other MOD SIZEOF REC
             **** ERROR  110
038A 0000           468   wval other MOD back
             **** ERROR  110
038C 0000           469   wval other MOD fwd
             **** ERROR  110
038E 0000           470   wval other MOD xdat
             **** ERROR  110
0390 0000           471   wval other MOD other
             **** ERROR  110
0392 0000           472   wval other MOD 33
             **** ERROR  110
0394 0000           473   wval other MOD 16
             **** ERROR  110
0396 0000           474   wval other MOD 32
             **** ERROR  110
0398 0000           475   wval 33 MOD 0
039A 0000           476   wval 33 MOD 1
039C 0000           477   wval 33 MOD 5
039E 0000           478   wval 33 MOD -5
03A0 0000           479   wval 33 MOD %7F
03A2 0000           480   wval 33 MOD %FF
03A4 0000           481   wval 33 MOD %7FFF
03A6 0000           482   wval 33 MOD %FFFF
03A8 0000           483   wval 33 MOD %8000
03AA 0000           484   wval 33 MOD %12345678
03AC 0000           485   wval 33 MOD %FFFFFFFF
03AE 0000           486   wval 33 MOD 'A'
03B0 0000           487   wval 33 MOD 'AB'
03B2 0000           488   wval 33 MOD K
03B4 0000           489   wval 33 MOD KN
03B6 0000           490   wval 33 MOD SIZEOF REC
03B8 0000           491   wval 33 MOD back
             **** ERROR  110
03BA 0000           492   wval 33 MOD fwd
             **** ERROR  110
03BC 0000           493   wval 33 MOD xdat
             **** ERROR  110
03BE 0000           494   wval 33 MOD other
             **** ERROR  110
03C0 0000           495   wval 33 MOD 33
03C2 0000           496   wval 33 MOD 16
03C4 0000           497   wval 33 MOD 32
03C6 0000           498   wval 16 MOD 0
03C8 0000           499   wval 16 MOD 1
03CA 0000           500   wval 16 MOD 5
03CC 0000           501   wval 16 MOD -5
03CE 0000           502   wval 16 MOD %7F
03D0 0000           503   wval 16 MOD %FF
03D2 0000           504   wval 16 MOD %7FFF
03D4 0000           505   wval 16 MOD %FFFF
03D6 0000           506   wval 16 MOD %8000
03D8 0000           507   wval 16 MOD %12345678
03DA 0000           508   wval 16 MOD %FFFFFFFF
03DC 0000           509   wval 16 MOD 'A'
03DE 0000           510   wval 16 MOD 'AB'
03E0 0000           511   wval 16 MOD K
03E2 0000           512   wval 16 MOD KN
03E4 0000           513   wval 16 MOD SIZEOF REC
03E6 0000           514   wval 16 MOD back
             **** ERROR  110
03E8 0000           515   wval 16 MOD fwd
             **** ERROR  110
03EA 0000           516   wval 16 MOD xdat
             **** ERROR  110
03EC 0000           517   wval 16 MOD other
             **** ERROR  110
03EE 0000           518   wval 16 MOD 33
03F0 0000           519   wval 16 MOD 16
03F2 0000           520   wval 16 MOD 32
03F4 0000           521   wval 32 MOD 0
03F6 0000           522   wval 32 MOD 1
03F8 0000           523   wval 32 MOD 5
03FA 0000           524   wval 32 MOD -5
03FC 0000           525   wval 32 MOD %7F
03FE 0000           526   wval 32 MOD %FF
0400 0000           527   wval 32 MOD %7FFF
0402 0000           528   wval 32 MOD %FFFF
0404 0000           529   wval 32 MOD %8000
0406 0000           530   wval 32 MOD %12345678
0408 0000           531   wval 32 MOD %FFFFFFFF
040A 0000           532   wval 32 MOD 'A'
040C 0000           533   wval 32 MOD 'AB'
040E 0000           534   wval 32 MOD K
0410 0000           535   wval 32 MOD KN
0412 0000           536   wval 32 MOD SIZEOF REC
0414 0000           537   wval 32 MOD back
             **** ERROR  110
0416 0000           538   wval 32 MOD fwd
             **** ERROR  110
0418 0000           539   wval 32 MOD xdat
             **** ERROR  110
041A 0000           540   wval 32 MOD other
             **** ERROR  110
041C 0000           541   wval 32 MOD 33
041E 0000           542   wval 32 MOD 16
0420 0000           543   wval 32 MOD 32
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 168 errors
Assembly complete
