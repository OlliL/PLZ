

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
0000 CD00            15   ldb rl5,#(0 MOD 0)
0002 CD00            16   ldb rl5,#(0 MOD 1)
0004 CD00            17   ldb rl5,#(0 MOD 5)
0006 CD00            18   ldb rl5,#(0 MOD -5)
0008 CD00            19   ldb rl5,#(0 MOD %7F)
000A CD00            20   ldb rl5,#(0 MOD %FF)
000C CD00            21   ldb rl5,#(0 MOD %7FFF)
000E CD00            22   ldb rl5,#(0 MOD %FFFF)
0010 CD00            23   ldb rl5,#(0 MOD %8000)
0012 CD00            24   ldb rl5,#(0 MOD %12345678)
0014 CD00            25   ldb rl5,#(0 MOD %FFFFFFFF)
0016 CD00            26   ldb rl5,#(0 MOD 'A')
0018 CD00            27   ldb rl5,#(0 MOD 'AB')
001A CD00            28   ldb rl5,#(0 MOD K)
001C CD00            29   ldb rl5,#(0 MOD KN)
001E CD00            30   ldb rl5,#(0 MOD SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 MOD back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 MOD fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 MOD xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 MOD other)
             **** ERROR  110
0028 CD00            35   ldb rl5,#(0 MOD 33)
002A CD00            36   ldb rl5,#(0 MOD 16)
002C CD00            37   ldb rl5,#(0 MOD 32)
002E CD00            38   ldb rl5,#(1 MOD 0)
0030 CD00            39   ldb rl5,#(1 MOD 1)
0032 CD01            40   ldb rl5,#(1 MOD 5)
0034 CD01            41   ldb rl5,#(1 MOD -5)
0036 CD01            42   ldb rl5,#(1 MOD %7F)
0038 CD01            43   ldb rl5,#(1 MOD %FF)
003A CD01            44   ldb rl5,#(1 MOD %7FFF)
003C CD01            45   ldb rl5,#(1 MOD %FFFF)
003E CD01            46   ldb rl5,#(1 MOD %8000)
0040 CD01            47   ldb rl5,#(1 MOD %12345678)
0042 CD01            48   ldb rl5,#(1 MOD %FFFFFFFF)
0044 CD01            49   ldb rl5,#(1 MOD 'A')
0046 CD01            50   ldb rl5,#(1 MOD 'AB')
0048 CD01            51   ldb rl5,#(1 MOD K)
004A CD01            52   ldb rl5,#(1 MOD KN)
004C CD01            53   ldb rl5,#(1 MOD SIZEOF REC)
004E CD00            54   ldb rl5,#(1 MOD back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 MOD fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 MOD xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 MOD other)
             **** ERROR  110
0056 CD01            58   ldb rl5,#(1 MOD 33)
0058 CD01            59   ldb rl5,#(1 MOD 16)
005A CD01            60   ldb rl5,#(1 MOD 32)
005C CD00            61   ldb rl5,#(5 MOD 0)
005E CD00            62   ldb rl5,#(5 MOD 1)
0060 CD00            63   ldb rl5,#(5 MOD 5)
0062 CD05            64   ldb rl5,#(5 MOD -5)
0064 CD05            65   ldb rl5,#(5 MOD %7F)
0066 CD05            66   ldb rl5,#(5 MOD %FF)
0068 CD05            67   ldb rl5,#(5 MOD %7FFF)
006A CD05            68   ldb rl5,#(5 MOD %FFFF)
006C CD05            69   ldb rl5,#(5 MOD %8000)
006E CD05            70   ldb rl5,#(5 MOD %12345678)
0070 CD05            71   ldb rl5,#(5 MOD %FFFFFFFF)
0072 CD05            72   ldb rl5,#(5 MOD 'A')
0074 CD05            73   ldb rl5,#(5 MOD 'AB')
0076 CD05            74   ldb rl5,#(5 MOD K)
0078 CD05            75   ldb rl5,#(5 MOD KN)
007A CD05            76   ldb rl5,#(5 MOD SIZEOF REC)
007C CD00            77   ldb rl5,#(5 MOD back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 MOD fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 MOD xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 MOD other)
             **** ERROR  110
