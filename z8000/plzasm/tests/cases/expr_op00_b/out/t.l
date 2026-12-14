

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
0000 CD00            15   ldb rl5,#(0 + 0)
0002 CD01            16   ldb rl5,#(0 + 1)
0004 CD05            17   ldb rl5,#(0 + 5)
0006 CDFB            18   ldb rl5,#(0 + -5)
0008 CD7F            19   ldb rl5,#(0 + %7F)
000A CDFF            20   ldb rl5,#(0 + %FF)
000C CDFF            21   ldb rl5,#(0 + %7FFF)
             **** ERROR  120
000E CDFF            22   ldb rl5,#(0 + %FFFF)
0010 CD00            23   ldb rl5,#(0 + %8000)
             **** ERROR  120
0012 CD78            24   ldb rl5,#(0 + %12345678)
             **** ERROR  120
0014 CDFF            25   ldb rl5,#(0 + %FFFFFFFF)
0016 CD41            26   ldb rl5,#(0 + 'A')
0018 CD42            27   ldb rl5,#(0 + 'AB')
             **** ERROR  120
001A CD07            28   ldb rl5,#(0 + K)
001C CDFD            29   ldb rl5,#(0 + KN)
001E CD08            30   ldb rl5,#(0 + SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 + back)
             **** ERROR   93
0022 CD00            32   ldb rl5,#(0 + fwd)
             **** ERROR   93
0024 CD00            33   ldb rl5,#(0 + xdat)
             **** ERROR   93
0026 CD00            34   ldb rl5,#(0 + other)
             **** ERROR   93
0028 CD21            35   ldb rl5,#(0 + 33)
002A CD10            36   ldb rl5,#(0 + 16)
002C CD20            37   ldb rl5,#(0 + 32)
002E CD01            38   ldb rl5,#(1 + 0)
0030 CD02            39   ldb rl5,#(1 + 1)
0032 CD06            40   ldb rl5,#(1 + 5)
0034 CDFC            41   ldb rl5,#(1 + -5)
0036 CD80            42   ldb rl5,#(1 + %7F)
0038 CD00            43   ldb rl5,#(1 + %FF)
             **** ERROR  120
003A CD00            44   ldb rl5,#(1 + %7FFF)
             **** ERROR  120
003C CD00            45   ldb rl5,#(1 + %FFFF)
003E CD01            46   ldb rl5,#(1 + %8000)
             **** ERROR  120
0040 CD79            47   ldb rl5,#(1 + %12345678)
             **** ERROR  120
0042 CD00            48   ldb rl5,#(1 + %FFFFFFFF)
0044 CD42            49   ldb rl5,#(1 + 'A')
0046 CD43            50   ldb rl5,#(1 + 'AB')
             **** ERROR  120
0048 CD08            51   ldb rl5,#(1 + K)
004A CDFE            52   ldb rl5,#(1 + KN)
004C CD09            53   ldb rl5,#(1 + SIZEOF REC)
004E CD00            54   ldb rl5,#(1 + back)
             **** ERROR   93
0050 CD00            55   ldb rl5,#(1 + fwd)
             **** ERROR   93
0052 CD00            56   ldb rl5,#(1 + xdat)
             **** ERROR   93
0054 CD00            57   ldb rl5,#(1 + other)
             **** ERROR   93
0056 CD22            58   ldb rl5,#(1 + 33)
0058 CD11            59   ldb rl5,#(1 + 16)
005A CD21            60   ldb rl5,#(1 + 32)
005C CD05            61   ldb rl5,#(5 + 0)
005E CD06            62   ldb rl5,#(5 + 1)
0060 CD0A            63   ldb rl5,#(5 + 5)
0062 CD00            64   ldb rl5,#(5 + -5)
0064 CD84            65   ldb rl5,#(5 + %7F)
0066 CD04            66   ldb rl5,#(5 + %FF)
             **** ERROR  120
0068 CD04            67   ldb rl5,#(5 + %7FFF)
             **** ERROR  120
006A CD04            68   ldb rl5,#(5 + %FFFF)
006C CD05            69   ldb rl5,#(5 + %8000)
             **** ERROR  120
006E CD7D            70   ldb rl5,#(5 + %12345678)
             **** ERROR  120
0070 CD04            71   ldb rl5,#(5 + %FFFFFFFF)
0072 CD46            72   ldb rl5,#(5 + 'A')
0074 CD47            73   ldb rl5,#(5 + 'AB')
             **** ERROR  120
0076 CD0C            74   ldb rl5,#(5 + K)
0078 CD02            75   ldb rl5,#(5 + KN)
007A CD0D            76   ldb rl5,#(5 + SIZEOF REC)
007C CD00            77   ldb rl5,#(5 + back)
             **** ERROR   93
007E CD00            78   ldb rl5,#(5 + fwd)
             **** ERROR   93
0080 CD00            79   ldb rl5,#(5 + xdat)
             **** ERROR   93
0082 CD00            80   ldb rl5,#(5 + other)
             **** ERROR   93
