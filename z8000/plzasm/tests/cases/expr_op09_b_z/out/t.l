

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
0000 CD00            15   ldb rl5,#(0 LXOR 0)
0002 CD01            16   ldb rl5,#(0 LXOR 1)
0004 CD05            17   ldb rl5,#(0 LXOR 5)
0006 CDFB            18   ldb rl5,#(0 LXOR -5)
0008 CD7F            19   ldb rl5,#(0 LXOR %7F)
000A CDFF            20   ldb rl5,#(0 LXOR %FF)
000C CDFF            21   ldb rl5,#(0 LXOR %7FFF)
             **** ERROR  120
000E CDFF            22   ldb rl5,#(0 LXOR %FFFF)
0010 CD00            23   ldb rl5,#(0 LXOR %8000)
             **** ERROR  120
0012 CD78            24   ldb rl5,#(0 LXOR %12345678)
             **** ERROR  120
0014 CDFF            25   ldb rl5,#(0 LXOR %FFFFFFFF)
0016 CD41            26   ldb rl5,#(0 LXOR 'A')
0018 CD42            27   ldb rl5,#(0 LXOR 'AB')
             **** ERROR  120
001A CD07            28   ldb rl5,#(0 LXOR K)
001C CDFD            29   ldb rl5,#(0 LXOR KN)
001E CD08            30   ldb rl5,#(0 LXOR SIZEOF REC)
0020 CD00            31   ldb rl5,#(0 LXOR back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(0 LXOR fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(0 LXOR xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(0 LXOR other)
             **** ERROR  110
0028 CD21            35   ldb rl5,#(0 LXOR 33)
002A CD10            36   ldb rl5,#(0 LXOR 16)
002C CD20            37   ldb rl5,#(0 LXOR 32)
002E CD01            38   ldb rl5,#(1 LXOR 0)
0030 CD00            39   ldb rl5,#(1 LXOR 1)
0032 CD04            40   ldb rl5,#(1 LXOR 5)
0034 CDFA            41   ldb rl5,#(1 LXOR -5)
0036 CD7E            42   ldb rl5,#(1 LXOR %7F)
0038 CDFE            43   ldb rl5,#(1 LXOR %FF)
003A CDFE            44   ldb rl5,#(1 LXOR %7FFF)
             **** ERROR  120
003C CDFE            45   ldb rl5,#(1 LXOR %FFFF)
003E CD01            46   ldb rl5,#(1 LXOR %8000)
             **** ERROR  120
0040 CD79            47   ldb rl5,#(1 LXOR %12345678)
             **** ERROR  120
0042 CDFE            48   ldb rl5,#(1 LXOR %FFFFFFFF)
0044 CD40            49   ldb rl5,#(1 LXOR 'A')
0046 CD43            50   ldb rl5,#(1 LXOR 'AB')
             **** ERROR  120
0048 CD06            51   ldb rl5,#(1 LXOR K)
004A CDFC            52   ldb rl5,#(1 LXOR KN)
004C CD09            53   ldb rl5,#(1 LXOR SIZEOF REC)
004E CD00            54   ldb rl5,#(1 LXOR back)
             **** ERROR  110
0050 CD00            55   ldb rl5,#(1 LXOR fwd)
             **** ERROR  110
0052 CD00            56   ldb rl5,#(1 LXOR xdat)
             **** ERROR  110
0054 CD00            57   ldb rl5,#(1 LXOR other)
             **** ERROR  110
0056 CD20            58   ldb rl5,#(1 LXOR 33)
0058 CD11            59   ldb rl5,#(1 LXOR 16)
005A CD21            60   ldb rl5,#(1 LXOR 32)
005C CD05            61   ldb rl5,#(5 LXOR 0)
005E CD04            62   ldb rl5,#(5 LXOR 1)
0060 CD00            63   ldb rl5,#(5 LXOR 5)
0062 CDFE            64   ldb rl5,#(5 LXOR -5)
0064 CD7A            65   ldb rl5,#(5 LXOR %7F)
0066 CDFA            66   ldb rl5,#(5 LXOR %FF)
0068 CDFA            67   ldb rl5,#(5 LXOR %7FFF)
             **** ERROR  120
006A CDFA            68   ldb rl5,#(5 LXOR %FFFF)
006C CD05            69   ldb rl5,#(5 LXOR %8000)
             **** ERROR  120
006E CD7D            70   ldb rl5,#(5 LXOR %12345678)
             **** ERROR  120
0070 CDFA            71   ldb rl5,#(5 LXOR %FFFFFFFF)
0072 CD44            72   ldb rl5,#(5 LXOR 'A')
0074 CD47            73   ldb rl5,#(5 LXOR 'AB')
             **** ERROR  120
0076 CD02            74   ldb rl5,#(5 LXOR K)
0078 CDF8            75   ldb rl5,#(5 LXOR KN)
007A CD0D            76   ldb rl5,#(5 LXOR SIZEOF REC)
007C CD00            77   ldb rl5,#(5 LXOR back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(5 LXOR fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(5 LXOR xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(5 LXOR other)
             **** ERROR  110
0084 CD24            81   ldb rl5,#(5 LXOR 33)
0086 CD15            82   ldb rl5,#(5 LXOR 16)
0088 CD25            83   ldb rl5,#(5 LXOR 32)
008A CDFB            84   ldb rl5,#(-5 LXOR 0)
008C CDFA            85   ldb rl5,#(-5 LXOR 1)
008E CDFE            86   ldb rl5,#(-5 LXOR 5)
0090 CD00            87   ldb rl5,#(-5 LXOR -5)
0092 CD84            88   ldb rl5,#(-5 LXOR %7F)
0094 CD04            89   ldb rl5,#(-5 LXOR %FF)
0096 CD04            90   ldb rl5,#(-5 LXOR %7FFF)
             **** ERROR  120
