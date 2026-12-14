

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
0000 CD00            15   ldb rl5,#(0 * 0)
0002 CD00            16   ldb rl5,#(0 * 1)
0004 CD00            17   ldb rl5,#(0 * 5)
0006 CD00            18   ldb rl5,#(0 * -5)
0008 CD00            19   ldb rl5,#(0 * %7F)
000A CD00            20   ldb rl5,#(0 * %FF)
000C CD00            21   ldb rl5,#(0 * %7FFF)
000E CD00            22   ldb rl5,#(0 * %FFFF)
0010 CD00            23   ldb rl5,#(0 * %8000)
0012 CD00            24   ldb rl5,#(0 * %12345678)
0014 CD00            25   ldb rl5,#(0 * %FFFFFFFF)
0016 CD00            26   ldb rl5,#(0 * 'A')
0018 CD00            27   ldb rl5,#(0 * 'AB')
001A CD00            28   ldb rl5,#(0 * K)
001C CD00            29   ldb rl5,#(0 * KN)
001E CD00            30   ldb rl5,#(0 * SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 * back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 * fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 * xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 * other)
             **** ERROR  110
0028 CD00            35   ldb rl5,#(0 * 33)
002A CD00            36   ldb rl5,#(0 * 16)
002C CD00            37   ldb rl5,#(0 * 32)
002E CD00            38   ldb rl5,#(1 * 0)
0030 CD01            39   ldb rl5,#(1 * 1)
0032 CD05            40   ldb rl5,#(1 * 5)
0034 CDFB            41   ldb rl5,#(1 * -5)
0036 CD7F            42   ldb rl5,#(1 * %7F)
0038 CDFF            43   ldb rl5,#(1 * %FF)
003A CDFF            44   ldb rl5,#(1 * %7FFF)
             **** ERROR  120
003C CDFF            45   ldb rl5,#(1 * %FFFF)
003E CD00            46   ldb rl5,#(1 * %8000)
             **** ERROR  120
0040 CD78            47   ldb rl5,#(1 * %12345678)
             **** ERROR  120
0042 CDFF            48   ldb rl5,#(1 * %FFFFFFFF)
0044 CD41            49   ldb rl5,#(1 * 'A')
0046 CD42            50   ldb rl5,#(1 * 'AB')
             **** ERROR  120
0048 CD07            51   ldb rl5,#(1 * K)
004A CDFD            52   ldb rl5,#(1 * KN)
004C CD08            53   ldb rl5,#(1 * SIZEOF REC)
004E CD00            54   ldb rl5,#(1 * back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 * fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 * xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 * other)
             **** ERROR  110
0056 CD21            58   ldb rl5,#(1 * 33)
0058 CD10            59   ldb rl5,#(1 * 16)
005A CD20            60   ldb rl5,#(1 * 32)
005C CD00            61   ldb rl5,#(5 * 0)
005E CD05            62   ldb rl5,#(5 * 1)
0060 CD19            63   ldb rl5,#(5 * 5)
0062 CDE7            64   ldb rl5,#(5 * -5)
0064 CD7B            65   ldb rl5,#(5 * %7F)
             **** ERROR  120
0066 CDFB            66   ldb rl5,#(5 * %FF)
             **** ERROR  120
0068 CDFB            67   ldb rl5,#(5 * %7FFF)
             **** ERROR  120
006A CDFB            68   ldb rl5,#(5 * %FFFF)
006C CD00            69   ldb rl5,#(5 * %8000)
             **** ERROR  120
006E CD58            70   ldb rl5,#(5 * %12345678)
             **** ERROR  120
0070 CDFB            71   ldb rl5,#(5 * %FFFFFFFF)
0072 CD45            72   ldb rl5,#(5 * 'A')
             **** ERROR  120
0074 CD4A            73   ldb rl5,#(5 * 'AB')
             **** ERROR  120
0076 CD23            74   ldb rl5,#(5 * K)
0078 CDF1            75   ldb rl5,#(5 * KN)
007A CD28            76   ldb rl5,#(5 * SIZEOF REC)
007C CD00            77   ldb rl5,#(5 * back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 * fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 * xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 * other)
             **** ERROR  110
