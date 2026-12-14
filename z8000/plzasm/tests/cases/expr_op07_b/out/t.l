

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
0000 CD00            15   ldb rl5,#(0 LAND 0)
0002 CD00            16   ldb rl5,#(0 LAND 1)
0004 CD00            17   ldb rl5,#(0 LAND 5)
0006 CD00            18   ldb rl5,#(0 LAND -5)
0008 CD00            19   ldb rl5,#(0 LAND %7F)
000A CD00            20   ldb rl5,#(0 LAND %FF)
000C CD00            21   ldb rl5,#(0 LAND %7FFF)
000E CD00            22   ldb rl5,#(0 LAND %FFFF)
0010 CD00            23   ldb rl5,#(0 LAND %8000)
0012 CD00            24   ldb rl5,#(0 LAND %12345678)
0014 CD00            25   ldb rl5,#(0 LAND %FFFFFFFF)
0016 CD00            26   ldb rl5,#(0 LAND 'A')
0018 CD00            27   ldb rl5,#(0 LAND 'AB')
001A CD00            28   ldb rl5,#(0 LAND K)
001C CD00            29   ldb rl5,#(0 LAND KN)
001E CD00            30   ldb rl5,#(0 LAND SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 LAND back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 LAND fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 LAND xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 LAND other)
             **** ERROR  110
0028 CD00            35   ldb rl5,#(0 LAND 33)
002A CD00            36   ldb rl5,#(0 LAND 16)
002C CD00            37   ldb rl5,#(0 LAND 32)
002E CD00            38   ldb rl5,#(1 LAND 0)
0030 CD01            39   ldb rl5,#(1 LAND 1)
0032 CD01            40   ldb rl5,#(1 LAND 5)
0034 CD01            41   ldb rl5,#(1 LAND -5)
0036 CD01            42   ldb rl5,#(1 LAND %7F)
0038 CD01            43   ldb rl5,#(1 LAND %FF)
003A CD01            44   ldb rl5,#(1 LAND %7FFF)
003C CD01            45   ldb rl5,#(1 LAND %FFFF)
003E CD00            46   ldb rl5,#(1 LAND %8000)
0040 CD00            47   ldb rl5,#(1 LAND %12345678)
0042 CD01            48   ldb rl5,#(1 LAND %FFFFFFFF)
0044 CD01            49   ldb rl5,#(1 LAND 'A')
0046 CD00            50   ldb rl5,#(1 LAND 'AB')
0048 CD01            51   ldb rl5,#(1 LAND K)
004A CD01            52   ldb rl5,#(1 LAND KN)
004C CD00            53   ldb rl5,#(1 LAND SIZEOF REC)
004E CD00            54   ldb rl5,#(1 LAND back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 LAND fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 LAND xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 LAND other)
             **** ERROR  110
0056 CD01            58   ldb rl5,#(1 LAND 33)
0058 CD00            59   ldb rl5,#(1 LAND 16)
005A CD00            60   ldb rl5,#(1 LAND 32)
005C CD00            61   ldb rl5,#(5 LAND 0)
005E CD01            62   ldb rl5,#(5 LAND 1)
0060 CD05            63   ldb rl5,#(5 LAND 5)
0062 CD01            64   ldb rl5,#(5 LAND -5)
0064 CD05            65   ldb rl5,#(5 LAND %7F)
0066 CD05            66   ldb rl5,#(5 LAND %FF)
0068 CD05            67   ldb rl5,#(5 LAND %7FFF)
006A CD05            68   ldb rl5,#(5 LAND %FFFF)
006C CD00            69   ldb rl5,#(5 LAND %8000)
006E CD00            70   ldb rl5,#(5 LAND %12345678)
0070 CD05            71   ldb rl5,#(5 LAND %FFFFFFFF)
0072 CD01            72   ldb rl5,#(5 LAND 'A')
0074 CD00            73   ldb rl5,#(5 LAND 'AB')
0076 CD05            74   ldb rl5,#(5 LAND K)
0078 CD05            75   ldb rl5,#(5 LAND KN)
007A CD00            76   ldb rl5,#(5 LAND SIZEOF REC)
007C CD00            77   ldb rl5,#(5 LAND back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 LAND fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 LAND xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 LAND other)
             **** ERROR  110