0084 CD26            81   ldb rl5,#(5 + 33)
0086 CD15            82   ldb rl5,#(5 + 16)
0088 CD25            83   ldb rl5,#(5 + 32)
008A CDFB            84   ldb rl5,#(-5 + 0)
008C CDFC            85   ldb rl5,#(-5 + 1)
008E CD00            86   ldb rl5,#(-5 + 5)
0090 CDF6            87   ldb rl5,#(-5 + -5)
0092 CD7A            88   ldb rl5,#(-5 + %7F)
0094 CDFA            89   ldb rl5,#(-5 + %FF)
0096 CDFA            90   ldb rl5,#(-5 + %7FFF)
             **** ERROR  120
0098 CDFA            91   ldb rl5,#(-5 + %FFFF)
009A CDFB            92   ldb rl5,#(-5 + %8000)
             **** ERROR  120
009C CD73            93   ldb rl5,#(-5 + %12345678)
             **** ERROR  120
009E CDFA            94   ldb rl5,#(-5 + %FFFFFFFF)
00A0 CD3C            95   ldb rl5,#(-5 + 'A')
00A2 CD3D            96   ldb rl5,#(-5 + 'AB')
             **** ERROR  120
00A4 CD02            97   ldb rl5,#(-5 + K)
00A6 CDF8            98   ldb rl5,#(-5 + KN)
00A8 CD03            99   ldb rl5,#(-5 + SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 + back)
             **** ERROR   93
00AC CD00           101   ldb rl5,#(-5 + fwd)
             **** ERROR   93
00AE CD00           102   ldb rl5,#(-5 + xdat)
             **** ERROR   93
00B0 CD00           103   ldb rl5,#(-5 + other)
             **** ERROR   93
00B2 CD1C           104   ldb rl5,#(-5 + 33)
00B4 CD0B           105   ldb rl5,#(-5 + 16)
00B6 CD1B           106   ldb rl5,#(-5 + 32)
00B8 CD7F           107   ldb rl5,#(%7F + 0)
00BA CD80           108   ldb rl5,#(%7F + 1)
00BC CD84           109   ldb rl5,#(%7F + 5)
00BE CD7A           110   ldb rl5,#(%7F + -5)
00C0 CDFE           111   ldb rl5,#(%7F + %7F)
00C2 CD7E           112   ldb rl5,#(%7F + %FF)
             **** ERROR  120
00C4 CD7E           113   ldb rl5,#(%7F + %7FFF)
             **** ERROR  120
00C6 CD7E           114   ldb rl5,#(%7F + %FFFF)
00C8 CD7F           115   ldb rl5,#(%7F + %8000)
             **** ERROR  120
00CA CDF7           116   ldb rl5,#(%7F + %12345678)
             **** ERROR  120
00CC CD7E           117   ldb rl5,#(%7F + %FFFFFFFF)
00CE CDC0           118   ldb rl5,#(%7F + 'A')
00D0 CDC1           119   ldb rl5,#(%7F + 'AB')
             **** ERROR  120
00D2 CD86           120   ldb rl5,#(%7F + K)
00D4 CD7C           121   ldb rl5,#(%7F + KN)
00D6 CD87           122   ldb rl5,#(%7F + SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F + back)
             **** ERROR   93
00DA CD00           124   ldb rl5,#(%7F + fwd)
             **** ERROR   93
00DC CD00           125   ldb rl5,#(%7F + xdat)
             **** ERROR   93
00DE CD00           126   ldb rl5,#(%7F + other)
             **** ERROR   93
00E0 CDA0           127   ldb rl5,#(%7F + 33)
00E2 CD8F           128   ldb rl5,#(%7F + 16)
00E4 CD9F           129   ldb rl5,#(%7F + 32)
00E6 CDFF           130   ldb rl5,#(%FF + 0)
00E8 CD00           131   ldb rl5,#(%FF + 1)
             **** ERROR  120
00EA CD04           132   ldb rl5,#(%FF + 5)
             **** ERROR  120
00EC CDFA           133   ldb rl5,#(%FF + -5)
00EE CD7E           134   ldb rl5,#(%FF + %7F)
             **** ERROR  120
00F0 CDFE           135   ldb rl5,#(%FF + %FF)
             **** ERROR  120
00F2 CDFE           136   ldb rl5,#(%FF + %7FFF)
             **** ERROR  120
00F4 CDFE           137   ldb rl5,#(%FF + %FFFF)
00F6 CDFF           138   ldb rl5,#(%FF + %8000)
             **** ERROR  120
00F8 CD77           139   ldb rl5,#(%FF + %12345678)
             **** ERROR  120
00FA CDFE           140   ldb rl5,#(%FF + %FFFFFFFF)
00FC CD40           141   ldb rl5,#(%FF + 'A')
             **** ERROR  120
00FE CD41           142   ldb rl5,#(%FF + 'AB')
             **** ERROR  120
0100 CD06           143   ldb rl5,#(%FF + K)
             **** ERROR  120
0102 CDFC           144   ldb rl5,#(%FF + KN)
0104 CD07           145   ldb rl5,#(%FF + SIZEOF REC)
             **** ERROR  120
0106 CD00           146   ldb rl5,#(%FF + back)
             **** ERROR   93
0108 CD00           147   ldb rl5,#(%FF + fwd)
             **** ERROR   93
010A CD00           148   ldb rl5,#(%FF + xdat)
             **** ERROR   93
010C CD00           149   ldb rl5,#(%FF + other)
             **** ERROR   93
010E CD20           150   ldb rl5,#(%FF + 33)
             **** ERROR  120
0110 CD0F           151   ldb rl5,#(%FF + 16)
             **** ERROR  120