0084 CDA5            81   ldb rl5,#(5 * 33)
0086 CD50            82   ldb rl5,#(5 * 16)
0088 CDA0            83   ldb rl5,#(5 * 32)
008A CD00            84   ldb rl5,#(-5 * 0)
008C CDFB            85   ldb rl5,#(-5 * 1)
008E CDE7            86   ldb rl5,#(-5 * 5)
0090 CD19            87   ldb rl5,#(-5 * -5)
0092 CD85            88   ldb rl5,#(-5 * %7F)
             **** ERROR  120
0094 CD05            89   ldb rl5,#(-5 * %FF)
             **** ERROR  120
0096 CD05            90   ldb rl5,#(-5 * %7FFF)
             **** ERROR  120
0098 CD05            91   ldb rl5,#(-5 * %FFFF)
009A CD00            92   ldb rl5,#(-5 * %8000)
             **** ERROR  120
009C CDA8            93   ldb rl5,#(-5 * %12345678)
             **** ERROR  120
009E CD05            94   ldb rl5,#(-5 * %FFFFFFFF)
00A0 CDBB            95   ldb rl5,#(-5 * 'A')
             **** ERROR  120
00A2 CDB6            96   ldb rl5,#(-5 * 'AB')
             **** ERROR  120
00A4 CDDD            97   ldb rl5,#(-5 * K)
00A6 CD0F            98   ldb rl5,#(-5 * KN)
00A8 CDD8            99   ldb rl5,#(-5 * SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 * back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 * fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 * xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 * other)
             **** ERROR  110
00B2 CD5B           104   ldb rl5,#(-5 * 33)
00B4 CDB0           105   ldb rl5,#(-5 * 16)
00B6 CD60           106   ldb rl5,#(-5 * 32)
00B8 CD00           107   ldb rl5,#(%7F * 0)
00BA CD7F           108   ldb rl5,#(%7F * 1)
00BC CD7B           109   ldb rl5,#(%7F * 5)
             **** ERROR  120
00BE CD85           110   ldb rl5,#(%7F * -5)
             **** ERROR  120
00C0 CD01           111   ldb rl5,#(%7F * %7F)
             **** ERROR  120
00C2 CD81           112   ldb rl5,#(%7F * %FF)
             **** ERROR  120
00C4 CD81           113   ldb rl5,#(%7F * %7FFF)
             **** ERROR  120
00C6 CD81           114   ldb rl5,#(%7F * %FFFF)
00C8 CD00           115   ldb rl5,#(%7F * %8000)
             **** ERROR  120
00CA CD88           116   ldb rl5,#(%7F * %12345678)
             **** ERROR  120
00CC CD81           117   ldb rl5,#(%7F * %FFFFFFFF)
00CE CD3F           118   ldb rl5,#(%7F * 'A')
             **** ERROR  120
00D0 CDBE           119   ldb rl5,#(%7F * 'AB')
             **** ERROR  120
00D2 CD79           120   ldb rl5,#(%7F * K)
             **** ERROR  120
00D4 CD83           121   ldb rl5,#(%7F * KN)
             **** ERROR  120
00D6 CDF8           122   ldb rl5,#(%7F * SIZEOF REC)
             **** ERROR  120
00D8 CD00           123   ldb rl5,#(%7F * back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F * fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F * xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F * other)
             **** ERROR  110
00E0 CD5F           127   ldb rl5,#(%7F * 33)
             **** ERROR  120
00E2 CDF0           128   ldb rl5,#(%7F * 16)
             **** ERROR  120
00E4 CDE0           129   ldb rl5,#(%7F * 32)
             **** ERROR  120
00E6 CD00           130   ldb rl5,#(%FF * 0)
00E8 CDFF           131   ldb rl5,#(%FF * 1)
00EA CDFB           132   ldb rl5,#(%FF * 5)
             **** ERROR  120
00EC CD05           133   ldb rl5,#(%FF * -5)
             **** ERROR  120
00EE CD81           134   ldb rl5,#(%FF * %7F)
             **** ERROR  120