0084 CD01            81   ldb rl5,#(5 LAND 33)
0086 CD00            82   ldb rl5,#(5 LAND 16)
0088 CD00            83   ldb rl5,#(5 LAND 32)
008A CD00            84   ldb rl5,#(-5 LAND 0)
008C CD01            85   ldb rl5,#(-5 LAND 1)
008E CD01            86   ldb rl5,#(-5 LAND 5)
0090 CDFB            87   ldb rl5,#(-5 LAND -5)
0092 CD7B            88   ldb rl5,#(-5 LAND %7F)
0094 CDFB            89   ldb rl5,#(-5 LAND %FF)
0096 CDFB            90   ldb rl5,#(-5 LAND %7FFF)
             **** ERROR  120
0098 CDFB            91   ldb rl5,#(-5 LAND %FFFF)
009A CD00            92   ldb rl5,#(-5 LAND %8000)
             **** ERROR  120
009C CD78            93   ldb rl5,#(-5 LAND %12345678)
             **** ERROR  120
009E CDFB            94   ldb rl5,#(-5 LAND %FFFFFFFF)
00A0 CD41            95   ldb rl5,#(-5 LAND 'A')
00A2 CD42            96   ldb rl5,#(-5 LAND 'AB')
             **** ERROR  120
00A4 CD03            97   ldb rl5,#(-5 LAND K)
00A6 CDF9            98   ldb rl5,#(-5 LAND KN)
00A8 CD08            99   ldb rl5,#(-5 LAND SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 LAND back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 LAND fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 LAND xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 LAND other)
             **** ERROR  110
00B2 CD21           104   ldb rl5,#(-5 LAND 33)
00B4 CD10           105   ldb rl5,#(-5 LAND 16)
00B6 CD20           106   ldb rl5,#(-5 LAND 32)
00B8 CD00           107   ldb rl5,#(%7F LAND 0)
00BA CD01           108   ldb rl5,#(%7F LAND 1)
00BC CD05           109   ldb rl5,#(%7F LAND 5)
00BE CD7B           110   ldb rl5,#(%7F LAND -5)
00C0 CD7F           111   ldb rl5,#(%7F LAND %7F)
00C2 CD7F           112   ldb rl5,#(%7F LAND %FF)
00C4 CD7F           113   ldb rl5,#(%7F LAND %7FFF)
00C6 CD7F           114   ldb rl5,#(%7F LAND %FFFF)
00C8 CD00           115   ldb rl5,#(%7F LAND %8000)
00CA CD78           116   ldb rl5,#(%7F LAND %12345678)
00CC CD7F           117   ldb rl5,#(%7F LAND %FFFFFFFF)
00CE CD41           118   ldb rl5,#(%7F LAND 'A')
00D0 CD42           119   ldb rl5,#(%7F LAND 'AB')
00D2 CD07           120   ldb rl5,#(%7F LAND K)
00D4 CD7D           121   ldb rl5,#(%7F LAND KN)
00D6 CD08           122   ldb rl5,#(%7F LAND SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F LAND back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F LAND fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F LAND xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F LAND other)
             **** ERROR  110
