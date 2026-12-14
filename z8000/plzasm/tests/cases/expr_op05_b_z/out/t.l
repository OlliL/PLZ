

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
0000 CD00            15   ldb rl5,#(0 SHL 1)
0002 CD00            16   ldb rl5,#(0 SHL 5)
0004 CD00            17   ldb rl5,#(0 SHL K)
0006 CD00            18   ldb rl5,#(0 SHL SIZEOF REC)
0008 CD00            19   ldb rl5,#(0 SHL 16)
000A CD02            20   ldb rl5,#(1 SHL 1)
000C CD20            21   ldb rl5,#(1 SHL 5)
000E CD80            22   ldb rl5,#(1 SHL K)
0010 CD00            23   ldb rl5,#(1 SHL SIZEOF REC)
             **** ERROR  120
0012 CD00            24   ldb rl5,#(1 SHL 16)
0014 CD0A            25   ldb rl5,#(5 SHL 1)
0016 CDA0            26   ldb rl5,#(5 SHL 5)
0018 CD80            27   ldb rl5,#(5 SHL K)
             **** ERROR  120
001A CD00            28   ldb rl5,#(5 SHL SIZEOF REC)
             **** ERROR  120
001C CD00            29   ldb rl5,#(5 SHL 16)
001E CDF6            30   ldb rl5,#(-5 SHL 1)
0020 CD60            31   ldb rl5,#(-5 SHL 5)
0022 CD80            32   ldb rl5,#(-5 SHL K)
             **** ERROR  120
0024 CD00            33   ldb rl5,#(-5 SHL SIZEOF REC)
             **** ERROR  120
0026 CD00            34   ldb rl5,#(-5 SHL 16)
0028 CDFE            35   ldb rl5,#(%7F SHL 1)
002A CDE0            36   ldb rl5,#(%7F SHL 5)
             **** ERROR  120
002C CD80            37   ldb rl5,#(%7F SHL K)
             **** ERROR  120
002E CD00            38   ldb rl5,#(%7F SHL SIZEOF REC)
             **** ERROR  120
0030 CD00            39   ldb rl5,#(%7F SHL 16)
0032 CDFE            40   ldb rl5,#(%FF SHL 1)
             **** ERROR  120
0034 CDE0            41   ldb rl5,#(%FF SHL 5)
             **** ERROR  120
0036 CD80            42   ldb rl5,#(%FF SHL K)
             **** ERROR  120
0038 CD00            43   ldb rl5,#(%FF SHL SIZEOF REC)
003A CD00            44   ldb rl5,#(%FF SHL 16)
003C CDFE            45   ldb rl5,#(%7FFF SHL 1)
003E CDE0            46   ldb rl5,#(%7FFF SHL 5)
0040 CD80            47   ldb rl5,#(%7FFF SHL K)
0042 CD00            48   ldb rl5,#(%7FFF SHL SIZEOF REC)
0044 CD00            49   ldb rl5,#(%7FFF SHL 16)
0046 CDFE            50   ldb rl5,#(%FFFF SHL 1)
0048 CDE0            51   ldb rl5,#(%FFFF SHL 5)
004A CD80            52   ldb rl5,#(%FFFF SHL K)
004C CD00            53   ldb rl5,#(%FFFF SHL SIZEOF REC)
004E CD00            54   ldb rl5,#(%FFFF SHL 16)
0050 CD00            55   ldb rl5,#(%8000 SHL 1)
0052 CD00            56   ldb rl5,#(%8000 SHL 5)
0054 CD00            57   ldb rl5,#(%8000 SHL K)
0056 CD00            58   ldb rl5,#(%8000 SHL SIZEOF REC)
0058 CD00            59   ldb rl5,#(%8000 SHL 16)
005A CDF0            60   ldb rl5,#(%12345678 SHL 1)
             **** ERROR  120
005C CD00            61   ldb rl5,#(%12345678 SHL 5)
             **** ERROR  120
005E CD00            62   ldb rl5,#(%12345678 SHL K)
             **** ERROR  120
0060 CD00            63   ldb rl5,#(%12345678 SHL SIZEOF REC)
             **** ERROR  120
0062 CD00            64   ldb rl5,#(%12345678 SHL 16)
0064 CDFE            65   ldb rl5,#(%FFFFFFFF SHL 1)
0066 CDE0            66   ldb rl5,#(%FFFFFFFF SHL 5)
0068 CD80            67   ldb rl5,#(%FFFFFFFF SHL K)
006A CD00            68   ldb rl5,#(%FFFFFFFF SHL SIZEOF REC)
006C CD00            69   ldb rl5,#(%FFFFFFFF SHL 16)
006E CD82            70   ldb rl5,#('A' SHL 1)
0070 CD20            71   ldb rl5,#('A' SHL 5)
             **** ERROR  120
0072 CD80            72   ldb rl5,#('A' SHL K)
             **** ERROR  120
0074 CD00            73   ldb rl5,#('A' SHL SIZEOF REC)
             **** ERROR  120
