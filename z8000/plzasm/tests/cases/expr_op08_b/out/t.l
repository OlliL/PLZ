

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
0000 CD00            15   ldb rl5,#(0 LOR 0)
0002 CD01            16   ldb rl5,#(0 LOR 1)
0004 CD05            17   ldb rl5,#(0 LOR 5)
0006 CDFB            18   ldb rl5,#(0 LOR -5)
0008 CD7F            19   ldb rl5,#(0 LOR %7F)
000A CDFF            20   ldb rl5,#(0 LOR %FF)
000C CDFF            21   ldb rl5,#(0 LOR %7FFF)
             **** ERROR  120
000E CDFF            22   ldb rl5,#(0 LOR %FFFF)
0010 CD00            23   ldb rl5,#(0 LOR %8000)
             **** ERROR  120
0012 CD78            24   ldb rl5,#(0 LOR %12345678)
             **** ERROR  120
0014 CDFF            25   ldb rl5,#(0 LOR %FFFFFFFF)
0016 CD41            26   ldb rl5,#(0 LOR 'A')
0018 CD42            27   ldb rl5,#(0 LOR 'AB')
             **** ERROR  120
001A CD07            28   ldb rl5,#(0 LOR K)
001C CDFD            29   ldb rl5,#(0 LOR KN)
001E CD08            30   ldb rl5,#(0 LOR SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 LOR back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 LOR fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 LOR xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 LOR other)
             **** ERROR  110
0028 CD21            35   ldb rl5,#(0 LOR 33)
002A CD10            36   ldb rl5,#(0 LOR 16)
002C CD20            37   ldb rl5,#(0 LOR 32)
002E CD01            38   ldb rl5,#(1 LOR 0)
0030 CD01            39   ldb rl5,#(1 LOR 1)
0032 CD05            40   ldb rl5,#(1 LOR 5)
0034 CDFB            41   ldb rl5,#(1 LOR -5)
0036 CD7F            42   ldb rl5,#(1 LOR %7F)
0038 CDFF            43   ldb rl5,#(1 LOR %FF)
003A CDFF            44   ldb rl5,#(1 LOR %7FFF)
             **** ERROR  120
003C CDFF            45   ldb rl5,#(1 LOR %FFFF)
003E CD01            46   ldb rl5,#(1 LOR %8000)
             **** ERROR  120
0040 CD79            47   ldb rl5,#(1 LOR %12345678)
             **** ERROR  120
0042 CDFF            48   ldb rl5,#(1 LOR %FFFFFFFF)
0044 CD41            49   ldb rl5,#(1 LOR 'A')
0046 CD43            50   ldb rl5,#(1 LOR 'AB')
             **** ERROR  120
0048 CD07            51   ldb rl5,#(1 LOR K)
004A CDFD            52   ldb rl5,#(1 LOR KN)
004C CD09            53   ldb rl5,#(1 LOR SIZEOF REC)
004E CD00            54   ldb rl5,#(1 LOR back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 LOR fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 LOR xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 LOR other)
             **** ERROR  110
0056 CD21            58   ldb rl5,#(1 LOR 33)
0058 CD11            59   ldb rl5,#(1 LOR 16)
005A CD21            60   ldb rl5,#(1 LOR 32)
005C CD05            61   ldb rl5,#(5 LOR 0)
005E CD05            62   ldb rl5,#(5 LOR 1)
0060 CD05            63   ldb rl5,#(5 LOR 5)
0062 CDFF            64   ldb rl5,#(5 LOR -5)
0064 CD7F            65   ldb rl5,#(5 LOR %7F)
0066 CDFF            66   ldb rl5,#(5 LOR %FF)
0068 CDFF            67   ldb rl5,#(5 LOR %7FFF)
             **** ERROR  120
006A CDFF            68   ldb rl5,#(5 LOR %FFFF)
006C CD05            69   ldb rl5,#(5 LOR %8000)
             **** ERROR  120
006E CD7D            70   ldb rl5,#(5 LOR %12345678)
             **** ERROR  120
0070 CDFF            71   ldb rl5,#(5 LOR %FFFFFFFF)
0072 CD45            72   ldb rl5,#(5 LOR 'A')
0074 CD47            73   ldb rl5,#(5 LOR 'AB')
             **** ERROR  120