00E0 CD21           127   ldb rl5,#(%7F LAND 33)
00E2 CD10           128   ldb rl5,#(%7F LAND 16)
00E4 CD20           129   ldb rl5,#(%7F LAND 32)
00E6 CD00           130   ldb rl5,#(%FF LAND 0)
00E8 CD01           131   ldb rl5,#(%FF LAND 1)
00EA CD05           132   ldb rl5,#(%FF LAND 5)
00EC CDFB           133   ldb rl5,#(%FF LAND -5)
00EE CD7F           134   ldb rl5,#(%FF LAND %7F)
00F0 CDFF           135   ldb rl5,#(%FF LAND %FF)
00F2 CDFF           136   ldb rl5,#(%FF LAND %7FFF)
00F4 CDFF           137   ldb rl5,#(%FF LAND %FFFF)
00F6 CD00           138   ldb rl5,#(%FF LAND %8000)
00F8 CD78           139   ldb rl5,#(%FF LAND %12345678)
00FA CDFF           140   ldb rl5,#(%FF LAND %FFFFFFFF)
00FC CD41           141   ldb rl5,#(%FF LAND 'A')
00FE CD42           142   ldb rl5,#(%FF LAND 'AB')
0100 CD07           143   ldb rl5,#(%FF LAND K)
0102 CDFD           144   ldb rl5,#(%FF LAND KN)
0104 CD08           145   ldb rl5,#(%FF LAND SIZEOF REC)
0106 CD00           146   ldb rl5,#(%FF LAND back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF LAND fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF LAND xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF LAND other)
             **** ERROR  110
010E CD21           150   ldb rl5,#(%FF LAND 33)
0110 CD10           151   ldb rl5,#(%FF LAND 16)
0112 CD20           152   ldb rl5,#(%FF LAND 32)
0114 CD00           153   ldb rl5,#(%7FFF LAND 0)
0116 CD01           154   ldb rl5,#(%7FFF LAND 1)
0118 CD05           155   ldb rl5,#(%7FFF LAND 5)
011A CDFB           156   ldb rl5,#(%7FFF LAND -5)
             **** ERROR  120
011C CD7F           157   ldb rl5,#(%7FFF LAND %7F)
011E CDFF           158   ldb rl5,#(%7FFF LAND %FF)
0120 CDFF           159   ldb rl5,#(%7FFF LAND %7FFF)
             **** ERROR  120
0122 CDFF           160   ldb rl5,#(%7FFF LAND %FFFF)
             **** ERROR  120
0124 CD00           161   ldb rl5,#(%7FFF LAND %8000)
0126 CD78           162   ldb rl5,#(%7FFF LAND %12345678)
             **** ERROR  120
0128 CDFF           163   ldb rl5,#(%7FFF LAND %FFFFFFFF)
             **** ERROR  120
012A CD41           164   ldb rl5,#(%7FFF LAND 'A')
012C CD42           165   ldb rl5,#(%7FFF LAND 'AB')
             **** ERROR  120
012E CD07           166   ldb rl5,#(%7FFF LAND K)
0130 CDFD           167   ldb rl5,#(%7FFF LAND KN)
             **** ERROR  120
0132 CD08           168   ldb rl5,#(%7FFF LAND SIZEOF REC)
0134 CD00           169   ldb rl5,#(%7FFF LAND back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF LAND fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF LAND xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF LAND other)
             **** ERROR  110
013C CD21           173   ldb rl5,#(%7FFF LAND 33)
013E CD10           174   ldb rl5,#(%7FFF LAND 16)
0140 CD20           175   ldb rl5,#(%7FFF LAND 32)
0142 CD00           176   ldb rl5,#(%FFFF LAND 0)
0144 CD01           177   ldb rl5,#(%FFFF LAND 1)
0146 CD05           178   ldb rl5,#(%FFFF LAND 5)
0148 CDFB           179   ldb rl5,#(%FFFF LAND -5)
014A CD7F           180   ldb rl5,#(%FFFF LAND %7F)
014C CDFF           181   ldb rl5,#(%FFFF LAND %FF)
014E CDFF           182   ldb rl5,#(%FFFF LAND %7FFF)
             **** ERROR  120
0150 CDFF           183   ldb rl5,#(%FFFF LAND %FFFF)
0152 CD00           184   ldb rl5,#(%FFFF LAND %8000)
             **** ERROR  120
0154 CD78           185   ldb rl5,#(%FFFF LAND %12345678)
             **** ERROR  120
