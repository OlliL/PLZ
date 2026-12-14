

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
0006 CD00            18   ldb rl5,#(0 / %7F)
0008 CD00            19   ldb rl5,#(0 / %FF)
000A CD00            20   ldb rl5,#(0 / %7FFF)
000C CD00            21   ldb rl5,#(0 / %FFFF)
000E CD00            22   ldb rl5,#(0 / %8000)
0010 CD00            23   ldb rl5,#(0 / %12345678)
0012 CD00            24   ldb rl5,#(0 / 'A')
0014 CD00            25   ldb rl5,#(0 / 'AB')
0016 CD00            26   ldb rl5,#(0 / K)
0018 CD00            27   ldb rl5,#(0 / SIZEOF REC)
001A CD00            28   ldb rl5,#(0 / back)
             **** ERROR  110
001C CD00            29   ldb rl5,#(0 / fwd)
             **** ERROR  110
001E CD00            30   ldb rl5,#(0 / xdat)
             **** ERROR  110
0020 CD00            31   ldb rl5,#(0 / other)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 / 33)
0024 CD00            33   ldb rl5,#(0 / 16)
0026 CD00            34   ldb rl5,#(0 / 32)
0028 CD01            35   ldb rl5,#(1 / 0)
002A CD01            36   ldb rl5,#(1 / 1)
002C CD00            37   ldb rl5,#(1 / 5)
002E CD00            38   ldb rl5,#(1 / %7F)
0030 CD00            39   ldb rl5,#(1 / %FF)
0032 CD00            40   ldb rl5,#(1 / %7FFF)
0034 CD00            41   ldb rl5,#(1 / %FFFF)
0036 CD00            42   ldb rl5,#(1 / %8000)
0038 CD00            43   ldb rl5,#(1 / %12345678)
003A CD00            44   ldb rl5,#(1 / 'A')
003C CD00            45   ldb rl5,#(1 / 'AB')
003E CD00            46   ldb rl5,#(1 / K)
0040 CD00            47   ldb rl5,#(1 / SIZEOF REC)
0042 CD00            48   ldb rl5,#(1 / back)
             **** ERROR  110
0044 CD00            49   ldb rl5,#(1 / fwd)
             **** ERROR  110
0046 CD00            50   ldb rl5,#(1 / xdat)
             **** ERROR  110
0048 CD00            51   ldb rl5,#(1 / other)
             **** ERROR  110
004A CD00            52   ldb rl5,#(1 / 33)
004C CD00            53   ldb rl5,#(1 / 16)
004E CD00            54   ldb rl5,#(1 / 32)
0050 CD05            55   ldb rl5,#(5 / 0)
0052 CD05            56   ldb rl5,#(5 / 1)
0054 CD01            57   ldb rl5,#(5 / 5)
0056 CD00            58   ldb rl5,#(5 / %7F)
0058 CD00            59   ldb rl5,#(5 / %FF)
005A CD00            60   ldb rl5,#(5 / %7FFF)
005C CD00            61   ldb rl5,#(5 / %FFFF)
005E CD00            62   ldb rl5,#(5 / %8000)
0060 CD00            63   ldb rl5,#(5 / %12345678)
0062 CD00            64   ldb rl5,#(5 / 'A')
0064 CD00            65   ldb rl5,#(5 / 'AB')
0066 CD00            66   ldb rl5,#(5 / K)
0068 CD00            67   ldb rl5,#(5 / SIZEOF REC)
006A CD00            68   ldb rl5,#(5 / back)
             **** ERROR  110
006C CD00            69   ldb rl5,#(5 / fwd)
             **** ERROR  110
006E CD00            70   ldb rl5,#(5 / xdat)
             **** ERROR  110
0070 CD00            71   ldb rl5,#(5 / other)
             **** ERROR  110
0072 CD00            72   ldb rl5,#(5 / 33)
0074 CD00            73   ldb rl5,#(5 / 16)
0076 CD00            74   ldb rl5,#(5 / 32)
0078 CDFB            75   ldb rl5,#(-5 / 0)
007A CDFB            76   ldb rl5,#(-5 / 1)
007C CD32            77   ldb rl5,#(-5 / 5)
             **** ERROR  120
007E CD10            78   ldb rl5,#(-5 / %7F)
             **** ERROR  120
