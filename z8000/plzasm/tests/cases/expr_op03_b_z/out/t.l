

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
0000 CD00            15   ldb rl5,#(0 / 0)
0002 CD00            16   ldb rl5,#(0 / 1)
0004 CD00            17   ldb rl5,#(0 / 5)
0006 CD00            18   ldb rl5,#(0 / -5)
0008 CD00            19   ldb rl5,#(0 / %7F)
000A CD00            20   ldb rl5,#(0 / %FF)
000C CD00            21   ldb rl5,#(0 / %7FFF)
000E CD00            22   ldb rl5,#(0 / %FFFF)
0010 CD00            23   ldb rl5,#(0 / %8000)
0012 CD00            24   ldb rl5,#(0 / %12345678)
0014 CD00            25   ldb rl5,#(0 / %FFFFFFFF)
0016 CD00            26   ldb rl5,#(0 / 'A')
0018 CD00            27   ldb rl5,#(0 / 'AB')
001A CD00            28   ldb rl5,#(0 / K)
001C CD00            29   ldb rl5,#(0 / KN)
001E CD00            30   ldb rl5,#(0 / SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 / back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 / fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 / xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 / other)
             **** ERROR  110
0028 CD00            35   ldb rl5,#(0 / 33)
002A CD00            36   ldb rl5,#(0 / 16)
002C CD00            37   ldb rl5,#(0 / 32)
002E CD01            38   ldb rl5,#(1 / 0)
0030 CD01            39   ldb rl5,#(1 / 1)
0032 CD00            40   ldb rl5,#(1 / 5)
0034 CD01            41   ldb rl5,#(1 / -5)
0036 CD00            42   ldb rl5,#(1 / %7F)
0038 CD00            43   ldb rl5,#(1 / %FF)
003A CD00            44   ldb rl5,#(1 / %7FFF)
003C CD00            45   ldb rl5,#(1 / %FFFF)
003E CD00            46   ldb rl5,#(1 / %8000)
0040 CD00            47   ldb rl5,#(1 / %12345678)
0042 CD01            48   ldb rl5,#(1 / %FFFFFFFF)
0044 CD00            49   ldb rl5,#(1 / 'A')
0046 CD00            50   ldb rl5,#(1 / 'AB')
0048 CD00            51   ldb rl5,#(1 / K)
004A CD01            52   ldb rl5,#(1 / KN)
004C CD00            53   ldb rl5,#(1 / SIZEOF REC)
004E CD00            54   ldb rl5,#(1 / back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 / fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 / xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 / other)
             **** ERROR  110
0056 CD00            58   ldb rl5,#(1 / 33)
0058 CD00            59   ldb rl5,#(1 / 16)
005A CD00            60   ldb rl5,#(1 / 32)
005C CD05            61   ldb rl5,#(5 / 0)
005E CD05            62   ldb rl5,#(5 / 1)
0060 CD01            63   ldb rl5,#(5 / 5)
0062 CD05            64   ldb rl5,#(5 / -5)
0064 CD00            65   ldb rl5,#(5 / %7F)
0066 CD00            66   ldb rl5,#(5 / %FF)
0068 CD00            67   ldb rl5,#(5 / %7FFF)
006A CD00            68   ldb rl5,#(5 / %FFFF)
006C CD00            69   ldb rl5,#(5 / %8000)
006E CD00            70   ldb rl5,#(5 / %12345678)
0070 CD05            71   ldb rl5,#(5 / %FFFFFFFF)
0072 CD00            72   ldb rl5,#(5 / 'A')
0074 CD00            73   ldb rl5,#(5 / 'AB')
0076 CD00            74   ldb rl5,#(5 / K)
0078 CD05            75   ldb rl5,#(5 / KN)
007A CD00            76   ldb rl5,#(5 / SIZEOF REC)
007C CD00            77   ldb rl5,#(5 / back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 / fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 / xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 / other)
             **** ERROR  110
0084 CD00            81   ldb rl5,#(5 / 33)
0086 CD00            82   ldb rl5,#(5 / 16)
0088 CD00            83   ldb rl5,#(5 / 32)
008A CDFB            84   ldb rl5,#(-5 / 0)
008C CDFB            85   ldb rl5,#(-5 / 1)
008E CD32            86   ldb rl5,#(-5 / 5)
             **** ERROR  120