0156 CDFF           186   ldb rl5,#(%FFFF LAND %FFFFFFFF)
0158 CD41           187   ldb rl5,#(%FFFF LAND 'A')
015A CD42           188   ldb rl5,#(%FFFF LAND 'AB')
             **** ERROR  120
015C CD07           189   ldb rl5,#(%FFFF LAND K)
015E CDFD           190   ldb rl5,#(%FFFF LAND KN)
0160 CD08           191   ldb rl5,#(%FFFF LAND SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF LAND back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF LAND fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF LAND xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF LAND other)
             **** ERROR  110
016A CD21           196   ldb rl5,#(%FFFF LAND 33)
016C CD10           197   ldb rl5,#(%FFFF LAND 16)
016E CD20           198   ldb rl5,#(%FFFF LAND 32)
0170 CD00           199   ldb rl5,#(%8000 LAND 0)
0172 CD00           200   ldb rl5,#(%8000 LAND 1)
0174 CD00           201   ldb rl5,#(%8000 LAND 5)
0176 CD00           202   ldb rl5,#(%8000 LAND -5)
             **** ERROR  120
0178 CD00           203   ldb rl5,#(%8000 LAND %7F)
017A CD00           204   ldb rl5,#(%8000 LAND %FF)
017C CD00           205   ldb rl5,#(%8000 LAND %7FFF)
017E CD00           206   ldb rl5,#(%8000 LAND %FFFF)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(%8000 LAND %8000)
             **** ERROR  120
0182 CD00           208   ldb rl5,#(%8000 LAND %12345678)
0184 CD00           209   ldb rl5,#(%8000 LAND %FFFFFFFF)
             **** ERROR  120
0186 CD00           210   ldb rl5,#(%8000 LAND 'A')
0188 CD00           211   ldb rl5,#(%8000 LAND 'AB')
018A CD00           212   ldb rl5,#(%8000 LAND K)
018C CD00           213   ldb rl5,#(%8000 LAND KN)
             **** ERROR  120
018E CD00           214   ldb rl5,#(%8000 LAND SIZEOF REC)
0190 CD00           215   ldb rl5,#(%8000 LAND back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 LAND fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 LAND xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 LAND other)
             **** ERROR  110
0198 CD00           219   ldb rl5,#(%8000 LAND 33)
019A CD00           220   ldb rl5,#(%8000 LAND 16)
019C CD00           221   ldb rl5,#(%8000 LAND 32)
019E CD00           222   ldb rl5,#(%12345678 LAND 0)
01A0 CD00           223   ldb rl5,#(%12345678 LAND 1)
01A2 CD00           224   ldb rl5,#(%12345678 LAND 5)
01A4 CD78           225   ldb rl5,#(%12345678 LAND -5)
             **** ERROR  120
01A6 CD78           226   ldb rl5,#(%12345678 LAND %7F)
01A8 CD78           227   ldb rl5,#(%12345678 LAND %FF)
01AA CD78           228   ldb rl5,#(%12345678 LAND %7FFF)
             **** ERROR  120
01AC CD78           229   ldb rl5,#(%12345678 LAND %FFFF)
             **** ERROR  120
01AE CD00           230   ldb rl5,#(%12345678 LAND %8000)
01B0 CD78           231   ldb rl5,#(%12345678 LAND %12345678)
             **** ERROR  120
01B2 CD78           232   ldb rl5,#(%12345678 LAND %FFFFFFFF)
             **** ERROR  120
01B4 CD40           233   ldb rl5,#(%12345678 LAND 'A')
01B6 CD40           234   ldb rl5,#(%12345678 LAND 'AB')
             **** ERROR  120
01B8 CD00           235   ldb rl5,#(%12345678 LAND K)
01BA CD78           236   ldb rl5,#(%12345678 LAND KN)
             **** ERROR  120
01BC CD08           237   ldb rl5,#(%12345678 LAND SIZEOF REC)
01BE CD00           238   ldb rl5,#(%12345678 LAND back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 LAND fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 LAND xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 LAND other)
             **** ERROR  110
