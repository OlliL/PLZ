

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
0000 CD00            15   ldb rl5,#(0 SHR 1)
0002 CD00            16   ldb rl5,#(0 SHR 5)
0004 CD00            17   ldb rl5,#(0 SHR K)
0006 CD00            18   ldb rl5,#(0 SHR SIZEOF REC)
0008 CD00            19   ldb rl5,#(0 SHR 16)
000A CD00            20   ldb rl5,#(1 SHR 1)
000C CD00            21   ldb rl5,#(1 SHR 5)
000E CD00            22   ldb rl5,#(1 SHR K)
0010 CD00            23   ldb rl5,#(1 SHR SIZEOF REC)
0012 CD00            24   ldb rl5,#(1 SHR 16)
0014 CD02            25   ldb rl5,#(5 SHR 1)
0016 CD00            26   ldb rl5,#(5 SHR 5)
0018 CD00            27   ldb rl5,#(5 SHR K)
001A CD00            28   ldb rl5,#(5 SHR SIZEOF REC)
001C CD00            29   ldb rl5,#(5 SHR 16)
001E CDFD            30   ldb rl5,#(-5 SHR 1)
0020 CDFF            31   ldb rl5,#(-5 SHR 5)
0022 CDFF            32   ldb rl5,#(-5 SHR K)
0024 CDFF            33   ldb rl5,#(-5 SHR SIZEOF REC)
0026 CDFF            34   ldb rl5,#(-5 SHR 16)
0028 CD3F            35   ldb rl5,#(%7F SHR 1)
002A CD03            36   ldb rl5,#(%7F SHR 5)
002C CD00            37   ldb rl5,#(%7F SHR K)
002E CD00            38   ldb rl5,#(%7F SHR SIZEOF REC)
0030 CD00            39   ldb rl5,#(%7F SHR 16)
0032 CD7F            40   ldb rl5,#(%FF SHR 1)
0034 CD07            41   ldb rl5,#(%FF SHR 5)
0036 CD01            42   ldb rl5,#(%FF SHR K)
0038 CD00            43   ldb rl5,#(%FF SHR SIZEOF REC)
003A CD00            44   ldb rl5,#(%FF SHR 16)
003C CDFF            45   ldb rl5,#(%7FFF SHR 1)
             **** ERROR  120
003E CDFF            46   ldb rl5,#(%7FFF SHR 5)
             **** ERROR  120
0040 CDFF            47   ldb rl5,#(%7FFF SHR K)
0042 CD7F            48   ldb rl5,#(%7FFF SHR SIZEOF REC)
0044 CD00            49   ldb rl5,#(%7FFF SHR 16)
0046 CDFF            50   ldb rl5,#(%FFFF SHR 1)
             **** ERROR  120
0048 CDFF            51   ldb rl5,#(%FFFF SHR 5)
             **** ERROR  120
004A CDFF            52   ldb rl5,#(%FFFF SHR K)
             **** ERROR  120
004C CDFF            53   ldb rl5,#(%FFFF SHR SIZEOF REC)
004E CD00            54   ldb rl5,#(%FFFF SHR 16)
0050 CD00            55   ldb rl5,#(%8000 SHR 1)
             **** ERROR  120
0052 CD00            56   ldb rl5,#(%8000 SHR 5)
             **** ERROR  120
0054 CD00            57   ldb rl5,#(%8000 SHR K)
             **** ERROR  120
0056 CD80            58   ldb rl5,#(%8000 SHR SIZEOF REC)
0058 CD00            59   ldb rl5,#(%8000 SHR 16)
005A CD3C            60   ldb rl5,#(%12345678 SHR 1)
             **** ERROR  120
005C CDB3            61   ldb rl5,#(%12345678 SHR 5)
             **** ERROR  120
005E CDAC            62   ldb rl5,#(%12345678 SHR K)
             **** ERROR  120
0060 CD56            63   ldb rl5,#(%12345678 SHR SIZEOF REC)
             **** ERROR  120
0062 CD34            64   ldb rl5,#(%12345678 SHR 16)
             **** ERROR  120
0064 CDFF            65   ldb rl5,#(%FFFFFFFF SHR 1)
0066 CDFF            66   ldb rl5,#(%FFFFFFFF SHR 5)
0068 CDFF            67   ldb rl5,#(%FFFFFFFF SHR K)
006A CDFF            68   ldb rl5,#(%FFFFFFFF SHR SIZEOF REC)
006C CDFF            69   ldb rl5,#(%FFFFFFFF SHR 16)
006E CD20            70   ldb rl5,#('A' SHR 1)
0070 CD02            71   ldb rl5,#('A' SHR 5)
0072 CD00            72   ldb rl5,#('A' SHR K)
0074 CD00            73   ldb rl5,#('A' SHR SIZEOF REC)
0076 CD00            74   ldb rl5,#('A' SHR 16)
0078 CDA1            75   ldb rl5,#('AB' SHR 1)
             **** ERROR  120