0084 CD05            81   ldb rl5,#(5 MOD 33)
0086 CD05            82   ldb rl5,#(5 MOD 16)
0088 CD05            83   ldb rl5,#(5 MOD 32)
008A CD00            84   ldb rl5,#(-5 MOD 0)
008C CD00            85   ldb rl5,#(-5 MOD 1)
008E CD01            86   ldb rl5,#(-5 MOD 5)
0090 CD00            87   ldb rl5,#(-5 MOD -5)
0092 CD0B            88   ldb rl5,#(-5 MOD %7F)
0094 CDFB            89   ldb rl5,#(-5 MOD %FF)
0096 CDFE            90   ldb rl5,#(-5 MOD %7FFF)
             **** ERROR  120
0098 CDFB            91   ldb rl5,#(-5 MOD %FFFF)
009A CDFB            92   ldb rl5,#(-5 MOD %8000)
             **** ERROR  120
009C CD6B            93   ldb rl5,#(-5 MOD %12345678)
             **** ERROR  120
009E CDFB            94   ldb rl5,#(-5 MOD %FFFFFFFF)
00A0 CD38            95   ldb rl5,#(-5 MOD 'A')
00A2 CDB5            96   ldb rl5,#(-5 MOD 'AB')
             **** ERROR  120
00A4 CD06            97   ldb rl5,#(-5 MOD K)
00A6 CDFB            98   ldb rl5,#(-5 MOD KN)
00A8 CD03            99   ldb rl5,#(-5 MOD SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 MOD back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 MOD fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 MOD xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 MOD other)
             **** ERROR  110
00B2 CD20           104   ldb rl5,#(-5 MOD 33)
00B4 CD0B           105   ldb rl5,#(-5 MOD 16)
00B6 CD1B           106   ldb rl5,#(-5 MOD 32)
00B8 CD00           107   ldb rl5,#(%7F MOD 0)
00BA CD00           108   ldb rl5,#(%7F MOD 1)
00BC CD02           109   ldb rl5,#(%7F MOD 5)
00BE CD7F           110   ldb rl5,#(%7F MOD -5)
00C0 CD00           111   ldb rl5,#(%7F MOD %7F)
00C2 CD7F           112   ldb rl5,#(%7F MOD %FF)
00C4 CD7F           113   ldb rl5,#(%7F MOD %7FFF)
00C6 CD7F           114   ldb rl5,#(%7F MOD %FFFF)
00C8 CD7F           115   ldb rl5,#(%7F MOD %8000)
00CA CD7F           116   ldb rl5,#(%7F MOD %12345678)
00CC CD7F           117   ldb rl5,#(%7F MOD %FFFFFFFF)
00CE CD3E           118   ldb rl5,#(%7F MOD 'A')
00D0 CD7F           119   ldb rl5,#(%7F MOD 'AB')
00D2 CD01           120   ldb rl5,#(%7F MOD K)
00D4 CD7F           121   ldb rl5,#(%7F MOD KN)
00D6 CD07           122   ldb rl5,#(%7F MOD SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F MOD back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F MOD fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F MOD xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F MOD other)
             **** ERROR  110
