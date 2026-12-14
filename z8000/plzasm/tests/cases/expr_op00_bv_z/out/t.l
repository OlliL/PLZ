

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
0000 0000            15   wval 0 + 0
0002 0001            16   wval 0 + 1
0004 0005            17   wval 0 + 5
0006 FFFB            18   wval 0 + -5
0008 007F            19   wval 0 + %7F
000A 00FF            20   wval 0 + %FF
000C 7FFF            21   wval 0 + %7FFF
000E FFFF            22   wval 0 + %FFFF
0010 8000            23   wval 0 + %8000
0012 5678            24   wval 0 + %12345678
0014 FFFF            25   wval 0 + %FFFFFFFF
0016 0041            26   wval 0 + 'A'
0018 4142            27   wval 0 + 'AB'
001A 0007            28   wval 0 + K
001C FFFD            29   wval 0 + KN
001E 0008            30   wval 0 + SIZEOF REC
0020 0000'           31   wval 0 + back
0022 0422'           32   wval 0 + fwd
0024 0000*           33   wval 0 + xdat
0026 0000'           34   wval 0 + other
0028 0021            35   wval 0 + 33
002A 0010            36   wval 0 + 16
002C 0020            37   wval 0 + 32
002E 0001            38   wval 1 + 0
0030 0002            39   wval 1 + 1
0032 0006            40   wval 1 + 5
0034 FFFC            41   wval 1 + -5
0036 0080            42   wval 1 + %7F
0038 0100            43   wval 1 + %FF
003A 8000            44   wval 1 + %7FFF
003C 0000            45   wval 1 + %FFFF
003E 8001            46   wval 1 + %8000
0040 5679            47   wval 1 + %12345678
0042 0000            48   wval 1 + %FFFFFFFF
0044 0042            49   wval 1 + 'A'
0046 4143            50   wval 1 + 'AB'
0048 0008            51   wval 1 + K
004A FFFE            52   wval 1 + KN
004C 0009            53   wval 1 + SIZEOF REC
004E 0001'           54   wval 1 + back
0050 0423'           55   wval 1 + fwd
0052 0001*           56   wval 1 + xdat
0054 0001'           57   wval 1 + other
0056 0022            58   wval 1 + 33
0058 0011            59   wval 1 + 16
005A 0021            60   wval 1 + 32
005C 0005            61   wval 5 + 0
005E 0006            62   wval 5 + 1
0060 000A            63   wval 5 + 5
0062 0000            64   wval 5 + -5
0064 0084            65   wval 5 + %7F
0066 0104            66   wval 5 + %FF
0068 8004            67   wval 5 + %7FFF
006A 0004            68   wval 5 + %FFFF
006C 8005            69   wval 5 + %8000
006E 567D            70   wval 5 + %12345678
0070 0004            71   wval 5 + %FFFFFFFF
0072 0046            72   wval 5 + 'A'
0074 4147            73   wval 5 + 'AB'
0076 000C            74   wval 5 + K
0078 0002            75   wval 5 + KN
007A 000D            76   wval 5 + SIZEOF REC
007C 0005'           77   wval 5 + back
007E 0427'           78   wval 5 + fwd
0080 0005*           79   wval 5 + xdat
0082 0005'           80   wval 5 + other
0084 0026            81   wval 5 + 33
0086 0015            82   wval 5 + 16
0088 0025            83   wval 5 + 32
008A FFFB            84   wval -5 + 0
008C FFFC            85   wval -5 + 1
008E 0000            86   wval -5 + 5
0090 FFF6            87   wval -5 + -5
0092 007A            88   wval -5 + %7F
0094 00FA            89   wval -5 + %FF
0096 7FFA            90   wval -5 + %7FFF
0098 FFFA            91   wval -5 + %FFFF
009A 7FFB            92   wval -5 + %8000
009C 5673            93   wval -5 + %12345678
009E FFFA            94   wval -5 + %FFFFFFFF
00A0 003C            95   wval -5 + 'A'
00A2 413D            96   wval -5 + 'AB'
00A4 0002            97   wval -5 + K
00A6 FFF8            98   wval -5 + KN
00A8 0003            99   wval -5 + SIZEOF REC
00AA FFFB'          100   wval -5 + back
00AC 041D'          101   wval -5 + fwd
00AE FFFB*          102   wval -5 + xdat
00B0 FFFB'          103   wval -5 + other
00B2 001C           104   wval -5 + 33
00B4 000B           105   wval -5 + 16
00B6 001B           106   wval -5 + 32
00B8 007F           107   wval %7F + 0
00BA 0080           108   wval %7F + 1
00BC 0084           109   wval %7F + 5
00BE 007A           110   wval %7F + -5
00C0 00FE           111   wval %7F + %7F
00C2 017E           112   wval %7F + %FF
00C4 807E           113   wval %7F + %7FFF
00C6 007E           114   wval %7F + %FFFF
00C8 807F           115   wval %7F + %8000
00CA 56F7           116   wval %7F + %12345678
00CC 007E           117   wval %7F + %FFFFFFFF
00CE 00C0           118   wval %7F + 'A'
00D0 41C1           119   wval %7F + 'AB'
00D2 0086           120   wval %7F + K
00D4 007C           121   wval %7F + KN
00D6 0087           122   wval %7F + SIZEOF REC
00D8 007F'          123   wval %7F + back
00DA 04A1'          124   wval %7F + fwd
00DC 007F*          125   wval %7F + xdat
00DE 007F'          126   wval %7F + other
00E0 00A0           127   wval %7F + 33
00E2 008F           128   wval %7F + 16
00E4 009F           129   wval %7F + 32
00E6 00FF           130   wval %FF + 0
00E8 0100           131   wval %FF + 1
00EA 0104           132   wval %FF + 5
00EC 00FA           133   wval %FF + -5
00EE 017E           134   wval %FF + %7F
00F0 01FE           135   wval %FF + %FF
00F2 80FE           136   wval %FF + %7FFF
00F4 00FE           137   wval %FF + %FFFF
00F6 80FF           138   wval %FF + %8000
00F8 5777           139   wval %FF + %12345678
00FA 00FE           140   wval %FF + %FFFFFFFF
00FC 0140           141   wval %FF + 'A'
00FE 4241           142   wval %FF + 'AB'
0100 0106           143   wval %FF + K
0102 00FC           144   wval %FF + KN
0104 0107           145   wval %FF + SIZEOF REC
0106 00FF'          146   wval %FF + back
0108 0521'          147   wval %FF + fwd
010A 00FF*          148   wval %FF + xdat
010C 00FF'          149   wval %FF + other
010E 0120           150   wval %FF + 33
0110 010F           151   wval %FF + 16
0112 011F           152   wval %FF + 32
0114 7FFF           153   wval %7FFF + 0
0116 8000           154   wval %7FFF + 1
0118 8004           155   wval %7FFF + 5
011A 7FFA           156   wval %7FFF + -5
011C 807E           157   wval %7FFF + %7F
011E 80FE           158   wval %7FFF + %FF
0120 FFFE           159   wval %7FFF + %7FFF
0122 7FFE           160   wval %7FFF + %FFFF
0124 FFFF           161   wval %7FFF + %8000
0126 D677           162   wval %7FFF + %12345678
0128 7FFE           163   wval %7FFF + %FFFFFFFF
012A 8040           164   wval %7FFF + 'A'
012C C141           165   wval %7FFF + 'AB'
012E 8006           166   wval %7FFF + K
0130 7FFC           167   wval %7FFF + KN
0132 8007           168   wval %7FFF + SIZEOF REC
0134 7FFF'          169   wval %7FFF + back
0136 8421'          170   wval %7FFF + fwd
0138 7FFF*          171   wval %7FFF + xdat
013A 7FFF'          172   wval %7FFF + other
013C 8020           173   wval %7FFF + 33
013E 800F           174   wval %7FFF + 16
0140 801F           175   wval %7FFF + 32
0142 FFFF           176   wval %FFFF + 0
0144 0000           177   wval %FFFF + 1
0146 0004           178   wval %FFFF + 5
0148 FFFA           179   wval %FFFF + -5
014A 007E           180   wval %FFFF + %7F
014C 00FE           181   wval %FFFF + %FF
014E 7FFE           182   wval %FFFF + %7FFF
0150 FFFE           183   wval %FFFF + %FFFF
0152 7FFF           184   wval %FFFF + %8000
0154 5677           185   wval %FFFF + %12345678
0156 FFFE           186   wval %FFFF + %FFFFFFFF
0158 0040           187   wval %FFFF + 'A'
015A 4141           188   wval %FFFF + 'AB'
015C 0006           189   wval %FFFF + K
015E FFFC           190   wval %FFFF + KN
0160 0007           191   wval %FFFF + SIZEOF REC
0162 FFFF'          192   wval %FFFF + back
0164 0421'          193   wval %FFFF + fwd
0166 FFFF*          194   wval %FFFF + xdat
0168 FFFF'          195   wval %FFFF + other
016A 0020           196   wval %FFFF + 33
016C 000F           197   wval %FFFF + 16
016E 001F           198   wval %FFFF + 32
0170 8000           199   wval %8000 + 0
0172 8001           200   wval %8000 + 1
0174 8005           201   wval %8000 + 5
0176 7FFB           202   wval %8000 + -5
0178 807F           203   wval %8000 + %7F
017A 80FF           204   wval %8000 + %FF
017C FFFF           205   wval %8000 + %7FFF
017E 7FFF           206   wval %8000 + %FFFF
0180 0000           207   wval %8000 + %8000
0182 D678           208   wval %8000 + %12345678
0184 7FFF           209   wval %8000 + %FFFFFFFF
0186 8041           210   wval %8000 + 'A'
0188 C142           211   wval %8000 + 'AB'
018A 8007           212   wval %8000 + K
018C 7FFD           213   wval %8000 + KN
018E 8008           214   wval %8000 + SIZEOF REC
0190 8000'          215   wval %8000 + back
0192 8422'          216   wval %8000 + fwd
0194 8000*          217   wval %8000 + xdat
0196 8000'          218   wval %8000 + other
0198 8021           219   wval %8000 + 33
019A 8010           220   wval %8000 + 16
019C 8020           221   wval %8000 + 32
019E 5678           222   wval %12345678 + 0
01A0 5679           223   wval %12345678 + 1
01A2 567D           224   wval %12345678 + 5
01A4 5673           225   wval %12345678 + -5
01A6 56F7           226   wval %12345678 + %7F
01A8 5777           227   wval %12345678 + %FF
01AA D677           228   wval %12345678 + %7FFF
01AC 5677           229   wval %12345678 + %FFFF
01AE D678           230   wval %12345678 + %8000
01B0 ACF0           231   wval %12345678 + %12345678
01B2 5677           232   wval %12345678 + %FFFFFFFF
01B4 56B9           233   wval %12345678 + 'A'
01B6 97BA           234   wval %12345678 + 'AB'
01B8 567F           235   wval %12345678 + K
01BA 5675           236   wval %12345678 + KN
01BC 5680           237   wval %12345678 + SIZEOF REC
01BE 5678'          238   wval %12345678 + back
01C0 5A9A'          239   wval %12345678 + fwd
01C2 5678*          240   wval %12345678 + xdat
01C4 5678'          241   wval %12345678 + other
01C6 5699           242   wval %12345678 + 33
01C8 5688           243   wval %12345678 + 16
01CA 5698           244   wval %12345678 + 32
01CC FFFF           245   wval %FFFFFFFF + 0
01CE 0000           246   wval %FFFFFFFF + 1
01D0 0004           247   wval %FFFFFFFF + 5
01D2 FFFA           248   wval %FFFFFFFF + -5
01D4 007E           249   wval %FFFFFFFF + %7F
01D6 00FE           250   wval %FFFFFFFF + %FF
01D8 7FFE           251   wval %FFFFFFFF + %7FFF
01DA FFFE           252   wval %FFFFFFFF + %FFFF
01DC 7FFF           253   wval %FFFFFFFF + %8000
01DE 5677           254   wval %FFFFFFFF + %12345678
01E0 FFFE           255   wval %FFFFFFFF + %FFFFFFFF
01E2 0040           256   wval %FFFFFFFF + 'A'
01E4 4141           257   wval %FFFFFFFF + 'AB'
01E6 0006           258   wval %FFFFFFFF + K
01E8 FFFC           259   wval %FFFFFFFF + KN
01EA 0007           260   wval %FFFFFFFF + SIZEOF REC
01EC FFFF'          261   wval %FFFFFFFF + back
01EE 0421'          262   wval %FFFFFFFF + fwd
01F0 FFFF*          263   wval %FFFFFFFF + xdat
01F2 FFFF'          264   wval %FFFFFFFF + other
01F4 0020           265   wval %FFFFFFFF + 33
01F6 000F           266   wval %FFFFFFFF + 16
01F8 001F           267   wval %FFFFFFFF + 32
01FA 0041           268   wval 'A' + 0
01FC 0042           269   wval 'A' + 1
01FE 0046           270   wval 'A' + 5
0200 003C           271   wval 'A' + -5
0202 00C0           272   wval 'A' + %7F
0204 0140           273   wval 'A' + %FF
0206 8040           274   wval 'A' + %7FFF
0208 0040           275   wval 'A' + %FFFF
020A 8041           276   wval 'A' + %8000
020C 56B9           277   wval 'A' + %12345678
020E 0040           278   wval 'A' + %FFFFFFFF
0210 0082           279   wval 'A' + 'A'
0212 4183           280   wval 'A' + 'AB'
0214 0048           281   wval 'A' + K
0216 003E           282   wval 'A' + KN
0218 0049           283   wval 'A' + SIZEOF REC
021A 0041'          284   wval 'A' + back
021C 0463'          285   wval 'A' + fwd
021E 0041*          286   wval 'A' + xdat
0220 0041'          287   wval 'A' + other
0222 0062           288   wval 'A' + 33
0224 0051           289   wval 'A' + 16
0226 0061           290   wval 'A' + 32
0228 4142           291   wval 'AB' + 0
022A 4143           292   wval 'AB' + 1
022C 4147           293   wval 'AB' + 5
022E 413D           294   wval 'AB' + -5
0230 41C1           295   wval 'AB' + %7F
0232 4241           296   wval 'AB' + %FF
0234 C141           297   wval 'AB' + %7FFF
0236 4141           298   wval 'AB' + %FFFF
0238 C142           299   wval 'AB' + %8000
023A 97BA           300   wval 'AB' + %12345678
023C 4141           301   wval 'AB' + %FFFFFFFF
023E 4183           302   wval 'AB' + 'A'
0240 8284           303   wval 'AB' + 'AB'
0242 4149           304   wval 'AB' + K
0244 413F           305   wval 'AB' + KN
0246 414A           306   wval 'AB' + SIZEOF REC
0248 4142'          307   wval 'AB' + back
024A 4564'          308   wval 'AB' + fwd
024C 4142*          309   wval 'AB' + xdat
024E 4142'          310   wval 'AB' + other
0250 4163           311   wval 'AB' + 33
0252 4152           312   wval 'AB' + 16
0254 4162           313   wval 'AB' + 32
0256 0007           314   wval K + 0
0258 0008           315   wval K + 1
025A 000C           316   wval K + 5
025C 0002           317   wval K + -5
025E 0086           318   wval K + %7F
0260 0106           319   wval K + %FF
0262 8006           320   wval K + %7FFF
0264 0006           321   wval K + %FFFF
0266 8007           322   wval K + %8000
0268 567F           323   wval K + %12345678
026A 0006           324   wval K + %FFFFFFFF
026C 0048           325   wval K + 'A'
026E 4149           326   wval K + 'AB'
0270 000E           327   wval K + K
0272 0004           328   wval K + KN
0274 000F           329   wval K + SIZEOF REC
0276 0007'          330   wval K + back
0278 0429'          331   wval K + fwd
027A 0007*          332   wval K + xdat
027C 0007'          333   wval K + other
027E 0028           334   wval K + 33
0280 0017           335   wval K + 16
0282 0027           336   wval K + 32
0284 FFFD           337   wval KN + 0
0286 FFFE           338   wval KN + 1
0288 0002           339   wval KN + 5
028A FFF8           340   wval KN + -5
028C 007C           341   wval KN + %7F
028E 00FC           342   wval KN + %FF
0290 7FFC           343   wval KN + %7FFF
0292 FFFC           344   wval KN + %FFFF
0294 7FFD           345   wval KN + %8000
0296 5675           346   wval KN + %12345678
0298 FFFC           347   wval KN + %FFFFFFFF
029A 003E           348   wval KN + 'A'
029C 413F           349   wval KN + 'AB'
029E 0004           350   wval KN + K
02A0 FFFA           351   wval KN + KN
02A2 0005           352   wval KN + SIZEOF REC
02A4 FFFD'          353   wval KN + back
02A6 041F'          354   wval KN + fwd
02A8 FFFD*          355   wval KN + xdat
02AA FFFD'          356   wval KN + other
02AC 001E           357   wval KN + 33
02AE 000D           358   wval KN + 16
02B0 001D           359   wval KN + 32
02B2 0008           360   wval SIZEOF REC + 0
02B4 0009           361   wval SIZEOF REC + 1
02B6 000D           362   wval SIZEOF REC + 5
02B8 0003           363   wval SIZEOF REC + -5
02BA 0087           364   wval SIZEOF REC + %7F
02BC 0107           365   wval SIZEOF REC + %FF
02BE 8007           366   wval SIZEOF REC + %7FFF
02C0 0007           367   wval SIZEOF REC + %FFFF
02C2 8008           368   wval SIZEOF REC + %8000
02C4 5680           369   wval SIZEOF REC + %12345678
02C6 0007           370   wval SIZEOF REC + %FFFFFFFF
02C8 0049           371   wval SIZEOF REC + 'A'
02CA 414A           372   wval SIZEOF REC + 'AB'
02CC 000F           373   wval SIZEOF REC + K
02CE 0005           374   wval SIZEOF REC + KN
02D0 0010           375   wval SIZEOF REC + SIZEOF REC
02D2 0008'          376   wval SIZEOF REC + back
02D4 042A'          377   wval SIZEOF REC + fwd
02D6 0008*          378   wval SIZEOF REC + xdat
02D8 0008'          379   wval SIZEOF REC + other
02DA 0029           380   wval SIZEOF REC + 33
02DC 0018           381   wval SIZEOF REC + 16
02DE 0028           382   wval SIZEOF REC + 32
02E0 0000'          383   wval back + 0
02E2 0001'          384   wval back + 1
02E4 0005'          385   wval back + 5
02E6 FFFB'          386   wval back + -5
02E8 007F'          387   wval back + %7F
02EA 00FF'          388   wval back + %FF
02EC 7FFF'          389   wval back + %7FFF
02EE FFFF'          390   wval back + %FFFF
02F0 8000'          391   wval back + %8000
02F2 5678'          392   wval back + %12345678
02F4 FFFF'          393   wval back + %FFFFFFFF
02F6 0041'          394   wval back + 'A'
02F8 4142'          395   wval back + 'AB'
02FA 0007'          396   wval back + K
02FC FFFD'          397   wval back + KN
02FE 0008'          398   wval back + SIZEOF REC
0300 0000           399   wval back + back
             **** ERROR  110
