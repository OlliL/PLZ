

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
0000 0000            15   wval 0 LXOR 0
0002 0001            16   wval 0 LXOR 1
0004 0005            17   wval 0 LXOR 5
0006 FFFB            18   wval 0 LXOR -5
0008 007F            19   wval 0 LXOR %7F
000A 00FF            20   wval 0 LXOR %FF
000C 7FFF            21   wval 0 LXOR %7FFF
000E FFFF            22   wval 0 LXOR %FFFF
0010 8000            23   wval 0 LXOR %8000
0012 5678            24   wval 0 LXOR %12345678
0014 FFFF            25   wval 0 LXOR %FFFFFFFF
0016 0041            26   wval 0 LXOR 'A'
0018 4142            27   wval 0 LXOR 'AB'
001A 0007            28   wval 0 LXOR K
001C FFFD            29   wval 0 LXOR KN
001E 0008            30   wval 0 LXOR SIZEOF REC
0020 0000            31   wval 0 LXOR back
             **** ERROR  110
0022 0000            32   wval 0 LXOR fwd
             **** ERROR  110
0024 0000            33   wval 0 LXOR xdat
             **** ERROR  110
0026 0000            34   wval 0 LXOR other
             **** ERROR  110
0028 0000            35   wval 0 LXOR 33
002A 0000            36   wval 0 LXOR 16
002C 0000            37   wval 0 LXOR 32
002E 0000            38   wval 1 LXOR 0
0030 0000            39   wval 1 LXOR 1
0032 0000            40   wval 1 LXOR 5
0034 0000            41   wval 1 LXOR -5
0036 0000            42   wval 1 LXOR %7F
0038 0000            43   wval 1 LXOR %FF
003A 0000            44   wval 1 LXOR %7FFF
003C 0000            45   wval 1 LXOR %FFFF
003E 0000            46   wval 1 LXOR %8000
0040 0000            47   wval 1 LXOR %12345678
0042 0000            48   wval 1 LXOR %FFFFFFFF
0044 0000            49   wval 1 LXOR 'A'
0046 0000            50   wval 1 LXOR 'AB'
0048 0000            51   wval 1 LXOR K
004A 0000            52   wval 1 LXOR KN
004C 0000            53   wval 1 LXOR SIZEOF REC
004E 0000            54   wval 1 LXOR back
             **** ERROR  110
0050 0000            55   wval 1 LXOR fwd
             **** ERROR  110
0052 0000            56   wval 1 LXOR xdat
             **** ERROR  110
0054 0000            57   wval 1 LXOR other
             **** ERROR  110
0056 0000            58   wval 1 LXOR 33
0058 0000            59   wval 1 LXOR 16
005A 0000            60   wval 1 LXOR 32
005C 0000            61   wval 5 LXOR 0
005E 0000            62   wval 5 LXOR 1
0060 0000            63   wval 5 LXOR 5
0062 0000            64   wval 5 LXOR -5
0064 0000            65   wval 5 LXOR %7F
0066 0000            66   wval 5 LXOR %FF
0068 0000            67   wval 5 LXOR %7FFF
006A 0000            68   wval 5 LXOR %FFFF
006C 0000            69   wval 5 LXOR %8000
006E 0000            70   wval 5 LXOR %12345678
0070 0000            71   wval 5 LXOR %FFFFFFFF
0072 0000            72   wval 5 LXOR 'A'
0074 0000            73   wval 5 LXOR 'AB'
0076 0000            74   wval 5 LXOR K
0078 0000            75   wval 5 LXOR KN
007A 0000            76   wval 5 LXOR SIZEOF REC
007C 0000            77   wval 5 LXOR back
             **** ERROR  110
007E 0000            78   wval 5 LXOR fwd
             **** ERROR  110
0080 0000            79   wval 5 LXOR xdat
             **** ERROR  110
0082 0000            80   wval 5 LXOR other
             **** ERROR  110
