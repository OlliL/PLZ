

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
0000 0000            15   wval 0 SHR 1
0002 0000            16   wval 0 SHR 5
0004 0000            17   wval 0 SHR K
0006 0000            18   wval 0 SHR SIZEOF REC
0008 0000            19   wval 0 SHR 16
000A 0000            20   wval 1 SHR 1
000C 0000            21   wval 1 SHR 5
000E 0000            22   wval 1 SHR K
0010 0000            23   wval 1 SHR SIZEOF REC
0012 0000            24   wval 1 SHR 16
0014 0002            25   wval 5 SHR 1
0016 0000            26   wval 5 SHR 5
0018 0000            27   wval 5 SHR K
001A 0000            28   wval 5 SHR SIZEOF REC
001C 0000            29   wval 5 SHR 16
001E FFFD            30   wval -5 SHR 1
0020 FFFF            31   wval -5 SHR 5
0022 FFFF            32   wval -5 SHR K
0024 FFFF            33   wval -5 SHR SIZEOF REC
0026 FFFF            34   wval -5 SHR 16
0028 003F            35   wval %7F SHR 1
002A 0003            36   wval %7F SHR 5
002C 0000            37   wval %7F SHR K
002E 0000            38   wval %7F SHR SIZEOF REC
0030 0000            39   wval %7F SHR 16
0032 007F            40   wval %FF SHR 1
0034 0007            41   wval %FF SHR 5
0036 0001            42   wval %FF SHR K
0038 0000            43   wval %FF SHR SIZEOF REC
003A 0000            44   wval %FF SHR 16
003C 3FFF            45   wval %7FFF SHR 1
003E 03FF            46   wval %7FFF SHR 5
0040 00FF            47   wval %7FFF SHR K
0042 007F            48   wval %7FFF SHR SIZEOF REC
0044 0000            49   wval %7FFF SHR 16
0046 7FFF            50   wval %FFFF SHR 1
0048 07FF            51   wval %FFFF SHR 5
004A 01FF            52   wval %FFFF SHR K
004C 00FF            53   wval %FFFF SHR SIZEOF REC
004E 0000            54   wval %FFFF SHR 16
0050 4000            55   wval %8000 SHR 1
0052 0400            56   wval %8000 SHR 5
0054 0100            57   wval %8000 SHR K
0056 0080            58   wval %8000 SHR SIZEOF REC
0058 0000            59   wval %8000 SHR 16
005A 2B3C            60   wval %12345678 SHR 1
005C A2B3            61   wval %12345678 SHR 5
005E 68AC            62   wval %12345678 SHR K
0060 3456            63   wval %12345678 SHR SIZEOF REC
0062 1234            64   wval %12345678 SHR 16
0064 FFFF            65   wval %FFFFFFFF SHR 1
0066 FFFF            66   wval %FFFFFFFF SHR 5
0068 FFFF            67   wval %FFFFFFFF SHR K
006A FFFF            68   wval %FFFFFFFF SHR SIZEOF REC
006C FFFF            69   wval %FFFFFFFF SHR 16
006E 0020            70   wval 'A' SHR 1
0070 0002            71   wval 'A' SHR 5
0072 0000            72   wval 'A' SHR K
0074 0000            73   wval 'A' SHR SIZEOF REC
0076 0000            74   wval 'A' SHR 16
0078 20A1            75   wval 'AB' SHR 1
007A 020A            76   wval 'AB' SHR 5
007C 0082            77   wval 'AB' SHR K
007E 0041            78   wval 'AB' SHR SIZEOF REC
0080 0000            79   wval 'AB' SHR 16
0082 0003            80   wval K SHR 1
0084 0000            81   wval K SHR 5
0086 0000            82   wval K SHR K
0088 0000            83   wval K SHR SIZEOF REC
008A 0000            84   wval K SHR 16
008C FFFE            85   wval KN SHR 1
008E FFFF            86   wval KN SHR 5
0090 FFFF            87   wval KN SHR K
0092 FFFF            88   wval KN SHR SIZEOF REC
0094 FFFF            89   wval KN SHR 16
0096 0004            90   wval SIZEOF REC SHR 1
0098 0000            91   wval SIZEOF REC SHR 5
009A 0000            92   wval SIZEOF REC SHR K
009C 0000            93   wval SIZEOF REC SHR SIZEOF REC
009E 0000            94   wval SIZEOF REC SHR 16
00A0 0000            95   wval back SHR 1
             **** ERROR  110
00A2 0000            96   wval back SHR 5
             **** ERROR  110
00A4 0000            97   wval back SHR K
             **** ERROR  110
00A6 0000            98   wval back SHR SIZEOF REC
             **** ERROR  110
00A8 0000            99   wval back SHR 16
             **** ERROR  110
00AA 0000           100   wval fwd SHR 1
             **** ERROR  110
00AC 0000           101   wval fwd SHR 5
             **** ERROR  110
00AE 0000           102   wval fwd SHR K
             **** ERROR  110
00B0 0000           103   wval fwd SHR SIZEOF REC
             **** ERROR  110
00B2 0000           104   wval fwd SHR 16
             **** ERROR  110
00B4 0000           105   wval xdat SHR 1
             **** ERROR  110
00B6 0000           106   wval xdat SHR 5
             **** ERROR  110
00B8 0000           107   wval xdat SHR K
             **** ERROR  110
00BA 0000           108   wval xdat SHR SIZEOF REC
             **** ERROR  110
00BC 0000           109   wval xdat SHR 16
             **** ERROR  110
00BE 0000           110   wval other SHR 1
             **** ERROR  110
00C0 0000           111   wval other SHR 5
             **** ERROR  110
00C2 0000           112   wval other SHR K
             **** ERROR  110
00C4 0000           113   wval other SHR SIZEOF REC
             **** ERROR  110
00C6 0000           114   wval other SHR 16
             **** ERROR  110
00C8 0000           115   wval 33 SHR 1
00CA 0000           116   wval 33 SHR 5
00CC 0000           117   wval 33 SHR K
00CE 0000           118   wval 33 SHR SIZEOF REC
00D0 0000           119   wval 33 SHR 16
00D2 0000           120   wval 16 SHR 1
00D4 0000           121   wval 16 SHR 5
00D6 0000           122   wval 16 SHR K
00D8 0000           123   wval 16 SHR SIZEOF REC
00DA 0000           124   wval 16 SHR 16
00DC 0000           125   wval 32 SHR 1
00DE 0000           126   wval 32 SHR 5
00E0 0000           127   wval 32 SHR K
00E2 0000           128   wval 32 SHR SIZEOF REC
00E4 0000           129   wval 32 SHR 16
                    130 fwd:
00E6 9E08           131   ret
00E8                132 END tproc
                    133 END t

  20 errors
Assembly complete