01C6 CD20           242   ldb rl5,#(%12345678 LAND 33)
01C8 CD10           243   ldb rl5,#(%12345678 LAND 16)
01CA CD20           244   ldb rl5,#(%12345678 LAND 32)
01CC CD00           245   ldb rl5,#(%FFFFFFFF LAND 0)
01CE CD01           246   ldb rl5,#(%FFFFFFFF LAND 1)
01D0 CD05           247   ldb rl5,#(%FFFFFFFF LAND 5)
01D2 CDFB           248   ldb rl5,#(%FFFFFFFF LAND -5)
01D4 CD7F           249   ldb rl5,#(%FFFFFFFF LAND %7F)
01D6 CDFF           250   ldb rl5,#(%FFFFFFFF LAND %FF)
01D8 CDFF           251   ldb rl5,#(%FFFFFFFF LAND %7FFF)
             **** ERROR  120
01DA CDFF           252   ldb rl5,#(%FFFFFFFF LAND %FFFF)
01DC CD00           253   ldb rl5,#(%FFFFFFFF LAND %8000)
             **** ERROR  120
01DE CD78           254   ldb rl5,#(%FFFFFFFF LAND %12345678)
             **** ERROR  120
01E0 CDFF           255   ldb rl5,#(%FFFFFFFF LAND %FFFFFFFF)
01E2 CD41           256   ldb rl5,#(%FFFFFFFF LAND 'A')
01E4 CD42           257   ldb rl5,#(%FFFFFFFF LAND 'AB')
             **** ERROR  120
01E6 CD07           258   ldb rl5,#(%FFFFFFFF LAND K)
01E8 CDFD           259   ldb rl5,#(%FFFFFFFF LAND KN)
01EA CD08           260   ldb rl5,#(%FFFFFFFF LAND SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF LAND back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF LAND fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF LAND xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF LAND other)
             **** ERROR  110
01F4 CD21           265   ldb rl5,#(%FFFFFFFF LAND 33)
01F6 CD10           266   ldb rl5,#(%FFFFFFFF LAND 16)
01F8 CD20           267   ldb rl5,#(%FFFFFFFF LAND 32)
01FA CD00           268   ldb rl5,#('A' LAND 0)
01FC CD01           269   ldb rl5,#('A' LAND 1)
01FE CD01           270   ldb rl5,#('A' LAND 5)
0200 CD41           271   ldb rl5,#('A' LAND -5)
0202 CD41           272   ldb rl5,#('A' LAND %7F)
0204 CD41           273   ldb rl5,#('A' LAND %FF)
0206 CD41           274   ldb rl5,#('A' LAND %7FFF)
0208 CD41           275   ldb rl5,#('A' LAND %FFFF)
020A CD00           276   ldb rl5,#('A' LAND %8000)
020C CD40           277   ldb rl5,#('A' LAND %12345678)
020E CD41           278   ldb rl5,#('A' LAND %FFFFFFFF)
0210 CD41           279   ldb rl5,#('A' LAND 'A')
0212 CD40           280   ldb rl5,#('A' LAND 'AB')
0214 CD01           281   ldb rl5,#('A' LAND K)
0216 CD41           282   ldb rl5,#('A' LAND KN)
0218 CD00           283   ldb rl5,#('A' LAND SIZEOF REC)
021A CD00           284   ldb rl5,#('A' LAND back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' LAND fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' LAND xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' LAND other)
             **** ERROR  110
0222 CD01           288   ldb rl5,#('A' LAND 33)
0224 CD00           289   ldb rl5,#('A' LAND 16)
0226 CD00           290   ldb rl5,#('A' LAND 32)
0228 CD00           291   ldb rl5,#('AB' LAND 0)
022A CD00           292   ldb rl5,#('AB' LAND 1)
022C CD00           293   ldb rl5,#('AB' LAND 5)
022E CD42           294   ldb rl5,#('AB' LAND -5)
             **** ERROR  120