0090 CD01            87   ldb rl5,#(-5 / -5)
0092 CD10            88   ldb rl5,#(-5 / %7F)
             **** ERROR  120
0094 CD00            89   ldb rl5,#(-5 / %FF)
             **** ERROR  120
0096 CD03            90   ldb rl5,#(-5 / %7FFF)
0098 CD00            91   ldb rl5,#(-5 / %FFFF)
009A CDFF            92   ldb rl5,#(-5 / %8000)
009C CD0E            93   ldb rl5,#(-5 / %12345678)
009E CDFB            94   ldb rl5,#(-5 / %FFFFFFFF)
00A0 CD03            95   ldb rl5,#(-5 / 'A')
             **** ERROR  120
00A2 CD43            96   ldb rl5,#(-5 / 'AB')
             **** ERROR  120
00A4 CD23            97   ldb rl5,#(-5 / K)
             **** ERROR  120
00A6 CDFB            98   ldb rl5,#(-5 / KN)
00A8 CDFF            99   ldb rl5,#(-5 / SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 / back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 / fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 / xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 / other)
             **** ERROR  110
00B2 CD7B           104   ldb rl5,#(-5 / 33)
             **** ERROR  120
00B4 CDFF           105   ldb rl5,#(-5 / 16)
00B6 CDFF           106   ldb rl5,#(-5 / 32)
00B8 CD7F           107   ldb rl5,#(%7F / 0)
00BA CD7F           108   ldb rl5,#(%7F / 1)
00BC CD19           109   ldb rl5,#(%7F / 5)
00BE CD7F           110   ldb rl5,#(%7F / -5)
00C0 CD01           111   ldb rl5,#(%7F / %7F)
00C2 CD00           112   ldb rl5,#(%7F / %FF)
00C4 CD00           113   ldb rl5,#(%7F / %7FFF)
00C6 CD00           114   ldb rl5,#(%7F / %FFFF)
00C8 CD00           115   ldb rl5,#(%7F / %8000)
00CA CD00           116   ldb rl5,#(%7F / %12345678)
00CC CD7F           117   ldb rl5,#(%7F / %FFFFFFFF)
00CE CD01           118   ldb rl5,#(%7F / 'A')
00D0 CD00           119   ldb rl5,#(%7F / 'AB')
00D2 CD12           120   ldb rl5,#(%7F / K)
00D4 CD7F           121   ldb rl5,#(%7F / KN)
00D6 CD0F           122   ldb rl5,#(%7F / SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F / back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F / fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F / xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F / other)
             **** ERROR  110
00E0 CD03           127   ldb rl5,#(%7F / 33)
00E2 CD07           128   ldb rl5,#(%7F / 16)
00E4 CD03           129   ldb rl5,#(%7F / 32)
00E6 CDFF           130   ldb rl5,#(%FF / 0)
00E8 CDFF           131   ldb rl5,#(%FF / 1)
00EA CD33           132   ldb rl5,#(%FF / 5)
00EC CDFF           133   ldb rl5,#(%FF / -5)
00EE CD02           134   ldb rl5,#(%FF / %7F)
00F0 CD01           135   ldb rl5,#(%FF / %FF)
00F2 CD00           136   ldb rl5,#(%FF / %7FFF)
00F4 CD00           137   ldb rl5,#(%FF / %FFFF)
00F6 CD00           138   ldb rl5,#(%FF / %8000)
00F8 CD00           139   ldb rl5,#(%FF / %12345678)
00FA CDFF           140   ldb rl5,#(%FF / %FFFFFFFF)
00FC CD03           141   ldb rl5,#(%FF / 'A')
00FE CD00           142   ldb rl5,#(%FF / 'AB')
0100 CD24           143   ldb rl5,#(%FF / K)
0102 CDFF           144   ldb rl5,#(%FF / KN)
0104 CD1F           145   ldb rl5,#(%FF / SIZEOF REC)
0106 CD00           146   ldb rl5,#(%FF / back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF / fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF / xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF / other)
             **** ERROR  110
010E CD07           150   ldb rl5,#(%FF / 33)
0110 CD0F           151   ldb rl5,#(%FF / 16)
0112 CD07           152   ldb rl5,#(%FF / 32)
0114 CDFF           153   ldb rl5,#(%7FFF / 0)
             **** ERROR  120
0116 CDFF           154   ldb rl5,#(%7FFF / 1)
             **** ERROR  120
