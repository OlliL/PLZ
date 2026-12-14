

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
0000 CD00            15   ldb rl5,#(0 SHR 0)
0002 CD00            16   ldb rl5,#(0 SHR 1)
0004 CD00            17   ldb rl5,#(0 SHR 5)
0006 CD00            18   ldb rl5,#(0 SHR 'A')
0008 CD00            19   ldb rl5,#(0 SHR K)
000A CD00            20   ldb rl5,#(0 SHR SIZEOF REC)
000C CD00            21   ldb rl5,#(0 SHR 33)
000E CD00            22   ldb rl5,#(0 SHR 16)
0010 CD00            23   ldb rl5,#(0 SHR 32)
0012 CD01            24   ldb rl5,#(1 SHR 0)
0014 CD00            25   ldb rl5,#(1 SHR 1)
0016 CD00            26   ldb rl5,#(1 SHR 5)
0018 CD01            27   ldb rl5,#(1 SHR 'A')
001A CD00            28   ldb rl5,#(1 SHR K)
001C CD00            29   ldb rl5,#(1 SHR SIZEOF REC)
001E CD01            30   ldb rl5,#(1 SHR 33)
0020 CD00            31   ldb rl5,#(1 SHR 16)
0022 CD01            32   ldb rl5,#(1 SHR 32)
0024 CD05            33   ldb rl5,#(5 SHR 0)
0026 CD02            34   ldb rl5,#(5 SHR 1)
0028 CD00            35   ldb rl5,#(5 SHR 5)
002A CD05            36   ldb rl5,#(5 SHR 'A')
002C CD00            37   ldb rl5,#(5 SHR K)
002E CD00            38   ldb rl5,#(5 SHR SIZEOF REC)
0030 CD05            39   ldb rl5,#(5 SHR 33)
0032 CD00            40   ldb rl5,#(5 SHR 16)
0034 CD05            41   ldb rl5,#(5 SHR 32)
0036 CDFB            42   ldb rl5,#(-5 SHR 0)
0038 CDFD            43   ldb rl5,#(-5 SHR 1)
003A CDFF            44   ldb rl5,#(-5 SHR 5)
003C CDFB            45   ldb rl5,#(-5 SHR 'A')
003E CDFF            46   ldb rl5,#(-5 SHR K)
0040 CDFF            47   ldb rl5,#(-5 SHR SIZEOF REC)
0042 CDFB            48   ldb rl5,#(-5 SHR 33)
0044 CDFF            49   ldb rl5,#(-5 SHR 16)
0046 CDFB            50   ldb rl5,#(-5 SHR 32)
0048 CD7F            51   ldb rl5,#(%7F SHR 0)
004A CD3F            52   ldb rl5,#(%7F SHR 1)
004C CD03            53   ldb rl5,#(%7F SHR 5)
004E CD7F            54   ldb rl5,#(%7F SHR 'A')
0050 CD00            55   ldb rl5,#(%7F SHR K)
0052 CD00            56   ldb rl5,#(%7F SHR SIZEOF REC)
0054 CD7F            57   ldb rl5,#(%7F SHR 33)
0056 CD00            58   ldb rl5,#(%7F SHR 16)
0058 CD7F            59   ldb rl5,#(%7F SHR 32)
005A CDFF            60   ldb rl5,#(%FF SHR 0)
005C CD7F            61   ldb rl5,#(%FF SHR 1)
005E CD07            62   ldb rl5,#(%FF SHR 5)
0060 CDFF            63   ldb rl5,#(%FF SHR 'A')
0062 CD01            64   ldb rl5,#(%FF SHR K)
0064 CD00            65   ldb rl5,#(%FF SHR SIZEOF REC)
0066 CDFF            66   ldb rl5,#(%FF SHR 33)
0068 CD00            67   ldb rl5,#(%FF SHR 16)
006A CDFF            68   ldb rl5,#(%FF SHR 32)
006C CDFF            69   ldb rl5,#(%7FFF SHR 0)
             **** ERROR  120
006E CDFF            70   ldb rl5,#(%7FFF SHR 1)
             **** ERROR  120
0070 CDFF            71   ldb rl5,#(%7FFF SHR 5)
             **** ERROR  120