0112 CD1F           152   ldb rl5,#(%FF + 32)
             **** ERROR  120
0114 CDFF           153   ldb rl5,#(%7FFF + 0)
             **** ERROR  120
0116 CD00           154   ldb rl5,#(%7FFF + 1)
             **** ERROR  120
0118 CD04           155   ldb rl5,#(%7FFF + 5)
             **** ERROR  120
011A CDFA           156   ldb rl5,#(%7FFF + -5)
             **** ERROR  120
011C CD7E           157   ldb rl5,#(%7FFF + %7F)
             **** ERROR  120
011E CDFE           158   ldb rl5,#(%7FFF + %FF)
             **** ERROR  120
0120 CDFE           159   ldb rl5,#(%7FFF + %7FFF)
0122 CDFE           160   ldb rl5,#(%7FFF + %FFFF)
             **** ERROR  120
0124 CDFF           161   ldb rl5,#(%7FFF + %8000)
0126 CD77           162   ldb rl5,#(%7FFF + %12345678)
             **** ERROR  120
0128 CDFE           163   ldb rl5,#(%7FFF + %FFFFFFFF)
             **** ERROR  120
012A CD40           164   ldb rl5,#(%7FFF + 'A')
             **** ERROR  120
012C CD41           165   ldb rl5,#(%7FFF + 'AB')
             **** ERROR  120
012E CD06           166   ldb rl5,#(%7FFF + K)
             **** ERROR  120
0130 CDFC           167   ldb rl5,#(%7FFF + KN)
             **** ERROR  120
0132 CD07           168   ldb rl5,#(%7FFF + SIZEOF REC)
             **** ERROR  120
0134 CD00           169   ldb rl5,#(%7FFF + back)
             **** ERROR   93
0136 CD00           170   ldb rl5,#(%7FFF + fwd)
             **** ERROR   93
0138 CD00           171   ldb rl5,#(%7FFF + xdat)
             **** ERROR   93
013A CD00           172   ldb rl5,#(%7FFF + other)
             **** ERROR   93
013C CD20           173   ldb rl5,#(%7FFF + 33)
             **** ERROR  120
013E CD0F           174   ldb rl5,#(%7FFF + 16)
             **** ERROR  120
0140 CD1F           175   ldb rl5,#(%7FFF + 32)
             **** ERROR  120
0142 CDFF           176   ldb rl5,#(%FFFF + 0)
0144 CD00           177   ldb rl5,#(%FFFF + 1)
0146 CD04           178   ldb rl5,#(%FFFF + 5)
0148 CDFA           179   ldb rl5,#(%FFFF + -5)
014A CD7E           180   ldb rl5,#(%FFFF + %7F)
014C CDFE           181   ldb rl5,#(%FFFF + %FF)
014E CDFE           182   ldb rl5,#(%FFFF + %7FFF)
             **** ERROR  120
0150 CDFE           183   ldb rl5,#(%FFFF + %FFFF)
0152 CDFF           184   ldb rl5,#(%FFFF + %8000)
             **** ERROR  120
0154 CD77           185   ldb rl5,#(%FFFF + %12345678)
             **** ERROR  120
0156 CDFE           186   ldb rl5,#(%FFFF + %FFFFFFFF)
0158 CD40           187   ldb rl5,#(%FFFF + 'A')
015A CD41           188   ldb rl5,#(%FFFF + 'AB')
             **** ERROR  120
015C CD06           189   ldb rl5,#(%FFFF + K)
015E CDFC           190   ldb rl5,#(%FFFF + KN)
0160 CD07           191   ldb rl5,#(%FFFF + SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF + back)
             **** ERROR   93
0164 CD00           193   ldb rl5,#(%FFFF + fwd)
             **** ERROR   93
0166 CD00           194   ldb rl5,#(%FFFF + xdat)
             **** ERROR   93
0168 CD00           195   ldb rl5,#(%FFFF + other)
             **** ERROR   93
016A CD20           196   ldb rl5,#(%FFFF + 33)
016C CD0F           197   ldb rl5,#(%FFFF + 16)
016E CD1F           198   ldb rl5,#(%FFFF + 32)
0170 CD00           199   ldb rl5,#(%8000 + 0)
             **** ERROR  120
0172 CD01           200   ldb rl5,#(%8000 + 1)
             **** ERROR  120
0174 CD05           201   ldb rl5,#(%8000 + 5)
             **** ERROR  120
0176 CDFB           202   ldb rl5,#(%8000 + -5)
             **** ERROR  120
0178 CD7F           203   ldb rl5,#(%8000 + %7F)
             **** ERROR  120
017A CDFF           204   ldb rl5,#(%8000 + %FF)
             **** ERROR  120
017C CDFF           205   ldb rl5,#(%8000 + %7FFF)
017E CDFF           206   ldb rl5,#(%8000 + %FFFF)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(%8000 + %8000)
0182 CD78           208   ldb rl5,#(%8000 + %12345678)
             **** ERROR  120
0184 CDFF           209   ldb rl5,#(%8000 + %FFFFFFFF)
             **** ERROR  120
0186 CD41           210   ldb rl5,#(%8000 + 'A')
             **** ERROR  120
0188 CD42           211   ldb rl5,#(%8000 + 'AB')
             **** ERROR  120
018A CD07           212   ldb rl5,#(%8000 + K)
             **** ERROR  120