0098 CD04            91   ldb rl5,#(-5 LXOR %FFFF)
009A CDFB            92   ldb rl5,#(-5 LXOR %8000)
             **** ERROR  120
009C CD83            93   ldb rl5,#(-5 LXOR %12345678)
             **** ERROR  120
009E CD04            94   ldb rl5,#(-5 LXOR %FFFFFFFF)
00A0 CDBA            95   ldb rl5,#(-5 LXOR 'A')
00A2 CDB9            96   ldb rl5,#(-5 LXOR 'AB')
             **** ERROR  120
00A4 CDFC            97   ldb rl5,#(-5 LXOR K)
00A6 CD06            98   ldb rl5,#(-5 LXOR KN)
00A8 CDF3            99   ldb rl5,#(-5 LXOR SIZEOF REC)
00AA CD00           100   ldb rl5,#(-5 LXOR back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(-5 LXOR fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(-5 LXOR xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(-5 LXOR other)
             **** ERROR  110
00B2 CDDA           104   ldb rl5,#(-5 LXOR 33)
00B4 CDEB           105   ldb rl5,#(-5 LXOR 16)
00B6 CDDB           106   ldb rl5,#(-5 LXOR 32)
00B8 CD7F           107   ldb rl5,#(%7F LXOR 0)
00BA CD7E           108   ldb rl5,#(%7F LXOR 1)
00BC CD7A           109   ldb rl5,#(%7F LXOR 5)
00BE CD84           110   ldb rl5,#(%7F LXOR -5)
00C0 CD00           111   ldb rl5,#(%7F LXOR %7F)
00C2 CD80           112   ldb rl5,#(%7F LXOR %FF)
00C4 CD80           113   ldb rl5,#(%7F LXOR %7FFF)
             **** ERROR  120
00C6 CD80           114   ldb rl5,#(%7F LXOR %FFFF)
00C8 CD7F           115   ldb rl5,#(%7F LXOR %8000)
             **** ERROR  120
00CA CD07           116   ldb rl5,#(%7F LXOR %12345678)
             **** ERROR  120
00CC CD80           117   ldb rl5,#(%7F LXOR %FFFFFFFF)
00CE CD3E           118   ldb rl5,#(%7F LXOR 'A')
00D0 CD3D           119   ldb rl5,#(%7F LXOR 'AB')
             **** ERROR  120
00D2 CD78           120   ldb rl5,#(%7F LXOR K)
00D4 CD82           121   ldb rl5,#(%7F LXOR KN)
00D6 CD77           122   ldb rl5,#(%7F LXOR SIZEOF REC)
00D8 CD00           123   ldb rl5,#(%7F LXOR back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(%7F LXOR fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(%7F LXOR xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(%7F LXOR other)
             **** ERROR  110
00E0 CD5E           127   ldb rl5,#(%7F LXOR 33)
00E2 CD6F           128   ldb rl5,#(%7F LXOR 16)
00E4 CD5F           129   ldb rl5,#(%7F LXOR 32)
00E6 CDFF           130   ldb rl5,#(%FF LXOR 0)
00E8 CDFE           131   ldb rl5,#(%FF LXOR 1)
00EA CDFA           132   ldb rl5,#(%FF LXOR 5)
00EC CD04           133   ldb rl5,#(%FF LXOR -5)
00EE CD80           134   ldb rl5,#(%FF LXOR %7F)
00F0 CD00           135   ldb rl5,#(%FF LXOR %FF)
00F2 CD00           136   ldb rl5,#(%FF LXOR %7FFF)
             **** ERROR  120
00F4 CD00           137   ldb rl5,#(%FF LXOR %FFFF)
00F6 CDFF           138   ldb rl5,#(%FF LXOR %8000)
             **** ERROR  120
00F8 CD87           139   ldb rl5,#(%FF LXOR %12345678)
             **** ERROR  120
00FA CD00           140   ldb rl5,#(%FF LXOR %FFFFFFFF)
00FC CDBE           141   ldb rl5,#(%FF LXOR 'A')
00FE CDBD           142   ldb rl5,#(%FF LXOR 'AB')
             **** ERROR  120
0100 CDF8           143   ldb rl5,#(%FF LXOR K)
0102 CD02           144   ldb rl5,#(%FF LXOR KN)
0104 CDF7           145   ldb rl5,#(%FF LXOR SIZEOF REC)
0106 CD00           146   ldb rl5,#(%FF LXOR back)
             **** ERROR  110
0108 CD00           147   ldb rl5,#(%FF LXOR fwd)
             **** ERROR  110
010A CD00           148   ldb rl5,#(%FF LXOR xdat)
             **** ERROR  110
010C CD00           149   ldb rl5,#(%FF LXOR other)
             **** ERROR  110
010E CDDE           150   ldb rl5,#(%FF LXOR 33)
0110 CDEF           151   ldb rl5,#(%FF LXOR 16)
0112 CDDF           152   ldb rl5,#(%FF LXOR 32)
0114 CDFF           153   ldb rl5,#(%7FFF LXOR 0)
             **** ERROR  120
0116 CDFE           154   ldb rl5,#(%7FFF LXOR 1)
             **** ERROR  120
0118 CDFA           155   ldb rl5,#(%7FFF LXOR 5)
             **** ERROR  120
011A CD04           156   ldb rl5,#(%7FFF LXOR -5)
             **** ERROR  120
011C CD80           157   ldb rl5,#(%7FFF LXOR %7F)
             **** ERROR  120
011E CD00           158   ldb rl5,#(%7FFF LXOR %FF)
             **** ERROR  120
0120 CD00           159   ldb rl5,#(%7FFF LXOR %7FFF)
0122 CD00           160   ldb rl5,#(%7FFF LXOR %FFFF)
             **** ERROR  120
0124 CDFF           161   ldb rl5,#(%7FFF LXOR %8000)
0126 CD87           162   ldb rl5,#(%7FFF LXOR %12345678)
             **** ERROR  120