0072 CDFF            72   ldb rl5,#(%7FFF SHR 'A')
             **** ERROR  120
0074 CDFF            73   ldb rl5,#(%7FFF SHR K)
0076 CD7F            74   ldb rl5,#(%7FFF SHR SIZEOF REC)
0078 CDFF            75   ldb rl5,#(%7FFF SHR 33)
             **** ERROR  120
007A CD00            76   ldb rl5,#(%7FFF SHR 16)
007C CDFF            77   ldb rl5,#(%7FFF SHR 32)
             **** ERROR  120
007E CDFF            78   ldb rl5,#(%FFFF SHR 0)
0080 CDFF            79   ldb rl5,#(%FFFF SHR 1)
             **** ERROR  120
0082 CDFF            80   ldb rl5,#(%FFFF SHR 5)
             **** ERROR  120
0084 CDFF            81   ldb rl5,#(%FFFF SHR 'A')
0086 CDFF            82   ldb rl5,#(%FFFF SHR K)
             **** ERROR  120
0088 CDFF            83   ldb rl5,#(%FFFF SHR SIZEOF REC)
008A CDFF            84   ldb rl5,#(%FFFF SHR 33)
008C CD00            85   ldb rl5,#(%FFFF SHR 16)
008E CDFF            86   ldb rl5,#(%FFFF SHR 32)
0090 CD00            87   ldb rl5,#(%8000 SHR 0)
             **** ERROR  120
0092 CD00            88   ldb rl5,#(%8000 SHR 1)
             **** ERROR  120
0094 CD00            89   ldb rl5,#(%8000 SHR 5)
             **** ERROR  120
0096 CD00            90   ldb rl5,#(%8000 SHR 'A')
             **** ERROR  120
0098 CD00            91   ldb rl5,#(%8000 SHR K)
             **** ERROR  120
009A CD80            92   ldb rl5,#(%8000 SHR SIZEOF REC)
009C CD00            93   ldb rl5,#(%8000 SHR 33)
             **** ERROR  120
009E CD00            94   ldb rl5,#(%8000 SHR 16)
00A0 CD00            95   ldb rl5,#(%8000 SHR 32)
             **** ERROR  120
00A2 CD78            96   ldb rl5,#(%12345678 SHR 0)
             **** ERROR  120
00A4 CD3C            97   ldb rl5,#(%12345678 SHR 1)
             **** ERROR  120
00A6 CDB3            98   ldb rl5,#(%12345678 SHR 5)
             **** ERROR  120
00A8 CD78            99   ldb rl5,#(%12345678 SHR 'A')
             **** ERROR  120
00AA CDAC           100   ldb rl5,#(%12345678 SHR K)
             **** ERROR  120
00AC CD56           101   ldb rl5,#(%12345678 SHR SIZEOF REC)
             **** ERROR  120
00AE CD78           102   ldb rl5,#(%12345678 SHR 33)
             **** ERROR  120
00B0 CD34           103   ldb rl5,#(%12345678 SHR 16)
             **** ERROR  120
00B2 CD78           104   ldb rl5,#(%12345678 SHR 32)
             **** ERROR  120
00B4 CDFF           105   ldb rl5,#(%FFFFFFFF SHR 0)
00B6 CDFF           106   ldb rl5,#(%FFFFFFFF SHR 1)
00B8 CDFF           107   ldb rl5,#(%FFFFFFFF SHR 5)
00BA CDFF           108   ldb rl5,#(%FFFFFFFF SHR 'A')
00BC CDFF           109   ldb rl5,#(%FFFFFFFF SHR K)
00BE CDFF           110   ldb rl5,#(%FFFFFFFF SHR SIZEOF REC)
00C0 CDFF           111   ldb rl5,#(%FFFFFFFF SHR 33)
00C2 CDFF           112   ldb rl5,#(%FFFFFFFF SHR 16)
00C4 CDFF           113   ldb rl5,#(%FFFFFFFF SHR 32)
00C6 CD41           114   ldb rl5,#('A' SHR 0)
00C8 CD20           115   ldb rl5,#('A' SHR 1)
00CA CD02           116   ldb rl5,#('A' SHR 5)
00CC CD41           117   ldb rl5,#('A' SHR 'A')
00CE CD00           118   ldb rl5,#('A' SHR K)
00D0 CD00           119   ldb rl5,#('A' SHR SIZEOF REC)
00D2 CD41           120   ldb rl5,#('A' SHR 33)
00D4 CD00           121   ldb rl5,#('A' SHR 16)
00D6 CD41           122   ldb rl5,#('A' SHR 32)
00D8 CD42           123   ldb rl5,#('AB' SHR 0)
             **** ERROR  120
