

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
0000 CD00            15   ldb rl5,#(0 SHL 0)
0002 CD00            16   ldb rl5,#(0 SHL 1)
0004 CD00            17   ldb rl5,#(0 SHL 5)
0006 CD00            18   ldb rl5,#(0 SHL 'A')
0008 CD00            19   ldb rl5,#(0 SHL K)
000A CD00            20   ldb rl5,#(0 SHL SIZEOF REC)
000C CD00            21   ldb rl5,#(0 SHL 33)
000E CD00            22   ldb rl5,#(0 SHL 16)
0010 CD00            23   ldb rl5,#(0 SHL 32)
0012 CD01            24   ldb rl5,#(1 SHL 0)
0014 CD02            25   ldb rl5,#(1 SHL 1)
0016 CD20            26   ldb rl5,#(1 SHL 5)
0018 CD00            27   ldb rl5,#(1 SHL 'A')
001A CD80            28   ldb rl5,#(1 SHL K)
001C CD00            29   ldb rl5,#(1 SHL SIZEOF REC)
             **** ERROR  120
001E CD00            30   ldb rl5,#(1 SHL 33)
0020 CD00            31   ldb rl5,#(1 SHL 16)
0022 CD00            32   ldb rl5,#(1 SHL 32)
0024 CD05            33   ldb rl5,#(5 SHL 0)
0026 CD0A            34   ldb rl5,#(5 SHL 1)
0028 CDA0            35   ldb rl5,#(5 SHL 5)
002A CD00            36   ldb rl5,#(5 SHL 'A')
002C CD80            37   ldb rl5,#(5 SHL K)
             **** ERROR  120
002E CD00            38   ldb rl5,#(5 SHL SIZEOF REC)
             **** ERROR  120
0030 CD00            39   ldb rl5,#(5 SHL 33)
0032 CD00            40   ldb rl5,#(5 SHL 16)
0034 CD00            41   ldb rl5,#(5 SHL 32)
0036 CDFB            42   ldb rl5,#(-5 SHL 0)
0038 CDF6            43   ldb rl5,#(-5 SHL 1)
003A CD60            44   ldb rl5,#(-5 SHL 5)
003C CD00            45   ldb rl5,#(-5 SHL 'A')
003E CD80            46   ldb rl5,#(-5 SHL K)
             **** ERROR  120
0040 CD00            47   ldb rl5,#(-5 SHL SIZEOF REC)
             **** ERROR  120
0042 CD00            48   ldb rl5,#(-5 SHL 33)
0044 CD00            49   ldb rl5,#(-5 SHL 16)
0046 CD00            50   ldb rl5,#(-5 SHL 32)
0048 CD7F            51   ldb rl5,#(%7F SHL 0)
004A CDFE            52   ldb rl5,#(%7F SHL 1)
004C CDE0            53   ldb rl5,#(%7F SHL 5)
             **** ERROR  120
004E CD00            54   ldb rl5,#(%7F SHL 'A')
0050 CD80            55   ldb rl5,#(%7F SHL K)
             **** ERROR  120
0052 CD00            56   ldb rl5,#(%7F SHL SIZEOF REC)
             **** ERROR  120
0054 CD00            57   ldb rl5,#(%7F SHL 33)
0056 CD00            58   ldb rl5,#(%7F SHL 16)
0058 CD00            59   ldb rl5,#(%7F SHL 32)
005A CDFF            60   ldb rl5,#(%FF SHL 0)
005C CDFE            61   ldb rl5,#(%FF SHL 1)
             **** ERROR  120
005E CDE0            62   ldb rl5,#(%FF SHL 5)
             **** ERROR  120
0060 CD00            63   ldb rl5,#(%FF SHL 'A')
0062 CD80            64   ldb rl5,#(%FF SHL K)
             **** ERROR  120
0064 CD00            65   ldb rl5,#(%FF SHL SIZEOF REC)
0066 CD00            66   ldb rl5,#(%FF SHL 33)
0068 CD00            67   ldb rl5,#(%FF SHL 16)
006A CD00            68   ldb rl5,#(%FF SHL 32)
006C CDFF            69   ldb rl5,#(%7FFF SHL 0)
             **** ERROR  120