0076 CD07            74   ldb rl5,#(5 LOR K)
0078 CDFD            75   ldb rl5,#(5 LOR KN)
007A CD0D            76   ldb rl5,#(5 LOR SIZEOF REC)
007C CD00            77   ldb rl5,#(5 LOR back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 LOR fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 LOR xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 LOR other)
             **** ERROR  110
0084 CD25            81   ldb rl5,#(5 LOR 33)
0086 CD15            82   ldb rl5,#(5 LOR 16)
0088 CD25            83   ldb rl5,#(5 LOR 32)
008A CDFB            84   ldb rl5,#(-5 LOR 0)
008C CDFB            85   ldb rl5,#(-5 LOR 1)
008E CDFF            86   ldb rl5,#(-5 LOR 5)
0090 CDFB            87   ldb rl5,#(-5 LOR -5)
0092 CDFF            88   ldb rl5,#(-5 LOR %7F)
0094 CDFF            89   ldb rl5,#(-5 LOR %FF)
0096 CDFF            90   ldb rl5,#(-5 LOR %7FFF)
0098 CDFF            91   ldb rl5,#(-5 LOR %FFFF)
009A CDFB            92   ldb rl5,#(-5 LOR %8000)
009C CDFB            93   ldb rl5,#(-5 LOR %12345678)
009E CDFF            94   ldb rl5,#(-5 LOR %FFFFFFFF)
00A0 CDFB            95   ldb rl5,#(-5 LOR 'A')
00A2 CDFB            96   ldb rl5,#(-5 LOR 'AB')
00A4 CDFF            97   ldb rl5,#(-5 LOR K)
00A6 CDFF            98   ldb rl5,#(-5 LOR KN)
00A8 CDFB            99   ldb rl5,#(-5 LOR SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 LOR back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 LOR fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 LOR xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 LOR other)
             **** ERROR  110
00B2 CDFB           104   ldb rl5,#(-5 LOR 33)
00B4 CDFB           105   ldb rl5,#(-5 LOR 16)
00B6 CDFB           106   ldb rl5,#(-5 LOR 32)
00B8 CD7F           107   ldb rl5,#(%7F LOR 0)
00BA CD7F           108   ldb rl5,#(%7F LOR 1)
00BC CD7F           109   ldb rl5,#(%7F LOR 5)
00BE CDFF           110   ldb rl5,#(%7F LOR -5)
00C0 CD7F           111   ldb rl5,#(%7F LOR %7F)
00C2 CDFF           112   ldb rl5,#(%7F LOR %FF)
00C4 CDFF           113   ldb rl5,#(%7F LOR %7FFF)
             **** ERROR  120
00C6 CDFF           114   ldb rl5,#(%7F LOR %FFFF)
00C8 CD7F           115   ldb rl5,#(%7F LOR %8000)
             **** ERROR  120
00CA CD7F           116   ldb rl5,#(%7F LOR %12345678)
             **** ERROR  120
00CC CDFF           117   ldb rl5,#(%7F LOR %FFFFFFFF)
00CE CD7F           118   ldb rl5,#(%7F LOR 'A')
00D0 CD7F           119   ldb rl5,#(%7F LOR 'AB')
             **** ERROR  120
00D2 CD7F           120   ldb rl5,#(%7F LOR K)
00D4 CDFF           121   ldb rl5,#(%7F LOR KN)
00D6 CD7F           122   ldb rl5,#(%7F LOR SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F LOR back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F LOR fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F LOR xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F LOR other)
             **** ERROR  110
00E0 CD7F           127   ldb rl5,#(%7F LOR 33)
00E2 CD7F           128   ldb rl5,#(%7F LOR 16)
00E4 CD7F           129   ldb rl5,#(%7F LOR 32)
00E6 CDFF           130   ldb rl5,#(%FF LOR 0)
00E8 CDFF           131   ldb rl5,#(%FF LOR 1)
00EA CDFF           132   ldb rl5,#(%FF LOR 5)
00EC CDFF           133   ldb rl5,#(%FF LOR -5)
00EE CDFF           134   ldb rl5,#(%FF LOR %7F)
00F0 CDFF           135   ldb rl5,#(%FF LOR %FF)
00F2 CDFF           136   ldb rl5,#(%FF LOR %7FFF)
             **** ERROR  120