0076 CD00            74   ldb rl5,#('A' SHL 16)
0078 CD84            75   ldb rl5,#('AB' SHL 1)
             **** ERROR  120
007A CD40            76   ldb rl5,#('AB' SHL 5)
             **** ERROR  120
007C CD00            77   ldb rl5,#('AB' SHL K)
             **** ERROR  120
007E CD00            78   ldb rl5,#('AB' SHL SIZEOF REC)
             **** ERROR  120
0080 CD00            79   ldb rl5,#('AB' SHL 16)
0082 CD0E            80   ldb rl5,#(K SHL 1)
0084 CDE0            81   ldb rl5,#(K SHL 5)
0086 CD80            82   ldb rl5,#(K SHL K)
             **** ERROR  120
0088 CD00            83   ldb rl5,#(K SHL SIZEOF REC)
             **** ERROR  120
008A CD00            84   ldb rl5,#(K SHL 16)
008C CDFA            85   ldb rl5,#(KN SHL 1)
008E CDA0            86   ldb rl5,#(KN SHL 5)
0090 CD80            87   ldb rl5,#(KN SHL K)
             **** ERROR  120
0092 CD00            88   ldb rl5,#(KN SHL SIZEOF REC)
             **** ERROR  120
0094 CD00            89   ldb rl5,#(KN SHL 16)
0096 CD10            90   ldb rl5,#(SIZEOF REC SHL 1)
0098 CD00            91   ldb rl5,#(SIZEOF REC SHL 5)
             **** ERROR  120
009A CD00            92   ldb rl5,#(SIZEOF REC SHL K)
             **** ERROR  120
009C CD00            93   ldb rl5,#(SIZEOF REC SHL SIZEOF REC)
             **** ERROR  120
009E CD00            94   ldb rl5,#(SIZEOF REC SHL 16)
00A0 CD00            95   ldb rl5,#(back SHL 1)
             **** ERROR  110
00A2 CD00            96   ldb rl5,#(back SHL 5)
             **** ERROR  110
00A4 CD00            97   ldb rl5,#(back SHL K)
             **** ERROR  110
00A6 CD00            98   ldb rl5,#(back SHL SIZEOF REC)
             **** ERROR  110
00A8 CD00            99   ldb rl5,#(back SHL 16)
             **** ERROR  110
00AA CD00           100   ldb rl5,#(fwd SHL 1)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(fwd SHL 5)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(fwd SHL K)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(fwd SHL SIZEOF REC)
             **** ERROR  110
00B2 CD00           104   ldb rl5,#(fwd SHL 16)
             **** ERROR  110
00B4 CD00           105   ldb rl5,#(xdat SHL 1)
             **** ERROR  110
00B6 CD00           106   ldb rl5,#(xdat SHL 5)
             **** ERROR  110
00B8 CD00           107   ldb rl5,#(xdat SHL K)
             **** ERROR  110
00BA CD00           108   ldb rl5,#(xdat SHL SIZEOF REC)
             **** ERROR  110
00BC CD00           109   ldb rl5,#(xdat SHL 16)
             **** ERROR  110
00BE CD00           110   ldb rl5,#(other SHL 1)
             **** ERROR  110
00C0 CD00           111   ldb rl5,#(other SHL 5)
             **** ERROR  110
00C2 CD00           112   ldb rl5,#(other SHL K)
             **** ERROR  110
00C4 CD00           113   ldb rl5,#(other SHL SIZEOF REC)
             **** ERROR  110
00C6 CD00           114   ldb rl5,#(other SHL 16)
             **** ERROR  110
00C8 CD42           115   ldb rl5,#(33 SHL 1)
00CA CD20           116   ldb rl5,#(33 SHL 5)
             **** ERROR  120
00CC CD80           117   ldb rl5,#(33 SHL K)
             **** ERROR  120
00CE CD00           118   ldb rl5,#(33 SHL SIZEOF REC)
             **** ERROR  120
00D0 CD00           119   ldb rl5,#(33 SHL 16)
00D2 CD20           120   ldb rl5,#(16 SHL 1)
00D4 CD00           121   ldb rl5,#(16 SHL 5)
             **** ERROR  120
00D6 CD00           122   ldb rl5,#(16 SHL K)
             **** ERROR  120
00D8 CD00           123   ldb rl5,#(16 SHL SIZEOF REC)
             **** ERROR  120
00DA CD00           124   ldb rl5,#(16 SHL 16)
00DC CD40           125   ldb rl5,#(32 SHL 1)
00DE CD00           126   ldb rl5,#(32 SHL 5)
             **** ERROR  120
00E0 CD00           127   ldb rl5,#(32 SHL K)
             **** ERROR  120
00E2 CD00           128   ldb rl5,#(32 SHL SIZEOF REC)
             **** ERROR  120
00E4 CD00           129   ldb rl5,#(32 SHL 16)
                    130 fwd:
00E6 9E08           131   ret
00E8                132 END tproc
                    133 END t

  58 errors
Assembly complete