0118 CD99           155   ldb rl5,#(%7FFF / 5)
             **** ERROR  120
011A CDFF           156   ldb rl5,#(%7FFF / -5)
             **** ERROR  120
011C CD02           157   ldb rl5,#(%7FFF / %7F)
             **** ERROR  120
011E CD80           158   ldb rl5,#(%7FFF / %FF)
0120 CD01           159   ldb rl5,#(%7FFF / %7FFF)
0122 CD00           160   ldb rl5,#(%7FFF / %FFFF)
0124 CD00           161   ldb rl5,#(%7FFF / %8000)
0126 CD00           162   ldb rl5,#(%7FFF / %12345678)
0128 CDFF           163   ldb rl5,#(%7FFF / %FFFFFFFF)
             **** ERROR  120
012A CDF8           164   ldb rl5,#(%7FFF / 'A')
             **** ERROR  120
012C CD01           165   ldb rl5,#(%7FFF / 'AB')
012E CD49           166   ldb rl5,#(%7FFF / K)
             **** ERROR  120
0130 CDFF           167   ldb rl5,#(%7FFF / KN)
             **** ERROR  120
0132 CDFF           168   ldb rl5,#(%7FFF / SIZEOF REC)
             **** ERROR  120
0134 CD00           169   ldb rl5,#(%7FFF / back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF / fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF / xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF / other)
             **** ERROR  110
013C CDE0           173   ldb rl5,#(%7FFF / 33)
             **** ERROR  120
013E CDFF           174   ldb rl5,#(%7FFF / 16)
             **** ERROR  120
0140 CDFF           175   ldb rl5,#(%7FFF / 32)
             **** ERROR  120
0142 CDFF           176   ldb rl5,#(%FFFF / 0)
0144 CDFF           177   ldb rl5,#(%FFFF / 1)
0146 CD33           178   ldb rl5,#(%FFFF / 5)
             **** ERROR  120
0148 CDFF           179   ldb rl5,#(%FFFF / -5)
014A CD04           180   ldb rl5,#(%FFFF / %7F)
             **** ERROR  120
014C CD01           181   ldb rl5,#(%FFFF / %FF)
             **** ERROR  120
014E CD02           182   ldb rl5,#(%FFFF / %7FFF)
0150 CD01           183   ldb rl5,#(%FFFF / %FFFF)
0152 CD01           184   ldb rl5,#(%FFFF / %8000)
0154 CD00           185   ldb rl5,#(%FFFF / %12345678)
0156 CDFF           186   ldb rl5,#(%FFFF / %FFFFFFFF)
0158 CDF0           187   ldb rl5,#(%FFFF / 'A')
             **** ERROR  120
015A CD03           188   ldb rl5,#(%FFFF / 'AB')
015C CD92           189   ldb rl5,#(%FFFF / K)
             **** ERROR  120
015E CDFF           190   ldb rl5,#(%FFFF / KN)
0160 CDFF           191   ldb rl5,#(%FFFF / SIZEOF REC)
             **** ERROR  120
0162 CD00           192   ldb rl5,#(%FFFF / back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF / fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF / xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF / other)
             **** ERROR  110
016A CDC1           196   ldb rl5,#(%FFFF / 33)
             **** ERROR  120
016C CDFF           197   ldb rl5,#(%FFFF / 16)
             **** ERROR  120
016E CDFF           198   ldb rl5,#(%FFFF / 32)
             **** ERROR  120
0170 CD00           199   ldb rl5,#(%8000 / 0)
             **** ERROR  120
0172 CD00           200   ldb rl5,#(%8000 / 1)
             **** ERROR  120
0174 CD99           201   ldb rl5,#(%8000 / 5)
             **** ERROR  120
0176 CD00           202   ldb rl5,#(%8000 / -5)
             **** ERROR  120
0178 CD02           203   ldb rl5,#(%8000 / %7F)
             **** ERROR  120
017A CD80           204   ldb rl5,#(%8000 / %FF)
017C CD01           205   ldb rl5,#(%8000 / %7FFF)
017E CD00           206   ldb rl5,#(%8000 / %FFFF)
0180 CD01           207   ldb rl5,#(%8000 / %8000)
0182 CD00           208   ldb rl5,#(%8000 / %12345678)
0184 CD00           209   ldb rl5,#(%8000 / %FFFFFFFF)
             **** ERROR  120