0080 CD00            79   ldb rl5,#(-5 / %FF)
             **** ERROR  120
0082 CD03            80   ldb rl5,#(-5 / %7FFF)
0084 CD00            81   ldb rl5,#(-5 / %FFFF)
0086 CDFF            82   ldb rl5,#(-5 / %8000)
0088 CD0E            83   ldb rl5,#(-5 / %12345678)
008A CD03            84   ldb rl5,#(-5 / 'A')
             **** ERROR  120
008C CD43            85   ldb rl5,#(-5 / 'AB')
             **** ERROR  120
008E CD23            86   ldb rl5,#(-5 / K)
             **** ERROR  120
0090 CDFF            87   ldb rl5,#(-5 / SIZEOF REC)
0092 CD00            88   ldb rl5,#(-5 / back)
             **** ERROR  110
0094 CD00            89   ldb rl5,#(-5 / fwd)
             **** ERROR  110
0096 CD00            90   ldb rl5,#(-5 / xdat)
             **** ERROR  110
0098 CD00            91   ldb rl5,#(-5 / other)
             **** ERROR  110
009A CD7B            92   ldb rl5,#(-5 / 33)
             **** ERROR  120
009C CDFF            93   ldb rl5,#(-5 / 16)
009E CDFF            94   ldb rl5,#(-5 / 32)
00A0 CD7F            95   ldb rl5,#(%7F / 0)
00A2 CD7F            96   ldb rl5,#(%7F / 1)
00A4 CD19            97   ldb rl5,#(%7F / 5)
00A6 CD01            98   ldb rl5,#(%7F / %7F)
00A8 CD00            99   ldb rl5,#(%7F / %FF)
00AA CD00           100   ldb rl5,#(%7F / %7FFF)
00AC CD00           101   ldb rl5,#(%7F / %FFFF)
00AE CD00           102   ldb rl5,#(%7F / %8000)
00B0 CD00           103   ldb rl5,#(%7F / %12345678)
00B2 CD01           104   ldb rl5,#(%7F / 'A')
00B4 CD00           105   ldb rl5,#(%7F / 'AB')
00B6 CD12           106   ldb rl5,#(%7F / K)
00B8 CD0F           107   ldb rl5,#(%7F / SIZEOF REC)
00BA CD00           108   ldb rl5,#(%7F / back)
             **** ERROR  110
00BC CD00           109   ldb rl5,#(%7F / fwd)
             **** ERROR  110
00BE CD00           110   ldb rl5,#(%7F / xdat)
             **** ERROR  110
00C0 CD00           111   ldb rl5,#(%7F / other)
             **** ERROR  110
00C2 CD03           112   ldb rl5,#(%7F / 33)
00C4 CD07           113   ldb rl5,#(%7F / 16)
00C6 CD03           114   ldb rl5,#(%7F / 32)
00C8 CDFF           115   ldb rl5,#(%FF / 0)
00CA CDFF           116   ldb rl5,#(%FF / 1)
00CC CD33           117   ldb rl5,#(%FF / 5)
00CE CD02           118   ldb rl5,#(%FF / %7F)
00D0 CD01           119   ldb rl5,#(%FF / %FF)
00D2 CD00           120   ldb rl5,#(%FF / %7FFF)
00D4 CD00           121   ldb rl5,#(%FF / %FFFF)
00D6 CD00           122   ldb rl5,#(%FF / %8000)
00D8 CD00           123   ldb rl5,#(%FF / %12345678)
00DA CD03           124   ldb rl5,#(%FF / 'A')
00DC CD00           125   ldb rl5,#(%FF / 'AB')
00DE CD24           126   ldb rl5,#(%FF / K)
00E0 CD1F           127   ldb rl5,#(%FF / SIZEOF REC)
00E2 CD00           128   ldb rl5,#(%FF / back)
             **** ERROR  110
00E4 CD00           129   ldb rl5,#(%FF / fwd)
             **** ERROR  110
00E6 CD00           130   ldb rl5,#(%FF / xdat)
             **** ERROR  110
00E8 CD00           131   ldb rl5,#(%FF / other)
             **** ERROR  110
00EA CD07           132   ldb rl5,#(%FF / 33)
00EC CD0F           133   ldb rl5,#(%FF / 16)
00EE CD07           134   ldb rl5,#(%FF / 32)
00F0 CDFF           135   ldb rl5,#(%7FFF / 0)
             **** ERROR  120