007A CD0A            76   ldb rl5,#('AB' SHR 5)
             **** ERROR  120
007C CD82            77   ldb rl5,#('AB' SHR K)
007E CD41            78   ldb rl5,#('AB' SHR SIZEOF REC)
0080 CD00            79   ldb rl5,#('AB' SHR 16)
0082 CD03            80   ldb rl5,#(K SHR 1)
0084 CD00            81   ldb rl5,#(K SHR 5)
0086 CD00            82   ldb rl5,#(K SHR K)
0088 CD00            83   ldb rl5,#(K SHR SIZEOF REC)
008A CD00            84   ldb rl5,#(K SHR 16)
008C CDFE            85   ldb rl5,#(KN SHR 1)
008E CDFF            86   ldb rl5,#(KN SHR 5)
0090 CDFF            87   ldb rl5,#(KN SHR K)
0092 CDFF            88   ldb rl5,#(KN SHR SIZEOF REC)
0094 CDFF            89   ldb rl5,#(KN SHR 16)
0096 CD04            90   ldb rl5,#(SIZEOF REC SHR 1)
0098 CD00            91   ldb rl5,#(SIZEOF REC SHR 5)
009A CD00            92   ldb rl5,#(SIZEOF REC SHR K)
009C CD00            93   ldb rl5,#(SIZEOF REC SHR SIZEOF REC)
009E CD00            94   ldb rl5,#(SIZEOF REC SHR 16)
00A0 CD00            95   ldb rl5,#(back SHR 1)
             **** ERROR  110
00A2 CD00            96   ldb rl5,#(back SHR 5)
             **** ERROR  110
00A4 CD00            97   ldb rl5,#(back SHR K)
             **** ERROR  110
00A6 CD00            98   ldb rl5,#(back SHR SIZEOF REC)
             **** ERROR  110
00A8 CD00            99   ldb rl5,#(back SHR 16)
             **** ERROR  110
00AA CD00           100   ldb rl5,#(fwd SHR 1)
             **** ERROR  110
00AC CD00           101   ldb rl5,#(fwd SHR 5)
             **** ERROR  110
00AE CD00           102   ldb rl5,#(fwd SHR K)
             **** ERROR  110
00B0 CD00           103   ldb rl5,#(fwd SHR SIZEOF REC)
             **** ERROR  110
00B2 CD00           104   ldb rl5,#(fwd SHR 16)
             **** ERROR  110
00B4 CD00           105   ldb rl5,#(xdat SHR 1)
             **** ERROR  110
00B6 CD00           106   ldb rl5,#(xdat SHR 5)
             **** ERROR  110
00B8 CD00           107   ldb rl5,#(xdat SHR K)
             **** ERROR  110
00BA CD00           108   ldb rl5,#(xdat SHR SIZEOF REC)
             **** ERROR  110
00BC CD00           109   ldb rl5,#(xdat SHR 16)
             **** ERROR  110
00BE CD00           110   ldb rl5,#(other SHR 1)
             **** ERROR  110
00C0 CD00           111   ldb rl5,#(other SHR 5)
             **** ERROR  110
00C2 CD00           112   ldb rl5,#(other SHR K)
             **** ERROR  110
00C4 CD00           113   ldb rl5,#(other SHR SIZEOF REC)
             **** ERROR  110
00C6 CD00           114   ldb rl5,#(other SHR 16)
             **** ERROR  110
00C8 CD10           115   ldb rl5,#(33 SHR 1)
00CA CD01           116   ldb rl5,#(33 SHR 5)
00CC CD00           117   ldb rl5,#(33 SHR K)
00CE CD00           118   ldb rl5,#(33 SHR SIZEOF REC)
00D0 CD00           119   ldb rl5,#(33 SHR 16)
00D2 CD08           120   ldb rl5,#(16 SHR 1)
00D4 CD00           121   ldb rl5,#(16 SHR 5)
00D6 CD00           122   ldb rl5,#(16 SHR K)
00D8 CD00           123   ldb rl5,#(16 SHR SIZEOF REC)
00DA CD00           124   ldb rl5,#(16 SHR 16)
00DC CD10           125   ldb rl5,#(32 SHR 1)
00DE CD01           126   ldb rl5,#(32 SHR 5)
00E0 CD00           127   ldb rl5,#(32 SHR K)
00E2 CD00           128   ldb rl5,#(32 SHR SIZEOF REC)
00E4 CD00           129   ldb rl5,#(32 SHR 16)
                    130 fwd:
00E6 9E08           131   ret
00E8                132 END tproc
                    133 END t

  35 errors
Assembly complete