0230 CD42           295   ldb rl5,#('AB' LAND %7F)
0232 CD42           296   ldb rl5,#('AB' LAND %FF)
0234 CD42           297   ldb rl5,#('AB' LAND %7FFF)
             **** ERROR  120
0236 CD42           298   ldb rl5,#('AB' LAND %FFFF)
             **** ERROR  120
0238 CD00           299   ldb rl5,#('AB' LAND %8000)
023A CD40           300   ldb rl5,#('AB' LAND %12345678)
             **** ERROR  120
023C CD42           301   ldb rl5,#('AB' LAND %FFFFFFFF)
             **** ERROR  120
023E CD40           302   ldb rl5,#('AB' LAND 'A')
0240 CD42           303   ldb rl5,#('AB' LAND 'AB')
             **** ERROR  120
0242 CD02           304   ldb rl5,#('AB' LAND K)
0244 CD40           305   ldb rl5,#('AB' LAND KN)
             **** ERROR  120
0246 CD00           306   ldb rl5,#('AB' LAND SIZEOF REC)
0248 CD00           307   ldb rl5,#('AB' LAND back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' LAND fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' LAND xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' LAND other)
             **** ERROR  110
0250 CD00           311   ldb rl5,#('AB' LAND 33)
0252 CD00           312   ldb rl5,#('AB' LAND 16)
0254 CD00           313   ldb rl5,#('AB' LAND 32)
0256 CD00           314   ldb rl5,#(K LAND 0)
0258 CD01           315   ldb rl5,#(K LAND 1)
025A CD05           316   ldb rl5,#(K LAND 5)
025C CD03           317   ldb rl5,#(K LAND -5)
025E CD07           318   ldb rl5,#(K LAND %7F)
0260 CD07           319   ldb rl5,#(K LAND %FF)
0262 CD07           320   ldb rl5,#(K LAND %7FFF)
0264 CD07           321   ldb rl5,#(K LAND %FFFF)
0266 CD00           322   ldb rl5,#(K LAND %8000)
0268 CD00           323   ldb rl5,#(K LAND %12345678)
026A CD07           324   ldb rl5,#(K LAND %FFFFFFFF)
026C CD01           325   ldb rl5,#(K LAND 'A')
026E CD02           326   ldb rl5,#(K LAND 'AB')
0270 CD07           327   ldb rl5,#(K LAND K)
0272 CD05           328   ldb rl5,#(K LAND KN)
0274 CD00           329   ldb rl5,#(K LAND SIZEOF REC)
0276 CD00           330   ldb rl5,#(K LAND back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K LAND fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K LAND xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K LAND other)
             **** ERROR  110
027E CD01           334   ldb rl5,#(K LAND 33)
0280 CD00           335   ldb rl5,#(K LAND 16)
0282 CD00           336   ldb rl5,#(K LAND 32)
0284 CD00           337   ldb rl5,#(KN LAND 0)
0286 CD01           338   ldb rl5,#(KN LAND 1)
0288 CD05           339   ldb rl5,#(KN LAND 5)
028A CDF9           340   ldb rl5,#(KN LAND -5)
028C CD7D           341   ldb rl5,#(KN LAND %7F)
028E CDFD           342   ldb rl5,#(KN LAND %FF)
0290 CDFD           343   ldb rl5,#(KN LAND %7FFF)
             **** ERROR  120
0292 CDFD           344   ldb rl5,#(KN LAND %FFFF)
0294 CD00           345   ldb rl5,#(KN LAND %8000)
             **** ERROR  120
0296 CD78           346   ldb rl5,#(KN LAND %12345678)
             **** ERROR  120
0298 CDFD           347   ldb rl5,#(KN LAND %FFFFFFFF)
029A CD41           348   ldb rl5,#(KN LAND 'A')
029C CD40           349   ldb rl5,#(KN LAND 'AB')
             **** ERROR  120