018C CDFD           213   ldb rl5,#(%8000 + KN)
             **** ERROR  120
018E CD08           214   ldb rl5,#(%8000 + SIZEOF REC)
             **** ERROR  120
0190 CD00           215   ldb rl5,#(%8000 + back)
             **** ERROR   93
0192 CD00           216   ldb rl5,#(%8000 + fwd)
             **** ERROR   93
0194 CD00           217   ldb rl5,#(%8000 + xdat)
             **** ERROR   93
0196 CD00           218   ldb rl5,#(%8000 + other)
             **** ERROR   93
0198 CD21           219   ldb rl5,#(%8000 + 33)
             **** ERROR  120
019A CD10           220   ldb rl5,#(%8000 + 16)
             **** ERROR  120
019C CD20           221   ldb rl5,#(%8000 + 32)
             **** ERROR  120
019E CD78           222   ldb rl5,#(%12345678 + 0)
             **** ERROR  120
01A0 CD79           223   ldb rl5,#(%12345678 + 1)
             **** ERROR  120
01A2 CD7D           224   ldb rl5,#(%12345678 + 5)
             **** ERROR  120
01A4 CD73           225   ldb rl5,#(%12345678 + -5)
             **** ERROR  120
01A6 CDF7           226   ldb rl5,#(%12345678 + %7F)
             **** ERROR  120
01A8 CD77           227   ldb rl5,#(%12345678 + %FF)
             **** ERROR  120
01AA CD77           228   ldb rl5,#(%12345678 + %7FFF)
             **** ERROR  120
01AC CD77           229   ldb rl5,#(%12345678 + %FFFF)
             **** ERROR  120
01AE CD78           230   ldb rl5,#(%12345678 + %8000)
             **** ERROR  120
01B0 CDF0           231   ldb rl5,#(%12345678 + %12345678)
             **** ERROR  120
01B2 CD77           232   ldb rl5,#(%12345678 + %FFFFFFFF)
             **** ERROR  120
01B4 CDB9           233   ldb rl5,#(%12345678 + 'A')
             **** ERROR  120
01B6 CDBA           234   ldb rl5,#(%12345678 + 'AB')
             **** ERROR  120
01B8 CD7F           235   ldb rl5,#(%12345678 + K)
             **** ERROR  120
01BA CD75           236   ldb rl5,#(%12345678 + KN)
             **** ERROR  120
01BC CD80           237   ldb rl5,#(%12345678 + SIZEOF REC)
             **** ERROR  120
01BE CD00           238   ldb rl5,#(%12345678 + back)
             **** ERROR   93
01C0 CD00           239   ldb rl5,#(%12345678 + fwd)
             **** ERROR   93
01C2 CD00           240   ldb rl5,#(%12345678 + xdat)
             **** ERROR   93
01C4 CD00           241   ldb rl5,#(%12345678 + other)
             **** ERROR   93
01C6 CD99           242   ldb rl5,#(%12345678 + 33)
             **** ERROR  120
01C8 CD88           243   ldb rl5,#(%12345678 + 16)
             **** ERROR  120
01CA CD98           244   ldb rl5,#(%12345678 + 32)
             **** ERROR  120
01CC CDFF           245   ldb rl5,#(%FFFFFFFF + 0)
01CE CD00           246   ldb rl5,#(%FFFFFFFF + 1)
01D0 CD04           247   ldb rl5,#(%FFFFFFFF + 5)
01D2 CDFA           248   ldb rl5,#(%FFFFFFFF + -5)
01D4 CD7E           249   ldb rl5,#(%FFFFFFFF + %7F)
01D6 CDFE           250   ldb rl5,#(%FFFFFFFF + %FF)
01D8 CDFE           251   ldb rl5,#(%FFFFFFFF + %7FFF)
             **** ERROR  120
01DA CDFE           252   ldb rl5,#(%FFFFFFFF + %FFFF)
01DC CDFF           253   ldb rl5,#(%FFFFFFFF + %8000)
             **** ERROR  120
01DE CD77           254   ldb rl5,#(%FFFFFFFF + %12345678)
             **** ERROR  120
01E0 CDFE           255   ldb rl5,#(%FFFFFFFF + %FFFFFFFF)
01E2 CD40           256   ldb rl5,#(%FFFFFFFF + 'A')
01E4 CD41           257   ldb rl5,#(%FFFFFFFF + 'AB')
             **** ERROR  120
01E6 CD06           258   ldb rl5,#(%FFFFFFFF + K)
01E8 CDFC           259   ldb rl5,#(%FFFFFFFF + KN)
01EA CD07           260   ldb rl5,#(%FFFFFFFF + SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF + back)
             **** ERROR   93
01EE CD00           262   ldb rl5,#(%FFFFFFFF + fwd)
             **** ERROR   93
01F0 CD00           263   ldb rl5,#(%FFFFFFFF + xdat)
             **** ERROR   93
01F2 CD00           264   ldb rl5,#(%FFFFFFFF + other)
             **** ERROR   93