00F4 CDFF           137   ldb rl5,#(%FF LOR %FFFF)
00F6 CDFF           138   ldb rl5,#(%FF LOR %8000)
             **** ERROR  120
00F8 CDFF           139   ldb rl5,#(%FF LOR %12345678)
             **** ERROR  120
00FA CDFF           140   ldb rl5,#(%FF LOR %FFFFFFFF)
00FC CDFF           141   ldb rl5,#(%FF LOR 'A')
00FE CDFF           142   ldb rl5,#(%FF LOR 'AB')
             **** ERROR  120
0100 CDFF           143   ldb rl5,#(%FF LOR K)
0102 CDFF           144   ldb rl5,#(%FF LOR KN)
0104 CDFF           145   ldb rl5,#(%FF LOR SIZEOF REC)
0106 CD00           146   ldb rl5,#(%FF LOR back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF LOR fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF LOR xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF LOR other)
             **** ERROR  110
010E CDFF           150   ldb rl5,#(%FF LOR 33)
0110 CDFF           151   ldb rl5,#(%FF LOR 16)
0112 CDFF           152   ldb rl5,#(%FF LOR 32)
0114 CDFF           153   ldb rl5,#(%7FFF LOR 0)
             **** ERROR  120
0116 CDFF           154   ldb rl5,#(%7FFF LOR 1)
             **** ERROR  120
0118 CDFF           155   ldb rl5,#(%7FFF LOR 5)
             **** ERROR  120
011A CDFF           156   ldb rl5,#(%7FFF LOR -5)
011C CDFF           157   ldb rl5,#(%7FFF LOR %7F)
             **** ERROR  120
011E CDFF           158   ldb rl5,#(%7FFF LOR %FF)
             **** ERROR  120
0120 CDFF           159   ldb rl5,#(%7FFF LOR %7FFF)
             **** ERROR  120
0122 CDFF           160   ldb rl5,#(%7FFF LOR %FFFF)
0124 CDFF           161   ldb rl5,#(%7FFF LOR %8000)
0126 CDFF           162   ldb rl5,#(%7FFF LOR %12345678)
             **** ERROR  120
0128 CDFF           163   ldb rl5,#(%7FFF LOR %FFFFFFFF)
012A CDFF           164   ldb rl5,#(%7FFF LOR 'A')
             **** ERROR  120
012C CDFF           165   ldb rl5,#(%7FFF LOR 'AB')
             **** ERROR  120
012E CDFF           166   ldb rl5,#(%7FFF LOR K)
             **** ERROR  120
0130 CDFF           167   ldb rl5,#(%7FFF LOR KN)
0132 CDFF           168   ldb rl5,#(%7FFF LOR SIZEOF REC)
             **** ERROR  120
0134 CD00           169   ldb rl5,#(%7FFF LOR back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF LOR fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF LOR xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF LOR other)
             **** ERROR  110
013C CDFF           173   ldb rl5,#(%7FFF LOR 33)
             **** ERROR  120
013E CDFF           174   ldb rl5,#(%7FFF LOR 16)
             **** ERROR  120
0140 CDFF           175   ldb rl5,#(%7FFF LOR 32)
             **** ERROR  120
0142 CDFF           176   ldb rl5,#(%FFFF LOR 0)
0144 CDFF           177   ldb rl5,#(%FFFF LOR 1)
0146 CDFF           178   ldb rl5,#(%FFFF LOR 5)
0148 CDFF           179   ldb rl5,#(%FFFF LOR -5)
014A CDFF           180   ldb rl5,#(%FFFF LOR %7F)
014C CDFF           181   ldb rl5,#(%FFFF LOR %FF)
014E CDFF           182   ldb rl5,#(%FFFF LOR %7FFF)
0150 CDFF           183   ldb rl5,#(%FFFF LOR %FFFF)
0152 CDFF           184   ldb rl5,#(%FFFF LOR %8000)
0154 CDFF           185   ldb rl5,#(%FFFF LOR %12345678)
0156 CDFF           186   ldb rl5,#(%FFFF LOR %FFFFFFFF)
0158 CDFF           187   ldb rl5,#(%FFFF LOR 'A')
015A CDFF           188   ldb rl5,#(%FFFF LOR 'AB')
015C CDFF           189   ldb rl5,#(%FFFF LOR K)
015E CDFF           190   ldb rl5,#(%FFFF LOR KN)
0160 CDFF           191   ldb rl5,#(%FFFF LOR SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF LOR back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF LOR fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF LOR xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF LOR other)
             **** ERROR  110