00F0 CD01           135   ldb rl5,#(%FF * %FF)
             **** ERROR  120
00F2 CD01           136   ldb rl5,#(%FF * %7FFF)
             **** ERROR  120
00F4 CD01           137   ldb rl5,#(%FF * %FFFF)
00F6 CD00           138   ldb rl5,#(%FF * %8000)
             **** ERROR  120
00F8 CD88           139   ldb rl5,#(%FF * %12345678)
             **** ERROR  120
00FA CD01           140   ldb rl5,#(%FF * %FFFFFFFF)
00FC CDBF           141   ldb rl5,#(%FF * 'A')
             **** ERROR  120
00FE CDBE           142   ldb rl5,#(%FF * 'AB')
0100 CDF9           143   ldb rl5,#(%FF * K)
             **** ERROR  120
0102 CD03           144   ldb rl5,#(%FF * KN)
             **** ERROR  120
0104 CDF8           145   ldb rl5,#(%FF * SIZEOF REC)
             **** ERROR  120
0106 CD00           146   ldb rl5,#(%FF * back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF * fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF * xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF * other)
             **** ERROR  110
010E CDDF           150   ldb rl5,#(%FF * 33)
             **** ERROR  120
0110 CDF0           151   ldb rl5,#(%FF * 16)
             **** ERROR  120
0112 CDE0           152   ldb rl5,#(%FF * 32)
             **** ERROR  120
0114 CD00           153   ldb rl5,#(%7FFF * 0)
0116 CDFF           154   ldb rl5,#(%7FFF * 1)
             **** ERROR  120
0118 CDFB           155   ldb rl5,#(%7FFF * 5)
             **** ERROR  120
011A CD05           156   ldb rl5,#(%7FFF * -5)
             **** ERROR  120
011C CD81           157   ldb rl5,#(%7FFF * %7F)
             **** ERROR  120
011E CD01           158   ldb rl5,#(%7FFF * %FF)
             **** ERROR  120
0120 CD01           159   ldb rl5,#(%7FFF * %7FFF)
0122 CD01           160   ldb rl5,#(%7FFF * %FFFF)
             **** ERROR  120
0124 CD00           161   ldb rl5,#(%7FFF * %8000)
             **** ERROR  120
0126 CD88           162   ldb rl5,#(%7FFF * %12345678)
             **** ERROR  120
0128 CD01           163   ldb rl5,#(%7FFF * %FFFFFFFF)
             **** ERROR  120
012A CDBF           164   ldb rl5,#(%7FFF * 'A')
             **** ERROR  120
012C CDBE           165   ldb rl5,#(%7FFF * 'AB')
             **** ERROR  120
012E CDF9           166   ldb rl5,#(%7FFF * K)
             **** ERROR  120
0130 CD03           167   ldb rl5,#(%7FFF * KN)
             **** ERROR  120
0132 CDF8           168   ldb rl5,#(%7FFF * SIZEOF REC)
0134 CD00           169   ldb rl5,#(%7FFF * back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF * fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF * xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF * other)
             **** ERROR  110
013C CDDF           173   ldb rl5,#(%7FFF * 33)
             **** ERROR  120
013E CDF0           174   ldb rl5,#(%7FFF * 16)
0140 CDE0           175   ldb rl5,#(%7FFF * 32)
0142 CD00           176   ldb rl5,#(%FFFF * 0)
0144 CDFF           177   ldb rl5,#(%FFFF * 1)
0146 CDFB           178   ldb rl5,#(%FFFF * 5)
0148 CD05           179   ldb rl5,#(%FFFF * -5)
014A CD81           180   ldb rl5,#(%FFFF * %7F)
014C CD01           181   ldb rl5,#(%FFFF * %FF)
014E CD01           182   ldb rl5,#(%FFFF * %7FFF)
             **** ERROR  120
0150 CD01           183   ldb rl5,#(%FFFF * %FFFF)
0152 CD00           184   ldb rl5,#(%FFFF * %8000)
             **** ERROR  120
0154 CD88           185   ldb rl5,#(%FFFF * %12345678)
             **** ERROR  120