0186 CDF8           210   ldb rl5,#(%8000 / 'A')
             **** ERROR  120
0188 CD01           211   ldb rl5,#(%8000 / 'AB')
018A CD49           212   ldb rl5,#(%8000 / K)
             **** ERROR  120
018C CD00           213   ldb rl5,#(%8000 / KN)
             **** ERROR  120
018E CD00           214   ldb rl5,#(%8000 / SIZEOF REC)
             **** ERROR  120
0190 CD00           215   ldb rl5,#(%8000 / back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 / fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 / xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 / other)
             **** ERROR  110
0198 CDE0           219   ldb rl5,#(%8000 / 33)
             **** ERROR  120
019A CD00           220   ldb rl5,#(%8000 / 16)
             **** ERROR  120
019C CD00           221   ldb rl5,#(%8000 / 32)
             **** ERROR  120
019E CD78           222   ldb rl5,#(%12345678 / 0)
             **** ERROR  120
01A0 CD78           223   ldb rl5,#(%12345678 / 1)
             **** ERROR  120
01A2 CD4B           224   ldb rl5,#(%12345678 / 5)
             **** ERROR  120
01A4 CD78           225   ldb rl5,#(%12345678 / -5)
             **** ERROR  120
01A6 CD11           226   ldb rl5,#(%12345678 / %7F)
             **** ERROR  120
01A8 CD9D           227   ldb rl5,#(%12345678 / %FF)
             **** ERROR  120
01AA CD68           228   ldb rl5,#(%12345678 / %7FFF)
             **** ERROR  120
01AC CD34           229   ldb rl5,#(%12345678 / %FFFF)
             **** ERROR  120
01AE CD68           230   ldb rl5,#(%12345678 / %8000)
             **** ERROR  120
01B0 CD01           231   ldb rl5,#(%12345678 / %12345678)
01B2 CD78           232   ldb rl5,#(%12345678 / %FFFFFFFF)
             **** ERROR  120
01B4 CD8F           233   ldb rl5,#(%12345678 / 'A')
             **** ERROR  120
01B6 CD6A           234   ldb rl5,#(%12345678 / 'AB')
             **** ERROR  120
01B8 CD35           235   ldb rl5,#(%12345678 / K)
             **** ERROR  120
01BA CD78           236   ldb rl5,#(%12345678 / KN)
             **** ERROR  120
01BC CDCF           237   ldb rl5,#(%12345678 / SIZEOF REC)
             **** ERROR  120
01BE CD00           238   ldb rl5,#(%12345678 / back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 / fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 / xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 / other)
             **** ERROR  110
01C6 CDEC           242   ldb rl5,#(%12345678 / 33)
             **** ERROR  120
01C8 CD67           243   ldb rl5,#(%12345678 / 16)
             **** ERROR  120
01CA CDB3           244   ldb rl5,#(%12345678 / 32)
             **** ERROR  120
01CC CDFF           245   ldb rl5,#(%FFFFFFFF / 0)
01CE CDFF           246   ldb rl5,#(%FFFFFFFF / 1)
01D0 CD33           247   ldb rl5,#(%FFFFFFFF / 5)
             **** ERROR  120
01D2 CD01           248   ldb rl5,#(%FFFFFFFF / -5)
01D4 CD10           249   ldb rl5,#(%FFFFFFFF / %7F)
             **** ERROR  120
01D6 CD01           250   ldb rl5,#(%FFFFFFFF / %FF)
             **** ERROR  120
01D8 CD04           251   ldb rl5,#(%FFFFFFFF / %7FFF)
01DA CD01           252   ldb rl5,#(%FFFFFFFF / %FFFF)
01DC CDFF           253   ldb rl5,#(%FFFFFFFF / %8000)
01DE CD0E           254   ldb rl5,#(%FFFFFFFF / %12345678)
01E0 CD01           255   ldb rl5,#(%FFFFFFFF / %FFFFFFFF)
01E2 CD03           256   ldb rl5,#(%FFFFFFFF / 'A')
             **** ERROR  120
01E4 CD43           257   ldb rl5,#(%FFFFFFFF / 'AB')
             **** ERROR  120
01E6 CD24           258   ldb rl5,#(%FFFFFFFF / K)
             **** ERROR  120