016A CDFF           196   ldb rl5,#(%FFFF LOR 33)
016C CDFF           197   ldb rl5,#(%FFFF LOR 16)
016E CDFF           198   ldb rl5,#(%FFFF LOR 32)
0170 CD00           199   ldb rl5,#(%8000 LOR 0)
             **** ERROR  120
0172 CD01           200   ldb rl5,#(%8000 LOR 1)
             **** ERROR  120
0174 CD05           201   ldb rl5,#(%8000 LOR 5)
             **** ERROR  120
0176 CDFB           202   ldb rl5,#(%8000 LOR -5)
0178 CD7F           203   ldb rl5,#(%8000 LOR %7F)
             **** ERROR  120
017A CDFF           204   ldb rl5,#(%8000 LOR %FF)
             **** ERROR  120
017C CDFF           205   ldb rl5,#(%8000 LOR %7FFF)
017E CDFF           206   ldb rl5,#(%8000 LOR %FFFF)
0180 CD00           207   ldb rl5,#(%8000 LOR %8000)
             **** ERROR  120
0182 CD78           208   ldb rl5,#(%8000 LOR %12345678)
             **** ERROR  120
0184 CDFF           209   ldb rl5,#(%8000 LOR %FFFFFFFF)
0186 CD41           210   ldb rl5,#(%8000 LOR 'A')
             **** ERROR  120
0188 CD42           211   ldb rl5,#(%8000 LOR 'AB')
             **** ERROR  120
018A CD07           212   ldb rl5,#(%8000 LOR K)
             **** ERROR  120
018C CDFD           213   ldb rl5,#(%8000 LOR KN)
018E CD08           214   ldb rl5,#(%8000 LOR SIZEOF REC)
             **** ERROR  120
0190 CD00           215   ldb rl5,#(%8000 LOR back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 LOR fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 LOR xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 LOR other)
             **** ERROR  110
0198 CD21           219   ldb rl5,#(%8000 LOR 33)
             **** ERROR  120
019A CD10           220   ldb rl5,#(%8000 LOR 16)
             **** ERROR  120
019C CD20           221   ldb rl5,#(%8000 LOR 32)
             **** ERROR  120
019E CD78           222   ldb rl5,#(%12345678 LOR 0)
             **** ERROR  120
01A0 CD79           223   ldb rl5,#(%12345678 LOR 1)
             **** ERROR  120
01A2 CD7D           224   ldb rl5,#(%12345678 LOR 5)
             **** ERROR  120
01A4 CDFB           225   ldb rl5,#(%12345678 LOR -5)
01A6 CD7F           226   ldb rl5,#(%12345678 LOR %7F)
             **** ERROR  120
01A8 CDFF           227   ldb rl5,#(%12345678 LOR %FF)
             **** ERROR  120
01AA CDFF           228   ldb rl5,#(%12345678 LOR %7FFF)
             **** ERROR  120
01AC CDFF           229   ldb rl5,#(%12345678 LOR %FFFF)
01AE CD78           230   ldb rl5,#(%12345678 LOR %8000)
             **** ERROR  120
01B0 CD78           231   ldb rl5,#(%12345678 LOR %12345678)
             **** ERROR  120
01B2 CDFF           232   ldb rl5,#(%12345678 LOR %FFFFFFFF)
01B4 CD79           233   ldb rl5,#(%12345678 LOR 'A')
             **** ERROR  120
01B6 CD7A           234   ldb rl5,#(%12345678 LOR 'AB')
             **** ERROR  120
01B8 CD7F           235   ldb rl5,#(%12345678 LOR K)
             **** ERROR  120
01BA CDFD           236   ldb rl5,#(%12345678 LOR KN)
01BC CD78           237   ldb rl5,#(%12345678 LOR SIZEOF REC)
             **** ERROR  120