01F4 CD20           265   ldb rl5,#(%FFFFFFFF + 33)
01F6 CD0F           266   ldb rl5,#(%FFFFFFFF + 16)
01F8 CD1F           267   ldb rl5,#(%FFFFFFFF + 32)
01FA CD41           268   ldb rl5,#('A' + 0)
01FC CD42           269   ldb rl5,#('A' + 1)
01FE CD46           270   ldb rl5,#('A' + 5)
0200 CD3C           271   ldb rl5,#('A' + -5)
0202 CDC0           272   ldb rl5,#('A' + %7F)
0204 CD40           273   ldb rl5,#('A' + %FF)
             **** ERROR  120
0206 CD40           274   ldb rl5,#('A' + %7FFF)
             **** ERROR  120
0208 CD40           275   ldb rl5,#('A' + %FFFF)
020A CD41           276   ldb rl5,#('A' + %8000)
             **** ERROR  120
020C CDB9           277   ldb rl5,#('A' + %12345678)
             **** ERROR  120
020E CD40           278   ldb rl5,#('A' + %FFFFFFFF)
0210 CD82           279   ldb rl5,#('A' + 'A')
0212 CD83           280   ldb rl5,#('A' + 'AB')
             **** ERROR  120
0214 CD48           281   ldb rl5,#('A' + K)
0216 CD3E           282   ldb rl5,#('A' + KN)
0218 CD49           283   ldb rl5,#('A' + SIZEOF REC)
021A CD00           284   ldb rl5,#('A' + back)
             **** ERROR   93
021C CD00           285   ldb rl5,#('A' + fwd)
             **** ERROR   93
021E CD00           286   ldb rl5,#('A' + xdat)
             **** ERROR   93
0220 CD00           287   ldb rl5,#('A' + other)
             **** ERROR   93
0222 CD62           288   ldb rl5,#('A' + 33)
0224 CD51           289   ldb rl5,#('A' + 16)
0226 CD61           290   ldb rl5,#('A' + 32)
0228 CD42           291   ldb rl5,#('AB' + 0)
             **** ERROR  120
022A CD43           292   ldb rl5,#('AB' + 1)
             **** ERROR  120
022C CD47           293   ldb rl5,#('AB' + 5)
             **** ERROR  120
022E CD3D           294   ldb rl5,#('AB' + -5)
             **** ERROR  120
0230 CDC1           295   ldb rl5,#('AB' + %7F)
             **** ERROR  120
0232 CD41           296   ldb rl5,#('AB' + %FF)
             **** ERROR  120
0234 CD41           297   ldb rl5,#('AB' + %7FFF)
             **** ERROR  120
0236 CD41           298   ldb rl5,#('AB' + %FFFF)
             **** ERROR  120
0238 CD42           299   ldb rl5,#('AB' + %8000)
             **** ERROR  120
023A CDBA           300   ldb rl5,#('AB' + %12345678)
             **** ERROR  120
023C CD41           301   ldb rl5,#('AB' + %FFFFFFFF)
             **** ERROR  120
023E CD83           302   ldb rl5,#('AB' + 'A')
             **** ERROR  120
0240 CD84           303   ldb rl5,#('AB' + 'AB')
             **** ERROR  120
0242 CD49           304   ldb rl5,#('AB' + K)
             **** ERROR  120
0244 CD3F           305   ldb rl5,#('AB' + KN)
             **** ERROR  120
0246 CD4A           306   ldb rl5,#('AB' + SIZEOF REC)
             **** ERROR  120
0248 CD00           307   ldb rl5,#('AB' + back)
             **** ERROR   93
024A CD00           308   ldb rl5,#('AB' + fwd)
             **** ERROR   93
024C CD00           309   ldb rl5,#('AB' + xdat)
             **** ERROR   93
024E CD00           310   ldb rl5,#('AB' + other)
             **** ERROR   93
0250 CD63           311   ldb rl5,#('AB' + 33)
             **** ERROR  120
0252 CD52           312   ldb rl5,#('AB' + 16)
             **** ERROR  120
0254 CD62           313   ldb rl5,#('AB' + 32)
             **** ERROR  120
0256 CD07           314   ldb rl5,#(K + 0)
0258 CD08           315   ldb rl5,#(K + 1)
025A CD0C           316   ldb rl5,#(K + 5)
025C CD02           317   ldb rl5,#(K + -5)
025E CD86           318   ldb rl5,#(K + %7F)
0260 CD06           319   ldb rl5,#(K + %FF)
             **** ERROR  120
0262 CD06           320   ldb rl5,#(K + %7FFF)
             **** ERROR  120
0264 CD06           321   ldb rl5,#(K + %FFFF)
0266 CD07           322   ldb rl5,#(K + %8000)
             **** ERROR  120
0268 CD7F           323   ldb rl5,#(K + %12345678)
             **** ERROR  120
026A CD06           324   ldb rl5,#(K + %FFFFFFFF)
026C CD48           325   ldb rl5,#(K + 'A')
026E CD49           326   ldb rl5,#(K + 'AB')
             **** ERROR  120
0270 CD0E           327   ldb rl5,#(K + K)
0272 CD04           328   ldb rl5,#(K + KN)
0274 CD0F           329   ldb rl5,#(K + SIZEOF REC)
0276 CD00           330   ldb rl5,#(K + back)
             **** ERROR   93
0278 CD00           331   ldb rl5,#(K + fwd)
             **** ERROR   93
027A CD00           332   ldb rl5,#(K + xdat)
             **** ERROR   93
027C CD00           333   ldb rl5,#(K + other)
             **** ERROR   93