0084 0000            81   wval 5 LXOR 33
0086 0000            82   wval 5 LXOR 16
0088 0000            83   wval 5 LXOR 32
008A 0000            84   wval -5 LXOR 0
008C 0000            85   wval -5 LXOR 1
008E 0000            86   wval -5 LXOR 5
0090 0000            87   wval -5 LXOR -5
0092 0000            88   wval -5 LXOR %7F
0094 0000            89   wval -5 LXOR %FF
0096 0000            90   wval -5 LXOR %7FFF
0098 0000            91   wval -5 LXOR %FFFF
009A 0000            92   wval -5 LXOR %8000
009C 0000            93   wval -5 LXOR %12345678
009E 0000            94   wval -5 LXOR %FFFFFFFF
00A0 0000            95   wval -5 LXOR 'A'
00A2 0000            96   wval -5 LXOR 'AB'
00A4 0000            97   wval -5 LXOR K
00A6 0000            98   wval -5 LXOR KN
00A8 0000            99   wval -5 LXOR SIZEOF REC
00AA 0000           100   wval -5 LXOR back
             **** ERROR  110
00AC 0000           101   wval -5 LXOR fwd
             **** ERROR  110
00AE 0000           102   wval -5 LXOR xdat
             **** ERROR  110
00B0 0000           103   wval -5 LXOR other
             **** ERROR  110
00B2 0000           104   wval -5 LXOR 33
00B4 0000           105   wval -5 LXOR 16
00B6 0000           106   wval -5 LXOR 32
00B8 0000           107   wval %7F LXOR 0
00BA 0000           108   wval %7F LXOR 1
00BC 0000           109   wval %7F LXOR 5
00BE 0000           110   wval %7F LXOR -5
00C0 0000           111   wval %7F LXOR %7F
00C2 0000           112   wval %7F LXOR %FF
00C4 0000           113   wval %7F LXOR %7FFF
00C6 0000           114   wval %7F LXOR %FFFF
00C8 0000           115   wval %7F LXOR %8000
00CA 0000           116   wval %7F LXOR %12345678
00CC 0000           117   wval %7F LXOR %FFFFFFFF
00CE 0000           118   wval %7F LXOR 'A'
00D0 0000           119   wval %7F LXOR 'AB'
00D2 0000           120   wval %7F LXOR K
00D4 0000           121   wval %7F LXOR KN
00D6 0000           122   wval %7F LXOR SIZEOF REC
00D8 0000           123   wval %7F LXOR back
             **** ERROR  110
00DA 0000           124   wval %7F LXOR fwd
             **** ERROR  110
00DC 0000           125   wval %7F LXOR xdat
             **** ERROR  110
00DE 0000           126   wval %7F LXOR other
             **** ERROR  110
00E0 0000           127   wval %7F LXOR 33
00E2 0000           128   wval %7F LXOR 16
00E4 0000           129   wval %7F LXOR 32
00E6 0000           130   wval %FF LXOR 0
00E8 0000           131   wval %FF LXOR 1
00EA 0000           132   wval %FF LXOR 5
00EC 0000           133   wval %FF LXOR -5
00EE 0000           134   wval %FF LXOR %7F
00F0 0000           135   wval %FF LXOR %FF
00F2 0000           136   wval %FF LXOR %7FFF
00F4 0000           137   wval %FF LXOR %FFFF
00F6 0000           138   wval %FF LXOR %8000
00F8 0000           139   wval %FF LXOR %12345678
00FA 0000           140   wval %FF LXOR %FFFFFFFF
00FC 0000           141   wval %FF LXOR 'A'
00FE 0000           142   wval %FF LXOR 'AB'
0100 0000           143   wval %FF LXOR K
0102 0000           144   wval %FF LXOR KN
0104 0000           145   wval %FF LXOR SIZEOF REC
0106 0000           146   wval %FF LXOR back
             **** ERROR  110
0108 0000           147   wval %FF LXOR fwd
             **** ERROR  110
010A 0000           148   wval %FF LXOR xdat
             **** ERROR  110
010C 0000           149   wval %FF LXOR other
             **** ERROR  110