0128 CD00           163   ldb rl5,#(%7FFF LXOR %FFFFFFFF)
             **** ERROR  120
012A CDBE           164   ldb rl5,#(%7FFF LXOR 'A')
             **** ERROR  120
012C CDBD           165   ldb rl5,#(%7FFF LXOR 'AB')
             **** ERROR  120
012E CDF8           166   ldb rl5,#(%7FFF LXOR K)
             **** ERROR  120
0130 CD02           167   ldb rl5,#(%7FFF LXOR KN)
             **** ERROR  120
0132 CDF7           168   ldb rl5,#(%7FFF LXOR SIZEOF REC)
             **** ERROR  120
0134 CD00           169   ldb rl5,#(%7FFF LXOR back)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(%7FFF LXOR fwd)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(%7FFF LXOR xdat)
             **** ERROR  110
013A CD00           172   ldb rl5,#(%7FFF LXOR other)
             **** ERROR  110
013C CDDE           173   ldb rl5,#(%7FFF LXOR 33)
             **** ERROR  120
013E CDEF           174   ldb rl5,#(%7FFF LXOR 16)
             **** ERROR  120
0140 CDDF           175   ldb rl5,#(%7FFF LXOR 32)
             **** ERROR  120
0142 CDFF           176   ldb rl5,#(%FFFF LXOR 0)
0144 CDFE           177   ldb rl5,#(%FFFF LXOR 1)
0146 CDFA           178   ldb rl5,#(%FFFF LXOR 5)
0148 CD04           179   ldb rl5,#(%FFFF LXOR -5)
014A CD80           180   ldb rl5,#(%FFFF LXOR %7F)
014C CD00           181   ldb rl5,#(%FFFF LXOR %FF)
014E CD00           182   ldb rl5,#(%FFFF LXOR %7FFF)
             **** ERROR  120
0150 CD00           183   ldb rl5,#(%FFFF LXOR %FFFF)
0152 CDFF           184   ldb rl5,#(%FFFF LXOR %8000)
             **** ERROR  120
0154 CD87           185   ldb rl5,#(%FFFF LXOR %12345678)
             **** ERROR  120
0156 CD00           186   ldb rl5,#(%FFFF LXOR %FFFFFFFF)
0158 CDBE           187   ldb rl5,#(%FFFF LXOR 'A')
015A CDBD           188   ldb rl5,#(%FFFF LXOR 'AB')
             **** ERROR  120
015C CDF8           189   ldb rl5,#(%FFFF LXOR K)
015E CD02           190   ldb rl5,#(%FFFF LXOR KN)
0160 CDF7           191   ldb rl5,#(%FFFF LXOR SIZEOF REC)
0162 CD00           192   ldb rl5,#(%FFFF LXOR back)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(%FFFF LXOR fwd)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(%FFFF LXOR xdat)
             **** ERROR  110
0168 CD00           195   ldb rl5,#(%FFFF LXOR other)
             **** ERROR  110
016A CDDE           196   ldb rl5,#(%FFFF LXOR 33)
016C CDEF           197   ldb rl5,#(%FFFF LXOR 16)
016E CDDF           198   ldb rl5,#(%FFFF LXOR 32)
0170 CD00           199   ldb rl5,#(%8000 LXOR 0)
             **** ERROR  120
0172 CD01           200   ldb rl5,#(%8000 LXOR 1)
             **** ERROR  120
0174 CD05           201   ldb rl5,#(%8000 LXOR 5)
             **** ERROR  120
0176 CDFB           202   ldb rl5,#(%8000 LXOR -5)
             **** ERROR  120
0178 CD7F           203   ldb rl5,#(%8000 LXOR %7F)
             **** ERROR  120
017A CDFF           204   ldb rl5,#(%8000 LXOR %FF)
             **** ERROR  120
017C CDFF           205   ldb rl5,#(%8000 LXOR %7FFF)
017E CDFF           206   ldb rl5,#(%8000 LXOR %FFFF)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(%8000 LXOR %8000)
0182 CD78           208   ldb rl5,#(%8000 LXOR %12345678)
             **** ERROR  120
0184 CDFF           209   ldb rl5,#(%8000 LXOR %FFFFFFFF)
             **** ERROR  120
0186 CD41           210   ldb rl5,#(%8000 LXOR 'A')
             **** ERROR  120
0188 CD42           211   ldb rl5,#(%8000 LXOR 'AB')
             **** ERROR  120
018A CD07           212   ldb rl5,#(%8000 LXOR K)
             **** ERROR  120
018C CDFD           213   ldb rl5,#(%8000 LXOR KN)
             **** ERROR  120
018E CD08           214   ldb rl5,#(%8000 LXOR SIZEOF REC)
             **** ERROR  120
0190 CD00           215   ldb rl5,#(%8000 LXOR back)
             **** ERROR  110
0192 CD00           216   ldb rl5,#(%8000 LXOR fwd)
             **** ERROR  110
0194 CD00           217   ldb rl5,#(%8000 LXOR xdat)
             **** ERROR  110
0196 CD00           218   ldb rl5,#(%8000 LXOR other)
             **** ERROR  110
0198 CD21           219   ldb rl5,#(%8000 LXOR 33)
             **** ERROR  120
019A CD10           220   ldb rl5,#(%8000 LXOR 16)
             **** ERROR  120
019C CD20           221   ldb rl5,#(%8000 LXOR 32)
             **** ERROR  120
019E CD78           222   ldb rl5,#(%12345678 LXOR 0)
             **** ERROR  120
01A0 CD79           223   ldb rl5,#(%12345678 LXOR 1)
             **** ERROR  120
01A2 CD7D           224   ldb rl5,#(%12345678 LXOR 5)
             **** ERROR  120
01A4 CD83           225   ldb rl5,#(%12345678 LXOR -5)
             **** ERROR  120