0302 0000           400   wval back + fwd
             **** ERROR  110
0304 0000           401   wval back + xdat
             **** ERROR  110
0306 0000           402   wval back + other
             **** ERROR  110
0308 0000           403   wval back + 33
030A 0000           404   wval back + 16
030C 0000           405   wval back + 32
030E 0000           406   wval fwd + 0
0310 0000           407   wval fwd + 1
0312 0000           408   wval fwd + 5
0314 0000           409   wval fwd + -5
0316 0000           410   wval fwd + %7F
0318 0000           411   wval fwd + %FF
031A 0000           412   wval fwd + %7FFF
031C 0000           413   wval fwd + %FFFF
031E 0000           414   wval fwd + %8000
0320 0000           415   wval fwd + %12345678
0322 0000           416   wval fwd + %FFFFFFFF
0324 0000           417   wval fwd + 'A'
0326 0000           418   wval fwd + 'AB'
0328 0000           419   wval fwd + K
032A 0000           420   wval fwd + KN
032C 0000           421   wval fwd + SIZEOF REC
032E 0000           422   wval fwd + back
             **** ERROR  110
0330 0000           423   wval fwd + fwd
             **** ERROR  110
0332 0000           424   wval fwd + xdat
             **** ERROR  110
0334 0000           425   wval fwd + other
             **** ERROR  110