01BE CD00           238   ldb rl5,#(%12345678 LOR back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 LOR fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 LOR xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 LOR other)
             **** ERROR  110
01C6 CD79           242   ldb rl5,#(%12345678 LOR 33)
             **** ERROR  120
01C8 CD78           243   ldb rl5,#(%12345678 LOR 16)
             **** ERROR  120
01CA CD78           244   ldb rl5,#(%12345678 LOR 32)
             **** ERROR  120
01CC CDFF           245   ldb rl5,#(%FFFFFFFF LOR 0)
01CE CDFF           246   ldb rl5,#(%FFFFFFFF LOR 1)
01D0 CDFF           247   ldb rl5,#(%FFFFFFFF LOR 5)
01D2 CDFF           248   ldb rl5,#(%FFFFFFFF LOR -5)
01D4 CDFF           249   ldb rl5,#(%FFFFFFFF LOR %7F)
01D6 CDFF           250   ldb rl5,#(%FFFFFFFF LOR %FF)
01D8 CDFF           251   ldb rl5,#(%FFFFFFFF LOR %7FFF)
01DA CDFF           252   ldb rl5,#(%FFFFFFFF LOR %FFFF)
01DC CDFF           253   ldb rl5,#(%FFFFFFFF LOR %8000)
01DE CDFF           254   ldb rl5,#(%FFFFFFFF LOR %12345678)
01E0 CDFF           255   ldb rl5,#(%FFFFFFFF LOR %FFFFFFFF)
01E2 CDFF           256   ldb rl5,#(%FFFFFFFF LOR 'A')
01E4 CDFF           257   ldb rl5,#(%FFFFFFFF LOR 'AB')
01E6 CDFF           258   ldb rl5,#(%FFFFFFFF LOR K)
01E8 CDFF           259   ldb rl5,#(%FFFFFFFF LOR KN)
01EA CDFF           260   ldb rl5,#(%FFFFFFFF LOR SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF LOR back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF LOR fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF LOR xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF LOR other)
             **** ERROR  110
01F4 CDFF           265   ldb rl5,#(%FFFFFFFF LOR 33)
01F6 CDFF           266   ldb rl5,#(%FFFFFFFF LOR 16)
01F8 CDFF           267   ldb rl5,#(%FFFFFFFF LOR 32)
01FA CD41           268   ldb rl5,#('A' LOR 0)
01FC CD41           269   ldb rl5,#('A' LOR 1)
01FE CD45           270   ldb rl5,#('A' LOR 5)
0200 CDFB           271   ldb rl5,#('A' LOR -5)
0202 CD7F           272   ldb rl5,#('A' LOR %7F)
0204 CDFF           273   ldb rl5,#('A' LOR %FF)
0206 CDFF           274   ldb rl5,#('A' LOR %7FFF)
             **** ERROR  120
0208 CDFF           275   ldb rl5,#('A' LOR %FFFF)
020A CD41           276   ldb rl5,#('A' LOR %8000)
             **** ERROR  120
020C CD79           277   ldb rl5,#('A' LOR %12345678)
             **** ERROR  120
020E CDFF           278   ldb rl5,#('A' LOR %FFFFFFFF)
0210 CD41           279   ldb rl5,#('A' LOR 'A')
0212 CD43           280   ldb rl5,#('A' LOR 'AB')
             **** ERROR  120
0214 CD47           281   ldb rl5,#('A' LOR K)
0216 CDFD           282   ldb rl5,#('A' LOR KN)
0218 CD49           283   ldb rl5,#('A' LOR SIZEOF REC)
021A CD00           284   ldb rl5,#('A' LOR back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' LOR fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' LOR xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' LOR other)
             **** ERROR  110
0222 CD61           288   ldb rl5,#('A' LOR 33)
0224 CD51           289   ldb rl5,#('A' LOR 16)
0226 CD61           290   ldb rl5,#('A' LOR 32)
0228 CD42           291   ldb rl5,#('AB' LOR 0)
             **** ERROR  120
022A CD43           292   ldb rl5,#('AB' LOR 1)
             **** ERROR  120
022C CD47           293   ldb rl5,#('AB' LOR 5)
             **** ERROR  120