029E CD05           350   ldb rl5,#(KN LAND K)
02A0 CDFD           351   ldb rl5,#(KN LAND KN)
02A2 CD08           352   ldb rl5,#(KN LAND SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN LAND back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN LAND fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN LAND xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN LAND other)
             **** ERROR  110
02AC CD21           357   ldb rl5,#(KN LAND 33)
02AE CD10           358   ldb rl5,#(KN LAND 16)
02B0 CD20           359   ldb rl5,#(KN LAND 32)
02B2 CD00           360   ldb rl5,#(SIZEOF REC LAND 0)
02B4 CD00           361   ldb rl5,#(SIZEOF REC LAND 1)
02B6 CD00           362   ldb rl5,#(SIZEOF REC LAND 5)
02B8 CD08           363   ldb rl5,#(SIZEOF REC LAND -5)
02BA CD08           364   ldb rl5,#(SIZEOF REC LAND %7F)
02BC CD08           365   ldb rl5,#(SIZEOF REC LAND %FF)
02BE CD08           366   ldb rl5,#(SIZEOF REC LAND %7FFF)
02C0 CD08           367   ldb rl5,#(SIZEOF REC LAND %FFFF)
02C2 CD00           368   ldb rl5,#(SIZEOF REC LAND %8000)
02C4 CD08           369   ldb rl5,#(SIZEOF REC LAND %12345678)
02C6 CD08           370   ldb rl5,#(SIZEOF REC LAND %FFFFFFFF)
02C8 CD00           371   ldb rl5,#(SIZEOF REC LAND 'A')
02CA CD00           372   ldb rl5,#(SIZEOF REC LAND 'AB')
02CC CD00           373   ldb rl5,#(SIZEOF REC LAND K)
02CE CD08           374   ldb rl5,#(SIZEOF REC LAND KN)
02D0 CD08           375   ldb rl5,#(SIZEOF REC LAND SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC LAND back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC LAND fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC LAND xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC LAND other)
             **** ERROR  110
02DA CD00           380   ldb rl5,#(SIZEOF REC LAND 33)
02DC CD00           381   ldb rl5,#(SIZEOF REC LAND 16)
02DE CD00           382   ldb rl5,#(SIZEOF REC LAND 32)
02E0 CD00           383   ldb rl5,#(back LAND 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back LAND 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back LAND 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back LAND -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back LAND %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back LAND %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back LAND %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back LAND %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back LAND %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back LAND %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back LAND %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back LAND 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back LAND 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back LAND K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back LAND KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back LAND SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back LAND back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back LAND fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back LAND xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back LAND other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back LAND 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back LAND 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back LAND 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd LAND 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd LAND 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd LAND 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd LAND -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd LAND %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd LAND %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd LAND %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd LAND %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd LAND %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd LAND %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd LAND %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd LAND 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd LAND 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd LAND K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd LAND KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd LAND SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd LAND back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd LAND fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd LAND xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd LAND other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd LAND 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd LAND 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd LAND 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat LAND 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat LAND 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat LAND 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat LAND -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat LAND %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat LAND %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat LAND %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat LAND %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat LAND %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat LAND %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat LAND %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat LAND 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat LAND 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat LAND K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat LAND KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat LAND SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat LAND back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat LAND fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat LAND xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat LAND other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat LAND 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat LAND 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat LAND 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other LAND 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other LAND 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other LAND 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other LAND -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other LAND %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other LAND %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other LAND %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other LAND %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other LAND %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other LAND %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other LAND %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other LAND 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other LAND 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other LAND K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other LAND KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other LAND SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other LAND back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other LAND fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other LAND xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other LAND other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other LAND 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other LAND 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other LAND 32)
             **** ERROR  110