0336 0000           426   wval fwd + 33
0338 0000           427   wval fwd + 16
033A 0000           428   wval fwd + 32
033C 0000           429   wval xdat + 0
033E 0000           430   wval xdat + 1
0340 0000           431   wval xdat + 5
0342 0000           432   wval xdat + -5
0344 0000           433   wval xdat + %7F
0346 0000           434   wval xdat + %FF
0348 0000           435   wval xdat + %7FFF
034A 0000           436   wval xdat + %FFFF
034C 0000           437   wval xdat + %8000
034E 0000           438   wval xdat + %12345678
0350 0000           439   wval xdat + %FFFFFFFF
0352 0000           440   wval xdat + 'A'
0354 0000           441   wval xdat + 'AB'
0356 0000           442   wval xdat + K
0358 0000           443   wval xdat + KN
035A 0000           444   wval xdat + SIZEOF REC
035C 0000           445   wval xdat + back
             **** ERROR  110
035E 0000           446   wval xdat + fwd
             **** ERROR  110
0360 0000           447   wval xdat + xdat
             **** ERROR  110
0362 0000           448   wval xdat + other
             **** ERROR  110
0364 0000           449   wval xdat + 33
0366 0000           450   wval xdat + 16
0368 0000           451   wval xdat + 32
036A 0000           452   wval other + 0
036C 0000           453   wval other + 1
036E 0000           454   wval other + 5
0370 0000           455   wval other + -5
0372 0000           456   wval other + %7F
0374 0000           457   wval other + %FF
0376 0000           458   wval other + %7FFF
0378 0000           459   wval other + %FFFF
037A 0000           460   wval other + %8000
037C 0000           461   wval other + %12345678
037E 0000           462   wval other + %FFFFFFFF
0380 0000           463   wval other + 'A'
0382 0000           464   wval other + 'AB'
0384 0000           465   wval other + K
0386 0000           466   wval other + KN
0388 0000           467   wval other + SIZEOF REC
038A 0000           468   wval other + back
             **** ERROR  110