022E CDFB           294   ldb rl5,#('AB' LOR -5)
0230 CD7F           295   ldb rl5,#('AB' LOR %7F)
             **** ERROR  120
0232 CDFF           296   ldb rl5,#('AB' LOR %FF)
             **** ERROR  120
0234 CDFF           297   ldb rl5,#('AB' LOR %7FFF)
             **** ERROR  120
0236 CDFF           298   ldb rl5,#('AB' LOR %FFFF)
0238 CD42           299   ldb rl5,#('AB' LOR %8000)
             **** ERROR  120
023A CD7A           300   ldb rl5,#('AB' LOR %12345678)
             **** ERROR  120
023C CDFF           301   ldb rl5,#('AB' LOR %FFFFFFFF)
023E CD43           302   ldb rl5,#('AB' LOR 'A')
             **** ERROR  120
0240 CD42           303   ldb rl5,#('AB' LOR 'AB')
             **** ERROR  120
0242 CD47           304   ldb rl5,#('AB' LOR K)
             **** ERROR  120
0244 CDFF           305   ldb rl5,#('AB' LOR KN)
0246 CD4A           306   ldb rl5,#('AB' LOR SIZEOF REC)
             **** ERROR  120
0248 CD00           307   ldb rl5,#('AB' LOR back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' LOR fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' LOR xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' LOR other)
             **** ERROR  110
0250 CD63           311   ldb rl5,#('AB' LOR 33)
             **** ERROR  120
0252 CD52           312   ldb rl5,#('AB' LOR 16)
             **** ERROR  120
0254 CD62           313   ldb rl5,#('AB' LOR 32)
             **** ERROR  120
0256 CD07           314   ldb rl5,#(K LOR 0)
0258 CD07           315   ldb rl5,#(K LOR 1)
025A CD07           316   ldb rl5,#(K LOR 5)
025C CDFF           317   ldb rl5,#(K LOR -5)
025E CD7F           318   ldb rl5,#(K LOR %7F)
0260 CDFF           319   ldb rl5,#(K LOR %FF)
0262 CDFF           320   ldb rl5,#(K LOR %7FFF)
             **** ERROR  120
0264 CDFF           321   ldb rl5,#(K LOR %FFFF)
0266 CD07           322   ldb rl5,#(K LOR %8000)
             **** ERROR  120
0268 CD7F           323   ldb rl5,#(K LOR %12345678)
             **** ERROR  120
026A CDFF           324   ldb rl5,#(K LOR %FFFFFFFF)
026C CD47           325   ldb rl5,#(K LOR 'A')
026E CD47           326   ldb rl5,#(K LOR 'AB')
             **** ERROR  120
0270 CD07           327   ldb rl5,#(K LOR K)
0272 CDFF           328   ldb rl5,#(K LOR KN)
0274 CD0F           329   ldb rl5,#(K LOR SIZEOF REC)
0276 CD00           330   ldb rl5,#(K LOR back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K LOR fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K LOR xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K LOR other)
             **** ERROR  110
027E CD27           334   ldb rl5,#(K LOR 33)
0280 CD17           335   ldb rl5,#(K LOR 16)
0282 CD27           336   ldb rl5,#(K LOR 32)
0284 CDFD           337   ldb rl5,#(KN LOR 0)
0286 CDFD           338   ldb rl5,#(KN LOR 1)
0288 CDFD           339   ldb rl5,#(KN LOR 5)
028A CDFF           340   ldb rl5,#(KN LOR -5)
028C CDFF           341   ldb rl5,#(KN LOR %7F)
028E CDFF           342   ldb rl5,#(KN LOR %FF)
0290 CDFF           343   ldb rl5,#(KN LOR %7FFF)
0292 CDFF           344   ldb rl5,#(KN LOR %FFFF)
0294 CDFD           345   ldb rl5,#(KN LOR %8000)
0296 CDFD           346   ldb rl5,#(KN LOR %12345678)
0298 CDFF           347   ldb rl5,#(KN LOR %FFFFFFFF)
029A CDFD           348   ldb rl5,#(KN LOR 'A')
029C CDFF           349   ldb rl5,#(KN LOR 'AB')
029E CDFF           350   ldb rl5,#(KN LOR K)
02A0 CDFD           351   ldb rl5,#(KN LOR KN)
02A2 CDFD           352   ldb rl5,#(KN LOR SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN LOR back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN LOR fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN LOR xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN LOR other)
             **** ERROR  110