00E0 CD1C           127   ldb rl5,#(%7F MOD 33)
00E2 CD0F           128   ldb rl5,#(%7F MOD 16)
00E4 CD1F           129   ldb rl5,#(%7F MOD 32)
00E6 CD00           130   ldb rl5,#(%FF MOD 0)
00E8 CD00           131   ldb rl5,#(%FF MOD 1)
00EA CD00           132   ldb rl5,#(%FF MOD 5)
00EC CDFF           133   ldb rl5,#(%FF MOD -5)
00EE CD01           134   ldb rl5,#(%FF MOD %7F)
00F0 CD00           135   ldb rl5,#(%FF MOD %FF)
00F2 CDFF           136   ldb rl5,#(%FF MOD %7FFF)
00F4 CDFF           137   ldb rl5,#(%FF MOD %FFFF)
00F6 CDFF           138   ldb rl5,#(%FF MOD %8000)
00F8 CDFF           139   ldb rl5,#(%FF MOD %12345678)
00FA CDFF           140   ldb rl5,#(%FF MOD %FFFFFFFF)
00FC CD3C           141   ldb rl5,#(%FF MOD 'A')
00FE CDFF           142   ldb rl5,#(%FF MOD 'AB')
0100 CD03           143   ldb rl5,#(%FF MOD K)
0102 CDFF           144   ldb rl5,#(%FF MOD KN)
0104 CD07           145   ldb rl5,#(%FF MOD SIZEOF REC)
0106 CD00           146   ldb rl5,#(%FF MOD back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF MOD fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF MOD xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF MOD other)
             **** ERROR  110
010E CD18           150   ldb rl5,#(%FF MOD 33)
0110 CD0F           151   ldb rl5,#(%FF MOD 16)
0112 CD1F           152   ldb rl5,#(%FF MOD 32)
0114 CD00           153   ldb rl5,#(%7FFF MOD 0)
0116 CD00           154   ldb rl5,#(%7FFF MOD 1)
0118 CD02           155   ldb rl5,#(%7FFF MOD 5)
011A CDFF           156   ldb rl5,#(%7FFF MOD -5)
             **** ERROR  120
011C CD01           157   ldb rl5,#(%7FFF MOD %7F)
011E CD7F           158   ldb rl5,#(%7FFF MOD %FF)
0120 CD00           159   ldb rl5,#(%7FFF MOD %7FFF)
0122 CDFF           160   ldb rl5,#(%7FFF MOD %FFFF)
             **** ERROR  120
0124 CDFF           161   ldb rl5,#(%7FFF MOD %8000)
             **** ERROR  120
0126 CDFF           162   ldb rl5,#(%7FFF MOD %12345678)
             **** ERROR  120
0128 CDFF           163   ldb rl5,#(%7FFF MOD %FFFFFFFF)
             **** ERROR  120
012A CD07           164   ldb rl5,#(%7FFF MOD 'A')
012C CDBD           165   ldb rl5,#(%7FFF MOD 'AB')
             **** ERROR  120
012E CD00           166   ldb rl5,#(%7FFF MOD K)
0130 CDFF           167   ldb rl5,#(%7FFF MOD KN)
             **** ERROR  120
0132 CD07           168   ldb rl5,#(%7FFF MOD SIZEOF REC)
0134 CD00           169   ldb rl5,#(%7FFF MOD back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF MOD fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF MOD xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF MOD other)
             **** ERROR  110
013C CD1F           173   ldb rl5,#(%7FFF MOD 33)
013E CD0F           174   ldb rl5,#(%7FFF MOD 16)
0140 CD1F           175   ldb rl5,#(%7FFF MOD 32)
0142 CD00           176   ldb rl5,#(%FFFF MOD 0)
0144 CD00           177   ldb rl5,#(%FFFF MOD 1)
0146 CD00           178   ldb rl5,#(%FFFF MOD 5)
0148 CDFF           179   ldb rl5,#(%FFFF MOD -5)
014A CD03           180   ldb rl5,#(%FFFF MOD %7F)
014C CD00           181   ldb rl5,#(%FFFF MOD %FF)
014E CD01           182   ldb rl5,#(%FFFF MOD %7FFF)
0150 CD00           183   ldb rl5,#(%FFFF MOD %FFFF)
0152 CDFF           184   ldb rl5,#(%FFFF MOD %8000)
             **** ERROR  120
0154 CDFF           185   ldb rl5,#(%FFFF MOD %12345678)
0156 CDFF           186   ldb rl5,#(%FFFF MOD %FFFFFFFF)
0158 CD0F           187   ldb rl5,#(%FFFF MOD 'A')
015A CD39           188   ldb rl5,#(%FFFF MOD 'AB')
             **** ERROR  120