01A6 CD07           226   ldb rl5,#(%12345678 LXOR %7F)
             **** ERROR  120
01A8 CD87           227   ldb rl5,#(%12345678 LXOR %FF)
             **** ERROR  120
01AA CD87           228   ldb rl5,#(%12345678 LXOR %7FFF)
             **** ERROR  120
01AC CD87           229   ldb rl5,#(%12345678 LXOR %FFFF)
             **** ERROR  120
01AE CD78           230   ldb rl5,#(%12345678 LXOR %8000)
             **** ERROR  120
01B0 CD00           231   ldb rl5,#(%12345678 LXOR %12345678)
01B2 CD87           232   ldb rl5,#(%12345678 LXOR %FFFFFFFF)
             **** ERROR  120
01B4 CD39           233   ldb rl5,#(%12345678 LXOR 'A')
             **** ERROR  120
01B6 CD3A           234   ldb rl5,#(%12345678 LXOR 'AB')
             **** ERROR  120
01B8 CD7F           235   ldb rl5,#(%12345678 LXOR K)
             **** ERROR  120
01BA CD85           236   ldb rl5,#(%12345678 LXOR KN)
             **** ERROR  120
01BC CD70           237   ldb rl5,#(%12345678 LXOR SIZEOF REC)
             **** ERROR  120
01BE CD00           238   ldb rl5,#(%12345678 LXOR back)
             **** ERROR  110
01C0 CD00           239   ldb rl5,#(%12345678 LXOR fwd)
             **** ERROR  110
01C2 CD00           240   ldb rl5,#(%12345678 LXOR xdat)
             **** ERROR  110
01C4 CD00           241   ldb rl5,#(%12345678 LXOR other)
             **** ERROR  110
01C6 CD59           242   ldb rl5,#(%12345678 LXOR 33)
             **** ERROR  120
01C8 CD68           243   ldb rl5,#(%12345678 LXOR 16)
             **** ERROR  120
01CA CD58           244   ldb rl5,#(%12345678 LXOR 32)
             **** ERROR  120
01CC CDFF           245   ldb rl5,#(%FFFFFFFF LXOR 0)
01CE CDFE           246   ldb rl5,#(%FFFFFFFF LXOR 1)
01D0 CDFA           247   ldb rl5,#(%FFFFFFFF LXOR 5)
01D2 CD04           248   ldb rl5,#(%FFFFFFFF LXOR -5)
01D4 CD80           249   ldb rl5,#(%FFFFFFFF LXOR %7F)
01D6 CD00           250   ldb rl5,#(%FFFFFFFF LXOR %FF)
01D8 CD00           251   ldb rl5,#(%FFFFFFFF LXOR %7FFF)
             **** ERROR  120
01DA CD00           252   ldb rl5,#(%FFFFFFFF LXOR %FFFF)
01DC CDFF           253   ldb rl5,#(%FFFFFFFF LXOR %8000)
             **** ERROR  120
01DE CD87           254   ldb rl5,#(%FFFFFFFF LXOR %12345678)
             **** ERROR  120
01E0 CD00           255   ldb rl5,#(%FFFFFFFF LXOR %FFFFFFFF)
01E2 CDBE           256   ldb rl5,#(%FFFFFFFF LXOR 'A')
01E4 CDBD           257   ldb rl5,#(%FFFFFFFF LXOR 'AB')
             **** ERROR  120
01E6 CDF8           258   ldb rl5,#(%FFFFFFFF LXOR K)
01E8 CD02           259   ldb rl5,#(%FFFFFFFF LXOR KN)
01EA CDF7           260   ldb rl5,#(%FFFFFFFF LXOR SIZEOF REC)
01EC CD00           261   ldb rl5,#(%FFFFFFFF LXOR back)
             **** ERROR  110
01EE CD00           262   ldb rl5,#(%FFFFFFFF LXOR fwd)
             **** ERROR  110
01F0 CD00           263   ldb rl5,#(%FFFFFFFF LXOR xdat)
             **** ERROR  110
01F2 CD00           264   ldb rl5,#(%FFFFFFFF LXOR other)
             **** ERROR  110
01F4 CDDE           265   ldb rl5,#(%FFFFFFFF LXOR 33)
01F6 CDEF           266   ldb rl5,#(%FFFFFFFF LXOR 16)
01F8 CDDF           267   ldb rl5,#(%FFFFFFFF LXOR 32)
01FA CD41           268   ldb rl5,#('A' LXOR 0)
01FC CD40           269   ldb rl5,#('A' LXOR 1)
01FE CD44           270   ldb rl5,#('A' LXOR 5)
0200 CDBA           271   ldb rl5,#('A' LXOR -5)
0202 CD3E           272   ldb rl5,#('A' LXOR %7F)
0204 CDBE           273   ldb rl5,#('A' LXOR %FF)
0206 CDBE           274   ldb rl5,#('A' LXOR %7FFF)
             **** ERROR  120
0208 CDBE           275   ldb rl5,#('A' LXOR %FFFF)
020A CD41           276   ldb rl5,#('A' LXOR %8000)
             **** ERROR  120
020C CD39           277   ldb rl5,#('A' LXOR %12345678)
             **** ERROR  120
020E CDBE           278   ldb rl5,#('A' LXOR %FFFFFFFF)
0210 CD00           279   ldb rl5,#('A' LXOR 'A')
0212 CD03           280   ldb rl5,#('A' LXOR 'AB')
             **** ERROR  120
0214 CD46           281   ldb rl5,#('A' LXOR K)
0216 CDBC           282   ldb rl5,#('A' LXOR KN)
0218 CD49           283   ldb rl5,#('A' LXOR SIZEOF REC)
021A CD00           284   ldb rl5,#('A' LXOR back)
             **** ERROR  110
021C CD00           285   ldb rl5,#('A' LXOR fwd)
             **** ERROR  110