02AC CDFD           357   ldb rl5,#(KN LOR 33)
02AE CDFD           358   ldb rl5,#(KN LOR 16)
02B0 CDFD           359   ldb rl5,#(KN LOR 32)
02B2 CD08           360   ldb rl5,#(SIZEOF REC LOR 0)
02B4 CD09           361   ldb rl5,#(SIZEOF REC LOR 1)
02B6 CD0D           362   ldb rl5,#(SIZEOF REC LOR 5)
02B8 CDFB           363   ldb rl5,#(SIZEOF REC LOR -5)
02BA CD7F           364   ldb rl5,#(SIZEOF REC LOR %7F)
02BC CDFF           365   ldb rl5,#(SIZEOF REC LOR %FF)
02BE CDFF           366   ldb rl5,#(SIZEOF REC LOR %7FFF)
             **** ERROR  120
02C0 CDFF           367   ldb rl5,#(SIZEOF REC LOR %FFFF)
02C2 CD08           368   ldb rl5,#(SIZEOF REC LOR %8000)
             **** ERROR  120
02C4 CD78           369   ldb rl5,#(SIZEOF REC LOR %12345678)
             **** ERROR  120
02C6 CDFF           370   ldb rl5,#(SIZEOF REC LOR %FFFFFFFF)
02C8 CD49           371   ldb rl5,#(SIZEOF REC LOR 'A')
02CA CD4A           372   ldb rl5,#(SIZEOF REC LOR 'AB')
             **** ERROR  120
02CC CD0F           373   ldb rl5,#(SIZEOF REC LOR K)
02CE CDFD           374   ldb rl5,#(SIZEOF REC LOR KN)
02D0 CD08           375   ldb rl5,#(SIZEOF REC LOR SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC LOR back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC LOR fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC LOR xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC LOR other)
             **** ERROR  110
02DA CD29           380   ldb rl5,#(SIZEOF REC LOR 33)
02DC CD18           381   ldb rl5,#(SIZEOF REC LOR 16)
02DE CD28           382   ldb rl5,#(SIZEOF REC LOR 32)
02E0 CD00           383   ldb rl5,#(back LOR 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back LOR 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back LOR 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back LOR -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back LOR %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back LOR %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back LOR %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back LOR %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back LOR %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back LOR %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back LOR %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back LOR 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back LOR 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back LOR K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back LOR KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back LOR SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back LOR back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back LOR fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back LOR xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back LOR other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back LOR 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back LOR 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back LOR 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd LOR 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd LOR 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd LOR 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd LOR -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd LOR %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd LOR %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd LOR %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd LOR %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd LOR %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd LOR %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd LOR %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd LOR 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd LOR 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd LOR K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd LOR KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd LOR SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd LOR back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd LOR fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd LOR xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd LOR other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd LOR 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd LOR 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd LOR 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat LOR 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat LOR 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat LOR 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat LOR -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat LOR %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat LOR %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat LOR %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat LOR %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat LOR %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat LOR %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat LOR %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat LOR 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat LOR 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat LOR K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat LOR KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat LOR SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat LOR back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat LOR fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat LOR xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat LOR other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat LOR 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat LOR 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat LOR 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other LOR 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other LOR 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other LOR 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other LOR -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other LOR %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other LOR %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other LOR %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other LOR %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other LOR %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other LOR %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other LOR %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other LOR 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other LOR 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other LOR K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other LOR KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other LOR SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other LOR back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other LOR fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other LOR xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other LOR other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other LOR 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other LOR 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other LOR 32)
             **** ERROR  110
0398 CD21           475   ldb rl5,#(33 LOR 0)
039A CD21           476   ldb rl5,#(33 LOR 1)
039C CD25           477   ldb rl5,#(33 LOR 5)
039E CDFB           478   ldb rl5,#(33 LOR -5)
03A0 CD7F           479   ldb rl5,#(33 LOR %7F)
03A2 CDFF           480   ldb rl5,#(33 LOR %FF)
03A4 CDFF           481   ldb rl5,#(33 LOR %7FFF)
             **** ERROR  120