010E 0000           150   wval %FF LXOR 33
0110 0000           151   wval %FF LXOR 16
0112 0000           152   wval %FF LXOR 32
0114 0000           153   wval %7FFF LXOR 0
0116 0000           154   wval %7FFF LXOR 1
0118 0000           155   wval %7FFF LXOR 5
011A 0000           156   wval %7FFF LXOR -5
011C 0000           157   wval %7FFF LXOR %7F
011E 0000           158   wval %7FFF LXOR %FF
0120 0000           159   wval %7FFF LXOR %7FFF
0122 0000           160   wval %7FFF LXOR %FFFF
0124 0000           161   wval %7FFF LXOR %8000
0126 0000           162   wval %7FFF LXOR %12345678
0128 0000           163   wval %7FFF LXOR %FFFFFFFF
012A 0000           164   wval %7FFF LXOR 'A'
012C 0000           165   wval %7FFF LXOR 'AB'
012E 0000           166   wval %7FFF LXOR K
0130 0000           167   wval %7FFF LXOR KN
0132 0000           168   wval %7FFF LXOR SIZEOF REC
0134 0000           169   wval %7FFF LXOR back
             **** ERROR  110
0136 0000           170   wval %7FFF LXOR fwd
             **** ERROR  110
0138 0000           171   wval %7FFF LXOR xdat
             **** ERROR  110
013A 0000           172   wval %7FFF LXOR other
             **** ERROR  110
013C 0000           173   wval %7FFF LXOR 33
013E 0000           174   wval %7FFF LXOR 16
0140 0000           175   wval %7FFF LXOR 32
0142 0000           176   wval %FFFF LXOR 0
0144 0000           177   wval %FFFF LXOR 1
0146 0000           178   wval %FFFF LXOR 5
0148 0000           179   wval %FFFF LXOR -5
014A 0000           180   wval %FFFF LXOR %7F
014C 0000           181   wval %FFFF LXOR %FF
014E 0000           182   wval %FFFF LXOR %7FFF
0150 0000           183   wval %FFFF LXOR %FFFF
0152 0000           184   wval %FFFF LXOR %8000
0154 0000           185   wval %FFFF LXOR %12345678
0156 0000           186   wval %FFFF LXOR %FFFFFFFF
0158 0000           187   wval %FFFF LXOR 'A'
015A 0000           188   wval %FFFF LXOR 'AB'
015C 0000           189   wval %FFFF LXOR K
015E 0000           190   wval %FFFF LXOR KN
0160 0000           191   wval %FFFF LXOR SIZEOF REC
0162 0000           192   wval %FFFF LXOR back
             **** ERROR  110
0164 0000           193   wval %FFFF LXOR fwd
             **** ERROR  110
0166 0000           194   wval %FFFF LXOR xdat
             **** ERROR  110
0168 0000           195   wval %FFFF LXOR other
             **** ERROR  110
016A 0000           196   wval %FFFF LXOR 33
016C 0000           197   wval %FFFF LXOR 16
016E 0000           198   wval %FFFF LXOR 32
0170 0000           199   wval %8000 LXOR 0
0172 0000           200   wval %8000 LXOR 1
0174 0000           201   wval %8000 LXOR 5
0176 0000           202   wval %8000 LXOR -5
0178 0000           203   wval %8000 LXOR %7F
017A 0000           204   wval %8000 LXOR %FF
017C 0000           205   wval %8000 LXOR %7FFF
017E 0000           206   wval %8000 LXOR %FFFF
0180 0000           207   wval %8000 LXOR %8000
0182 0000           208   wval %8000 LXOR %12345678
0184 0000           209   wval %8000 LXOR %FFFFFFFF
0186 0000           210   wval %8000 LXOR 'A'
0188 0000           211   wval %8000 LXOR 'AB'
018A 0000           212   wval %8000 LXOR K
018C 0000           213   wval %8000 LXOR KN
018E 0000           214   wval %8000 LXOR SIZEOF REC
0190 0000           215   wval %8000 LXOR back
             **** ERROR  110
0192 0000           216   wval %8000 LXOR fwd
             **** ERROR  110
0194 0000           217   wval %8000 LXOR xdat
             **** ERROR  110
0196 0000           218   wval %8000 LXOR other
             **** ERROR  110