0156 CD01           186   ldb rl5,#(%FFFF * %FFFFFFFF)
0158 CDBF           187   ldb rl5,#(%FFFF * 'A')
015A CDBE           188   ldb rl5,#(%FFFF * 'AB')
             **** ERROR  120
015C CDF9           189   ldb rl5,#(%FFFF * K)
015E CD03           190   ldb rl5,#(%FFFF * KN)
0160 CDF8           191   ldb rl5,#(%FFFF * SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF * back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF * fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF * xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF * other)
             **** ERROR  110
016A CDDF           196   ldb rl5,#(%FFFF * 33)
016C CDF0           197   ldb rl5,#(%FFFF * 16)
016E CDE0           198   ldb rl5,#(%FFFF * 32)
0170 CD00           199   ldb rl5,#(%8000 * 0)
0172 CD00           200   ldb rl5,#(%8000 * 1)
             **** ERROR  120
0174 CD00           201   ldb rl5,#(%8000 * 5)
             **** ERROR  120
0176 CD00           202   ldb rl5,#(%8000 * -5)
             **** ERROR  120
0178 CD00           203   ldb rl5,#(%8000 * %7F)
             **** ERROR  120
017A CD00           204   ldb rl5,#(%8000 * %FF)
             **** ERROR  120
017C CD00           205   ldb rl5,#(%8000 * %7FFF)
             **** ERROR  120
017E CD00           206   ldb rl5,#(%8000 * %FFFF)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(%8000 * %8000)
0182 CD00           208   ldb rl5,#(%8000 * %12345678)
0184 CD00           209   ldb rl5,#(%8000 * %FFFFFFFF)
             **** ERROR  120
0186 CD00           210   ldb rl5,#(%8000 * 'A')
             **** ERROR  120
0188 CD00           211   ldb rl5,#(%8000 * 'AB')
018A CD00           212   ldb rl5,#(%8000 * K)
             **** ERROR  120
018C CD00           213   ldb rl5,#(%8000 * KN)
             **** ERROR  120
018E CD00           214   ldb rl5,#(%8000 * SIZEOF REC)
0190 CD00           215   ldb rl5,#(%8000 * back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 * fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 * xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 * other)
             **** ERROR  110
0198 CD00           219   ldb rl5,#(%8000 * 33)
             **** ERROR  120
019A CD00           220   ldb rl5,#(%8000 * 16)
019C CD00           221   ldb rl5,#(%8000 * 32)
019E CD00           222   ldb rl5,#(%12345678 * 0)
01A0 CD78           223   ldb rl5,#(%12345678 * 1)
             **** ERROR  120
01A2 CD58           224   ldb rl5,#(%12345678 * 5)
             **** ERROR  120
01A4 CDA8           225   ldb rl5,#(%12345678 * -5)
             **** ERROR  120
01A6 CD88           226   ldb rl5,#(%12345678 * %7F)
             **** ERROR  120
01A8 CD88           227   ldb rl5,#(%12345678 * %FF)
             **** ERROR  120
01AA CD88           228   ldb rl5,#(%12345678 * %7FFF)
             **** ERROR  120
01AC CD88           229   ldb rl5,#(%12345678 * %FFFF)
             **** ERROR  120
01AE CD00           230   ldb rl5,#(%12345678 * %8000)
01B0 CD40           231   ldb rl5,#(%12345678 * %12345678)
             **** ERROR  120
01B2 CD88           232   ldb rl5,#(%12345678 * %FFFFFFFF)
             **** ERROR  120
01B4 CD78           233   ldb rl5,#(%12345678 * 'A')
             **** ERROR  120
01B6 CDF0           234   ldb rl5,#(%12345678 * 'AB')
             **** ERROR  120
01B8 CD48           235   ldb rl5,#(%12345678 * K)
             **** ERROR  120
01BA CD98           236   ldb rl5,#(%12345678 * KN)
             **** ERROR  120
01BC CDC0           237   ldb rl5,#(%12345678 * SIZEOF REC)
             **** ERROR  120
01BE CD00           238   ldb rl5,#(%12345678 * back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 * fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 * xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 * other)
             **** ERROR  110