027E CD28           334   ldb rl5,#(K + 33)
0280 CD17           335   ldb rl5,#(K + 16)
0282 CD27           336   ldb rl5,#(K + 32)
0284 CDFD           337   ldb rl5,#(KN + 0)
0286 CDFE           338   ldb rl5,#(KN + 1)
0288 CD02           339   ldb rl5,#(KN + 5)
028A CDF8           340   ldb rl5,#(KN + -5)
028C CD7C           341   ldb rl5,#(KN + %7F)
028E CDFC           342   ldb rl5,#(KN + %FF)
0290 CDFC           343   ldb rl5,#(KN + %7FFF)
             **** ERROR  120
0292 CDFC           344   ldb rl5,#(KN + %FFFF)
0294 CDFD           345   ldb rl5,#(KN + %8000)
             **** ERROR  120
0296 CD75           346   ldb rl5,#(KN + %12345678)
             **** ERROR  120
0298 CDFC           347   ldb rl5,#(KN + %FFFFFFFF)
029A CD3E           348   ldb rl5,#(KN + 'A')
029C CD3F           349   ldb rl5,#(KN + 'AB')
             **** ERROR  120
029E CD04           350   ldb rl5,#(KN + K)
02A0 CDFA           351   ldb rl5,#(KN + KN)
02A2 CD05           352   ldb rl5,#(KN + SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN + back)
             **** ERROR   93
02A6 CD00           354   ldb rl5,#(KN + fwd)
             **** ERROR   93
02A8 CD00           355   ldb rl5,#(KN + xdat)
             **** ERROR   93
02AA CD00           356   ldb rl5,#(KN + other)
             **** ERROR   93
02AC CD1E           357   ldb rl5,#(KN + 33)
02AE CD0D           358   ldb rl5,#(KN + 16)
02B0 CD1D           359   ldb rl5,#(KN + 32)
02B2 CD08           360   ldb rl5,#(SIZEOF REC + 0)
02B4 CD09           361   ldb rl5,#(SIZEOF REC + 1)
02B6 CD0D           362   ldb rl5,#(SIZEOF REC + 5)
02B8 CD03           363   ldb rl5,#(SIZEOF REC + -5)
02BA CD87           364   ldb rl5,#(SIZEOF REC + %7F)
02BC CD07           365   ldb rl5,#(SIZEOF REC + %FF)
             **** ERROR  120
02BE CD07           366   ldb rl5,#(SIZEOF REC + %7FFF)
             **** ERROR  120
02C0 CD07           367   ldb rl5,#(SIZEOF REC + %FFFF)
02C2 CD08           368   ldb rl5,#(SIZEOF REC + %8000)
             **** ERROR  120
02C4 CD80           369   ldb rl5,#(SIZEOF REC + %12345678)
             **** ERROR  120
02C6 CD07           370   ldb rl5,#(SIZEOF REC + %FFFFFFFF)
02C8 CD49           371   ldb rl5,#(SIZEOF REC + 'A')
02CA CD4A           372   ldb rl5,#(SIZEOF REC + 'AB')
             **** ERROR  120
02CC CD0F           373   ldb rl5,#(SIZEOF REC + K)
02CE CD05           374   ldb rl5,#(SIZEOF REC + KN)
02D0 CD10           375   ldb rl5,#(SIZEOF REC + SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC + back)
             **** ERROR   93
02D4 CD00           377   ldb rl5,#(SIZEOF REC + fwd)
             **** ERROR   93
02D6 CD00           378   ldb rl5,#(SIZEOF REC + xdat)
             **** ERROR   93
02D8 CD00           379   ldb rl5,#(SIZEOF REC + other)
             **** ERROR   93
02DA CD29           380   ldb rl5,#(SIZEOF REC + 33)
02DC CD18           381   ldb rl5,#(SIZEOF REC + 16)
02DE CD28           382   ldb rl5,#(SIZEOF REC + 32)
02E0 CD00           383   ldb rl5,#(back + 0)
             **** ERROR   93
02E2 CD00           384   ldb rl5,#(back + 1)
             **** ERROR   93
02E4 CD00           385   ldb rl5,#(back + 5)
             **** ERROR   93
02E6 CD00           386   ldb rl5,#(back + -5)
             **** ERROR   93
02E8 CD00           387   ldb rl5,#(back + %7F)
             **** ERROR   93
02EA CD00           388   ldb rl5,#(back + %FF)
             **** ERROR   93
02EC CD00           389   ldb rl5,#(back + %7FFF)
             **** ERROR   93
02EE CD00           390   ldb rl5,#(back + %FFFF)
             **** ERROR   93
02F0 CD00           391   ldb rl5,#(back + %8000)
             **** ERROR   93
02F2 CD00           392   ldb rl5,#(back + %12345678)
             **** ERROR   93
02F4 CD00           393   ldb rl5,#(back + %FFFFFFFF)
             **** ERROR   93
02F6 CD00           394   ldb rl5,#(back + 'A')
             **** ERROR   93
02F8 CD00           395   ldb rl5,#(back + 'AB')
             **** ERROR   93
02FA CD00           396   ldb rl5,#(back + K)
             **** ERROR   93
02FC CD00           397   ldb rl5,#(back + KN)
             **** ERROR   93
02FE CD00           398   ldb rl5,#(back + SIZEOF REC)
             **** ERROR   93