0198 0000           219   wval %8000 LXOR 33
019A 0000           220   wval %8000 LXOR 16
019C 0000           221   wval %8000 LXOR 32
019E 0000           222   wval %12345678 LXOR 0
01A0 0000           223   wval %12345678 LXOR 1
01A2 0000           224   wval %12345678 LXOR 5
01A4 0000           225   wval %12345678 LXOR -5
01A6 0000           226   wval %12345678 LXOR %7F
01A8 0000           227   wval %12345678 LXOR %FF
01AA 0000           228   wval %12345678 LXOR %7FFF
01AC 0000           229   wval %12345678 LXOR %FFFF
01AE 0000           230   wval %12345678 LXOR %8000
01B0 0000           231   wval %12345678 LXOR %12345678
01B2 0000           232   wval %12345678 LXOR %FFFFFFFF
01B4 0000           233   wval %12345678 LXOR 'A'
01B6 0000           234   wval %12345678 LXOR 'AB'
01B8 0000           235   wval %12345678 LXOR K
01BA 0000           236   wval %12345678 LXOR KN
01BC 0000           237   wval %12345678 LXOR SIZEOF REC
01BE 0000           238   wval %12345678 LXOR back
             **** ERROR  110
01C0 0000           239   wval %12345678 LXOR fwd
             **** ERROR  110
01C2 0000           240   wval %12345678 LXOR xdat
             **** ERROR  110
01C4 0000           241   wval %12345678 LXOR other
             **** ERROR  110
01C6 0000           242   wval %12345678 LXOR 33
01C8 0000           243   wval %12345678 LXOR 16
01CA 0000           244   wval %12345678 LXOR 32
01CC 0000           245   wval %FFFFFFFF LXOR 0
01CE 0000           246   wval %FFFFFFFF LXOR 1
01D0 0000           247   wval %FFFFFFFF LXOR 5
01D2 0000           248   wval %FFFFFFFF LXOR -5
01D4 0000           249   wval %FFFFFFFF LXOR %7F
01D6 0000           250   wval %FFFFFFFF LXOR %FF
01D8 0000           251   wval %FFFFFFFF LXOR %7FFF
01DA 0000           252   wval %FFFFFFFF LXOR %FFFF
01DC 0000           253   wval %FFFFFFFF LXOR %8000
01DE 0000           254   wval %FFFFFFFF LXOR %12345678
01E0 0000           255   wval %FFFFFFFF LXOR %FFFFFFFF
01E2 0000           256   wval %FFFFFFFF LXOR 'A'
01E4 0000           257   wval %FFFFFFFF LXOR 'AB'
01E6 0000           258   wval %FFFFFFFF LXOR K
01E8 0000           259   wval %FFFFFFFF LXOR KN
01EA 0000           260   wval %FFFFFFFF LXOR SIZEOF REC
01EC 0000           261   wval %FFFFFFFF LXOR back
             **** ERROR  110
01EE 0000           262   wval %FFFFFFFF LXOR fwd
             **** ERROR  110
01F0 0000           263   wval %FFFFFFFF LXOR xdat
             **** ERROR  110
01F2 0000           264   wval %FFFFFFFF LXOR other
             **** ERROR  110
01F4 0000           265   wval %FFFFFFFF LXOR 33
01F6 0000           266   wval %FFFFFFFF LXOR 16
01F8 0000           267   wval %FFFFFFFF LXOR 32
01FA 0000           268   wval 'A' LXOR 0
01FC 0000           269   wval 'A' LXOR 1
01FE 0000           270   wval 'A' LXOR 5
0200 0000           271   wval 'A' LXOR -5
0202 0000           272   wval 'A' LXOR %7F
0204 0000           273   wval 'A' LXOR %FF
0206 0000           274   wval 'A' LXOR %7FFF
0208 0000           275   wval 'A' LXOR %FFFF
020A 0000           276   wval 'A' LXOR %8000
020C 0000           277   wval 'A' LXOR %12345678
020E 0000           278   wval 'A' LXOR %FFFFFFFF
0210 0000           279   wval 'A' LXOR 'A'
0212 0000           280   wval 'A' LXOR 'AB'
0214 0000           281   wval 'A' LXOR K
0216 0000           282   wval 'A' LXOR KN
0218 0000           283   wval 'A' LXOR SIZEOF REC
021A 0000           284   wval 'A' LXOR back
             **** ERROR  110
021C 0000           285   wval 'A' LXOR fwd
             **** ERROR  110
021E 0000           286   wval 'A' LXOR xdat
             **** ERROR  110
0220 0000           287   wval 'A' LXOR other
             **** ERROR  110
