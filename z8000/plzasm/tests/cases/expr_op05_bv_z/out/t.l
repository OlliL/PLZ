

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
0000 0000            15   wval 0 SHL 0
0002 0000            16   wval 0 SHL 1
0004 0000            17   wval 0 SHL 5
0006 0000            18   wval 0 SHL 'A'
0008 0000            19   wval 0 SHL K
000A 0000            20   wval 0 SHL SIZEOF REC
000C 0000            21   wval 0 SHL 33
000E 0000            22   wval 0 SHL 16
0010 0000            23   wval 0 SHL 32
0012 0001            24   wval 1 SHL 0
0014 0002            25   wval 1 SHL 1
0016 0020            26   wval 1 SHL 5
0018 0000            27   wval 1 SHL 'A'
001A 0080            28   wval 1 SHL K
001C 0100            29   wval 1 SHL SIZEOF REC
001E 0000            30   wval 1 SHL 33
0020 0000            31   wval 1 SHL 16
0022 0000            32   wval 1 SHL 32
0024 0005            33   wval 5 SHL 0
0026 000A            34   wval 5 SHL 1
0028 00A0            35   wval 5 SHL 5
002A 0000            36   wval 5 SHL 'A'
002C 0280            37   wval 5 SHL K
002E 0500            38   wval 5 SHL SIZEOF REC
0030 0000            39   wval 5 SHL 33
0032 0000            40   wval 5 SHL 16
0034 0000            41   wval 5 SHL 32
0036 FFFB            42   wval -5 SHL 0
0038 FFF6            43   wval -5 SHL 1
003A FF60            44   wval -5 SHL 5
003C 0000            45   wval -5 SHL 'A'
003E FD80            46   wval -5 SHL K
0040 FB00            47   wval -5 SHL SIZEOF REC
0042 0000            48   wval -5 SHL 33
0044 0000            49   wval -5 SHL 16
0046 0000            50   wval -5 SHL 32
0048 007F            51   wval %7F SHL 0
004A 00FE            52   wval %7F SHL 1
004C 0FE0            53   wval %7F SHL 5
004E 0000            54   wval %7F SHL 'A'
0050 3F80            55   wval %7F SHL K
0052 7F00            56   wval %7F SHL SIZEOF REC
0054 0000            57   wval %7F SHL 33
0056 0000            58   wval %7F SHL 16
0058 0000            59   wval %7F SHL 32
005A 00FF            60   wval %FF SHL 0
005C 01FE            61   wval %FF SHL 1
005E 1FE0            62   wval %FF SHL 5
0060 0000            63   wval %FF SHL 'A'
0062 7F80            64   wval %FF SHL K
0064 FF00            65   wval %FF SHL SIZEOF REC
0066 0000            66   wval %FF SHL 33
0068 0000            67   wval %FF SHL 16
006A 0000            68   wval %FF SHL 32
006C 7FFF            69   wval %7FFF SHL 0
006E FFFE            70   wval %7FFF SHL 1
0070 FFE0            71   wval %7FFF SHL 5
0072 0000            72   wval %7FFF SHL 'A'
0074 FF80            73   wval %7FFF SHL K
0076 FF00            74   wval %7FFF SHL SIZEOF REC
0078 0000            75   wval %7FFF SHL 33
007A 0000            76   wval %7FFF SHL 16
007C 0000            77   wval %7FFF SHL 32
007E FFFF            78   wval %FFFF SHL 0
0080 FFFE            79   wval %FFFF SHL 1
0082 FFE0            80   wval %FFFF SHL 5
0084 0000            81   wval %FFFF SHL 'A'
0086 FF80            82   wval %FFFF SHL K
0088 FF00            83   wval %FFFF SHL SIZEOF REC
008A 0000            84   wval %FFFF SHL 33
008C 0000            85   wval %FFFF SHL 16
008E 0000            86   wval %FFFF SHL 32
0090 8000            87   wval %8000 SHL 0
0092 0000            88   wval %8000 SHL 1
0094 0000            89   wval %8000 SHL 5
0096 0000            90   wval %8000 SHL 'A'
0098 0000            91   wval %8000 SHL K
009A 0000            92   wval %8000 SHL SIZEOF REC
009C 0000            93   wval %8000 SHL 33
009E 0000            94   wval %8000 SHL 16
00A0 0000            95   wval %8000 SHL 32
00A2 5678            96   wval %12345678 SHL 0
00A4 ACF0            97   wval %12345678 SHL 1
00A6 CF00            98   wval %12345678 SHL 5
00A8 0000            99   wval %12345678 SHL 'A'
00AA 3C00           100   wval %12345678 SHL K
00AC 7800           101   wval %12345678 SHL SIZEOF REC
00AE 0000           102   wval %12345678 SHL 33
00B0 0000           103   wval %12345678 SHL 16
00B2 0000           104   wval %12345678 SHL 32
00B4 FFFF           105   wval %FFFFFFFF SHL 0
00B6 FFFE           106   wval %FFFFFFFF SHL 1
00B8 FFE0           107   wval %FFFFFFFF SHL 5
00BA 0000           108   wval %FFFFFFFF SHL 'A'
00BC FF80           109   wval %FFFFFFFF SHL K
00BE FF00           110   wval %FFFFFFFF SHL SIZEOF REC
00C0 0000           111   wval %FFFFFFFF SHL 33
00C2 0000           112   wval %FFFFFFFF SHL 16
00C4 0000           113   wval %FFFFFFFF SHL 32
00C6 0041           114   wval 'A' SHL 0
00C8 0082           115   wval 'A' SHL 1
00CA 0820           116   wval 'A' SHL 5
00CC 0000           117   wval 'A' SHL 'A'
00CE 2080           118   wval 'A' SHL K
00D0 4100           119   wval 'A' SHL SIZEOF REC
00D2 0000           120   wval 'A' SHL 33
00D4 0000           121   wval 'A' SHL 16
00D6 0000           122   wval 'A' SHL 32
00D8 4142           123   wval 'AB' SHL 0
00DA 8284           124   wval 'AB' SHL 1
00DC 2840           125   wval 'AB' SHL 5
00DE 0000           126   wval 'AB' SHL 'A'
00E0 A100           127   wval 'AB' SHL K
00E2 4200           128   wval 'AB' SHL SIZEOF REC
00E4 0000           129   wval 'AB' SHL 33
00E6 0000           130   wval 'AB' SHL 16
00E8 0000           131   wval 'AB' SHL 32
00EA 0007           132   wval K SHL 0
00EC 000E           133   wval K SHL 1
00EE 00E0           134   wval K SHL 5
00F0 0000           135   wval K SHL 'A'
00F2 0380           136   wval K SHL K
00F4 0700           137   wval K SHL SIZEOF REC
00F6 0000           138   wval K SHL 33
00F8 0000           139   wval K SHL 16
00FA 0000           140   wval K SHL 32
00FC FFFD           141   wval KN SHL 0
00FE FFFA           142   wval KN SHL 1
0100 FFA0           143   wval KN SHL 5
0102 0000           144   wval KN SHL 'A'
0104 FE80           145   wval KN SHL K
0106 FD00           146   wval KN SHL SIZEOF REC
0108 0000           147   wval KN SHL 33
010A 0000           148   wval KN SHL 16
010C 0000           149   wval KN SHL 32
010E 0008           150   wval SIZEOF REC SHL 0
0110 0010           151   wval SIZEOF REC SHL 1
0112 0100           152   wval SIZEOF REC SHL 5
0114 0000           153   wval SIZEOF REC SHL 'A'
0116 0400           154   wval SIZEOF REC SHL K
0118 0800           155   wval SIZEOF REC SHL SIZEOF REC
011A 0000           156   wval SIZEOF REC SHL 33
011C 0000           157   wval SIZEOF REC SHL 16
011E 0000           158   wval SIZEOF REC SHL 32
0120 0000           159   wval back SHL 0
             **** ERROR  110