01E8 CD01           259   ldb rl5,#(%FFFFFFFF / KN)
01EA CDFF           260   ldb rl5,#(%FFFFFFFF / SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF / back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF / fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF / xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF / other)
             **** ERROR  110
01F4 CD7C           265   ldb rl5,#(%FFFFFFFF / 33)
             **** ERROR  120
01F6 CDFF           266   ldb rl5,#(%FFFFFFFF / 16)
01F8 CDFF           267   ldb rl5,#(%FFFFFFFF / 32)
01FA CD41           268   ldb rl5,#('A' / 0)
01FC CD41           269   ldb rl5,#('A' / 1)
01FE CD0D           270   ldb rl5,#('A' / 5)
0200 CD41           271   ldb rl5,#('A' / -5)
0202 CD00           272   ldb rl5,#('A' / %7F)
0204 CD00           273   ldb rl5,#('A' / %FF)
0206 CD00           274   ldb rl5,#('A' / %7FFF)
0208 CD00           275   ldb rl5,#('A' / %FFFF)
020A CD00           276   ldb rl5,#('A' / %8000)
020C CD00           277   ldb rl5,#('A' / %12345678)
020E CD41           278   ldb rl5,#('A' / %FFFFFFFF)
0210 CD01           279   ldb rl5,#('A' / 'A')
0212 CD00           280   ldb rl5,#('A' / 'AB')
0214 CD09           281   ldb rl5,#('A' / K)
0216 CD41           282   ldb rl5,#('A' / KN)
0218 CD08           283   ldb rl5,#('A' / SIZEOF REC)
021A CD00           284   ldb rl5,#('A' / back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' / fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' / xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' / other)
             **** ERROR  110
0222 CD01           288   ldb rl5,#('A' / 33)
0224 CD04           289   ldb rl5,#('A' / 16)
0226 CD02           290   ldb rl5,#('A' / 32)
0228 CD42           291   ldb rl5,#('AB' / 0)
             **** ERROR  120
022A CD42           292   ldb rl5,#('AB' / 1)
             **** ERROR  120
022C CD0D           293   ldb rl5,#('AB' / 5)
             **** ERROR  120
022E CD42           294   ldb rl5,#('AB' / -5)
             **** ERROR  120
0230 CD83           295   ldb rl5,#('AB' / %7F)
0232 CD41           296   ldb rl5,#('AB' / %FF)
0234 CD00           297   ldb rl5,#('AB' / %7FFF)
0236 CD00           298   ldb rl5,#('AB' / %FFFF)
0238 CD00           299   ldb rl5,#('AB' / %8000)
023A CD00           300   ldb rl5,#('AB' / %12345678)
023C CD42           301   ldb rl5,#('AB' / %FFFFFFFF)
             **** ERROR  120
023E CD01           302   ldb rl5,#('AB' / 'A')
             **** ERROR  120
0240 CD01           303   ldb rl5,#('AB' / 'AB')
0242 CD52           304   ldb rl5,#('AB' / K)
             **** ERROR  120
0244 CD42           305   ldb rl5,#('AB' / KN)
             **** ERROR  120
0246 CD28           306   ldb rl5,#('AB' / SIZEOF REC)
             **** ERROR  120
0248 CD00           307   ldb rl5,#('AB' / back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' / fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' / xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' / other)
             **** ERROR  110
0250 CDFA           311   ldb rl5,#('AB' / 33)
             **** ERROR  120
0252 CD14           312   ldb rl5,#('AB' / 16)
             **** ERROR  120
0254 CD0A           313   ldb rl5,#('AB' / 32)
             **** ERROR  120
0256 CD07           314   ldb rl5,#(K / 0)
0258 CD07           315   ldb rl5,#(K / 1)
025A CD01           316   ldb rl5,#(K / 5)
025C CD07           317   ldb rl5,#(K / -5)
025E CD00           318   ldb rl5,#(K / %7F)
0260 CD00           319   ldb rl5,#(K / %FF)
0262 CD00           320   ldb rl5,#(K / %7FFF)
0264 CD00           321   ldb rl5,#(K / %FFFF)
0266 CD00           322   ldb rl5,#(K / %8000)
0268 CD00           323   ldb rl5,#(K / %12345678)
026A CD07           324   ldb rl5,#(K / %FFFFFFFF)
026C CD00           325   ldb rl5,#(K / 'A')
026E CD00           326   ldb rl5,#(K / 'AB')
0270 CD01           327   ldb rl5,#(K / K)
0272 CD07           328   ldb rl5,#(K / KN)
0274 CD00           329   ldb rl5,#(K / SIZEOF REC)
0276 CD00           330   ldb rl5,#(K / back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K / fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K / xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K / other)
             **** ERROR  110