03A6 CDFF           482   ldb rl5,#(33 LOR %FFFF)
03A8 CD21           483   ldb rl5,#(33 LOR %8000)
             **** ERROR  120
03AA CD79           484   ldb rl5,#(33 LOR %12345678)
             **** ERROR  120
03AC CDFF           485   ldb rl5,#(33 LOR %FFFFFFFF)
03AE CD61           486   ldb rl5,#(33 LOR 'A')
03B0 CD63           487   ldb rl5,#(33 LOR 'AB')
             **** ERROR  120
03B2 CD27           488   ldb rl5,#(33 LOR K)
03B4 CDFD           489   ldb rl5,#(33 LOR KN)
03B6 CD29           490   ldb rl5,#(33 LOR SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 LOR back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 LOR fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 LOR xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 LOR other)
             **** ERROR  110
03C0 CD21           495   ldb rl5,#(33 LOR 33)
03C2 CD31           496   ldb rl5,#(33 LOR 16)
03C4 CD21           497   ldb rl5,#(33 LOR 32)
03C6 CD10           498   ldb rl5,#(16 LOR 0)
03C8 CD11           499   ldb rl5,#(16 LOR 1)
03CA CD15           500   ldb rl5,#(16 LOR 5)
03CC CDFB           501   ldb rl5,#(16 LOR -5)
03CE CD7F           502   ldb rl5,#(16 LOR %7F)
03D0 CDFF           503   ldb rl5,#(16 LOR %FF)
03D2 CDFF           504   ldb rl5,#(16 LOR %7FFF)
             **** ERROR  120
03D4 CDFF           505   ldb rl5,#(16 LOR %FFFF)
03D6 CD10           506   ldb rl5,#(16 LOR %8000)
             **** ERROR  120
03D8 CD78           507   ldb rl5,#(16 LOR %12345678)
             **** ERROR  120
03DA CDFF           508   ldb rl5,#(16 LOR %FFFFFFFF)
03DC CD51           509   ldb rl5,#(16 LOR 'A')
03DE CD52           510   ldb rl5,#(16 LOR 'AB')
             **** ERROR  120
03E0 CD17           511   ldb rl5,#(16 LOR K)
03E2 CDFD           512   ldb rl5,#(16 LOR KN)
03E4 CD18           513   ldb rl5,#(16 LOR SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 LOR back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 LOR fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 LOR xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 LOR other)
             **** ERROR  110
03EE CD31           518   ldb rl5,#(16 LOR 33)
03F0 CD10           519   ldb rl5,#(16 LOR 16)
03F2 CD30           520   ldb rl5,#(16 LOR 32)
03F4 CD20           521   ldb rl5,#(32 LOR 0)
03F6 CD21           522   ldb rl5,#(32 LOR 1)
03F8 CD25           523   ldb rl5,#(32 LOR 5)
03FA CDFB           524   ldb rl5,#(32 LOR -5)
03FC CD7F           525   ldb rl5,#(32 LOR %7F)
03FE CDFF           526   ldb rl5,#(32 LOR %FF)
0400 CDFF           527   ldb rl5,#(32 LOR %7FFF)
             **** ERROR  120
0402 CDFF           528   ldb rl5,#(32 LOR %FFFF)
0404 CD20           529   ldb rl5,#(32 LOR %8000)
             **** ERROR  120
0406 CD78           530   ldb rl5,#(32 LOR %12345678)
             **** ERROR  120
0408 CDFF           531   ldb rl5,#(32 LOR %FFFFFFFF)
040A CD61           532   ldb rl5,#(32 LOR 'A')
040C CD62           533   ldb rl5,#(32 LOR 'AB')
             **** ERROR  120
040E CD27           534   ldb rl5,#(32 LOR K)
0410 CDFD           535   ldb rl5,#(32 LOR KN)
0412 CD28           536   ldb rl5,#(32 LOR SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 LOR back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 LOR fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 LOR xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 LOR other)
             **** ERROR  110
041C CD21           541   ldb rl5,#(32 LOR 33)
041E CD30           542   ldb rl5,#(32 LOR 16)
0420 CD20           543   ldb rl5,#(32 LOR 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 270 errors
Assembly complete