0300 CD00           399   ldb rl5,#(back + back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back + fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back + xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back + other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back + 33)
             **** ERROR   93
030A CD00           404   ldb rl5,#(back + 16)
             **** ERROR   93
030C CD00           405   ldb rl5,#(back + 32)
             **** ERROR   93
030E CD00           406   ldb rl5,#(fwd + 0)
             **** ERROR   93
0310 CD00           407   ldb rl5,#(fwd + 1)
             **** ERROR   93
0312 CD00           408   ldb rl5,#(fwd + 5)
             **** ERROR   93
0314 CD00           409   ldb rl5,#(fwd + -5)
             **** ERROR   93
0316 CD00           410   ldb rl5,#(fwd + %7F)
             **** ERROR   93
0318 CD00           411   ldb rl5,#(fwd + %FF)
             **** ERROR   93
031A CD00           412   ldb rl5,#(fwd + %7FFF)
             **** ERROR   93
031C CD00           413   ldb rl5,#(fwd + %FFFF)
             **** ERROR   93
031E CD00           414   ldb rl5,#(fwd + %8000)
             **** ERROR   93
0320 CD00           415   ldb rl5,#(fwd + %12345678)
             **** ERROR   93
0322 CD00           416   ldb rl5,#(fwd + %FFFFFFFF)
             **** ERROR   93
0324 CD00           417   ldb rl5,#(fwd + 'A')
             **** ERROR   93
0326 CD00           418   ldb rl5,#(fwd + 'AB')
             **** ERROR   93
0328 CD00           419   ldb rl5,#(fwd + K)
             **** ERROR   93
032A CD00           420   ldb rl5,#(fwd + KN)
             **** ERROR   93
032C CD00           421   ldb rl5,#(fwd + SIZEOF REC)
             **** ERROR   93
032E CD00           422   ldb rl5,#(fwd + back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd + fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd + xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd + other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd + 33)
             **** ERROR   93
0338 CD00           427   ldb rl5,#(fwd + 16)
             **** ERROR   93
033A CD00           428   ldb rl5,#(fwd + 32)
             **** ERROR   93
033C CD00           429   ldb rl5,#(xdat + 0)
             **** ERROR   93
033E CD00           430   ldb rl5,#(xdat + 1)
             **** ERROR   93
0340 CD00           431   ldb rl5,#(xdat + 5)
             **** ERROR   93
0342 CD00           432   ldb rl5,#(xdat + -5)
             **** ERROR   93
0344 CD00           433   ldb rl5,#(xdat + %7F)
             **** ERROR   93
0346 CD00           434   ldb rl5,#(xdat + %FF)
             **** ERROR   93
0348 CD00           435   ldb rl5,#(xdat + %7FFF)
             **** ERROR   93
034A CD00           436   ldb rl5,#(xdat + %FFFF)
             **** ERROR   93
034C CD00           437   ldb rl5,#(xdat + %8000)
             **** ERROR   93
034E CD00           438   ldb rl5,#(xdat + %12345678)
             **** ERROR   93
0350 CD00           439   ldb rl5,#(xdat + %FFFFFFFF)
             **** ERROR   93
0352 CD00           440   ldb rl5,#(xdat + 'A')
             **** ERROR   93
0354 CD00           441   ldb rl5,#(xdat + 'AB')
             **** ERROR   93
0356 CD00           442   ldb rl5,#(xdat + K)
             **** ERROR   93
0358 CD00           443   ldb rl5,#(xdat + KN)
             **** ERROR   93
035A CD00           444   ldb rl5,#(xdat + SIZEOF REC)
             **** ERROR   93
035C CD00           445   ldb rl5,#(xdat + back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat + fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat + xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat + other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat + 33)
             **** ERROR   93
0366 CD00           450   ldb rl5,#(xdat + 16)
             **** ERROR   93
0368 CD00           451   ldb rl5,#(xdat + 32)
             **** ERROR   93
036A CD00           452   ldb rl5,#(other + 0)
             **** ERROR   93
036C CD00           453   ldb rl5,#(other + 1)
             **** ERROR   93
036E CD00           454   ldb rl5,#(other + 5)
             **** ERROR   93
0370 CD00           455   ldb rl5,#(other + -5)
             **** ERROR   93
0372 CD00           456   ldb rl5,#(other + %7F)
             **** ERROR   93
0374 CD00           457   ldb rl5,#(other + %FF)
             **** ERROR   93
0376 CD00           458   ldb rl5,#(other + %7FFF)
             **** ERROR   93
0378 CD00           459   ldb rl5,#(other + %FFFF)
             **** ERROR   93
037A CD00           460   ldb rl5,#(other + %8000)
             **** ERROR   93
037C CD00           461   ldb rl5,#(other + %12345678)
             **** ERROR   93
037E CD00           462   ldb rl5,#(other + %FFFFFFFF)
             **** ERROR   93
0380 CD00           463   ldb rl5,#(other + 'A')
             **** ERROR   93
0382 CD00           464   ldb rl5,#(other + 'AB')
             **** ERROR   93
0384 CD00           465   ldb rl5,#(other + K)
             **** ERROR   93
0386 CD00           466   ldb rl5,#(other + KN)
             **** ERROR   93
0388 CD00           467   ldb rl5,#(other + SIZEOF REC)
             **** ERROR   93
038A CD00           468   ldb rl5,#(other + back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other + fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other + xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other + other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other + 33)
             **** ERROR   93