01C6 CD78           242   ldb rl5,#(%12345678 * 33)
             **** ERROR  120
01C8 CD80           243   ldb rl5,#(%12345678 * 16)
             **** ERROR  120
01CA CD00           244   ldb rl5,#(%12345678 * 32)
             **** ERROR  120
01CC CD00           245   ldb rl5,#(%FFFFFFFF * 0)
01CE CDFF           246   ldb rl5,#(%FFFFFFFF * 1)
01D0 CDFB           247   ldb rl5,#(%FFFFFFFF * 5)
01D2 CD05           248   ldb rl5,#(%FFFFFFFF * -5)
01D4 CD81           249   ldb rl5,#(%FFFFFFFF * %7F)
01D6 CD01           250   ldb rl5,#(%FFFFFFFF * %FF)
01D8 CD01           251   ldb rl5,#(%FFFFFFFF * %7FFF)
             **** ERROR  120
01DA CD01           252   ldb rl5,#(%FFFFFFFF * %FFFF)
01DC CD00           253   ldb rl5,#(%FFFFFFFF * %8000)
             **** ERROR  120
01DE CD88           254   ldb rl5,#(%FFFFFFFF * %12345678)
             **** ERROR  120
01E0 CD01           255   ldb rl5,#(%FFFFFFFF * %FFFFFFFF)
01E2 CDBF           256   ldb rl5,#(%FFFFFFFF * 'A')
01E4 CDBE           257   ldb rl5,#(%FFFFFFFF * 'AB')
             **** ERROR  120
01E6 CDF9           258   ldb rl5,#(%FFFFFFFF * K)
01E8 CD03           259   ldb rl5,#(%FFFFFFFF * KN)
01EA CDF8           260   ldb rl5,#(%FFFFFFFF * SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF * back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF * fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF * xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF * other)
             **** ERROR  110
01F4 CDDF           265   ldb rl5,#(%FFFFFFFF * 33)
01F6 CDF0           266   ldb rl5,#(%FFFFFFFF * 16)
01F8 CDE0           267   ldb rl5,#(%FFFFFFFF * 32)
01FA CD00           268   ldb rl5,#('A' * 0)
01FC CD41           269   ldb rl5,#('A' * 1)
01FE CD45           270   ldb rl5,#('A' * 5)
             **** ERROR  120
0200 CDBB           271   ldb rl5,#('A' * -5)
             **** ERROR  120
0202 CD3F           272   ldb rl5,#('A' * %7F)
             **** ERROR  120
0204 CDBF           273   ldb rl5,#('A' * %FF)
             **** ERROR  120
0206 CDBF           274   ldb rl5,#('A' * %7FFF)
             **** ERROR  120
0208 CDBF           275   ldb rl5,#('A' * %FFFF)
020A CD00           276   ldb rl5,#('A' * %8000)
             **** ERROR  120
020C CD78           277   ldb rl5,#('A' * %12345678)
             **** ERROR  120
020E CDBF           278   ldb rl5,#('A' * %FFFFFFFF)
0210 CD81           279   ldb rl5,#('A' * 'A')
             **** ERROR  120
0212 CDC2           280   ldb rl5,#('A' * 'AB')
             **** ERROR  120
0214 CDC7           281   ldb rl5,#('A' * K)
             **** ERROR  120
0216 CD3D           282   ldb rl5,#('A' * KN)
0218 CD08           283   ldb rl5,#('A' * SIZEOF REC)
             **** ERROR  120
021A CD00           284   ldb rl5,#('A' * back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' * fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' * xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' * other)
             **** ERROR  110
0222 CD61           288   ldb rl5,#('A' * 33)
             **** ERROR  120
0224 CD10           289   ldb rl5,#('A' * 16)
             **** ERROR  120
0226 CD20           290   ldb rl5,#('A' * 32)
             **** ERROR  120
0228 CD00           291   ldb rl5,#('AB' * 0)
022A CD42           292   ldb rl5,#('AB' * 1)
             **** ERROR  120
022C CD4A           293   ldb rl5,#('AB' * 5)
             **** ERROR  120