027E CD00           334   ldb rl5,#(K / 33)
0280 CD00           335   ldb rl5,#(K / 16)
0282 CD00           336   ldb rl5,#(K / 32)
0284 CDFD           337   ldb rl5,#(KN / 0)
0286 CDFD           338   ldb rl5,#(KN / 1)
0288 CD32           339   ldb rl5,#(KN / 5)
             **** ERROR  120
028A CD01           340   ldb rl5,#(KN / -5)
028C CD10           341   ldb rl5,#(KN / %7F)
             **** ERROR  120
028E CD00           342   ldb rl5,#(KN / %FF)
             **** ERROR  120
0290 CD04           343   ldb rl5,#(KN / %7FFF)
0292 CD00           344   ldb rl5,#(KN / %FFFF)
0294 CDFF           345   ldb rl5,#(KN / %8000)
0296 CD0E           346   ldb rl5,#(KN / %12345678)
0298 CDFD           347   ldb rl5,#(KN / %FFFFFFFF)
029A CD03           348   ldb rl5,#(KN / 'A')
             **** ERROR  120
029C CD43           349   ldb rl5,#(KN / 'AB')
             **** ERROR  120
029E CD24           350   ldb rl5,#(KN / K)
             **** ERROR  120
02A0 CD01           351   ldb rl5,#(KN / KN)
02A2 CDFF           352   ldb rl5,#(KN / SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN / back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN / fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN / xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN / other)
             **** ERROR  110
02AC CD7C           357   ldb rl5,#(KN / 33)
             **** ERROR  120
02AE CDFF           358   ldb rl5,#(KN / 16)
02B0 CDFF           359   ldb rl5,#(KN / 32)
02B2 CD08           360   ldb rl5,#(SIZEOF REC / 0)
02B4 CD08           361   ldb rl5,#(SIZEOF REC / 1)
02B6 CD01           362   ldb rl5,#(SIZEOF REC / 5)
02B8 CD08           363   ldb rl5,#(SIZEOF REC / -5)
02BA CD00           364   ldb rl5,#(SIZEOF REC / %7F)
02BC CD00           365   ldb rl5,#(SIZEOF REC / %FF)
02BE CD00           366   ldb rl5,#(SIZEOF REC / %7FFF)
02C0 CD00           367   ldb rl5,#(SIZEOF REC / %FFFF)
02C2 CD00           368   ldb rl5,#(SIZEOF REC / %8000)
02C4 CD00           369   ldb rl5,#(SIZEOF REC / %12345678)
02C6 CD08           370   ldb rl5,#(SIZEOF REC / %FFFFFFFF)
02C8 CD00           371   ldb rl5,#(SIZEOF REC / 'A')
02CA CD00           372   ldb rl5,#(SIZEOF REC / 'AB')
02CC CD01           373   ldb rl5,#(SIZEOF REC / K)
02CE CD08           374   ldb rl5,#(SIZEOF REC / KN)
02D0 CD01           375   ldb rl5,#(SIZEOF REC / SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC / back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC / fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC / xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC / other)
             **** ERROR  110
02DA CD00           380   ldb rl5,#(SIZEOF REC / 33)
02DC CD00           381   ldb rl5,#(SIZEOF REC / 16)
02DE CD00           382   ldb rl5,#(SIZEOF REC / 32)
02E0 CD00           383   ldb rl5,#(back / 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back / 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back / 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back / -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back / %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back / %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back / %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back / %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back / %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back / %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back / %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back / 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back / 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back / K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back / KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back / SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back / back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back / fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back / xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back / other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back / 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back / 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back / 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd / 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd / 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd / 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd / -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd / %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd / %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd / %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd / %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd / %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd / %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd / %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd / 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd / 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd / K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd / KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd / SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd / back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd / fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd / xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd / other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd / 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd / 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd / 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat / 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat / 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat / 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat / -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat / %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat / %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat / %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat / %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat / %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat / %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat / %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat / 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat / 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat / K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat / KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat / SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat / back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat / fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat / xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat / other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat / 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat / 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat / 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other / 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other / 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other / 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other / -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other / %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other / %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other / %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other / %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other / %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other / %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other / %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other / 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other / 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other / K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other / KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other / SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other / back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other / fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other / xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other / other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other / 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other / 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other / 32)
             **** ERROR  110