021E CD00           286   ldb rl5,#('A' LXOR xdat)
             **** ERROR  110
0220 CD00           287   ldb rl5,#('A' LXOR other)
             **** ERROR  110
0222 CD60           288   ldb rl5,#('A' LXOR 33)
0224 CD51           289   ldb rl5,#('A' LXOR 16)
0226 CD61           290   ldb rl5,#('A' LXOR 32)
0228 CD42           291   ldb rl5,#('AB' LXOR 0)
             **** ERROR  120
022A CD43           292   ldb rl5,#('AB' LXOR 1)
             **** ERROR  120
022C CD47           293   ldb rl5,#('AB' LXOR 5)
             **** ERROR  120
022E CDB9           294   ldb rl5,#('AB' LXOR -5)
             **** ERROR  120
0230 CD3D           295   ldb rl5,#('AB' LXOR %7F)
             **** ERROR  120
0232 CDBD           296   ldb rl5,#('AB' LXOR %FF)
             **** ERROR  120
0234 CDBD           297   ldb rl5,#('AB' LXOR %7FFF)
             **** ERROR  120
0236 CDBD           298   ldb rl5,#('AB' LXOR %FFFF)
             **** ERROR  120
0238 CD42           299   ldb rl5,#('AB' LXOR %8000)
             **** ERROR  120
023A CD3A           300   ldb rl5,#('AB' LXOR %12345678)
             **** ERROR  120
023C CDBD           301   ldb rl5,#('AB' LXOR %FFFFFFFF)
             **** ERROR  120
023E CD03           302   ldb rl5,#('AB' LXOR 'A')
             **** ERROR  120
0240 CD00           303   ldb rl5,#('AB' LXOR 'AB')
0242 CD45           304   ldb rl5,#('AB' LXOR K)
             **** ERROR  120
0244 CDBF           305   ldb rl5,#('AB' LXOR KN)
             **** ERROR  120
0246 CD4A           306   ldb rl5,#('AB' LXOR SIZEOF REC)
             **** ERROR  120
0248 CD00           307   ldb rl5,#('AB' LXOR back)
             **** ERROR  110
024A CD00           308   ldb rl5,#('AB' LXOR fwd)
             **** ERROR  110
024C CD00           309   ldb rl5,#('AB' LXOR xdat)
             **** ERROR  110
024E CD00           310   ldb rl5,#('AB' LXOR other)
             **** ERROR  110
0250 CD63           311   ldb rl5,#('AB' LXOR 33)
             **** ERROR  120
0252 CD52           312   ldb rl5,#('AB' LXOR 16)
             **** ERROR  120
0254 CD62           313   ldb rl5,#('AB' LXOR 32)
             **** ERROR  120
0256 CD07           314   ldb rl5,#(K LXOR 0)
0258 CD06           315   ldb rl5,#(K LXOR 1)
025A CD02           316   ldb rl5,#(K LXOR 5)
025C CDFC           317   ldb rl5,#(K LXOR -5)
025E CD78           318   ldb rl5,#(K LXOR %7F)
0260 CDF8           319   ldb rl5,#(K LXOR %FF)
0262 CDF8           320   ldb rl5,#(K LXOR %7FFF)
             **** ERROR  120
0264 CDF8           321   ldb rl5,#(K LXOR %FFFF)
0266 CD07           322   ldb rl5,#(K LXOR %8000)
             **** ERROR  120
0268 CD7F           323   ldb rl5,#(K LXOR %12345678)
             **** ERROR  120
026A CDF8           324   ldb rl5,#(K LXOR %FFFFFFFF)
026C CD46           325   ldb rl5,#(K LXOR 'A')
026E CD45           326   ldb rl5,#(K LXOR 'AB')
             **** ERROR  120
0270 CD00           327   ldb rl5,#(K LXOR K)
0272 CDFA           328   ldb rl5,#(K LXOR KN)
0274 CD0F           329   ldb rl5,#(K LXOR SIZEOF REC)
0276 CD00           330   ldb rl5,#(K LXOR back)
             **** ERROR  110
0278 CD00           331   ldb rl5,#(K LXOR fwd)
             **** ERROR  110
027A CD00           332   ldb rl5,#(K LXOR xdat)
             **** ERROR  110
027C CD00           333   ldb rl5,#(K LXOR other)
             **** ERROR  110
027E CD26           334   ldb rl5,#(K LXOR 33)
0280 CD17           335   ldb rl5,#(K LXOR 16)
0282 CD27           336   ldb rl5,#(K LXOR 32)
0284 CDFD           337   ldb rl5,#(KN LXOR 0)
0286 CDFC           338   ldb rl5,#(KN LXOR 1)
0288 CDF8           339   ldb rl5,#(KN LXOR 5)
028A CD06           340   ldb rl5,#(KN LXOR -5)
028C CD82           341   ldb rl5,#(KN LXOR %7F)
028E CD02           342   ldb rl5,#(KN LXOR %FF)
0290 CD02           343   ldb rl5,#(KN LXOR %7FFF)
             **** ERROR  120
0292 CD02           344   ldb rl5,#(KN LXOR %FFFF)
0294 CDFD           345   ldb rl5,#(KN LXOR %8000)
             **** ERROR  120
0296 CD85           346   ldb rl5,#(KN LXOR %12345678)
             **** ERROR  120
0298 CD02           347   ldb rl5,#(KN LXOR %FFFFFFFF)
029A CDBC           348   ldb rl5,#(KN LXOR 'A')
029C CDBF           349   ldb rl5,#(KN LXOR 'AB')
             **** ERROR  120
029E CDFA           350   ldb rl5,#(KN LXOR K)
02A0 CD00           351   ldb rl5,#(KN LXOR KN)
02A2 CDF5           352   ldb rl5,#(KN LXOR SIZEOF REC)
02A4 CD00           353   ldb rl5,#(KN LXOR back)
             **** ERROR  110