0222 0000           288   wval 'A' LXOR 33
0224 0000           289   wval 'A' LXOR 16
0226 0000           290   wval 'A' LXOR 32
0228 0000           291   wval 'AB' LXOR 0
022A 0000           292   wval 'AB' LXOR 1
022C 0000           293   wval 'AB' LXOR 5
022E 0000           294   wval 'AB' LXOR -5
0230 0000           295   wval 'AB' LXOR %7F
0232 0000           296   wval 'AB' LXOR %FF
0234 0000           297   wval 'AB' LXOR %7FFF
0236 0000           298   wval 'AB' LXOR %FFFF
0238 0000           299   wval 'AB' LXOR %8000
023A 0000           300   wval 'AB' LXOR %12345678
023C 0000           301   wval 'AB' LXOR %FFFFFFFF
023E 0000           302   wval 'AB' LXOR 'A'
0240 0000           303   wval 'AB' LXOR 'AB'
0242 0000           304   wval 'AB' LXOR K
0244 0000           305   wval 'AB' LXOR KN
0246 0000           306   wval 'AB' LXOR SIZEOF REC
0248 0000           307   wval 'AB' LXOR back
             **** ERROR  110
024A 0000           308   wval 'AB' LXOR fwd
             **** ERROR  110
024C 0000           309   wval 'AB' LXOR xdat
             **** ERROR  110
024E 0000           310   wval 'AB' LXOR other
             **** ERROR  110
0250 0000           311   wval 'AB' LXOR 33
0252 0000           312   wval 'AB' LXOR 16
0254 0000           313   wval 'AB' LXOR 32
0256 0000           314   wval K LXOR 0
0258 0000           315   wval K LXOR 1
025A 0000           316   wval K LXOR 5
025C 0000           317   wval K LXOR -5
025E 0000           318   wval K LXOR %7F
0260 0000           319   wval K LXOR %FF
0262 0000           320   wval K LXOR %7FFF
0264 0000           321   wval K LXOR %FFFF
0266 0000           322   wval K LXOR %8000
0268 0000           323   wval K LXOR %12345678
026A 0000           324   wval K LXOR %FFFFFFFF
026C 0000           325   wval K LXOR 'A'
026E 0000           326   wval K LXOR 'AB'
0270 0000           327   wval K LXOR K
0272 0000           328   wval K LXOR KN
0274 0000           329   wval K LXOR SIZEOF REC
0276 0000           330   wval K LXOR back
             **** ERROR  110
0278 0000           331   wval K LXOR fwd
             **** ERROR  110
027A 0000           332   wval K LXOR xdat
             **** ERROR  110
027C 0000           333   wval K LXOR other
             **** ERROR  110
027E 0000           334   wval K LXOR 33
0280 0000           335   wval K LXOR 16
0282 0000           336   wval K LXOR 32
0284 0000           337   wval KN LXOR 0
0286 0000           338   wval KN LXOR 1
0288 0000           339   wval KN LXOR 5
028A 0000           340   wval KN LXOR -5
028C 0000           341   wval KN LXOR %7F
028E 0000           342   wval KN LXOR %FF
0290 0000           343   wval KN LXOR %7FFF
0292 0000           344   wval KN LXOR %FFFF
0294 0000           345   wval KN LXOR %8000
0296 0000           346   wval KN LXOR %12345678
0298 0000           347   wval KN LXOR %FFFFFFFF
029A 0000           348   wval KN LXOR 'A'
029C 0000           349   wval KN LXOR 'AB'
029E 0000           350   wval KN LXOR K
02A0 0000           351   wval KN LXOR KN
02A2 0000           352   wval KN LXOR SIZEOF REC
02A4 0000           353   wval KN LXOR back
             **** ERROR  110
02A6 0000           354   wval KN LXOR fwd
             **** ERROR  110
02A8 0000           355   wval KN LXOR xdat
             **** ERROR  110
02AA 0000           356   wval KN LXOR other
             **** ERROR  110