00F2 CDFF           136   ldb rl5,#(%7FFF / 1)
             **** ERROR  120
00F4 CD99           137   ldb rl5,#(%7FFF / 5)
             **** ERROR  120
00F6 CD02           138   ldb rl5,#(%7FFF / %7F)
             **** ERROR  120
00F8 CD80           139   ldb rl5,#(%7FFF / %FF)
00FA CD01           140   ldb rl5,#(%7FFF / %7FFF)
00FC CD00           141   ldb rl5,#(%7FFF / %FFFF)
00FE CD00           142   ldb rl5,#(%7FFF / %8000)
0100 CD00           143   ldb rl5,#(%7FFF / %12345678)
0102 CDF8           144   ldb rl5,#(%7FFF / 'A')
             **** ERROR  120
0104 CD01           145   ldb rl5,#(%7FFF / 'AB')
0106 CD49           146   ldb rl5,#(%7FFF / K)
             **** ERROR  120
0108 CDFF           147   ldb rl5,#(%7FFF / SIZEOF REC)
             **** ERROR  120
010A CD00           148   ldb rl5,#(%7FFF / back)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%7FFF / fwd)
             **** ERROR  110
010E CD00           150   ldb rl5,#(%7FFF / xdat)
             **** ERROR  110
0110 CD00           151   ldb rl5,#(%7FFF / other)
             **** ERROR  110
0112 CDE0           152   ldb rl5,#(%7FFF / 33)
             **** ERROR  120
0114 CDFF           153   ldb rl5,#(%7FFF / 16)
             **** ERROR  120
0116 CDFF           154   ldb rl5,#(%7FFF / 32)
             **** ERROR  120
0118 CDFF           155   ldb rl5,#(%FFFF / 0)
011A CDFF           156   ldb rl5,#(%FFFF / 1)
011C CD33           157   ldb rl5,#(%FFFF / 5)
             **** ERROR  120
011E CD04           158   ldb rl5,#(%FFFF / %7F)
             **** ERROR  120
0120 CD01           159   ldb rl5,#(%FFFF / %FF)
             **** ERROR  120
0122 CD02           160   ldb rl5,#(%FFFF / %7FFF)
0124 CD01           161   ldb rl5,#(%FFFF / %FFFF)
0126 CD01           162   ldb rl5,#(%FFFF / %8000)
0128 CD00           163   ldb rl5,#(%FFFF / %12345678)
012A CDF0           164   ldb rl5,#(%FFFF / 'A')
             **** ERROR  120
012C CD03           165   ldb rl5,#(%FFFF / 'AB')
012E CD92           166   ldb rl5,#(%FFFF / K)
             **** ERROR  120
0130 CDFF           167   ldb rl5,#(%FFFF / SIZEOF REC)
             **** ERROR  120
0132 CD00           168   ldb rl5,#(%FFFF / back)
             **** ERROR  110
0134 CD00           169   ldb rl5,#(%FFFF / fwd)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%FFFF / xdat)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%FFFF / other)
             **** ERROR  110
013A CDC1           172   ldb rl5,#(%FFFF / 33)
             **** ERROR  120
013C CDFF           173   ldb rl5,#(%FFFF / 16)
             **** ERROR  120
013E CDFF           174   ldb rl5,#(%FFFF / 32)
             **** ERROR  120
0140 CD00           175   ldb rl5,#(%8000 / 0)
             **** ERROR  120
0142 CD00           176   ldb rl5,#(%8000 / 1)
             **** ERROR  120
0144 CD99           177   ldb rl5,#(%8000 / 5)
             **** ERROR  120
0146 CD02           178   ldb rl5,#(%8000 / %7F)
             **** ERROR  120
0148 CD80           179   ldb rl5,#(%8000 / %FF)
014A CD01           180   ldb rl5,#(%8000 / %7FFF)
014C CD00           181   ldb rl5,#(%8000 / %FFFF)
014E CD01           182   ldb rl5,#(%8000 / %8000)
0150 CD00           183   ldb rl5,#(%8000 / %12345678)
0152 CDF8           184   ldb rl5,#(%8000 / 'A')
             **** ERROR  120