00DA CDA1           124   ldb rl5,#('AB' SHR 1)
             **** ERROR  120
00DC CD0A           125   ldb rl5,#('AB' SHR 5)
             **** ERROR  120
00DE CD42           126   ldb rl5,#('AB' SHR 'A')
             **** ERROR  120
00E0 CD82           127   ldb rl5,#('AB' SHR K)
00E2 CD41           128   ldb rl5,#('AB' SHR SIZEOF REC)
00E4 CD42           129   ldb rl5,#('AB' SHR 33)
             **** ERROR  120
00E6 CD00           130   ldb rl5,#('AB' SHR 16)
00E8 CD42           131   ldb rl5,#('AB' SHR 32)
             **** ERROR  120
00EA CD07           132   ldb rl5,#(K SHR 0)
00EC CD03           133   ldb rl5,#(K SHR 1)
00EE CD00           134   ldb rl5,#(K SHR 5)
00F0 CD07           135   ldb rl5,#(K SHR 'A')
00F2 CD00           136   ldb rl5,#(K SHR K)
00F4 CD00           137   ldb rl5,#(K SHR SIZEOF REC)
00F6 CD07           138   ldb rl5,#(K SHR 33)
00F8 CD00           139   ldb rl5,#(K SHR 16)
00FA CD07           140   ldb rl5,#(K SHR 32)
00FC CDFD           141   ldb rl5,#(KN SHR 0)
00FE CDFE           142   ldb rl5,#(KN SHR 1)
0100 CDFF           143   ldb rl5,#(KN SHR 5)
0102 CDFD           144   ldb rl5,#(KN SHR 'A')
0104 CDFF           145   ldb rl5,#(KN SHR K)
0106 CDFF           146   ldb rl5,#(KN SHR SIZEOF REC)
0108 CDFD           147   ldb rl5,#(KN SHR 33)
010A CDFF           148   ldb rl5,#(KN SHR 16)
010C CDFD           149   ldb rl5,#(KN SHR 32)
010E CD08           150   ldb rl5,#(SIZEOF REC SHR 0)
0110 CD04           151   ldb rl5,#(SIZEOF REC SHR 1)
0112 CD00           152   ldb rl5,#(SIZEOF REC SHR 5)
0114 CD08           153   ldb rl5,#(SIZEOF REC SHR 'A')
0116 CD00           154   ldb rl5,#(SIZEOF REC SHR K)
0118 CD00           155   ldb rl5,#(SIZEOF REC SHR SIZEOF REC)
011A CD08           156   ldb rl5,#(SIZEOF REC SHR 33)
011C CD00           157   ldb rl5,#(SIZEOF REC SHR 16)
011E CD08           158   ldb rl5,#(SIZEOF REC SHR 32)
0120 CD00           159   ldb rl5,#(back SHR 0)
             **** ERROR  110
0122 CD00           160   ldb rl5,#(back SHR 1)
             **** ERROR  110
0124 CD00           161   ldb rl5,#(back SHR 5)
             **** ERROR  110
0126 CD00           162   ldb rl5,#(back SHR 'A')
             **** ERROR  110
0128 CD00           163   ldb rl5,#(back SHR K)
             **** ERROR  110
012A CD00           164   ldb rl5,#(back SHR SIZEOF REC)
             **** ERROR  110
012C CD00           165   ldb rl5,#(back SHR 33)
             **** ERROR  110
012E CD00           166   ldb rl5,#(back SHR 16)
             **** ERROR  110
0130 CD00           167   ldb rl5,#(back SHR 32)
             **** ERROR  110
0132 CD00           168   ldb rl5,#(fwd SHR 0)
             **** ERROR  110