015C CD01           189   ldb rl5,#(%FFFF MOD K)
015E CDFF           190   ldb rl5,#(%FFFF MOD KN)
0160 CD07           191   ldb rl5,#(%FFFF MOD SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF MOD back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF MOD fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF MOD xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF MOD other)
             **** ERROR  110
016A CD1E           196   ldb rl5,#(%FFFF MOD 33)
016C CD0F           197   ldb rl5,#(%FFFF MOD 16)
016E CD1F           198   ldb rl5,#(%FFFF MOD 32)
0170 CD00           199   ldb rl5,#(%8000 MOD 0)
0172 CD00           200   ldb rl5,#(%8000 MOD 1)
0174 CD03           201   ldb rl5,#(%8000 MOD 5)
0176 CD00           202   ldb rl5,#(%8000 MOD -5)
             **** ERROR  120
0178 CD02           203   ldb rl5,#(%8000 MOD %7F)
017A CD80           204   ldb rl5,#(%8000 MOD %FF)
017C CD01           205   ldb rl5,#(%8000 MOD %7FFF)
017E CD00           206   ldb rl5,#(%8000 MOD %FFFF)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(%8000 MOD %8000)
0182 CD00           208   ldb rl5,#(%8000 MOD %12345678)
             **** ERROR  120
0184 CD00           209   ldb rl5,#(%8000 MOD %FFFFFFFF)
             **** ERROR  120
0186 CD08           210   ldb rl5,#(%8000 MOD 'A')
0188 CDBE           211   ldb rl5,#(%8000 MOD 'AB')
             **** ERROR  120
018A CD01           212   ldb rl5,#(%8000 MOD K)
018C CD00           213   ldb rl5,#(%8000 MOD KN)
             **** ERROR  120
018E CD00           214   ldb rl5,#(%8000 MOD SIZEOF REC)
0190 CD00           215   ldb rl5,#(%8000 MOD back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 MOD fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 MOD xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 MOD other)
             **** ERROR  110
0198 CD20           219   ldb rl5,#(%8000 MOD 33)
019A CD00           220   ldb rl5,#(%8000 MOD 16)
019C CD00           221   ldb rl5,#(%8000 MOD 32)
019E CD00           222   ldb rl5,#(%12345678 MOD 0)
01A0 CD00           223   ldb rl5,#(%12345678 MOD 1)
01A2 CD01           224   ldb rl5,#(%12345678 MOD 5)
01A4 CD78           225   ldb rl5,#(%12345678 MOD -5)
             **** ERROR  120
01A6 CD09           226   ldb rl5,#(%12345678 MOD %7F)
01A8 CD15           227   ldb rl5,#(%12345678 MOD %FF)
01AA CDE0           228   ldb rl5,#(%12345678 MOD %7FFF)
             **** ERROR  120
01AC CDAC           229   ldb rl5,#(%12345678 MOD %FFFF)
             **** ERROR  120
01AE CD78           230   ldb rl5,#(%12345678 MOD %8000)
             **** ERROR  120
01B0 CD00           231   ldb rl5,#(%12345678 MOD %12345678)
01B2 CD78           232   ldb rl5,#(%12345678 MOD %FFFFFFFF)
             **** ERROR  120
01B4 CD29           233   ldb rl5,#(%12345678 MOD 'A')
01B6 CD24           234   ldb rl5,#(%12345678 MOD 'AB')
             **** ERROR  120
01B8 CD05           235   ldb rl5,#(%12345678 MOD K)
01BA CD78           236   ldb rl5,#(%12345678 MOD KN)
             **** ERROR  120
01BC CD00           237   ldb rl5,#(%12345678 MOD SIZEOF REC)
01BE CD00           238   ldb rl5,#(%12345678 MOD back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 MOD fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 MOD xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 MOD other)
             **** ERROR  110