02AC 0000           357   wval KN LXOR 33
02AE 0000           358   wval KN LXOR 16
02B0 0000           359   wval KN LXOR 32
02B2 0000           360   wval SIZEOF REC LXOR 0
02B4 0000           361   wval SIZEOF REC LXOR 1
02B6 0000           362   wval SIZEOF REC LXOR 5
02B8 0000           363   wval SIZEOF REC LXOR -5
02BA 0000           364   wval SIZEOF REC LXOR %7F
02BC 0000           365   wval SIZEOF REC LXOR %FF
02BE 0000           366   wval SIZEOF REC LXOR %7FFF
02C0 0000           367   wval SIZEOF REC LXOR %FFFF
02C2 0000           368   wval SIZEOF REC LXOR %8000
02C4 0000           369   wval SIZEOF REC LXOR %12345678
02C6 0000           370   wval SIZEOF REC LXOR %FFFFFFFF
02C8 0000           371   wval SIZEOF REC LXOR 'A'
02CA 0000           372   wval SIZEOF REC LXOR 'AB'
02CC 0000           373   wval SIZEOF REC LXOR K
02CE 0000           374   wval SIZEOF REC LXOR KN
02D0 0000           375   wval SIZEOF REC LXOR SIZEOF REC
02D2 0000           376   wval SIZEOF REC LXOR back
             **** ERROR  110
02D4 0000           377   wval SIZEOF REC LXOR fwd
             **** ERROR  110
02D6 0000           378   wval SIZEOF REC LXOR xdat
             **** ERROR  110
02D8 0000           379   wval SIZEOF REC LXOR other
             **** ERROR  110
02DA 0000           380   wval SIZEOF REC LXOR 33
02DC 0000           381   wval SIZEOF REC LXOR 16
02DE 0000           382   wval SIZEOF REC LXOR 32
02E0 0000           383   wval back LXOR 0
             **** ERROR  110
02E2 0000           384   wval back LXOR 1
             **** ERROR  110
02E4 0000           385   wval back LXOR 5
             **** ERROR  110
02E6 0000           386   wval back LXOR -5
             **** ERROR  110
02E8 0000           387   wval back LXOR %7F
             **** ERROR  110
02EA 0000           388   wval back LXOR %FF
             **** ERROR  110
02EC 0000           389   wval back LXOR %7FFF
             **** ERROR  110
02EE 0000           390   wval back LXOR %FFFF
             **** ERROR  110
02F0 0000           391   wval back LXOR %8000
             **** ERROR  110
02F2 0000           392   wval back LXOR %12345678
             **** ERROR  110
02F4 0000           393   wval back LXOR %FFFFFFFF
             **** ERROR  110
02F6 0000           394   wval back LXOR 'A'
             **** ERROR  110
02F8 0000           395   wval back LXOR 'AB'
             **** ERROR  110
02FA 0000           396   wval back LXOR K
             **** ERROR  110
02FC 0000           397   wval back LXOR KN
             **** ERROR  110
02FE 0000           398   wval back LXOR SIZEOF REC
             **** ERROR  110
0300 0000           399   wval back LXOR back
             **** ERROR  110
0302 0000           400   wval back LXOR fwd
             **** ERROR  110
0304 0000           401   wval back LXOR xdat
             **** ERROR  110
0306 0000           402   wval back LXOR other
             **** ERROR  110
0308 0000           403   wval back LXOR 33
             **** ERROR  110
030A 0000           404   wval back LXOR 16
             **** ERROR  110
030C 0000           405   wval back LXOR 32
             **** ERROR  110
030E 0000           406   wval fwd LXOR 0
             **** ERROR  110
0310 0000           407   wval fwd LXOR 1
             **** ERROR  110
0312 0000           408   wval fwd LXOR 5
             **** ERROR  110
0314 0000           409   wval fwd LXOR -5
             **** ERROR  110
0316 0000           410   wval fwd LXOR %7F
             **** ERROR  110
0318 0000           411   wval fwd LXOR %FF
             **** ERROR  110
031A 0000           412   wval fwd LXOR %7FFF
             **** ERROR  110
031C 0000           413   wval fwd LXOR %FFFF
             **** ERROR  110
031E 0000           414   wval fwd LXOR %8000
             **** ERROR  110
0320 0000           415   wval fwd LXOR %12345678
             **** ERROR  110
0322 0000           416   wval fwd LXOR %FFFFFFFF
             **** ERROR  110
0324 0000           417   wval fwd LXOR 'A'
             **** ERROR  110