0134 CD00           169   ldb rl5,#(fwd SHR 1)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(fwd SHR 5)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(fwd SHR 'A')
             **** ERROR  110
013A CD00           172   ldb rl5,#(fwd SHR K)
             **** ERROR  110
013C CD00           173   ldb rl5,#(fwd SHR SIZEOF REC)
             **** ERROR  110
013E CD00           174   ldb rl5,#(fwd SHR 33)
             **** ERROR  110
0140 CD00           175   ldb rl5,#(fwd SHR 16)
             **** ERROR  110
0142 CD00           176   ldb rl5,#(fwd SHR 32)
             **** ERROR  110
0144 CD00           177   ldb rl5,#(xdat SHR 0)
             **** ERROR  110
0146 CD00           178   ldb rl5,#(xdat SHR 1)
             **** ERROR  110
0148 CD00           179   ldb rl5,#(xdat SHR 5)
             **** ERROR  110
014A CD00           180   ldb rl5,#(xdat SHR 'A')
             **** ERROR  110
014C CD00           181   ldb rl5,#(xdat SHR K)
             **** ERROR  110
014E CD00           182   ldb rl5,#(xdat SHR SIZEOF REC)
             **** ERROR  110
0150 CD00           183   ldb rl5,#(xdat SHR 33)
             **** ERROR  110
0152 CD00           184   ldb rl5,#(xdat SHR 16)
             **** ERROR  110
0154 CD00           185   ldb rl5,#(xdat SHR 32)
             **** ERROR  110
0156 CD00           186   ldb rl5,#(other SHR 0)
             **** ERROR  110
0158 CD00           187   ldb rl5,#(other SHR 1)
             **** ERROR  110
015A CD00           188   ldb rl5,#(other SHR 5)
             **** ERROR  110
015C CD00           189   ldb rl5,#(other SHR 'A')
             **** ERROR  110
015E CD00           190   ldb rl5,#(other SHR K)
             **** ERROR  110
0160 CD00           191   ldb rl5,#(other SHR SIZEOF REC)
             **** ERROR  110
0162 CD00           192   ldb rl5,#(other SHR 33)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(other SHR 16)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(other SHR 32)
             **** ERROR  110
0168 CD21           195   ldb rl5,#(33 SHR 0)
016A CD10           196   ldb rl5,#(33 SHR 1)
016C CD01           197   ldb rl5,#(33 SHR 5)
016E CD21           198   ldb rl5,#(33 SHR 'A')
0170 CD00           199   ldb rl5,#(33 SHR K)
0172 CD00           200   ldb rl5,#(33 SHR SIZEOF REC)
0174 CD21           201   ldb rl5,#(33 SHR 33)
0176 CD00           202   ldb rl5,#(33 SHR 16)
0178 CD21           203   ldb rl5,#(33 SHR 32)
017A CD10           204   ldb rl5,#(16 SHR 0)
017C CD08           205   ldb rl5,#(16 SHR 1)
017E CD00           206   ldb rl5,#(16 SHR 5)
0180 CD10           207   ldb rl5,#(16 SHR 'A')
0182 CD00           208   ldb rl5,#(16 SHR K)
0184 CD00           209   ldb rl5,#(16 SHR SIZEOF REC)
0186 CD10           210   ldb rl5,#(16 SHR 33)
0188 CD00           211   ldb rl5,#(16 SHR 16)
018A CD10           212   ldb rl5,#(16 SHR 32)
018C CD20           213   ldb rl5,#(32 SHR 0)
018E CD10           214   ldb rl5,#(32 SHR 1)
0190 CD01           215   ldb rl5,#(32 SHR 5)
0192 CD20           216   ldb rl5,#(32 SHR 'A')
0194 CD00           217   ldb rl5,#(32 SHR K)
0196 CD00           218   ldb rl5,#(32 SHR SIZEOF REC)
0198 CD20           219   ldb rl5,#(32 SHR 33)
019A CD00           220   ldb rl5,#(32 SHR 16)
019C CD20           221   ldb rl5,#(32 SHR 32)
                    222 fwd:
019E 9E08           223   ret
01A0                224 END tproc
                    225 END t

  67 errors
Assembly complete