0154 CD01           185   ldb rl5,#(%8000 / 'AB')
0156 CD49           186   ldb rl5,#(%8000 / K)
             **** ERROR  120
0158 CD00           187   ldb rl5,#(%8000 / SIZEOF REC)
             **** ERROR  120
015A CD00           188   ldb rl5,#(%8000 / back)
             **** ERROR  110
015C CD00           189   ldb rl5,#(%8000 / fwd)
             **** ERROR  110
015E CD00           190   ldb rl5,#(%8000 / xdat)
             **** ERROR  110
0160 CD00           191   ldb rl5,#(%8000 / other)
             **** ERROR  110
0162 CDE0           192   ldb rl5,#(%8000 / 33)
             **** ERROR  120
0164 CD00           193   ldb rl5,#(%8000 / 16)
             **** ERROR  120
0166 CD00           194   ldb rl5,#(%8000 / 32)
             **** ERROR  120
0168 CD78           195   ldb rl5,#(%12345678 / 0)
             **** ERROR  120
016A CD78           196   ldb rl5,#(%12345678 / 1)
             **** ERROR  120
016C CD4B           197   ldb rl5,#(%12345678 / 5)
             **** ERROR  120
016E CD11           198   ldb rl5,#(%12345678 / %7F)
             **** ERROR  120
0170 CD9D           199   ldb rl5,#(%12345678 / %FF)
             **** ERROR  120
0172 CD68           200   ldb rl5,#(%12345678 / %7FFF)
             **** ERROR  120
0174 CD34           201   ldb rl5,#(%12345678 / %FFFF)
             **** ERROR  120
0176 CD68           202   ldb rl5,#(%12345678 / %8000)
             **** ERROR  120
0178 CD01           203   ldb rl5,#(%12345678 / %12345678)
017A CD8F           204   ldb rl5,#(%12345678 / 'A')
             **** ERROR  120
017C CD6A           205   ldb rl5,#(%12345678 / 'AB')
             **** ERROR  120
017E CD35           206   ldb rl5,#(%12345678 / K)
             **** ERROR  120
0180 CDCF           207   ldb rl5,#(%12345678 / SIZEOF REC)
             **** ERROR  120
0182 CD00           208   ldb rl5,#(%12345678 / back)
             **** ERROR  110
0184 CD00           209   ldb rl5,#(%12345678 / fwd)
             **** ERROR  110
0186 CD00           210   ldb rl5,#(%12345678 / xdat)
             **** ERROR  110
0188 CD00           211   ldb rl5,#(%12345678 / other)
             **** ERROR  110
018A CDEC           212   ldb rl5,#(%12345678 / 33)
             **** ERROR  120
018C CD67           213   ldb rl5,#(%12345678 / 16)
             **** ERROR  120
018E CDB3           214   ldb rl5,#(%12345678 / 32)
             **** ERROR  120
0190 CDFF           215   ldb rl5,#(%FFFFFFFF / 0)
0192 CDFF           216   ldb rl5,#(%FFFFFFFF / 1)
0194 CD33           217   ldb rl5,#(%FFFFFFFF / 5)
             **** ERROR  120
0196 CD10           218   ldb rl5,#(%FFFFFFFF / %7F)
             **** ERROR  120
0198 CD01           219   ldb rl5,#(%FFFFFFFF / %FF)
             **** ERROR  120
019A CD04           220   ldb rl5,#(%FFFFFFFF / %7FFF)
019C CD01           221   ldb rl5,#(%FFFFFFFF / %FFFF)
019E CDFF           222   ldb rl5,#(%FFFFFFFF / %8000)
01A0 CD0E           223   ldb rl5,#(%FFFFFFFF / %12345678)
01A2 CD03           224   ldb rl5,#(%FFFFFFFF / 'A')
             **** ERROR  120
01A4 CD43           225   ldb rl5,#(%FFFFFFFF / 'AB')
             **** ERROR  120
01A6 CD24           226   ldb rl5,#(%FFFFFFFF / K)
             **** ERROR  120
01A8 CDFF           227   ldb rl5,#(%FFFFFFFF / SIZEOF REC)
01AA CD00           228   ldb rl5,#(%FFFFFFFF / back)
             **** ERROR  110
01AC CD00           229   ldb rl5,#(%FFFFFFFF / fwd)
             **** ERROR  110