0394 CD00           473   ldb rl5,#(other + 16)
             **** ERROR   93
0396 CD00           474   ldb rl5,#(other + 32)
             **** ERROR   93
0398 CD21           475   ldb rl5,#(33 + 0)
039A CD22           476   ldb rl5,#(33 + 1)
039C CD26           477   ldb rl5,#(33 + 5)
039E CD1C           478   ldb rl5,#(33 + -5)
03A0 CDA0           479   ldb rl5,#(33 + %7F)
03A2 CD20           480   ldb rl5,#(33 + %FF)
             **** ERROR  120
03A4 CD20           481   ldb rl5,#(33 + %7FFF)
             **** ERROR  120
03A6 CD20           482   ldb rl5,#(33 + %FFFF)
03A8 CD21           483   ldb rl5,#(33 + %8000)
             **** ERROR  120
03AA CD99           484   ldb rl5,#(33 + %12345678)
             **** ERROR  120
03AC CD20           485   ldb rl5,#(33 + %FFFFFFFF)
03AE CD62           486   ldb rl5,#(33 + 'A')
03B0 CD63           487   ldb rl5,#(33 + 'AB')
             **** ERROR  120
03B2 CD28           488   ldb rl5,#(33 + K)
03B4 CD1E           489   ldb rl5,#(33 + KN)
03B6 CD29           490   ldb rl5,#(33 + SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 + back)
             **** ERROR   93
03BA CD00           492   ldb rl5,#(33 + fwd)
             **** ERROR   93
03BC CD00           493   ldb rl5,#(33 + xdat)
             **** ERROR   93
03BE CD00           494   ldb rl5,#(33 + other)
             **** ERROR   93
03C0 CD42           495   ldb rl5,#(33 + 33)
03C2 CD31           496   ldb rl5,#(33 + 16)
03C4 CD41           497   ldb rl5,#(33 + 32)
03C6 CD10           498   ldb rl5,#(16 + 0)
03C8 CD11           499   ldb rl5,#(16 + 1)
03CA CD15           500   ldb rl5,#(16 + 5)
03CC CD0B           501   ldb rl5,#(16 + -5)
03CE CD8F           502   ldb rl5,#(16 + %7F)
03D0 CD0F           503   ldb rl5,#(16 + %FF)
             **** ERROR  120
03D2 CD0F           504   ldb rl5,#(16 + %7FFF)
             **** ERROR  120
03D4 CD0F           505   ldb rl5,#(16 + %FFFF)
03D6 CD10           506   ldb rl5,#(16 + %8000)
             **** ERROR  120
03D8 CD88           507   ldb rl5,#(16 + %12345678)
             **** ERROR  120
03DA CD0F           508   ldb rl5,#(16 + %FFFFFFFF)
03DC CD51           509   ldb rl5,#(16 + 'A')
03DE CD52           510   ldb rl5,#(16 + 'AB')
             **** ERROR  120
03E0 CD17           511   ldb rl5,#(16 + K)
03E2 CD0D           512   ldb rl5,#(16 + KN)
03E4 CD18           513   ldb rl5,#(16 + SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 + back)
             **** ERROR   93
03E8 CD00           515   ldb rl5,#(16 + fwd)
             **** ERROR   93
03EA CD00           516   ldb rl5,#(16 + xdat)
             **** ERROR   93
03EC CD00           517   ldb rl5,#(16 + other)
             **** ERROR   93
03EE CD31           518   ldb rl5,#(16 + 33)
03F0 CD20           519   ldb rl5,#(16 + 16)
03F2 CD30           520   ldb rl5,#(16 + 32)
03F4 CD20           521   ldb rl5,#(32 + 0)
03F6 CD21           522   ldb rl5,#(32 + 1)
03F8 CD25           523   ldb rl5,#(32 + 5)
03FA CD1B           524   ldb rl5,#(32 + -5)
03FC CD9F           525   ldb rl5,#(32 + %7F)
03FE CD1F           526   ldb rl5,#(32 + %FF)
             **** ERROR  120
0400 CD1F           527   ldb rl5,#(32 + %7FFF)
             **** ERROR  120
0402 CD1F           528   ldb rl5,#(32 + %FFFF)
0404 CD20           529   ldb rl5,#(32 + %8000)
             **** ERROR  120
0406 CD98           530   ldb rl5,#(32 + %12345678)
             **** ERROR  120
0408 CD1F           531   ldb rl5,#(32 + %FFFFFFFF)
040A CD61           532   ldb rl5,#(32 + 'A')
040C CD62           533   ldb rl5,#(32 + 'AB')
             **** ERROR  120
040E CD27           534   ldb rl5,#(32 + K)
0410 CD1D           535   ldb rl5,#(32 + KN)
0412 CD28           536   ldb rl5,#(32 + SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 + back)
             **** ERROR   93
0416 CD00           538   ldb rl5,#(32 + fwd)
             **** ERROR   93
0418 CD00           539   ldb rl5,#(32 + xdat)
             **** ERROR   93
041A CD00           540   ldb rl5,#(32 + other)
             **** ERROR   93
041C CD41           541   ldb rl5,#(32 + 33)
041E CD30           542   ldb rl5,#(32 + 16)
0420 CD40           543   ldb rl5,#(32 + 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 319 errors
Assembly complete