006E CDFE            70   ldb rl5,#(%7FFF SHL 1)
0070 CDE0            71   ldb rl5,#(%7FFF SHL 5)
0072 CD00            72   ldb rl5,#(%7FFF SHL 'A')
0074 CD80            73   ldb rl5,#(%7FFF SHL K)
0076 CD00            74   ldb rl5,#(%7FFF SHL SIZEOF REC)
0078 CD00            75   ldb rl5,#(%7FFF SHL 33)
007A CD00            76   ldb rl5,#(%7FFF SHL 16)
007C CD00            77   ldb rl5,#(%7FFF SHL 32)
007E CDFF            78   ldb rl5,#(%FFFF SHL 0)
0080 CDFE            79   ldb rl5,#(%FFFF SHL 1)
0082 CDE0            80   ldb rl5,#(%FFFF SHL 5)
0084 CD00            81   ldb rl5,#(%FFFF SHL 'A')
0086 CD80            82   ldb rl5,#(%FFFF SHL K)
0088 CD00            83   ldb rl5,#(%FFFF SHL SIZEOF REC)
008A CD00            84   ldb rl5,#(%FFFF SHL 33)
008C CD00            85   ldb rl5,#(%FFFF SHL 16)
008E CD00            86   ldb rl5,#(%FFFF SHL 32)
0090 CD00            87   ldb rl5,#(%8000 SHL 0)
             **** ERROR  120
0092 CD00            88   ldb rl5,#(%8000 SHL 1)
0094 CD00            89   ldb rl5,#(%8000 SHL 5)
0096 CD00            90   ldb rl5,#(%8000 SHL 'A')
0098 CD00            91   ldb rl5,#(%8000 SHL K)
009A CD00            92   ldb rl5,#(%8000 SHL SIZEOF REC)
009C CD00            93   ldb rl5,#(%8000 SHL 33)
009E CD00            94   ldb rl5,#(%8000 SHL 16)
00A0 CD00            95   ldb rl5,#(%8000 SHL 32)
00A2 CD78            96   ldb rl5,#(%12345678 SHL 0)
             **** ERROR  120
00A4 CDF0            97   ldb rl5,#(%12345678 SHL 1)
             **** ERROR  120
00A6 CD00            98   ldb rl5,#(%12345678 SHL 5)
             **** ERROR  120
00A8 CD00            99   ldb rl5,#(%12345678 SHL 'A')
00AA CD00           100   ldb rl5,#(%12345678 SHL K)
             **** ERROR  120
00AC CD00           101   ldb rl5,#(%12345678 SHL SIZEOF REC)
             **** ERROR  120
00AE CD00           102   ldb rl5,#(%12345678 SHL 33)
00B0 CD00           103   ldb rl5,#(%12345678 SHL 16)
00B2 CD00           104   ldb rl5,#(%12345678 SHL 32)
00B4 CDFF           105   ldb rl5,#(%FFFFFFFF SHL 0)
00B6 CDFE           106   ldb rl5,#(%FFFFFFFF SHL 1)
00B8 CDE0           107   ldb rl5,#(%FFFFFFFF SHL 5)
00BA CD00           108   ldb rl5,#(%FFFFFFFF SHL 'A')
00BC CD80           109   ldb rl5,#(%FFFFFFFF SHL K)
00BE CD00           110   ldb rl5,#(%FFFFFFFF SHL SIZEOF REC)
00C0 CD00           111   ldb rl5,#(%FFFFFFFF SHL 33)
00C2 CD00           112   ldb rl5,#(%FFFFFFFF SHL 16)
00C4 CD00           113   ldb rl5,#(%FFFFFFFF SHL 32)
00C6 CD41           114   ldb rl5,#('A' SHL 0)
00C8 CD82           115   ldb rl5,#('A' SHL 1)
00CA CD20           116   ldb rl5,#('A' SHL 5)
             **** ERROR  120
00CC CD00           117   ldb rl5,#('A' SHL 'A')
00CE CD80           118   ldb rl5,#('A' SHL K)
             **** ERROR  120
00D0 CD00           119   ldb rl5,#('A' SHL SIZEOF REC)
             **** ERROR  120
00D2 CD00           120   ldb rl5,#('A' SHL 33)
00D4 CD00           121   ldb rl5,#('A' SHL 16)
00D6 CD00           122   ldb rl5,#('A' SHL 32)
00D8 CD42           123   ldb rl5,#('AB' SHL 0)
             **** ERROR  120