01AE CD00           230   ldb rl5,#(%FFFFFFFF / xdat)
             **** ERROR  110
01B0 CD00           231   ldb rl5,#(%FFFFFFFF / other)
             **** ERROR  110
01B2 CD7C           232   ldb rl5,#(%FFFFFFFF / 33)
             **** ERROR  120
01B4 CDFF           233   ldb rl5,#(%FFFFFFFF / 16)
01B6 CDFF           234   ldb rl5,#(%FFFFFFFF / 32)
01B8 CD41           235   ldb rl5,#('A' / 0)
01BA CD41           236   ldb rl5,#('A' / 1)
01BC CD0D           237   ldb rl5,#('A' / 5)
01BE CD00           238   ldb rl5,#('A' / %7F)
01C0 CD00           239   ldb rl5,#('A' / %FF)
01C2 CD00           240   ldb rl5,#('A' / %7FFF)
01C4 CD00           241   ldb rl5,#('A' / %FFFF)
01C6 CD00           242   ldb rl5,#('A' / %8000)
01C8 CD00           243   ldb rl5,#('A' / %12345678)
01CA CD01           244   ldb rl5,#('A' / 'A')
01CC CD00           245   ldb rl5,#('A' / 'AB')
01CE CD09           246   ldb rl5,#('A' / K)
01D0 CD08           247   ldb rl5,#('A' / SIZEOF REC)
01D2 CD00           248   ldb rl5,#('A' / back)
             **** ERROR  110
01D4 CD00           249   ldb rl5,#('A' / fwd)
             **** ERROR  110
01D6 CD00           250   ldb rl5,#('A' / xdat)
             **** ERROR  110
01D8 CD00           251   ldb rl5,#('A' / other)
             **** ERROR  110
01DA CD01           252   ldb rl5,#('A' / 33)
01DC CD04           253   ldb rl5,#('A' / 16)
01DE CD02           254   ldb rl5,#('A' / 32)
01E0 CD42           255   ldb rl5,#('AB' / 0)
             **** ERROR  120
01E2 CD42           256   ldb rl5,#('AB' / 1)
             **** ERROR  120
01E4 CD0D           257   ldb rl5,#('AB' / 5)
             **** ERROR  120
01E6 CD83           258   ldb rl5,#('AB' / %7F)
01E8 CD41           259   ldb rl5,#('AB' / %FF)
01EA CD00           260   ldb rl5,#('AB' / %7FFF)
01EC CD00           261   ldb rl5,#('AB' / %FFFF)
01EE CD00           262   ldb rl5,#('AB' / %8000)
01F0 CD00           263   ldb rl5,#('AB' / %12345678)
01F2 CD01           264   ldb rl5,#('AB' / 'A')
             **** ERROR  120
01F4 CD01           265   ldb rl5,#('AB' / 'AB')
01F6 CD52           266   ldb rl5,#('AB' / K)
             **** ERROR  120
01F8 CD28           267   ldb rl5,#('AB' / SIZEOF REC)
             **** ERROR  120
01FA CD00           268   ldb rl5,#('AB' / back)
             **** ERROR  110
01FC CD00           269   ldb rl5,#('AB' / fwd)
             **** ERROR  110
01FE CD00           270   ldb rl5,#('AB' / xdat)
             **** ERROR  110
0200 CD00           271   ldb rl5,#('AB' / other)
             **** ERROR  110
0202 CDFA           272   ldb rl5,#('AB' / 33)
             **** ERROR  120
0204 CD14           273   ldb rl5,#('AB' / 16)
             **** ERROR  120
0206 CD0A           274   ldb rl5,#('AB' / 32)
             **** ERROR  120
0208 CD07           275   ldb rl5,#(K / 0)
020A CD07           276   ldb rl5,#(K / 1)
020C CD01           277   ldb rl5,#(K / 5)
020E CD00           278   ldb rl5,#(K / %7F)
0210 CD00           279   ldb rl5,#(K / %FF)
0212 CD00           280   ldb rl5,#(K / %7FFF)
0214 CD00           281   ldb rl5,#(K / %FFFF)
0216 CD00           282   ldb rl5,#(K / %8000)
0218 CD00           283   ldb rl5,#(K / %12345678)
021A CD00           284   ldb rl5,#(K / 'A')
021C CD00           285   ldb rl5,#(K / 'AB')
021E CD01           286   ldb rl5,#(K / K)
0220 CD00           287   ldb rl5,#(K / SIZEOF REC)
0222 CD00           288   ldb rl5,#(K / back)
             **** ERROR  110