01C6 CD0C           242   ldb rl5,#(%12345678 MOD 33)
01C8 CD08           243   ldb rl5,#(%12345678 MOD 16)
01CA CD18           244   ldb rl5,#(%12345678 MOD 32)
01CC CD00           245   ldb rl5,#(%FFFFFFFF MOD 0)
01CE CD00           246   ldb rl5,#(%FFFFFFFF MOD 1)
01D0 CD00           247   ldb rl5,#(%FFFFFFFF MOD 5)
01D2 CD04           248   ldb rl5,#(%FFFFFFFF MOD -5)
01D4 CD0F           249   ldb rl5,#(%FFFFFFFF MOD %7F)
01D6 CD00           250   ldb rl5,#(%FFFFFFFF MOD %FF)
01D8 CD03           251   ldb rl5,#(%FFFFFFFF MOD %7FFF)
01DA CD00           252   ldb rl5,#(%FFFFFFFF MOD %FFFF)
01DC CDFF           253   ldb rl5,#(%FFFFFFFF MOD %8000)
             **** ERROR  120
01DE CD6F           254   ldb rl5,#(%FFFFFFFF MOD %12345678)
             **** ERROR  120
01E0 CD00           255   ldb rl5,#(%FFFFFFFF MOD %FFFFFFFF)
01E2 CD3C           256   ldb rl5,#(%FFFFFFFF MOD 'A')
01E4 CDB9           257   ldb rl5,#(%FFFFFFFF MOD 'AB')
             **** ERROR  120
01E6 CD03           258   ldb rl5,#(%FFFFFFFF MOD K)
01E8 CD02           259   ldb rl5,#(%FFFFFFFF MOD KN)
01EA CD07           260   ldb rl5,#(%FFFFFFFF MOD SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF MOD back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF MOD fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF MOD xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF MOD other)
             **** ERROR  110
01F4 CD03           265   ldb rl5,#(%FFFFFFFF MOD 33)
01F6 CD0F           266   ldb rl5,#(%FFFFFFFF MOD 16)
01F8 CD1F           267   ldb rl5,#(%FFFFFFFF MOD 32)
01FA CD00           268   ldb rl5,#('A' MOD 0)
01FC CD00           269   ldb rl5,#('A' MOD 1)
01FE CD00           270   ldb rl5,#('A' MOD 5)
0200 CD41           271   ldb rl5,#('A' MOD -5)
0202 CD41           272   ldb rl5,#('A' MOD %7F)
0204 CD41           273   ldb rl5,#('A' MOD %FF)
0206 CD41           274   ldb rl5,#('A' MOD %7FFF)
0208 CD41           275   ldb rl5,#('A' MOD %FFFF)
020A CD41           276   ldb rl5,#('A' MOD %8000)
020C CD41           277   ldb rl5,#('A' MOD %12345678)
020E CD41           278   ldb rl5,#('A' MOD %FFFFFFFF)
0210 CD00           279   ldb rl5,#('A' MOD 'A')
0212 CD41           280   ldb rl5,#('A' MOD 'AB')
0214 CD02           281   ldb rl5,#('A' MOD K)
0216 CD41           282   ldb rl5,#('A' MOD KN)
0218 CD01           283   ldb rl5,#('A' MOD SIZEOF REC)
021A CD00           284   ldb rl5,#('A' MOD back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' MOD fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' MOD xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' MOD other)
             **** ERROR  110
0222 CD20           288   ldb rl5,#('A' MOD 33)
0224 CD01           289   ldb rl5,#('A' MOD 16)
0226 CD01           290   ldb rl5,#('A' MOD 32)
0228 CD00           291   ldb rl5,#('AB' MOD 0)
022A CD00           292   ldb rl5,#('AB' MOD 1)
022C CD01           293   ldb rl5,#('AB' MOD 5)
022E CD42           294   ldb rl5,#('AB' MOD -5)
             **** ERROR  120