00DA CD84           124   ldb rl5,#('AB' SHL 1)
             **** ERROR  120
00DC CD40           125   ldb rl5,#('AB' SHL 5)
             **** ERROR  120
00DE CD00           126   ldb rl5,#('AB' SHL 'A')
00E0 CD00           127   ldb rl5,#('AB' SHL K)
             **** ERROR  120
00E2 CD00           128   ldb rl5,#('AB' SHL SIZEOF REC)
             **** ERROR  120
00E4 CD00           129   ldb rl5,#('AB' SHL 33)
00E6 CD00           130   ldb rl5,#('AB' SHL 16)
00E8 CD00           131   ldb rl5,#('AB' SHL 32)
00EA CD07           132   ldb rl5,#(K SHL 0)
00EC CD0E           133   ldb rl5,#(K SHL 1)
00EE CDE0           134   ldb rl5,#(K SHL 5)
00F0 CD00           135   ldb rl5,#(K SHL 'A')
00F2 CD80           136   ldb rl5,#(K SHL K)
             **** ERROR  120
00F4 CD00           137   ldb rl5,#(K SHL SIZEOF REC)
             **** ERROR  120
00F6 CD00           138   ldb rl5,#(K SHL 33)
00F8 CD00           139   ldb rl5,#(K SHL 16)
00FA CD00           140   ldb rl5,#(K SHL 32)
00FC CDFD           141   ldb rl5,#(KN SHL 0)
00FE CDFA           142   ldb rl5,#(KN SHL 1)
0100 CDA0           143   ldb rl5,#(KN SHL 5)
0102 CD00           144   ldb rl5,#(KN SHL 'A')
0104 CD80           145   ldb rl5,#(KN SHL K)
             **** ERROR  120
0106 CD00           146   ldb rl5,#(KN SHL SIZEOF REC)
             **** ERROR  120
0108 CD00           147   ldb rl5,#(KN SHL 33)
010A CD00           148   ldb rl5,#(KN SHL 16)
010C CD00           149   ldb rl5,#(KN SHL 32)
010E CD08           150   ldb rl5,#(SIZEOF REC SHL 0)
0110 CD10           151   ldb rl5,#(SIZEOF REC SHL 1)
0112 CD00           152   ldb rl5,#(SIZEOF REC SHL 5)
             **** ERROR  120
0114 CD00           153   ldb rl5,#(SIZEOF REC SHL 'A')
0116 CD00           154   ldb rl5,#(SIZEOF REC SHL K)
             **** ERROR  120
0118 CD00           155   ldb rl5,#(SIZEOF REC SHL SIZEOF REC)
             **** ERROR  120
011A CD00           156   ldb rl5,#(SIZEOF REC SHL 33)
011C CD00           157   ldb rl5,#(SIZEOF REC SHL 16)
011E CD00           158   ldb rl5,#(SIZEOF REC SHL 32)
0120 CD00           159   ldb rl5,#(back SHL 0)
             **** ERROR  110
0122 CD00           160   ldb rl5,#(back SHL 1)
             **** ERROR  110
0124 CD00           161   ldb rl5,#(back SHL 5)
             **** ERROR  110
0126 CD00           162   ldb rl5,#(back SHL 'A')
             **** ERROR  110
0128 CD00           163   ldb rl5,#(back SHL K)
             **** ERROR  110
012A CD00           164   ldb rl5,#(back SHL SIZEOF REC)
             **** ERROR  110
012C CD00           165   ldb rl5,#(back SHL 33)
             **** ERROR  110
012E CD00           166   ldb rl5,#(back SHL 16)
             **** ERROR  110
0130 CD00           167   ldb rl5,#(back SHL 32)
             **** ERROR  110
0132 CD00           168   ldb rl5,#(fwd SHL 0)
             **** ERROR  110
0134 CD00           169   ldb rl5,#(fwd SHL 1)
             **** ERROR  110
0136 CD00           170   ldb rl5,#(fwd SHL 5)
             **** ERROR  110
0138 CD00           171   ldb rl5,#(fwd SHL 'A')
             **** ERROR  110
013A CD00           172   ldb rl5,#(fwd SHL K)
             **** ERROR  110