0224 CD00           289   ldb rl5,#(K / fwd)
             **** ERROR  110
0226 CD00           290   ldb rl5,#(K / xdat)
             **** ERROR  110
0228 CD00           291   ldb rl5,#(K / other)
             **** ERROR  110
022A CD00           292   ldb rl5,#(K / 33)
022C CD00           293   ldb rl5,#(K / 16)
022E CD00           294   ldb rl5,#(K / 32)
0230 CDFD           295   ldb rl5,#(KN / 0)
0232 CDFD           296   ldb rl5,#(KN / 1)
0234 CD32           297   ldb rl5,#(KN / 5)
             **** ERROR  120
0236 CD10           298   ldb rl5,#(KN / %7F)
             **** ERROR  120
0238 CD00           299   ldb rl5,#(KN / %FF)
             **** ERROR  120
023A CD04           300   ldb rl5,#(KN / %7FFF)
023C CD00           301   ldb rl5,#(KN / %FFFF)
023E CDFF           302   ldb rl5,#(KN / %8000)
0240 CD0E           303   ldb rl5,#(KN / %12345678)
0242 CD03           304   ldb rl5,#(KN / 'A')
             **** ERROR  120
0244 CD43           305   ldb rl5,#(KN / 'AB')
             **** ERROR  120
0246 CD24           306   ldb rl5,#(KN / K)
             **** ERROR  120
0248 CDFF           307   ldb rl5,#(KN / SIZEOF REC)
024A CD00           308   ldb rl5,#(KN / back)
             **** ERROR  110
024C CD00           309   ldb rl5,#(KN / fwd)
             **** ERROR  110
024E CD00           310   ldb rl5,#(KN / xdat)
             **** ERROR  110
0250 CD00           311   ldb rl5,#(KN / other)
             **** ERROR  110
0252 CD7C           312   ldb rl5,#(KN / 33)
             **** ERROR  120
0254 CDFF           313   ldb rl5,#(KN / 16)
0256 CDFF           314   ldb rl5,#(KN / 32)
0258 CD08           315   ldb rl5,#(SIZEOF REC / 0)
025A CD08           316   ldb rl5,#(SIZEOF REC / 1)
025C CD01           317   ldb rl5,#(SIZEOF REC / 5)
025E CD00           318   ldb rl5,#(SIZEOF REC / %7F)
0260 CD00           319   ldb rl5,#(SIZEOF REC / %FF)
0262 CD00           320   ldb rl5,#(SIZEOF REC / %7FFF)
0264 CD00           321   ldb rl5,#(SIZEOF REC / %FFFF)
0266 CD00           322   ldb rl5,#(SIZEOF REC / %8000)
0268 CD00           323   ldb rl5,#(SIZEOF REC / %12345678)
026A CD00           324   ldb rl5,#(SIZEOF REC / 'A')
026C CD00           325   ldb rl5,#(SIZEOF REC / 'AB')
026E CD01           326   ldb rl5,#(SIZEOF REC / K)
0270 CD01           327   ldb rl5,#(SIZEOF REC / SIZEOF REC)
0272 CD00           328   ldb rl5,#(SIZEOF REC / back)
             **** ERROR  110
0274 CD00           329   ldb rl5,#(SIZEOF REC / fwd)
             **** ERROR  110
0276 CD00           330   ldb rl5,#(SIZEOF REC / xdat)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(SIZEOF REC / other)
             **** ERROR  110
027A CD00           332   ldb rl5,#(SIZEOF REC / 33)
027C CD00           333   ldb rl5,#(SIZEOF REC / 16)
027E CD00           334   ldb rl5,#(SIZEOF REC / 32)
0280 CD00           335   ldb rl5,#(back / 0)
             **** ERROR  110
0282 CD00           336   ldb rl5,#(back / 1)
             **** ERROR  110
0284 CD00           337   ldb rl5,#(back / 5)
             **** ERROR  110
0286 CD00           338   ldb rl5,#(back / %7F)
             **** ERROR  110