0122 0000           160   wval back SHL 1
             **** ERROR  110
0124 0000           161   wval back SHL 5
             **** ERROR  110
0126 0000           162   wval back SHL 'A'
             **** ERROR  110
0128 0000           163   wval back SHL K
             **** ERROR  110
012A 0000           164   wval back SHL SIZEOF REC
             **** ERROR  110
012C 0000           165   wval back SHL 33
             **** ERROR  110
012E 0000           166   wval back SHL 16
             **** ERROR  110
0130 0000           167   wval back SHL 32
             **** ERROR  110
0132 0000           168   wval fwd SHL 0
             **** ERROR  110
0134 0000           169   wval fwd SHL 1
             **** ERROR  110
0136 0000           170   wval fwd SHL 5
             **** ERROR  110
0138 0000           171   wval fwd SHL 'A'
             **** ERROR  110
013A 0000           172   wval fwd SHL K
             **** ERROR  110
013C 0000           173   wval fwd SHL SIZEOF REC
             **** ERROR  110
013E 0000           174   wval fwd SHL 33
             **** ERROR  110
0140 0000           175   wval fwd SHL 16
             **** ERROR  110
0142 0000           176   wval fwd SHL 32
             **** ERROR  110
0144 0000           177   wval xdat SHL 0
             **** ERROR  110
