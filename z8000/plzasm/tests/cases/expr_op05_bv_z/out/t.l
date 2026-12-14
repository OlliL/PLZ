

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
0000 0000            15   wval 0 SHL 1
0002 0000            16   wval 0 SHL 5
0004 0000            17   wval 0 SHL K
0006 0000            18   wval 0 SHL SIZEOF REC
0008 0000            19   wval 0 SHL 16
000A 0002            20   wval 1 SHL 1
000C 0020            21   wval 1 SHL 5
000E 0080            22   wval 1 SHL K
0010 0100            23   wval 1 SHL SIZEOF REC
0012 0000            24   wval 1 SHL 16
0014 000A            25   wval 5 SHL 1
0016 00A0            26   wval 5 SHL 5
0018 0280            27   wval 5 SHL K
001A 0500            28   wval 5 SHL SIZEOF REC
001C 0000            29   wval 5 SHL 16
001E FFF6            30   wval -5 SHL 1
0020 FF60            31   wval -5 SHL 5
0022 FD80            32   wval -5 SHL K
0024 FB00            33   wval -5 SHL SIZEOF REC
0026 0000            34   wval -5 SHL 16
0028 00FE            35   wval %7F SHL 1
002A 0FE0            36   wval %7F SHL 5
002C 3F80            37   wval %7F SHL K
002E 7F00            38   wval %7F SHL SIZEOF REC
0030 0000            39   wval %7F SHL 16
0032 01FE            40   wval %FF SHL 1
0034 1FE0            41   wval %FF SHL 5
0036 7F80            42   wval %FF SHL K
0038 FF00            43   wval %FF SHL SIZEOF REC
003A 0000            44   wval %FF SHL 16
003C FFFE            45   wval %7FFF SHL 1
003E FFE0            46   wval %7FFF SHL 5
0040 FF80            47   wval %7FFF SHL K
0042 FF00            48   wval %7FFF SHL SIZEOF REC
0044 0000            49   wval %7FFF SHL 16
0046 FFFE            50   wval %FFFF SHL 1
0048 FFE0            51   wval %FFFF SHL 5
004A FF80            52   wval %FFFF SHL K
004C FF00            53   wval %FFFF SHL SIZEOF REC
004E 0000            54   wval %FFFF SHL 16
0050 0000            55   wval %8000 SHL 1
0052 0000            56   wval %8000 SHL 5
0054 0000            57   wval %8000 SHL K
0056 0000            58   wval %8000 SHL SIZEOF REC
0058 0000            59   wval %8000 SHL 16
005A ACF0            60   wval %12345678 SHL 1
005C CF00            61   wval %12345678 SHL 5
005E 3C00            62   wval %12345678 SHL K
0060 7800            63   wval %12345678 SHL SIZEOF REC
0062 0000            64   wval %12345678 SHL 16
0064 FFFE            65   wval %FFFFFFFF SHL 1
0066 FFE0            66   wval %FFFFFFFF SHL 5
0068 FF80            67   wval %FFFFFFFF SHL K
006A FF00            68   wval %FFFFFFFF SHL SIZEOF REC
006C 0000            69   wval %FFFFFFFF SHL 16
006E 0082            70   wval 'A' SHL 1
0070 0820            71   wval 'A' SHL 5
0072 2080            72   wval 'A' SHL K
0074 4100            73   wval 'A' SHL SIZEOF REC
0076 0000            74   wval 'A' SHL 16
0078 8284            75   wval 'AB' SHL 1
007A 2840            76   wval 'AB' SHL 5
007C A100            77   wval 'AB' SHL K
007E 4200            78   wval 'AB' SHL SIZEOF REC
0080 0000            79   wval 'AB' SHL 16
0082 000E            80   wval K SHL 1
0084 00E0            81   wval K SHL 5
0086 0380            82   wval K SHL K
0088 0700            83   wval K SHL SIZEOF REC
008A 0000            84   wval K SHL 16
008C FFFA            85   wval KN SHL 1
008E FFA0            86   wval KN SHL 5
0090 FE80            87   wval KN SHL K
0092 FD00            88   wval KN SHL SIZEOF REC
0094 0000            89   wval KN SHL 16
0096 0010            90   wval SIZEOF REC SHL 1
0098 0100            91   wval SIZEOF REC SHL 5
009A 0400            92   wval SIZEOF REC SHL K
009C 0800            93   wval SIZEOF REC SHL SIZEOF REC
009E 0000            94   wval SIZEOF REC SHL 16
00A0 0000            95   wval back SHL 1
             **** ERROR  110
00A2 0000            96   wval back SHL 5
             **** ERROR  110
00A4 0000            97   wval back SHL K
             **** ERROR  110
00A6 0000            98   wval back SHL SIZEOF REC
             **** ERROR  110
00A8 0000            99   wval back SHL 16
             **** ERROR  110
00AA 0000           100   wval fwd SHL 1
             **** ERROR  110
00AC 0000           101   wval fwd SHL 5
             **** ERROR  110
00AE 0000           102   wval fwd SHL K
             **** ERROR  110
00B0 0000           103   wval fwd SHL SIZEOF REC
             **** ERROR  110
00B2 0000           104   wval fwd SHL 16
             **** ERROR  110
00B4 0000           105   wval xdat SHL 1
             **** ERROR  110
00B6 0000           106   wval xdat SHL 5
             **** ERROR  110
00B8 0000           107   wval xdat SHL K
             **** ERROR  110
00BA 0000           108   wval xdat SHL SIZEOF REC
             **** ERROR  110
00BC 0000           109   wval xdat SHL 16
             **** ERROR  110
00BE 0000           110   wval other SHL 1
             **** ERROR  110
00C0 0000           111   wval other SHL 5
             **** ERROR  110
00C2 0000           112   wval other SHL K
             **** ERROR  110
00C4 0000           113   wval other SHL SIZEOF REC
             **** ERROR  110
00C6 0000           114   wval other SHL 16
             **** ERROR  110
00C8 0000           115   wval 33 SHL 1
00CA 0000           116   wval 33 SHL 5
00CC 0000           117   wval 33 SHL K
00CE 0000           118   wval 33 SHL SIZEOF REC
00D0 0000           119   wval 33 SHL 16
00D2 0000           120   wval 16 SHL 1
00D4 0000           121   wval 16 SHL 5
00D6 0000           122   wval 16 SHL K
00D8 0000           123   wval 16 SHL SIZEOF REC
00DA 0000           124   wval 16 SHL 16
00DC 0000           125   wval 32 SHL 1
00DE 0000           126   wval 32 SHL 5
00E0 0000           127   wval 32 SHL K
00E2 0000           128   wval 32 SHL SIZEOF REC
00E4 0000           129   wval 32 SHL 16
                    130 fwd:
00E6 9E08           131   ret
00E8                132 END tproc
                    133 END t

  20 errors
Assembly complete