0288 CD00           339   ldb rl5,#(back / %FF)
             **** ERROR  110
028A CD00           340   ldb rl5,#(back / %7FFF)
             **** ERROR  110
028C CD00           341   ldb rl5,#(back / %FFFF)
             **** ERROR  110
028E CD00           342   ldb rl5,#(back / %8000)
             **** ERROR  110
0290 CD00           343   ldb rl5,#(back / %12345678)
             **** ERROR  110
0292 CD00           344   ldb rl5,#(back / 'A')
             **** ERROR  110
0294 CD00           345   ldb rl5,#(back / 'AB')
             **** ERROR  110
0296 CD00           346   ldb rl5,#(back / K)
             **** ERROR  110
0298 CD00           347   ldb rl5,#(back / SIZEOF REC)
             **** ERROR  110
029A CD00           348   ldb rl5,#(back / back)
             **** ERROR  110
029C CD00           349   ldb rl5,#(back / fwd)
             **** ERROR  110
029E CD00           350   ldb rl5,#(back / xdat)
             **** ERROR  110
02A0 CD00           351   ldb rl5,#(back / other)
             **** ERROR  110
02A2 CD00           352   ldb rl5,#(back / 33)
             **** ERROR  110
02A4 CD00           353   ldb rl5,#(back / 16)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(back / 32)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(fwd / 0)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(fwd / 1)
             **** ERROR  110
02AC CD00           357   ldb rl5,#(fwd / 5)
             **** ERROR  110
02AE CD00           358   ldb rl5,#(fwd / %7F)
             **** ERROR  110
02B0 CD00           359   ldb rl5,#(fwd / %FF)
             **** ERROR  110
02B2 CD00           360   ldb rl5,#(fwd / %7FFF)
             **** ERROR  110
02B4 CD00           361   ldb rl5,#(fwd / %FFFF)
             **** ERROR  110
02B6 CD00           362   ldb rl5,#(fwd / %8000)
             **** ERROR  110
02B8 CD00           363   ldb rl5,#(fwd / %12345678)
             **** ERROR  110
02BA CD00           364   ldb rl5,#(fwd / 'A')
             **** ERROR  110
02BC CD00           365   ldb rl5,#(fwd / 'AB')
             **** ERROR  110
02BE CD00           366   ldb rl5,#(fwd / K)
             **** ERROR  110
02C0 CD00           367   ldb rl5,#(fwd / SIZEOF REC)
             **** ERROR  110
02C2 CD00           368   ldb rl5,#(fwd / back)
             **** ERROR  110
02C4 CD00           369   ldb rl5,#(fwd / fwd)
             **** ERROR  110
02C6 CD00           370   ldb rl5,#(fwd / xdat)
             **** ERROR  110
02C8 CD00           371   ldb rl5,#(fwd / other)
             **** ERROR  110
02CA CD00           372   ldb rl5,#(fwd / 33)
             **** ERROR  110
02CC CD00           373   ldb rl5,#(fwd / 16)
             **** ERROR  110
02CE CD00           374   ldb rl5,#(fwd / 32)
             **** ERROR  110
02D0 CD00           375   ldb rl5,#(xdat / 0)
             **** ERROR  110
02D2 CD00           376   ldb rl5,#(xdat / 1)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(xdat / 5)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(xdat / %7F)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(xdat / %FF)
             **** ERROR  110
02DA CD00           380   ldb rl5,#(xdat / %7FFF)
             **** ERROR  110
02DC CD00           381   ldb rl5,#(xdat / %FFFF)
             **** ERROR  110
02DE CD00           382   ldb rl5,#(xdat / %8000)
             **** ERROR  110
02E0 CD00           383   ldb rl5,#(xdat / %12345678)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(xdat / 'A')
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(xdat / 'AB')
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(xdat / K)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(xdat / SIZEOF REC)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(xdat / back)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(xdat / fwd)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(xdat / xdat)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(xdat / other)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(xdat / 33)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(xdat / 16)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(xdat / 32)
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(other / 0)
             **** ERROR  110
02FA CD00           396   ldb rl5,#(other / 1)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(other / 5)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(other / %7F)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(other / %FF)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(other / %7FFF)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(other / %FFFF)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(other / %8000)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(other / %12345678)
             **** ERROR  110
030A CD00           404   ldb rl5,#(other / 'A')
             **** ERROR  110