0398 CD21           475   ldb rl5,#(33 / 0)
039A CD21           476   ldb rl5,#(33 / 1)
039C CD06           477   ldb rl5,#(33 / 5)
039E CD21           478   ldb rl5,#(33 / -5)
03A0 CD00           479   ldb rl5,#(33 / %7F)
03A2 CD00           480   ldb rl5,#(33 / %FF)
03A4 CD00           481   ldb rl5,#(33 / %7FFF)
03A6 CD00           482   ldb rl5,#(33 / %FFFF)
03A8 CD00           483   ldb rl5,#(33 / %8000)
03AA CD00           484   ldb rl5,#(33 / %12345678)
03AC CD21           485   ldb rl5,#(33 / %FFFFFFFF)
03AE CD00           486   ldb rl5,#(33 / 'A')
03B0 CD00           487   ldb rl5,#(33 / 'AB')
03B2 CD04           488   ldb rl5,#(33 / K)
03B4 CD21           489   ldb rl5,#(33 / KN)
03B6 CD04           490   ldb rl5,#(33 / SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 / back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 / fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 / xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 / other)
             **** ERROR  110
03C0 CD01           495   ldb rl5,#(33 / 33)
03C2 CD02           496   ldb rl5,#(33 / 16)
03C4 CD01           497   ldb rl5,#(33 / 32)
03C6 CD10           498   ldb rl5,#(16 / 0)
03C8 CD10           499   ldb rl5,#(16 / 1)
03CA CD03           500   ldb rl5,#(16 / 5)
03CC CD10           501   ldb rl5,#(16 / -5)
03CE CD00           502   ldb rl5,#(16 / %7F)
03D0 CD00           503   ldb rl5,#(16 / %FF)
03D2 CD00           504   ldb rl5,#(16 / %7FFF)
03D4 CD00           505   ldb rl5,#(16 / %FFFF)
03D6 CD00           506   ldb rl5,#(16 / %8000)
03D8 CD00           507   ldb rl5,#(16 / %12345678)
03DA CD10           508   ldb rl5,#(16 / %FFFFFFFF)
03DC CD00           509   ldb rl5,#(16 / 'A')
03DE CD00           510   ldb rl5,#(16 / 'AB')
03E0 CD02           511   ldb rl5,#(16 / K)
03E2 CD10           512   ldb rl5,#(16 / KN)
03E4 CD02           513   ldb rl5,#(16 / SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 / back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 / fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 / xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 / other)
             **** ERROR  110
03EE CD00           518   ldb rl5,#(16 / 33)
03F0 CD01           519   ldb rl5,#(16 / 16)
03F2 CD00           520   ldb rl5,#(16 / 32)
03F4 CD20           521   ldb rl5,#(32 / 0)
03F6 CD20           522   ldb rl5,#(32 / 1)
03F8 CD06           523   ldb rl5,#(32 / 5)
03FA CD20           524   ldb rl5,#(32 / -5)
03FC CD00           525   ldb rl5,#(32 / %7F)
03FE CD00           526   ldb rl5,#(32 / %FF)
0400 CD00           527   ldb rl5,#(32 / %7FFF)
0402 CD00           528   ldb rl5,#(32 / %FFFF)
0404 CD00           529   ldb rl5,#(32 / %8000)
0406 CD00           530   ldb rl5,#(32 / %12345678)
0408 CD20           531   ldb rl5,#(32 / %FFFFFFFF)
040A CD00           532   ldb rl5,#(32 / 'A')
040C CD00           533   ldb rl5,#(32 / 'AB')
040E CD04           534   ldb rl5,#(32 / K)
0410 CD20           535   ldb rl5,#(32 / KN)
0412 CD04           536   ldb rl5,#(32 / SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 / back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 / fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 / xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 / other)
             **** ERROR  110
041C CD00           541   ldb rl5,#(32 / 33)
041E CD02           542   ldb rl5,#(32 / 16)
0420 CD01           543   ldb rl5,#(32 / 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 254 errors
Assembly complete