02A6 CD00           354   ldb rl5,#(KN LXOR fwd)
             **** ERROR  110
02A8 CD00           355   ldb rl5,#(KN LXOR xdat)
             **** ERROR  110
02AA CD00           356   ldb rl5,#(KN LXOR other)
             **** ERROR  110
02AC CDDC           357   ldb rl5,#(KN LXOR 33)
02AE CDED           358   ldb rl5,#(KN LXOR 16)
02B0 CDDD           359   ldb rl5,#(KN LXOR 32)
02B2 CD08           360   ldb rl5,#(SIZEOF REC LXOR 0)
02B4 CD09           361   ldb rl5,#(SIZEOF REC LXOR 1)
02B6 CD0D           362   ldb rl5,#(SIZEOF REC LXOR 5)
02B8 CDF3           363   ldb rl5,#(SIZEOF REC LXOR -5)
02BA CD77           364   ldb rl5,#(SIZEOF REC LXOR %7F)
02BC CDF7           365   ldb rl5,#(SIZEOF REC LXOR %FF)
02BE CDF7           366   ldb rl5,#(SIZEOF REC LXOR %7FFF)
             **** ERROR  120
02C0 CDF7           367   ldb rl5,#(SIZEOF REC LXOR %FFFF)
02C2 CD08           368   ldb rl5,#(SIZEOF REC LXOR %8000)
             **** ERROR  120
02C4 CD70           369   ldb rl5,#(SIZEOF REC LXOR %12345678)
             **** ERROR  120
02C6 CDF7           370   ldb rl5,#(SIZEOF REC LXOR %FFFFFFFF)
02C8 CD49           371   ldb rl5,#(SIZEOF REC LXOR 'A')
02CA CD4A           372   ldb rl5,#(SIZEOF REC LXOR 'AB')
             **** ERROR  120
02CC CD0F           373   ldb rl5,#(SIZEOF REC LXOR K)
02CE CDF5           374   ldb rl5,#(SIZEOF REC LXOR KN)
02D0 CD00           375   ldb rl5,#(SIZEOF REC LXOR SIZEOF REC)
02D2 CD00           376   ldb rl5,#(SIZEOF REC LXOR back)
             **** ERROR  110
02D4 CD00           377   ldb rl5,#(SIZEOF REC LXOR fwd)
             **** ERROR  110
02D6 CD00           378   ldb rl5,#(SIZEOF REC LXOR xdat)
             **** ERROR  110
02D8 CD00           379   ldb rl5,#(SIZEOF REC LXOR other)
             **** ERROR  110
02DA CD29           380   ldb rl5,#(SIZEOF REC LXOR 33)
02DC CD18           381   ldb rl5,#(SIZEOF REC LXOR 16)
02DE CD28           382   ldb rl5,#(SIZEOF REC LXOR 32)
02E0 CD00           383   ldb rl5,#(back LXOR 0)
             **** ERROR  110
02E2 CD00           384   ldb rl5,#(back LXOR 1)
             **** ERROR  110
02E4 CD00           385   ldb rl5,#(back LXOR 5)
             **** ERROR  110
02E6 CD00           386   ldb rl5,#(back LXOR -5)
             **** ERROR  110
02E8 CD00           387   ldb rl5,#(back LXOR %7F)
             **** ERROR  110
02EA CD00           388   ldb rl5,#(back LXOR %FF)
             **** ERROR  110
02EC CD00           389   ldb rl5,#(back LXOR %7FFF)
             **** ERROR  110
02EE CD00           390   ldb rl5,#(back LXOR %FFFF)
             **** ERROR  110
02F0 CD00           391   ldb rl5,#(back LXOR %8000)
             **** ERROR  110
02F2 CD00           392   ldb rl5,#(back LXOR %12345678)
             **** ERROR  110
02F4 CD00           393   ldb rl5,#(back LXOR %FFFFFFFF)
             **** ERROR  110
02F6 CD00           394   ldb rl5,#(back LXOR 'A')
             **** ERROR  110
02F8 CD00           395   ldb rl5,#(back LXOR 'AB')
             **** ERROR  110
02FA CD00           396   ldb rl5,#(back LXOR K)
             **** ERROR  110
02FC CD00           397   ldb rl5,#(back LXOR KN)
             **** ERROR  110
02FE CD00           398   ldb rl5,#(back LXOR SIZEOF REC)
             **** ERROR  110
0300 CD00           399   ldb rl5,#(back LXOR back)
             **** ERROR  110
0302 CD00           400   ldb rl5,#(back LXOR fwd)
             **** ERROR  110
0304 CD00           401   ldb rl5,#(back LXOR xdat)
             **** ERROR  110
0306 CD00           402   ldb rl5,#(back LXOR other)
             **** ERROR  110
0308 CD00           403   ldb rl5,#(back LXOR 33)
             **** ERROR  110
030A CD00           404   ldb rl5,#(back LXOR 16)
             **** ERROR  110
030C CD00           405   ldb rl5,#(back LXOR 32)
             **** ERROR  110
030E CD00           406   ldb rl5,#(fwd LXOR 0)
             **** ERROR  110
0310 CD00           407   ldb rl5,#(fwd LXOR 1)
             **** ERROR  110
0312 CD00           408   ldb rl5,#(fwd LXOR 5)
             **** ERROR  110
0314 CD00           409   ldb rl5,#(fwd LXOR -5)
             **** ERROR  110
0316 CD00           410   ldb rl5,#(fwd LXOR %7F)
             **** ERROR  110
0318 CD00           411   ldb rl5,#(fwd LXOR %FF)
             **** ERROR  110
031A CD00           412   ldb rl5,#(fwd LXOR %7FFF)
             **** ERROR  110
031C CD00           413   ldb rl5,#(fwd LXOR %FFFF)
             **** ERROR  110
031E CD00           414   ldb rl5,#(fwd LXOR %8000)
             **** ERROR  110