022E CDB6           294   ldb rl5,#('AB' * -5)
             **** ERROR  120
0230 CDBE           295   ldb rl5,#('AB' * %7F)
             **** ERROR  120
0232 CDBE           296   ldb rl5,#('AB' * %FF)
0234 CDBE           297   ldb rl5,#('AB' * %7FFF)
             **** ERROR  120
0236 CDBE           298   ldb rl5,#('AB' * %FFFF)
             **** ERROR  120
0238 CD00           299   ldb rl5,#('AB' * %8000)
023A CDF0           300   ldb rl5,#('AB' * %12345678)
             **** ERROR  120
023C CDBE           301   ldb rl5,#('AB' * %FFFFFFFF)
             **** ERROR  120
023E CDC2           302   ldb rl5,#('AB' * 'A')
             **** ERROR  120
0240 CD04           303   ldb rl5,#('AB' * 'AB')
             **** ERROR  120
0242 CDCE           304   ldb rl5,#('AB' * K)
             **** ERROR  120
0244 CD3A           305   ldb rl5,#('AB' * KN)
             **** ERROR  120
0246 CD10           306   ldb rl5,#('AB' * SIZEOF REC)
             **** ERROR  120
0248 CD00           307   ldb rl5,#('AB' * back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' * fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' * xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' * other)
             **** ERROR  110
0250 CD82           311   ldb rl5,#('AB' * 33)
             **** ERROR  120
0252 CD20           312   ldb rl5,#('AB' * 16)
             **** ERROR  120
0254 CD40           313   ldb rl5,#('AB' * 32)
             **** ERROR  120
0256 CD00           314   ldb rl5,#(K * 0)
0258 CD07           315   ldb rl5,#(K * 1)
025A CD23           316   ldb rl5,#(K * 5)
025C CDDD           317   ldb rl5,#(K * -5)
025E CD79           318   ldb rl5,#(K * %7F)
             **** ERROR  120
0260 CDF9           319   ldb rl5,#(K * %FF)
             **** ERROR  120
0262 CDF9           320   ldb rl5,#(K * %7FFF)
             **** ERROR  120
0264 CDF9           321   ldb rl5,#(K * %FFFF)
0266 CD00           322   ldb rl5,#(K * %8000)
             **** ERROR  120
0268 CD48           323   ldb rl5,#(K * %12345678)
             **** ERROR  120
026A CDF9           324   ldb rl5,#(K * %FFFFFFFF)
026C CDC7           325   ldb rl5,#(K * 'A')
             **** ERROR  120
026E CDCE           326   ldb rl5,#(K * 'AB')
             **** ERROR  120
0270 CD31           327   ldb rl5,#(K * K)
0272 CDEB           328   ldb rl5,#(K * KN)
0274 CD38           329   ldb rl5,#(K * SIZEOF REC)
0276 CD00           330   ldb rl5,#(K * back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K * fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K * xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K * other)
             **** ERROR  110
027E CDE7           334   ldb rl5,#(K * 33)
0280 CD70           335   ldb rl5,#(K * 16)
0282 CDE0           336   ldb rl5,#(K * 32)
0284 CD00           337   ldb rl5,#(KN * 0)
0286 CDFD           338   ldb rl5,#(KN * 1)
0288 CDF1           339   ldb rl5,#(KN * 5)
028A CD0F           340   ldb rl5,#(KN * -5)
028C CD83           341   ldb rl5,#(KN * %7F)
             **** ERROR  120
028E CD03           342   ldb rl5,#(KN * %FF)
             **** ERROR  120
0290 CD03           343   ldb rl5,#(KN * %7FFF)
             **** ERROR  120
0292 CD03           344   ldb rl5,#(KN * %FFFF)
0294 CD00           345   ldb rl5,#(KN * %8000)
             **** ERROR  120
0296 CD98           346   ldb rl5,#(KN * %12345678)
             **** ERROR  120
0298 CD03           347   ldb rl5,#(KN * %FFFFFFFF)
029A CD3D           348   ldb rl5,#(KN * 'A')
029C CD3A           349   ldb rl5,#(KN * 'AB')
             **** ERROR  120