0230 CD45           295   ldb rl5,#('AB' MOD %7F)
0232 CD83           296   ldb rl5,#('AB' MOD %FF)
0234 CD42           297   ldb rl5,#('AB' MOD %7FFF)
             **** ERROR  120
0236 CD42           298   ldb rl5,#('AB' MOD %FFFF)
             **** ERROR  120
0238 CD42           299   ldb rl5,#('AB' MOD %8000)
             **** ERROR  120
023A CD42           300   ldb rl5,#('AB' MOD %12345678)
             **** ERROR  120
023C CD42           301   ldb rl5,#('AB' MOD %FFFFFFFF)
             **** ERROR  120
023E CD01           302   ldb rl5,#('AB' MOD 'A')
0240 CD00           303   ldb rl5,#('AB' MOD 'AB')
0242 CD04           304   ldb rl5,#('AB' MOD K)
0244 CD42           305   ldb rl5,#('AB' MOD KN)
             **** ERROR  120
0246 CD02           306   ldb rl5,#('AB' MOD SIZEOF REC)
0248 CD00           307   ldb rl5,#('AB' MOD back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' MOD fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' MOD xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' MOD other)
             **** ERROR  110
0250 CD08           311   ldb rl5,#('AB' MOD 33)
0252 CD02           312   ldb rl5,#('AB' MOD 16)
0254 CD02           313   ldb rl5,#('AB' MOD 32)
0256 CD00           314   ldb rl5,#(K MOD 0)
0258 CD00           315   ldb rl5,#(K MOD 1)
025A CD02           316   ldb rl5,#(K MOD 5)
025C CD07           317   ldb rl5,#(K MOD -5)
025E CD07           318   ldb rl5,#(K MOD %7F)
0260 CD07           319   ldb rl5,#(K MOD %FF)
0262 CD07           320   ldb rl5,#(K MOD %7FFF)
0264 CD07           321   ldb rl5,#(K MOD %FFFF)
0266 CD07           322   ldb rl5,#(K MOD %8000)
0268 CD07           323   ldb rl5,#(K MOD %12345678)
026A CD07           324   ldb rl5,#(K MOD %FFFFFFFF)
026C CD07           325   ldb rl5,#(K MOD 'A')
026E CD07           326   ldb rl5,#(K MOD 'AB')
0270 CD00           327   ldb rl5,#(K MOD K)
0272 CD07           328   ldb rl5,#(K MOD KN)
0274 CD07           329   ldb rl5,#(K MOD SIZEOF REC)
0276 CD00           330   ldb rl5,#(K MOD back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K MOD fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K MOD xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K MOD other)
             **** ERROR  110
027E CD07           334   ldb rl5,#(K MOD 33)
0280 CD07           335   ldb rl5,#(K MOD 16)
0282 CD07           336   ldb rl5,#(K MOD 32)
0284 CD00           337   ldb rl5,#(KN MOD 0)
0286 CD00           338   ldb rl5,#(KN MOD 1)
0288 CD03           339   ldb rl5,#(KN MOD 5)
028A CD02           340   ldb rl5,#(KN MOD -5)
028C CD0D           341   ldb rl5,#(KN MOD %7F)
028E CDFD           342   ldb rl5,#(KN MOD %FF)
0290 CD01           343   ldb rl5,#(KN MOD %7FFF)
0292 CDFD           344   ldb rl5,#(KN MOD %FFFF)
0294 CDFD           345   ldb rl5,#(KN MOD %8000)
             **** ERROR  120
0296 CD6D           346   ldb rl5,#(KN MOD %12345678)
             **** ERROR  120
0298 CDFD           347   ldb rl5,#(KN MOD %FFFFFFFF)
029A CD3A           348   ldb rl5,#(KN MOD 'A')
029C CDB7           349   ldb rl5,#(KN MOD 'AB')
             **** ERROR  120
