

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
0000 0000            15   wval -0
0002 FFFF            16   wval -1
0004 FFFB            17   wval -5
0006 0005            18   wval --5
0008 FF81            19   wval -%7F
000A FF01            20   wval -%FF
000C 8001            21   wval -%7FFF
000E 0001            22   wval -%FFFF
0010 8000            23   wval -%8000
0012 A988            24   wval -%12345678
0014 0001            25   wval -%FFFFFFFF
0016 FFBF            26   wval -'A'
0018 BEBE            27   wval -'AB'
001A FFF9            28   wval -K
001C 0003            29   wval -KN
001E FFF8            30   wval -SIZEOF REC
0020 0000            31   wval -back
             **** ERROR  110
0022 0000            32   wval -fwd
             **** ERROR  110
0024 0000            33   wval -xdat
             **** ERROR  110
0026 0000            34   wval -other
             **** ERROR  110
0028 FFDF            35   wval -33
002A FFF0            36   wval -16
002C FFE0            37   wval -32
002E 0000            38   wval +0
0030 0001            39   wval +1
0032 0005            40   wval +5
0034 FFFB            41   wval +-5
0036 007F            42   wval +%7F
0038 00FF            43   wval +%FF
003A 7FFF            44   wval +%7FFF
003C FFFF            45   wval +%FFFF
003E 8000            46   wval +%8000
0040 5678            47   wval +%12345678
0042 FFFF            48   wval +%FFFFFFFF
0044 0041            49   wval +'A'
0046 4142            50   wval +'AB'
0048 0007            51   wval +K
004A FFFD            52   wval +KN
004C 0008            53   wval +SIZEOF REC
004E 0000'           54   wval +back
0050 0114'           55   wval +fwd
0052 0000*           56   wval +xdat
0054 0000'           57   wval +other
0056 0021            58   wval +33
0058 0010            59   wval +16
005A 0020            60   wval +32
005C FFFF            61   wval LNOT 0
005E FFFE            62   wval LNOT 1
0060 FFFA            63   wval LNOT 5
0062 0004            64   wval LNOT -5
0064 FF80            65   wval LNOT %7F
0066 FF00            66   wval LNOT %FF
0068 8000            67   wval LNOT %7FFF
006A 0000            68   wval LNOT %FFFF
006C 7FFF            69   wval LNOT %8000
006E A987            70   wval LNOT %12345678
0070 0000            71   wval LNOT %FFFFFFFF
0072 FFBE            72   wval LNOT 'A'
0074 BEBD            73   wval LNOT 'AB'
0076 FFF8            74   wval LNOT K
0078 0002            75   wval LNOT KN
007A FFF7            76   wval LNOT SIZEOF REC
007C 0000            77   wval LNOT back
             **** ERROR  110
007E 0000            78   wval LNOT fwd
             **** ERROR  110
0080 0000            79   wval LNOT xdat
             **** ERROR  110
0082 0000            80   wval LNOT other
             **** ERROR  110
0084 FFDE            81   wval LNOT 33
0086 FFEF            82   wval LNOT 16
0088 FFDF            83   wval LNOT 32
008A 0000            84   wval - -0
008C 0001            85   wval - -1
008E 0005            86   wval - -5
0090 FFFB            87   wval - --5
0092 007F            88   wval - -%7F
0094 00FF            89   wval - -%FF
0096 7FFF            90   wval - -%7FFF
0098 FFFF            91   wval - -%FFFF
009A 8000            92   wval - -%8000
009C 5678            93   wval - -%12345678
009E FFFF            94   wval - -%FFFFFFFF
00A0 0041            95   wval - -'A'
00A2 4142            96   wval - -'AB'
00A4 0007            97   wval - -K
00A6 FFFD            98   wval - -KN
00A8 0008            99   wval - -SIZEOF REC
00AA 0000           100   wval - -back
             **** ERROR  110
00AC 0000           101   wval - -fwd
             **** ERROR  110
00AE 0000           102   wval - -xdat
             **** ERROR  110
00B0 0000           103   wval - -other
             **** ERROR  110
00B2 0021           104   wval - -33
00B4 0010           105   wval - -16
00B6 0020           106   wval - -32
00B8 0000           107   wval LNOT LNOT 0
00BA 0001           108   wval LNOT LNOT 1
00BC 0005           109   wval LNOT LNOT 5
00BE FFFB           110   wval LNOT LNOT -5
00C0 007F           111   wval LNOT LNOT %7F
00C2 00FF           112   wval LNOT LNOT %FF
00C4 7FFF           113   wval LNOT LNOT %7FFF
00C6 FFFF           114   wval LNOT LNOT %FFFF
00C8 8000           115   wval LNOT LNOT %8000
00CA 5678           116   wval LNOT LNOT %12345678
00CC FFFF           117   wval LNOT LNOT %FFFFFFFF
00CE 0041           118   wval LNOT LNOT 'A'
00D0 4142           119   wval LNOT LNOT 'AB'
00D2 0007           120   wval LNOT LNOT K
00D4 FFFD           121   wval LNOT LNOT KN
00D6 0008           122   wval LNOT LNOT SIZEOF REC
00D8 0000           123   wval LNOT LNOT back
             **** ERROR  110
00DA 0000           124   wval LNOT LNOT fwd
             **** ERROR  110
00DC 0000           125   wval LNOT LNOT xdat
             **** ERROR  110
00DE 0000           126   wval LNOT LNOT other
             **** ERROR  110
00E0 0021           127   wval LNOT LNOT 33
00E2 0010           128   wval LNOT LNOT 16
00E4 0020           129   wval LNOT LNOT 32
00E6 0000           130   wval -(0)
00E8 FFFF           131   wval -(1)
00EA FFFB           132   wval -(5)
00EC 0005           133   wval -(-5)
00EE FF81           134   wval -(%7F)
00F0 FF01           135   wval -(%FF)
00F2 8001           136   wval -(%7FFF)
00F4 0001           137   wval -(%FFFF)
00F6 8000           138   wval -(%8000)
00F8 A988           139   wval -(%12345678)
00FA 0001           140   wval -(%FFFFFFFF)
00FC FFBF           141   wval -('A')
00FE BEBE           142   wval -('AB')
0100 FFF9           143   wval -(K)
0102 0003           144   wval -(KN)
0104 FFF8           145   wval -(SIZEOF REC)
0106 0000           146   wval -(back)
             **** ERROR  110
0108 0000           147   wval -(fwd)
             **** ERROR  110
010A 0000           148   wval -(xdat)
             **** ERROR  110
010C 0000           149   wval -(other)
             **** ERROR  110
010E FFDF           150   wval -(33)
0110 FFF0           151   wval -(16)
0112 FFE0           152   wval -(32)
                    153 fwd:
0114 9E08           154   ret
0116                155 END tproc
                    156 END t

  20 errors
Assembly complete