030C CD00           405   ldb rl5,#(other / 'AB')
             **** ERROR  110
030E CD00           406   ldb rl5,#(other / K)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(other / SIZEOF REC)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(other / back)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(other / fwd)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(other / xdat)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(other / other)
             **** ERROR  110
031A CD00           412   ldb rl5,#(other / 33)
             **** ERROR  110
031C CD00           413   ldb rl5,#(other / 16)
             **** ERROR  110
031E CD00           414   ldb rl5,#(other / 32)
             **** ERROR  110
0320 CD21           415   ldb rl5,#(33 / 0)
0322 CD21           416   ldb rl5,#(33 / 1)
0324 CD06           417   ldb rl5,#(33 / 5)
0326 CD00           418   ldb rl5,#(33 / %7F)
0328 CD00           419   ldb rl5,#(33 / %FF)
032A CD00           420   ldb rl5,#(33 / %7FFF)
032C CD00           421   ldb rl5,#(33 / %FFFF)
032E CD00           422   ldb rl5,#(33 / %8000)
0330 CD00           423   ldb rl5,#(33 / %12345678)
0332 CD00           424   ldb rl5,#(33 / 'A')
0334 CD00           425   ldb rl5,#(33 / 'AB')
0336 CD04           426   ldb rl5,#(33 / K)
0338 CD04           427   ldb rl5,#(33 / SIZEOF REC)
033A CD00           428   ldb rl5,#(33 / back)
             **** ERROR  110
033C CD00           429   ldb rl5,#(33 / fwd)
             **** ERROR  110
033E CD00           430   ldb rl5,#(33 / xdat)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(33 / other)
             **** ERROR  110
0342 CD01           432   ldb rl5,#(33 / 33)
0344 CD02           433   ldb rl5,#(33 / 16)
0346 CD01           434   ldb rl5,#(33 / 32)
0348 CD10           435   ldb rl5,#(16 / 0)
034A CD10           436   ldb rl5,#(16 / 1)
034C CD03           437   ldb rl5,#(16 / 5)
034E CD00           438   ldb rl5,#(16 / %7F)
0350 CD00           439   ldb rl5,#(16 / %FF)
0352 CD00           440   ldb rl5,#(16 / %7FFF)
0354 CD00           441   ldb rl5,#(16 / %FFFF)
0356 CD00           442   ldb rl5,#(16 / %8000)
0358 CD00           443   ldb rl5,#(16 / %12345678)
035A CD00           444   ldb rl5,#(16 / 'A')
035C CD00           445   ldb rl5,#(16 / 'AB')
035E CD02           446   ldb rl5,#(16 / K)
0360 CD02           447   ldb rl5,#(16 / SIZEOF REC)
0362 CD00           448   ldb rl5,#(16 / back)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(16 / fwd)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(16 / xdat)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(16 / other)
             **** ERROR  110
036A CD00           452   ldb rl5,#(16 / 33)
036C CD01           453   ldb rl5,#(16 / 16)
036E CD00           454   ldb rl5,#(16 / 32)
0370 CD20           455   ldb rl5,#(32 / 0)
0372 CD20           456   ldb rl5,#(32 / 1)
0374 CD06           457   ldb rl5,#(32 / 5)
0376 CD00           458   ldb rl5,#(32 / %7F)
0378 CD00           459   ldb rl5,#(32 / %FF)
037A CD00           460   ldb rl5,#(32 / %7FFF)
037C CD00           461   ldb rl5,#(32 / %FFFF)
037E CD00           462   ldb rl5,#(32 / %8000)
0380 CD00           463   ldb rl5,#(32 / %12345678)
0382 CD00           464   ldb rl5,#(32 / 'A')
0384 CD00           465   ldb rl5,#(32 / 'AB')
0386 CD04           466   ldb rl5,#(32 / K)
0388 CD04           467   ldb rl5,#(32 / SIZEOF REC)
038A CD00           468   ldb rl5,#(32 / back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(32 / fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(32 / xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(32 / other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(32 / 33)
0394 CD02           473   ldb rl5,#(32 / 16)
0396 CD01           474   ldb rl5,#(32 / 32)
                    475 fwd:
0398 9E08           476   ret
039A                477 END tproc
                    478 END t

 230 errors
Assembly complete