029E CD01           350   ldb rl5,#(KN MOD K)
02A0 CD00           351   ldb rl5,#(KN MOD KN)
02A2 CD05           352   ldb rl5,#(KN MOD SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN MOD back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN MOD fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN MOD xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN MOD other)
             **** ERROR  110
02AC CD01           357   ldb rl5,#(KN MOD 33)
02AE CD0D           358   ldb rl5,#(KN MOD 16)
02B0 CD1D           359   ldb rl5,#(KN MOD 32)
02B2 CD00           360   ldb rl5,#(SIZEOF REC MOD 0)
02B4 CD00           361   ldb rl5,#(SIZEOF REC MOD 1)
02B6 CD03           362   ldb rl5,#(SIZEOF REC MOD 5)
02B8 CD08           363   ldb rl5,#(SIZEOF REC MOD -5)
02BA CD08           364   ldb rl5,#(SIZEOF REC MOD %7F)
02BC CD08           365   ldb rl5,#(SIZEOF REC MOD %FF)
02BE CD08           366   ldb rl5,#(SIZEOF REC MOD %7FFF)
02C0 CD08           367   ldb rl5,#(SIZEOF REC MOD %FFFF)
02C2 CD08           368   ldb rl5,#(SIZEOF REC MOD %8000)
02C4 CD08           369   ldb rl5,#(SIZEOF REC MOD %12345678)
02C6 CD08           370   ldb rl5,#(SIZEOF REC MOD %FFFFFFFF)
02C8 CD08           371   ldb rl5,#(SIZEOF REC MOD 'A')
02CA CD08           372   ldb rl5,#(SIZEOF REC MOD 'AB')
02CC CD01           373   ldb rl5,#(SIZEOF REC MOD K)
02CE CD08           374   ldb rl5,#(SIZEOF REC MOD KN)
02D0 CD00           375   ldb rl5,#(SIZEOF REC MOD SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC MOD back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC MOD fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC MOD xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC MOD other)
             **** ERROR  110
02DA CD08           380   ldb rl5,#(SIZEOF REC MOD 33)
02DC CD08           381   ldb rl5,#(SIZEOF REC MOD 16)
02DE CD08           382   ldb rl5,#(SIZEOF REC MOD 32)
02E0 CD00           383   ldb rl5,#(back MOD 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back MOD 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back MOD 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back MOD -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back MOD %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back MOD %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back MOD %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back MOD %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back MOD %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back MOD %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back MOD %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back MOD 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back MOD 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back MOD K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back MOD KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back MOD SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back MOD back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back MOD fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back MOD xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back MOD other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back MOD 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back MOD 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back MOD 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd MOD 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd MOD 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd MOD 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd MOD -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd MOD %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd MOD %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd MOD %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd MOD %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd MOD %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd MOD %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd MOD %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd MOD 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd MOD 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd MOD K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd MOD KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd MOD SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd MOD back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd MOD fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd MOD xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd MOD other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd MOD 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd MOD 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd MOD 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat MOD 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat MOD 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat MOD 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat MOD -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat MOD %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat MOD %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat MOD %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat MOD %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat MOD %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat MOD %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat MOD %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat MOD 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat MOD 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat MOD K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat MOD KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat MOD SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat MOD back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat MOD fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat MOD xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat MOD other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat MOD 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat MOD 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat MOD 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other MOD 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other MOD 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other MOD 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other MOD -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other MOD %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other MOD %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other MOD %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other MOD %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other MOD %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other MOD %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other MOD %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other MOD 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other MOD 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other MOD K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other MOD KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other MOD SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other MOD back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other MOD fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other MOD xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other MOD other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other MOD 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other MOD 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other MOD 32)
             **** ERROR  110