0326 0000           418   wval fwd LXOR 'AB'
             **** ERROR  110
0328 0000           419   wval fwd LXOR K
             **** ERROR  110
032A 0000           420   wval fwd LXOR KN
             **** ERROR  110
032C 0000           421   wval fwd LXOR SIZEOF REC
             **** ERROR  110
032E 0000           422   wval fwd LXOR back
             **** ERROR  110
0330 0000           423   wval fwd LXOR fwd
             **** ERROR  110
0332 0000           424   wval fwd LXOR xdat
             **** ERROR  110
0334 0000           425   wval fwd LXOR other
             **** ERROR  110
0336 0000           426   wval fwd LXOR 33
             **** ERROR  110
0338 0000           427   wval fwd LXOR 16
             **** ERROR  110
033A 0000           428   wval fwd LXOR 32
             **** ERROR  110
033C 0000           429   wval xdat LXOR 0
             **** ERROR  110
033E 0000           430   wval xdat LXOR 1
             **** ERROR  110
0340 0000           431   wval xdat LXOR 5
             **** ERROR  110
0342 0000           432   wval xdat LXOR -5
             **** ERROR  110
0344 0000           433   wval xdat LXOR %7F
             **** ERROR  110
0346 0000           434   wval xdat LXOR %FF
             **** ERROR  110
0348 0000           435   wval xdat LXOR %7FFF
             **** ERROR  110
034A 0000           436   wval xdat LXOR %FFFF
             **** ERROR  110
034C 0000           437   wval xdat LXOR %8000
             **** ERROR  110
034E 0000           438   wval xdat LXOR %12345678
             **** ERROR  110
0350 0000           439   wval xdat LXOR %FFFFFFFF
             **** ERROR  110
0352 0000           440   wval xdat LXOR 'A'
             **** ERROR  110
0354 0000           441   wval xdat LXOR 'AB'
             **** ERROR  110
0356 0000           442   wval xdat LXOR K
             **** ERROR  110
0358 0000           443   wval xdat LXOR KN
             **** ERROR  110
035A 0000           444   wval xdat LXOR SIZEOF REC
             **** ERROR  110
035C 0000           445   wval xdat LXOR back
             **** ERROR  110
035E 0000           446   wval xdat LXOR fwd
             **** ERROR  110
0360 0000           447   wval xdat LXOR xdat
             **** ERROR  110
0362 0000           448   wval xdat LXOR other
             **** ERROR  110
0364 0000           449   wval xdat LXOR 33
             **** ERROR  110
0366 0000           450   wval xdat LXOR 16
             **** ERROR  110
0368 0000           451   wval xdat LXOR 32
             **** ERROR  110
036A 0000           452   wval other LXOR 0
             **** ERROR  110
036C 0000           453   wval other LXOR 1
             **** ERROR  110
036E 0000           454   wval other LXOR 5
             **** ERROR  110
0370 0000           455   wval other LXOR -5
             **** ERROR  110
0372 0000           456   wval other LXOR %7F
             **** ERROR  110
0374 0000           457   wval other LXOR %FF
             **** ERROR  110
0376 0000           458   wval other LXOR %7FFF
             **** ERROR  110
0378 0000           459   wval other LXOR %FFFF
             **** ERROR  110
037A 0000           460   wval other LXOR %8000
             **** ERROR  110
037C 0000           461   wval other LXOR %12345678
             **** ERROR  110
037E 0000           462   wval other LXOR %FFFFFFFF
             **** ERROR  110
0380 0000           463   wval other LXOR 'A'
             **** ERROR  110
0382 0000           464   wval other LXOR 'AB'
             **** ERROR  110
0384 0000           465   wval other LXOR K
             **** ERROR  110
0386 0000           466   wval other LXOR KN
             **** ERROR  110
0388 0000           467   wval other LXOR SIZEOF REC
             **** ERROR  110
038A 0000           468   wval other LXOR back
             **** ERROR  110
038C 0000           469   wval other LXOR fwd
             **** ERROR  110
038E 0000           470   wval other LXOR xdat
             **** ERROR  110
0390 0000           471   wval other LXOR other
             **** ERROR  110
0392 0000           472   wval other LXOR 33
             **** ERROR  110
0394 0000           473   wval other LXOR 16
             **** ERROR  110