029E CDEB           350   ldb rl5,#(KN * K)
02A0 CD09           351   ldb rl5,#(KN * KN)
02A2 CDE8           352   ldb rl5,#(KN * SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN * back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN * fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN * xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN * other)
             **** ERROR  110
02AC CD9D           357   ldb rl5,#(KN * 33)
02AE CDD0           358   ldb rl5,#(KN * 16)
02B0 CDA0           359   ldb rl5,#(KN * 32)
02B2 CD00           360   ldb rl5,#(SIZEOF REC * 0)
02B4 CD08           361   ldb rl5,#(SIZEOF REC * 1)
02B6 CD28           362   ldb rl5,#(SIZEOF REC * 5)
02B8 CDD8           363   ldb rl5,#(SIZEOF REC * -5)
02BA CDF8           364   ldb rl5,#(SIZEOF REC * %7F)
             **** ERROR  120
02BC CDF8           365   ldb rl5,#(SIZEOF REC * %FF)
             **** ERROR  120
02BE CDF8           366   ldb rl5,#(SIZEOF REC * %7FFF)
02C0 CDF8           367   ldb rl5,#(SIZEOF REC * %FFFF)
02C2 CD00           368   ldb rl5,#(SIZEOF REC * %8000)
02C4 CDC0           369   ldb rl5,#(SIZEOF REC * %12345678)
             **** ERROR  120
02C6 CDF8           370   ldb rl5,#(SIZEOF REC * %FFFFFFFF)
02C8 CD08           371   ldb rl5,#(SIZEOF REC * 'A')
             **** ERROR  120
02CA CD10           372   ldb rl5,#(SIZEOF REC * 'AB')
             **** ERROR  120
02CC CD38           373   ldb rl5,#(SIZEOF REC * K)
02CE CDE8           374   ldb rl5,#(SIZEOF REC * KN)
02D0 CD40           375   ldb rl5,#(SIZEOF REC * SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC * back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC * fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC * xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC * other)
             **** ERROR  110
02DA CD08           380   ldb rl5,#(SIZEOF REC * 33)
             **** ERROR  120
02DC CD80           381   ldb rl5,#(SIZEOF REC * 16)
02DE CD00           382   ldb rl5,#(SIZEOF REC * 32)
             **** ERROR  120
02E0 CD00           383   ldb rl5,#(back * 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back * 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back * 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back * -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back * %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back * %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back * %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back * %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back * %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back * %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back * %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back * 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back * 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back * K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back * KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back * SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back * back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back * fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back * xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back * other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back * 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back * 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back * 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd * 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd * 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd * 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd * -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd * %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd * %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd * %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd * %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd * %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd * %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd * %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd * 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd * 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd * K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd * KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd * SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd * back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd * fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd * xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd * other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd * 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd * 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd * 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat * 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat * 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat * 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat * -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat * %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat * %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat * %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat * %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat * %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat * %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat * %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat * 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat * 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat * K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat * KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat * SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat * back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat * fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat * xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat * other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat * 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat * 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat * 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other * 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other * 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other * 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other * -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other * %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other * %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other * %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other * %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other * %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other * %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other * %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other * 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other * 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other * K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other * KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other * SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other * back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other * fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other * xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other * other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other * 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other * 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other * 32)
             **** ERROR  110
0398 CD00           475   ldb rl5,#(33 * 0)
039A CD21           476   ldb rl5,#(33 * 1)
039C CDA5           477   ldb rl5,#(33 * 5)
039E CD5B           478   ldb rl5,#(33 * -5)
03A0 CD5F           479   ldb rl5,#(33 * %7F)
             **** ERROR  120
03A2 CDDF           480   ldb rl5,#(33 * %FF)
             **** ERROR  120
03A4 CDDF           481   ldb rl5,#(33 * %7FFF)
             **** ERROR  120
03A6 CDDF           482   ldb rl5,#(33 * %FFFF)
03A8 CD00           483   ldb rl5,#(33 * %8000)
             **** ERROR  120
03AA CD78           484   ldb rl5,#(33 * %12345678)
             **** ERROR  120