013C CD00           173   ldb rl5,#(fwd SHL SIZEOF REC)
             **** ERROR  110
013E CD00           174   ldb rl5,#(fwd SHL 33)
             **** ERROR  110
0140 CD00           175   ldb rl5,#(fwd SHL 16)
             **** ERROR  110
0142 CD00           176   ldb rl5,#(fwd SHL 32)
             **** ERROR  110
0144 CD00           177   ldb rl5,#(xdat SHL 0)
             **** ERROR  110
0146 CD00           178   ldb rl5,#(xdat SHL 1)
             **** ERROR  110
0148 CD00           179   ldb rl5,#(xdat SHL 5)
             **** ERROR  110
014A CD00           180   ldb rl5,#(xdat SHL 'A')
             **** ERROR  110
014C CD00           181   ldb rl5,#(xdat SHL K)
             **** ERROR  110
014E CD00           182   ldb rl5,#(xdat SHL SIZEOF REC)
             **** ERROR  110
0150 CD00           183   ldb rl5,#(xdat SHL 33)
             **** ERROR  110
0152 CD00           184   ldb rl5,#(xdat SHL 16)
             **** ERROR  110
0154 CD00           185   ldb rl5,#(xdat SHL 32)
             **** ERROR  110
0156 CD00           186   ldb rl5,#(other SHL 0)
             **** ERROR  110
0158 CD00           187   ldb rl5,#(other SHL 1)
             **** ERROR  110
015A CD00           188   ldb rl5,#(other SHL 5)
             **** ERROR  110
015C CD00           189   ldb rl5,#(other SHL 'A')
             **** ERROR  110
015E CD00           190   ldb rl5,#(other SHL K)
             **** ERROR  110
0160 CD00           191   ldb rl5,#(other SHL SIZEOF REC)
             **** ERROR  110
0162 CD00           192   ldb rl5,#(other SHL 33)
             **** ERROR  110
0164 CD00           193   ldb rl5,#(other SHL 16)
             **** ERROR  110
0166 CD00           194   ldb rl5,#(other SHL 32)
             **** ERROR  110
0168 CD21           195   ldb rl5,#(33 SHL 0)
016A CD42           196   ldb rl5,#(33 SHL 1)
016C CD20           197   ldb rl5,#(33 SHL 5)
             **** ERROR  120
016E CD00           198   ldb rl5,#(33 SHL 'A')
0170 CD80           199   ldb rl5,#(33 SHL K)
             **** ERROR  120
0172 CD00           200   ldb rl5,#(33 SHL SIZEOF REC)
             **** ERROR  120
0174 CD00           201   ldb rl5,#(33 SHL 33)
0176 CD00           202   ldb rl5,#(33 SHL 16)
0178 CD00           203   ldb rl5,#(33 SHL 32)
017A CD10           204   ldb rl5,#(16 SHL 0)
017C CD20           205   ldb rl5,#(16 SHL 1)
017E CD00           206   ldb rl5,#(16 SHL 5)
             **** ERROR  120
0180 CD00           207   ldb rl5,#(16 SHL 'A')
0182 CD00           208   ldb rl5,#(16 SHL K)
             **** ERROR  120
0184 CD00           209   ldb rl5,#(16 SHL SIZEOF REC)
             **** ERROR  120
0186 CD00           210   ldb rl5,#(16 SHL 33)
0188 CD00           211   ldb rl5,#(16 SHL 16)
018A CD00           212   ldb rl5,#(16 SHL 32)
018C CD20           213   ldb rl5,#(32 SHL 0)
018E CD40           214   ldb rl5,#(32 SHL 1)
0190 CD00           215   ldb rl5,#(32 SHL 5)
             **** ERROR  120
0192 CD00           216   ldb rl5,#(32 SHL 'A')
0194 CD00           217   ldb rl5,#(32 SHL K)
             **** ERROR  120
0196 CD00           218   ldb rl5,#(32 SHL SIZEOF REC)
             **** ERROR  120
0198 CD00           219   ldb rl5,#(32 SHL 33)
019A CD00           220   ldb rl5,#(32 SHL 16)
019C CD00           221   ldb rl5,#(32 SHL 32)
                    222 fwd:
019E 9E08           223   ret
01A0                224 END tproc
                    225 END t

  78 errors
Assembly complete