0146 0000           178   wval xdat SHL 1
             **** ERROR  110
0148 0000           179   wval xdat SHL 5
             **** ERROR  110
014A 0000           180   wval xdat SHL 'A'
             **** ERROR  110
014C 0000           181   wval xdat SHL K
             **** ERROR  110
014E 0000           182   wval xdat SHL SIZEOF REC
             **** ERROR  110
0150 0000           183   wval xdat SHL 33
             **** ERROR  110
0152 0000           184   wval xdat SHL 16
             **** ERROR  110
0154 0000           185   wval xdat SHL 32
             **** ERROR  110
0156 0000           186   wval other SHL 0
             **** ERROR  110
0158 0000           187   wval other SHL 1
             **** ERROR  110
015A 0000           188   wval other SHL 5
             **** ERROR  110
015C 0000           189   wval other SHL 'A'
             **** ERROR  110
015E 0000           190   wval other SHL K
             **** ERROR  110
0160 0000           191   wval other SHL SIZEOF REC
             **** ERROR  110
0162 0000           192   wval other SHL 33
             **** ERROR  110
0164 0000           193   wval other SHL 16
             **** ERROR  110
0166 0000           194   wval other SHL 32
             **** ERROR  110
0168 0000           195   wval 33 SHL 0
016A 0000           196   wval 33 SHL 1
016C 0000           197   wval 33 SHL 5
016E 0000           198   wval 33 SHL 'A'
0170 0000           199   wval 33 SHL K
0172 0000           200   wval 33 SHL SIZEOF REC
0174 0000           201   wval 33 SHL 33
0176 0000           202   wval 33 SHL 16
0178 0000           203   wval 33 SHL 32
017A 0000           204   wval 16 SHL 0
017C 0000           205   wval 16 SHL 1
017E 0000           206   wval 16 SHL 5
0180 0000           207   wval 16 SHL 'A'
0182 0000           208   wval 16 SHL K
0184 0000           209   wval 16 SHL SIZEOF REC
0186 0000           210   wval 16 SHL 33
0188 0000           211   wval 16 SHL 16
018A 0000           212   wval 16 SHL 32
018C 0000           213   wval 32 SHL 0
018E 0000           214   wval 32 SHL 1
0190 0000           215   wval 32 SHL 5
0192 0000           216   wval 32 SHL 'A'
0194 0000           217   wval 32 SHL K
0196 0000           218   wval 32 SHL SIZEOF REC
0198 0000           219   wval 32 SHL 33
019A 0000           220   wval 32 SHL 16
019C 0000           221   wval 32 SHL 32
                    222 fwd:
019E 9E08           223   ret
01A0                224 END tproc
                    225 END t

  36 errors
Assembly complete
