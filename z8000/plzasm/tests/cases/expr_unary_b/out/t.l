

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
0000 CD00            15   ldb rl5,#(-0)
0002 CDFF            16   ldb rl5,#(-1)
0004 CDFB            17   ldb rl5,#(-5)
0006 CD05            18   ldb rl5,#(--5)
0008 CD81            19   ldb rl5,#(-%7F)
000A CD01            20   ldb rl5,#(-%FF)
000C CD01            21   ldb rl5,#(-%7FFF)
             **** ERROR  120
000E CD01            22   ldb rl5,#(-%FFFF)
0010 CD00            23   ldb rl5,#(-%8000)
             **** ERROR  120
0012 CD88            24   ldb rl5,#(-%12345678)
             **** ERROR  120
0014 CD01            25   ldb rl5,#(-%FFFFFFFF)
0016 CDBF            26   ldb rl5,#(-'A')
0018 CDBE            27   ldb rl5,#(-'AB')
             **** ERROR  120
001A CDF9            28   ldb rl5,#(-K)
001C CD03            29   ldb rl5,#(-KN)
001E CDF8            30   ldb rl5,#(-SIZEOF REC)
0020 CD00            31   ldb rl5,#(-back)
             **** ERROR  110
0022 CD00            32   ldb rl5,#(-fwd)
             **** ERROR  110
0024 CD00            33   ldb rl5,#(-xdat)
             **** ERROR  110
0026 CD00            34   ldb rl5,#(-other)
             **** ERROR  110
0028 CDDF            35   ldb rl5,#(-33)
002A CDF0            36   ldb rl5,#(-16)
002C CDE0            37   ldb rl5,#(-32)
002E CD00            38   ldb rl5,#(+0)
0030 CD01            39   ldb rl5,#(+1)
0032 CD05            40   ldb rl5,#(+5)
0034 CDFB            41   ldb rl5,#(+-5)
0036 CD7F            42   ldb rl5,#(+%7F)
0038 CDFF            43   ldb rl5,#(+%FF)
003A CDFF            44   ldb rl5,#(+%7FFF)
             **** ERROR  120
003C CDFF            45   ldb rl5,#(+%FFFF)
003E CD00            46   ldb rl5,#(+%8000)
             **** ERROR  120
0040 CD78            47   ldb rl5,#(+%12345678)
             **** ERROR  120
0042 CDFF            48   ldb rl5,#(+%FFFFFFFF)
0044 CD41            49   ldb rl5,#(+'A')
0046 CD42            50   ldb rl5,#(+'AB')
             **** ERROR  120
0048 CD07            51   ldb rl5,#(+K)
004A CDFD            52   ldb rl5,#(+KN)
004C CD08            53   ldb rl5,#(+SIZEOF REC)
004E CD00            54   ldb rl5,#(+back)
             **** ERROR   93
0050 CD00            55   ldb rl5,#(+fwd)
             **** ERROR   93
0052 CD00            56   ldb rl5,#(+xdat)
             **** ERROR   93
0054 CD00            57   ldb rl5,#(+other)
             **** ERROR   93
0056 CD21            58   ldb rl5,#(+33)
0058 CD10            59   ldb rl5,#(+16)
005A CD20            60   ldb rl5,#(+32)
005C CDFF            61   ldb rl5,#(LNOT 0)
005E CDFE            62   ldb rl5,#(LNOT 1)
0060 CDFA            63   ldb rl5,#(LNOT 5)
0062 CD04            64   ldb rl5,#(LNOT -5)
0064 CD80            65   ldb rl5,#(LNOT %7F)
0066 CD00            66   ldb rl5,#(LNOT %FF)
0068 CD00            67   ldb rl5,#(LNOT %7FFF)
             **** ERROR  120
006A CD00            68   ldb rl5,#(LNOT %FFFF)
006C CDFF            69   ldb rl5,#(LNOT %8000)
             **** ERROR  120
006E CD87            70   ldb rl5,#(LNOT %12345678)
             **** ERROR  120
0070 CD00            71   ldb rl5,#(LNOT %FFFFFFFF)
0072 CDBE            72   ldb rl5,#(LNOT 'A')
0074 CDBD            73   ldb rl5,#(LNOT 'AB')
             **** ERROR  120
0076 CDF8            74   ldb rl5,#(LNOT K)
0078 CD02            75   ldb rl5,#(LNOT KN)
007A CDF7            76   ldb rl5,#(LNOT SIZEOF REC)
007C CD00            77   ldb rl5,#(LNOT back)
             **** ERROR  110
007E CD00            78   ldb rl5,#(LNOT fwd)
             **** ERROR  110
0080 CD00            79   ldb rl5,#(LNOT xdat)
             **** ERROR  110
0082 CD00            80   ldb rl5,#(LNOT other)
             **** ERROR  110
0084 CDDE            81   ldb rl5,#(LNOT 33)
0086 CDEF            82   ldb rl5,#(LNOT 16)
0088 CDDF            83   ldb rl5,#(LNOT 32)
008A CD00            84   ldb rl5,#(- -0)
008C CD01            85   ldb rl5,#(- -1)
008E CD05            86   ldb rl5,#(- -5)
0090 CDFB            87   ldb rl5,#(- --5)
0092 CD7F            88   ldb rl5,#(- -%7F)
0094 CDFF            89   ldb rl5,#(- -%FF)
0096 CDFF            90   ldb rl5,#(- -%7FFF)
             **** ERROR  120