0398 CD00           475   ldb rl5,#(33 MOD 0)
039A CD00           476   ldb rl5,#(33 MOD 1)
039C CD03           477   ldb rl5,#(33 MOD 5)
039E CD21           478   ldb rl5,#(33 MOD -5)
03A0 CD21           479   ldb rl5,#(33 MOD %7F)
03A2 CD21           480   ldb rl5,#(33 MOD %FF)
03A4 CD21           481   ldb rl5,#(33 MOD %7FFF)
03A6 CD21           482   ldb rl5,#(33 MOD %FFFF)
03A8 CD21           483   ldb rl5,#(33 MOD %8000)
03AA CD21           484   ldb rl5,#(33 MOD %12345678)
03AC CD21           485   ldb rl5,#(33 MOD %FFFFFFFF)
03AE CD21           486   ldb rl5,#(33 MOD 'A')
03B0 CD21           487   ldb rl5,#(33 MOD 'AB')
03B2 CD05           488   ldb rl5,#(33 MOD K)
03B4 CD21           489   ldb rl5,#(33 MOD KN)
03B6 CD01           490   ldb rl5,#(33 MOD SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 MOD back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 MOD fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 MOD xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 MOD other)
             **** ERROR  110
03C0 CD00           495   ldb rl5,#(33 MOD 33)
03C2 CD01           496   ldb rl5,#(33 MOD 16)
03C4 CD01           497   ldb rl5,#(33 MOD 32)
03C6 CD00           498   ldb rl5,#(16 MOD 0)
03C8 CD00           499   ldb rl5,#(16 MOD 1)
03CA CD01           500   ldb rl5,#(16 MOD 5)
03CC CD10           501   ldb rl5,#(16 MOD -5)
03CE CD10           502   ldb rl5,#(16 MOD %7F)
03D0 CD10           503   ldb rl5,#(16 MOD %FF)
03D2 CD10           504   ldb rl5,#(16 MOD %7FFF)
03D4 CD10           505   ldb rl5,#(16 MOD %FFFF)
03D6 CD10           506   ldb rl5,#(16 MOD %8000)
03D8 CD10           507   ldb rl5,#(16 MOD %12345678)
03DA CD10           508   ldb rl5,#(16 MOD %FFFFFFFF)
03DC CD10           509   ldb rl5,#(16 MOD 'A')
03DE CD10           510   ldb rl5,#(16 MOD 'AB')
03E0 CD02           511   ldb rl5,#(16 MOD K)
03E2 CD10           512   ldb rl5,#(16 MOD KN)
03E4 CD00           513   ldb rl5,#(16 MOD SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 MOD back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 MOD fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 MOD xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 MOD other)
             **** ERROR  110
03EE CD10           518   ldb rl5,#(16 MOD 33)
03F0 CD00           519   ldb rl5,#(16 MOD 16)
03F2 CD10           520   ldb rl5,#(16 MOD 32)
03F4 CD00           521   ldb rl5,#(32 MOD 0)
03F6 CD00           522   ldb rl5,#(32 MOD 1)
03F8 CD02           523   ldb rl5,#(32 MOD 5)
03FA CD20           524   ldb rl5,#(32 MOD -5)
03FC CD20           525   ldb rl5,#(32 MOD %7F)
03FE CD20           526   ldb rl5,#(32 MOD %FF)
0400 CD20           527   ldb rl5,#(32 MOD %7FFF)
0402 CD20           528   ldb rl5,#(32 MOD %FFFF)
0404 CD20           529   ldb rl5,#(32 MOD %8000)
0406 CD20           530   ldb rl5,#(32 MOD %12345678)
0408 CD20           531   ldb rl5,#(32 MOD %FFFFFFFF)
040A CD20           532   ldb rl5,#(32 MOD 'A')
040C CD20           533   ldb rl5,#(32 MOD 'AB')
040E CD04           534   ldb rl5,#(32 MOD K)
0410 CD20           535   ldb rl5,#(32 MOD KN)
0412 CD00           536   ldb rl5,#(32 MOD SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 MOD back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 MOD fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 MOD xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 MOD other)
             **** ERROR  110
041C CD20           541   ldb rl5,#(32 MOD 33)
041E CD00           542   ldb rl5,#(32 MOD 16)
0420 CD00           543   ldb rl5,#(32 MOD 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 207 errors
Assembly complete