0320 CD00           415   ldb rl5,#(fwd LXOR %12345678)
             **** ERROR  110
0322 CD00           416   ldb rl5,#(fwd LXOR %FFFFFFFF)
             **** ERROR  110
0324 CD00           417   ldb rl5,#(fwd LXOR 'A')
             **** ERROR  110
0326 CD00           418   ldb rl5,#(fwd LXOR 'AB')
             **** ERROR  110
0328 CD00           419   ldb rl5,#(fwd LXOR K)
             **** ERROR  110
032A CD00           420   ldb rl5,#(fwd LXOR KN)
             **** ERROR  110
032C CD00           421   ldb rl5,#(fwd LXOR SIZEOF REC)
             **** ERROR  110
032E CD00           422   ldb rl5,#(fwd LXOR back)
             **** ERROR  110
0330 CD00           423   ldb rl5,#(fwd LXOR fwd)
             **** ERROR  110
0332 CD00           424   ldb rl5,#(fwd LXOR xdat)
             **** ERROR  110
0334 CD00           425   ldb rl5,#(fwd LXOR other)
             **** ERROR  110
0336 CD00           426   ldb rl5,#(fwd LXOR 33)
             **** ERROR  110
0338 CD00           427   ldb rl5,#(fwd LXOR 16)
             **** ERROR  110
033A CD00           428   ldb rl5,#(fwd LXOR 32)
             **** ERROR  110
033C CD00           429   ldb rl5,#(xdat LXOR 0)
             **** ERROR  110
033E CD00           430   ldb rl5,#(xdat LXOR 1)
             **** ERROR  110
0340 CD00           431   ldb rl5,#(xdat LXOR 5)
             **** ERROR  110
0342 CD00           432   ldb rl5,#(xdat LXOR -5)
             **** ERROR  110
0344 CD00           433   ldb rl5,#(xdat LXOR %7F)
             **** ERROR  110
0346 CD00           434   ldb rl5,#(xdat LXOR %FF)
             **** ERROR  110
0348 CD00           435   ldb rl5,#(xdat LXOR %7FFF)
             **** ERROR  110
034A CD00           436   ldb rl5,#(xdat LXOR %FFFF)
             **** ERROR  110
034C CD00           437   ldb rl5,#(xdat LXOR %8000)
             **** ERROR  110
034E CD00           438   ldb rl5,#(xdat LXOR %12345678)
             **** ERROR  110
0350 CD00           439   ldb rl5,#(xdat LXOR %FFFFFFFF)
             **** ERROR  110
0352 CD00           440   ldb rl5,#(xdat LXOR 'A')
             **** ERROR  110
0354 CD00           441   ldb rl5,#(xdat LXOR 'AB')
             **** ERROR  110
0356 CD00           442   ldb rl5,#(xdat LXOR K)
             **** ERROR  110
0358 CD00           443   ldb rl5,#(xdat LXOR KN)
             **** ERROR  110
035A CD00           444   ldb rl5,#(xdat LXOR SIZEOF REC)
             **** ERROR  110
035C CD00           445   ldb rl5,#(xdat LXOR back)
             **** ERROR  110
035E CD00           446   ldb rl5,#(xdat LXOR fwd)
             **** ERROR  110
0360 CD00           447   ldb rl5,#(xdat LXOR xdat)
             **** ERROR  110
0362 CD00           448   ldb rl5,#(xdat LXOR other)
             **** ERROR  110
0364 CD00           449   ldb rl5,#(xdat LXOR 33)
             **** ERROR  110
0366 CD00           450   ldb rl5,#(xdat LXOR 16)
             **** ERROR  110
0368 CD00           451   ldb rl5,#(xdat LXOR 32)
             **** ERROR  110
036A CD00           452   ldb rl5,#(other LXOR 0)
             **** ERROR  110
036C CD00           453   ldb rl5,#(other LXOR 1)
             **** ERROR  110
036E CD00           454   ldb rl5,#(other LXOR 5)
             **** ERROR  110
0370 CD00           455   ldb rl5,#(other LXOR -5)
             **** ERROR  110
0372 CD00           456   ldb rl5,#(other LXOR %7F)
             **** ERROR  110
0374 CD00           457   ldb rl5,#(other LXOR %FF)
             **** ERROR  110
0376 CD00           458   ldb rl5,#(other LXOR %7FFF)
             **** ERROR  110
0378 CD00           459   ldb rl5,#(other LXOR %FFFF)
             **** ERROR  110
037A CD00           460   ldb rl5,#(other LXOR %8000)
             **** ERROR  110
037C CD00           461   ldb rl5,#(other LXOR %12345678)
             **** ERROR  110
037E CD00           462   ldb rl5,#(other LXOR %FFFFFFFF)
             **** ERROR  110
0380 CD00           463   ldb rl5,#(other LXOR 'A')
             **** ERROR  110
0382 CD00           464   ldb rl5,#(other LXOR 'AB')
             **** ERROR  110
0384 CD00           465   ldb rl5,#(other LXOR K)
             **** ERROR  110
0386 CD00           466   ldb rl5,#(other LXOR KN)
             **** ERROR  110
0388 CD00           467   ldb rl5,#(other LXOR SIZEOF REC)
             **** ERROR  110
038A CD00           468   ldb rl5,#(other LXOR back)
             **** ERROR  110
038C CD00           469   ldb rl5,#(other LXOR fwd)
             **** ERROR  110
038E CD00           470   ldb rl5,#(other LXOR xdat)
             **** ERROR  110
0390 CD00           471   ldb rl5,#(other LXOR other)
             **** ERROR  110
0392 CD00           472   ldb rl5,#(other LXOR 33)
             **** ERROR  110
0394 CD00           473   ldb rl5,#(other LXOR 16)
             **** ERROR  110
0396 CD00           474   ldb rl5,#(other LXOR 32)
             **** ERROR  110