0398 CD00           475   ldb rl5,#(33 LAND 0)
039A CD01           476   ldb rl5,#(33 LAND 1)
039C CD01           477   ldb rl5,#(33 LAND 5)
039E CD21           478   ldb rl5,#(33 LAND -5)
03A0 CD21           479   ldb rl5,#(33 LAND %7F)
03A2 CD21           480   ldb rl5,#(33 LAND %FF)
03A4 CD21           481   ldb rl5,#(33 LAND %7FFF)
03A6 CD21           482   ldb rl5,#(33 LAND %FFFF)
03A8 CD00           483   ldb rl5,#(33 LAND %8000)
03AA CD20           484   ldb rl5,#(33 LAND %12345678)
03AC CD21           485   ldb rl5,#(33 LAND %FFFFFFFF)
03AE CD01           486   ldb rl5,#(33 LAND 'A')
03B0 CD00           487   ldb rl5,#(33 LAND 'AB')
03B2 CD01           488   ldb rl5,#(33 LAND K)
03B4 CD21           489   ldb rl5,#(33 LAND KN)
03B6 CD00           490   ldb rl5,#(33 LAND SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 LAND back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 LAND fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 LAND xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 LAND other)
             **** ERROR  110
03C0 CD21           495   ldb rl5,#(33 LAND 33)
03C2 CD00           496   ldb rl5,#(33 LAND 16)
03C4 CD20           497   ldb rl5,#(33 LAND 32)
03C6 CD00           498   ldb rl5,#(16 LAND 0)
03C8 CD00           499   ldb rl5,#(16 LAND 1)
03CA CD00           500   ldb rl5,#(16 LAND 5)
03CC CD10           501   ldb rl5,#(16 LAND -5)
03CE CD10           502   ldb rl5,#(16 LAND %7F)
03D0 CD10           503   ldb rl5,#(16 LAND %FF)
03D2 CD10           504   ldb rl5,#(16 LAND %7FFF)
03D4 CD10           505   ldb rl5,#(16 LAND %FFFF)
03D6 CD00           506   ldb rl5,#(16 LAND %8000)
03D8 CD10           507   ldb rl5,#(16 LAND %12345678)
03DA CD10           508   ldb rl5,#(16 LAND %FFFFFFFF)
03DC CD00           509   ldb rl5,#(16 LAND 'A')
03DE CD00           510   ldb rl5,#(16 LAND 'AB')
03E0 CD00           511   ldb rl5,#(16 LAND K)
03E2 CD10           512   ldb rl5,#(16 LAND KN)
03E4 CD00           513   ldb rl5,#(16 LAND SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 LAND back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 LAND fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 LAND xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 LAND other)
             **** ERROR  110
03EE CD00           518   ldb rl5,#(16 LAND 33)
03F0 CD10           519   ldb rl5,#(16 LAND 16)
03F2 CD00           520   ldb rl5,#(16 LAND 32)
03F4 CD00           521   ldb rl5,#(32 LAND 0)
03F6 CD00           522   ldb rl5,#(32 LAND 1)
03F8 CD00           523   ldb rl5,#(32 LAND 5)
03FA CD20           524   ldb rl5,#(32 LAND -5)
03FC CD20           525   ldb rl5,#(32 LAND %7F)
03FE CD20           526   ldb rl5,#(32 LAND %FF)
0400 CD20           527   ldb rl5,#(32 LAND %7FFF)
0402 CD20           528   ldb rl5,#(32 LAND %FFFF)
0404 CD00           529   ldb rl5,#(32 LAND %8000)
0406 CD20           530   ldb rl5,#(32 LAND %12345678)
0408 CD20           531   ldb rl5,#(32 LAND %FFFFFFFF)
040A CD00           532   ldb rl5,#(32 LAND 'A')
040C CD00           533   ldb rl5,#(32 LAND 'AB')
040E CD00           534   ldb rl5,#(32 LAND K)
0410 CD20           535   ldb rl5,#(32 LAND KN)
0412 CD00           536   ldb rl5,#(32 LAND SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 LAND back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 LAND fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 LAND xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 LAND other)
             **** ERROR  110
041C CD20           541   ldb rl5,#(32 LAND 33)
041E CD00           542   ldb rl5,#(32 LAND 16)
0420 CD20           543   ldb rl5,#(32 LAND 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 210 errors
Assembly complete