0396 0000           474   wval other LXOR 32
             **** ERROR  110
0398 0000           475   wval 33 LXOR 0
039A 0000           476   wval 33 LXOR 1
039C 0000           477   wval 33 LXOR 5
039E 0000           478   wval 33 LXOR -5
03A0 0000           479   wval 33 LXOR %7F
03A2 0000           480   wval 33 LXOR %FF
03A4 0000           481   wval 33 LXOR %7FFF
03A6 0000           482   wval 33 LXOR %FFFF
03A8 0000           483   wval 33 LXOR %8000
03AA 0000           484   wval 33 LXOR %12345678
03AC 0000           485   wval 33 LXOR %FFFFFFFF
03AE 0000           486   wval 33 LXOR 'A'
03B0 0000           487   wval 33 LXOR 'AB'
03B2 0000           488   wval 33 LXOR K
03B4 0000           489   wval 33 LXOR KN
03B6 0000           490   wval 33 LXOR SIZEOF REC
03B8 0000           491   wval 33 LXOR back
             **** ERROR  110
03BA 0000           492   wval 33 LXOR fwd
             **** ERROR  110
03BC 0000           493   wval 33 LXOR xdat
             **** ERROR  110
03BE 0000           494   wval 33 LXOR other
             **** ERROR  110
03C0 0000           495   wval 33 LXOR 33
03C2 0000           496   wval 33 LXOR 16
03C4 0000           497   wval 33 LXOR 32
03C6 0000           498   wval 16 LXOR 0
03C8 0000           499   wval 16 LXOR 1
03CA 0000           500   wval 16 LXOR 5
03CC 0000           501   wval 16 LXOR -5
03CE 0000           502   wval 16 LXOR %7F
03D0 0000           503   wval 16 LXOR %FF
03D2 0000           504   wval 16 LXOR %7FFF
03D4 0000           505   wval 16 LXOR %FFFF
03D6 0000           506   wval 16 LXOR %8000
03D8 0000           507   wval 16 LXOR %12345678
03DA 0000           508   wval 16 LXOR %FFFFFFFF
03DC 0000           509   wval 16 LXOR 'A'
03DE 0000           510   wval 16 LXOR 'AB'
03E0 0000           511   wval 16 LXOR K
03E2 0000           512   wval 16 LXOR KN
03E4 0000           513   wval 16 LXOR SIZEOF REC
03E6 0000           514   wval 16 LXOR back
             **** ERROR  110
03E8 0000           515   wval 16 LXOR fwd
             **** ERROR  110
03EA 0000           516   wval 16 LXOR xdat
             **** ERROR  110
03EC 0000           517   wval 16 LXOR other
             **** ERROR  110
03EE 0000           518   wval 16 LXOR 33
03F0 0000           519   wval 16 LXOR 16
03F2 0000           520   wval 16 LXOR 32
03F4 0000           521   wval 32 LXOR 0
03F6 0000           522   wval 32 LXOR 1
03F8 0000           523   wval 32 LXOR 5
03FA 0000           524   wval 32 LXOR -5
03FC 0000           525   wval 32 LXOR %7F
03FE 0000           526   wval 32 LXOR %FF
0400 0000           527   wval 32 LXOR %7FFF
0402 0000           528   wval 32 LXOR %FFFF
0404 0000           529   wval 32 LXOR %8000
0406 0000           530   wval 32 LXOR %12345678
0408 0000           531   wval 32 LXOR %FFFFFFFF
040A 0000           532   wval 32 LXOR 'A'
040C 0000           533   wval 32 LXOR 'AB'
040E 0000           534   wval 32 LXOR K
0410 0000           535   wval 32 LXOR KN
0412 0000           536   wval 32 LXOR SIZEOF REC
0414 0000           537   wval 32 LXOR back
             **** ERROR  110
0416 0000           538   wval 32 LXOR fwd
             **** ERROR  110
0418 0000           539   wval 32 LXOR xdat
             **** ERROR  110
041A 0000           540   wval 32 LXOR other
             **** ERROR  110
041C 0000           541   wval 32 LXOR 33
041E 0000           542   wval 32 LXOR 16
0420 0000           543   wval 32 LXOR 32
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 168 errors
Assembly complete