0098 CDFF            91   ldb rl5,#(- -%FFFF)
009A CD00            92   ldb rl5,#(- -%8000)
             **** ERROR  120
009C CD78            93   ldb rl5,#(- -%12345678)
             **** ERROR  120
009E CDFF            94   ldb rl5,#(- -%FFFFFFFF)
00A0 CD41            95   ldb rl5,#(- -'A')
00A2 CD42            96   ldb rl5,#(- -'AB')
             **** ERROR  120
00A4 CD07            97   ldb rl5,#(- -K)
00A6 CDFD            98   ldb rl5,#(- -KN)
00A8 CD08            99   ldb rl5,#(- -SIZEOF REC)
00AA CD00           100   ldb rl5,#(- -back)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(- -fwd)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(- -xdat)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(- -other)
             **** ERROR  110
00B2 CD21           104   ldb rl5,#(- -33)
00B4 CD10           105   ldb rl5,#(- -16)
00B6 CD20           106   ldb rl5,#(- -32)
00B8 CD00           107   ldb rl5,#(LNOT LNOT 0)
00BA CD01           108   ldb rl5,#(LNOT LNOT 1)
00BC CD05           109   ldb rl5,#(LNOT LNOT 5)
00BE CDFB           110   ldb rl5,#(LNOT LNOT -5)
00C0 CD7F           111   ldb rl5,#(LNOT LNOT %7F)
00C2 CDFF           112   ldb rl5,#(LNOT LNOT %FF)
00C4 CDFF           113   ldb rl5,#(LNOT LNOT %7FFF)
             **** ERROR  120
00C6 CDFF           114   ldb rl5,#(LNOT LNOT %FFFF)
00C8 CD00           115   ldb rl5,#(LNOT LNOT %8000)
             **** ERROR  120
00CA CD78           116   ldb rl5,#(LNOT LNOT %12345678)
             **** ERROR  120
00CC CDFF           117   ldb rl5,#(LNOT LNOT %FFFFFFFF)
00CE CD41           118   ldb rl5,#(LNOT LNOT 'A')
00D0 CD42           119   ldb rl5,#(LNOT LNOT 'AB')
             **** ERROR  120
00D2 CD07           120   ldb rl5,#(LNOT LNOT K)
00D4 CDFD           121   ldb rl5,#(LNOT LNOT KN)
00D6 CD08           122   ldb rl5,#(LNOT LNOT SIZEOF REC)
00D8 CD00           123   ldb rl5,#(LNOT LNOT back)
             **** ERROR  110
00DA CD00           124   ldb rl5,#(LNOT LNOT fwd)
             **** ERROR  110
00DC CD00           125   ldb rl5,#(LNOT LNOT xdat)
             **** ERROR  110
00DE CD00           126   ldb rl5,#(LNOT LNOT other)
             **** ERROR  110
00E0 CD21           127   ldb rl5,#(LNOT LNOT 33)
00E2 CD10           128   ldb rl5,#(LNOT LNOT 16)
00E4 CD20           129   ldb rl5,#(LNOT LNOT 32)
00E6 CD00           130   ldb rl5,#(-(0))
00E8 CDFF           131   ldb rl5,#(-(1))
00EA CDFB           132   ldb rl5,#(-(5))
00EC CD05           133   ldb rl5,#(-(-5))
00EE CD81           134   ldb rl5,#(-(%7F))
00F0 CD01           135   ldb rl5,#(-(%FF))
00F2 CD01           136   ldb rl5,#(-(%7FFF))
             **** ERROR  120
00F4 CD01           137   ldb rl5,#(-(%FFFF))
00F6 CD00           138   ldb rl5,#(-(%8000))
             **** ERROR  120
00F8 CD88           139   ldb rl5,#(-(%12345678))
             **** ERROR  120
00FA CD01           140   ldb rl5,#(-(%FFFFFFFF))
00FC CDBF           141   ldb rl5,#(-('A'))
00FE CDBE           142   ldb rl5,#(-('AB'))
             **** ERROR  120
0100 CDF9           143   ldb rl5,#(-(K))
0102 CD03           144   ldb rl5,#(-(KN))
0104 CDF8           145   ldb rl5,#(-(SIZEOF REC))
0106 CD00           146   ldb rl5,#(-(back))
             **** ERROR  110
0108 CD00           147   ldb rl5,#(-(fwd))
             **** ERROR  110
010A CD00           148   ldb rl5,#(-(xdat))
             **** ERROR  110
010C CD00           149   ldb rl5,#(-(other))
             **** ERROR  110
010E CDDF           150   ldb rl5,#(-(33))
0110 CDF0           151   ldb rl5,#(-(16))
0112 CDE0           152   ldb rl5,#(-(32))
                    153 fwd:
0114 9E08           154   ret
0116                155 END tproc
                    156 END t

  48 errors
Assembly complete