03AC CDDF           485   ldb rl5,#(33 * %FFFFFFFF)
03AE CD61           486   ldb rl5,#(33 * 'A')
             **** ERROR  120
03B0 CD82           487   ldb rl5,#(33 * 'AB')
             **** ERROR  120
03B2 CDE7           488   ldb rl5,#(33 * K)
03B4 CD9D           489   ldb rl5,#(33 * KN)
03B6 CD08           490   ldb rl5,#(33 * SIZEOF REC)
             **** ERROR  120
03B8 CD00           491   ldb rl5,#(33 * back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 * fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 * xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 * other)
             **** ERROR  110
03C0 CD41           495   ldb rl5,#(33 * 33)
             **** ERROR  120
03C2 CD10           496   ldb rl5,#(33 * 16)
             **** ERROR  120
03C4 CD20           497   ldb rl5,#(33 * 32)
             **** ERROR  120
03C6 CD00           498   ldb rl5,#(16 * 0)
03C8 CD10           499   ldb rl5,#(16 * 1)
03CA CD50           500   ldb rl5,#(16 * 5)
03CC CDB0           501   ldb rl5,#(16 * -5)
03CE CDF0           502   ldb rl5,#(16 * %7F)
             **** ERROR  120
03D0 CDF0           503   ldb rl5,#(16 * %FF)
             **** ERROR  120
03D2 CDF0           504   ldb rl5,#(16 * %7FFF)
03D4 CDF0           505   ldb rl5,#(16 * %FFFF)
03D6 CD00           506   ldb rl5,#(16 * %8000)
03D8 CD80           507   ldb rl5,#(16 * %12345678)
             **** ERROR  120
03DA CDF0           508   ldb rl5,#(16 * %FFFFFFFF)
03DC CD10           509   ldb rl5,#(16 * 'A')
             **** ERROR  120
03DE CD20           510   ldb rl5,#(16 * 'AB')
             **** ERROR  120
03E0 CD70           511   ldb rl5,#(16 * K)
03E2 CDD0           512   ldb rl5,#(16 * KN)
03E4 CD80           513   ldb rl5,#(16 * SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 * back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 * fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 * xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 * other)
             **** ERROR  110
03EE CD10           518   ldb rl5,#(16 * 33)
             **** ERROR  120
03F0 CD00           519   ldb rl5,#(16 * 16)
             **** ERROR  120
03F2 CD00           520   ldb rl5,#(16 * 32)
             **** ERROR  120
03F4 CD00           521   ldb rl5,#(32 * 0)
03F6 CD20           522   ldb rl5,#(32 * 1)
03F8 CDA0           523   ldb rl5,#(32 * 5)
03FA CD60           524   ldb rl5,#(32 * -5)
03FC CDE0           525   ldb rl5,#(32 * %7F)
             **** ERROR  120
03FE CDE0           526   ldb rl5,#(32 * %FF)
             **** ERROR  120
0400 CDE0           527   ldb rl5,#(32 * %7FFF)
0402 CDE0           528   ldb rl5,#(32 * %FFFF)
0404 CD00           529   ldb rl5,#(32 * %8000)
0406 CD00           530   ldb rl5,#(32 * %12345678)
             **** ERROR  120
0408 CDE0           531   ldb rl5,#(32 * %FFFFFFFF)
040A CD20           532   ldb rl5,#(32 * 'A')
             **** ERROR  120
040C CD40           533   ldb rl5,#(32 * 'AB')
             **** ERROR  120
040E CDE0           534   ldb rl5,#(32 * K)
0410 CDA0           535   ldb rl5,#(32 * KN)
0412 CD00           536   ldb rl5,#(32 * SIZEOF REC)
             **** ERROR  120
0414 CD00           537   ldb rl5,#(32 * back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 * fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 * xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 * other)
             **** ERROR  110
041C CD20           541   ldb rl5,#(32 * 33)
             **** ERROR  120
041E CD00           542   ldb rl5,#(32 * 16)
             **** ERROR  120
0420 CD00           543   ldb rl5,#(32 * 32)
             **** ERROR  120
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 344 errors
Assembly complete