038C 0000           469   wval other + fwd
             **** ERROR  110
038E 0000           470   wval other + xdat
             **** ERROR  110
0390 0000           471   wval other + other
             **** ERROR  110
0392 0000           472   wval other + 33
0394 0000           473   wval other + 16
0396 0000           474   wval other + 32
0398 0000           475   wval 33 + 0
039A 0000           476   wval 33 + 1
039C 0000           477   wval 33 + 5
039E 0000           478   wval 33 + -5
03A0 0000           479   wval 33 + %7F
03A2 0000           480   wval 33 + %FF
03A4 0000           481   wval 33 + %7FFF
03A6 0000           482   wval 33 + %FFFF
03A8 0000           483   wval 33 + %8000
03AA 0000           484   wval 33 + %12345678
03AC 0000           485   wval 33 + %FFFFFFFF
03AE 0000           486   wval 33 + 'A'
03B0 0000           487   wval 33 + 'AB'
03B2 0000           488   wval 33 + K
03B4 0000           489   wval 33 + KN
03B6 0000           490   wval 33 + SIZEOF REC
03B8 0000           491   wval 33 + back
03BA 0000           492   wval 33 + fwd
03BC 0000           493   wval 33 + xdat
03BE 0000           494   wval 33 + other
03C0 0000           495   wval 33 + 33
03C2 0000           496   wval 33 + 16
03C4 0000           497   wval 33 + 32
03C6 0000           498   wval 16 + 0
03C8 0000           499   wval 16 + 1
03CA 0000           500   wval 16 + 5
03CC 0000           501   wval 16 + -5
03CE 0000           502   wval 16 + %7F
03D0 0000           503   wval 16 + %FF
03D2 0000           504   wval 16 + %7FFF
03D4 0000           505   wval 16 + %FFFF
03D6 0000           506   wval 16 + %8000
03D8 0000           507   wval 16 + %12345678
03DA 0000           508   wval 16 + %FFFFFFFF
03DC 0000           509   wval 16 + 'A'
03DE 0000           510   wval 16 + 'AB'
03E0 0000           511   wval 16 + K
03E2 0000           512   wval 16 + KN
03E4 0000           513   wval 16 + SIZEOF REC
03E6 0000           514   wval 16 + back
03E8 0000           515   wval 16 + fwd
03EA 0000           516   wval 16 + xdat
03EC 0000           517   wval 16 + other
03EE 0000           518   wval 16 + 33
03F0 0000           519   wval 16 + 16
03F2 0000           520   wval 16 + 32
03F4 0000           521   wval 32 + 0
03F6 0000           522   wval 32 + 1
03F8 0000           523   wval 32 + 5
03FA 0000           524   wval 32 + -5
03FC 0000           525   wval 32 + %7F
03FE 0000           526   wval 32 + %FF
0400 0000           527   wval 32 + %7FFF
0402 0000           528   wval 32 + %FFFF
0404 0000           529   wval 32 + %8000
0406 0000           530   wval 32 + %12345678
0408 0000           531   wval 32 + %FFFFFFFF
040A 0000           532   wval 32 + 'A'
040C 0000           533   wval 32 + 'AB'
040E 0000           534   wval 32 + K
0410 0000           535   wval 32 + KN
0412 0000           536   wval 32 + SIZEOF REC
0414 0000           537   wval 32 + back
0416 0000           538   wval 32 + fwd
0418 0000           539   wval 32 + xdat
041A 0000           540   wval 32 + other
041C 0000           541   wval 32 + 33
041E 0000           542   wval 32 + 16
0420 0000           543   wval 32 + 32
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

  16 errors
Assembly complete