0398 CD21           475   ldb rl5,#(33 LXOR 0)
039A CD20           476   ldb rl5,#(33 LXOR 1)
039C CD24           477   ldb rl5,#(33 LXOR 5)
039E CDDA           478   ldb rl5,#(33 LXOR -5)
03A0 CD5E           479   ldb rl5,#(33 LXOR %7F)
03A2 CDDE           480   ldb rl5,#(33 LXOR %FF)
03A4 CDDE           481   ldb rl5,#(33 LXOR %7FFF)
             **** ERROR  120
03A6 CDDE           482   ldb rl5,#(33 LXOR %FFFF)
03A8 CD21           483   ldb rl5,#(33 LXOR %8000)
             **** ERROR  120
03AA CD59           484   ldb rl5,#(33 LXOR %12345678)
             **** ERROR  120
03AC CDDE           485   ldb rl5,#(33 LXOR %FFFFFFFF)
03AE CD60           486   ldb rl5,#(33 LXOR 'A')
03B0 CD63           487   ldb rl5,#(33 LXOR 'AB')
             **** ERROR  120
03B2 CD26           488   ldb rl5,#(33 LXOR K)
03B4 CDDC           489   ldb rl5,#(33 LXOR KN)
03B6 CD29           490   ldb rl5,#(33 LXOR SIZEOF REC)
03B8 CD00           491   ldb rl5,#(33 LXOR back)
             **** ERROR  110
03BA CD00           492   ldb rl5,#(33 LXOR fwd)
             **** ERROR  110
03BC CD00           493   ldb rl5,#(33 LXOR xdat)
             **** ERROR  110
03BE CD00           494   ldb rl5,#(33 LXOR other)
             **** ERROR  110
03C0 CD00           495   ldb rl5,#(33 LXOR 33)
03C2 CD31           496   ldb rl5,#(33 LXOR 16)
03C4 CD01           497   ldb rl5,#(33 LXOR 32)
03C6 CD10           498   ldb rl5,#(16 LXOR 0)
03C8 CD11           499   ldb rl5,#(16 LXOR 1)
03CA CD15           500   ldb rl5,#(16 LXOR 5)
03CC CDEB           501   ldb rl5,#(16 LXOR -5)
03CE CD6F           502   ldb rl5,#(16 LXOR %7F)
03D0 CDEF           503   ldb rl5,#(16 LXOR %FF)
03D2 CDEF           504   ldb rl5,#(16 LXOR %7FFF)
             **** ERROR  120
03D4 CDEF           505   ldb rl5,#(16 LXOR %FFFF)
03D6 CD10           506   ldb rl5,#(16 LXOR %8000)
             **** ERROR  120
03D8 CD68           507   ldb rl5,#(16 LXOR %12345678)
             **** ERROR  120
03DA CDEF           508   ldb rl5,#(16 LXOR %FFFFFFFF)
03DC CD51           509   ldb rl5,#(16 LXOR 'A')
03DE CD52           510   ldb rl5,#(16 LXOR 'AB')
             **** ERROR  120
03E0 CD17           511   ldb rl5,#(16 LXOR K)
03E2 CDED           512   ldb rl5,#(16 LXOR KN)
03E4 CD18           513   ldb rl5,#(16 LXOR SIZEOF REC)
03E6 CD00           514   ldb rl5,#(16 LXOR back)
             **** ERROR  110
03E8 CD00           515   ldb rl5,#(16 LXOR fwd)
             **** ERROR  110
03EA CD00           516   ldb rl5,#(16 LXOR xdat)
             **** ERROR  110
03EC CD00           517   ldb rl5,#(16 LXOR other)
             **** ERROR  110
03EE CD31           518   ldb rl5,#(16 LXOR 33)
03F0 CD00           519   ldb rl5,#(16 LXOR 16)
03F2 CD30           520   ldb rl5,#(16 LXOR 32)
03F4 CD20           521   ldb rl5,#(32 LXOR 0)
03F6 CD21           522   ldb rl5,#(32 LXOR 1)
03F8 CD25           523   ldb rl5,#(32 LXOR 5)
03FA CDDB           524   ldb rl5,#(32 LXOR -5)
03FC CD5F           525   ldb rl5,#(32 LXOR %7F)
03FE CDDF           526   ldb rl5,#(32 LXOR %FF)
0400 CDDF           527   ldb rl5,#(32 LXOR %7FFF)
             **** ERROR  120
0402 CDDF           528   ldb rl5,#(32 LXOR %FFFF)
0404 CD20           529   ldb rl5,#(32 LXOR %8000)
             **** ERROR  120
0406 CD58           530   ldb rl5,#(32 LXOR %12345678)
             **** ERROR  120
0408 CDDF           531   ldb rl5,#(32 LXOR %FFFFFFFF)
040A CD61           532   ldb rl5,#(32 LXOR 'A')
040C CD62           533   ldb rl5,#(32 LXOR 'AB')
             **** ERROR  120
040E CD27           534   ldb rl5,#(32 LXOR K)
0410 CDDD           535   ldb rl5,#(32 LXOR KN)
0412 CD28           536   ldb rl5,#(32 LXOR SIZEOF REC)
0414 CD00           537   ldb rl5,#(32 LXOR back)
             **** ERROR  110
0416 CD00           538   ldb rl5,#(32 LXOR fwd)
             **** ERROR  110
0418 CD00           539   ldb rl5,#(32 LXOR xdat)
             **** ERROR  110
041A CD00           540   ldb rl5,#(32 LXOR other)
             **** ERROR  110
041C CD01           541   ldb rl5,#(32 LXOR 33)
041E CD30           542   ldb rl5,#(32 LXOR 16)
0420 CD00           543   ldb rl5,#(32 LXOR 32)
                    544 fwd:
0422 9E08           545   ret
0424                546 END tproc
                    547 END t

 298 errors
Assembly complete
