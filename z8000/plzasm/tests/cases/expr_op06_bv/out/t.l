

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
0000 0000            15   wval 0 SHR 0
0002 0000            16   wval 0 SHR 1
0004 0000            17   wval 0 SHR 5
0006 0000            18   wval 0 SHR 'A'
0008 0000            19   wval 0 SHR K
000A 0000            20   wval 0 SHR SIZEOF REC
000C 0000            21   wval 0 SHR 33
000E 0000            22   wval 0 SHR 16
0010 0000            23   wval 0 SHR 32
0012 0001            24   wval 1 SHR 0
0014 0000            25   wval 1 SHR 1
0016 0000            26   wval 1 SHR 5
0018 0001            27   wval 1 SHR 'A'
001A 0000            28   wval 1 SHR K
001C 0000            29   wval 1 SHR SIZEOF REC
001E 0001            30   wval 1 SHR 33
0020 0000            31   wval 1 SHR 16
0022 0001            32   wval 1 SHR 32
0024 0005            33   wval 5 SHR 0
0026 0002            34   wval 5 SHR 1
0028 0000            35   wval 5 SHR 5
002A 0005            36   wval 5 SHR 'A'
002C 0000            37   wval 5 SHR K
002E 0000            38   wval 5 SHR SIZEOF REC
0030 0005            39   wval 5 SHR 33
0032 0000            40   wval 5 SHR 16
0034 0005            41   wval 5 SHR 32
0036 FFFB            42   wval -5 SHR 0
0038 FFFD            43   wval -5 SHR 1
003A FFFF            44   wval -5 SHR 5
003C FFFB            45   wval -5 SHR 'A'
003E FFFF            46   wval -5 SHR K
0040 FFFF            47   wval -5 SHR SIZEOF REC
0042 FFFB            48   wval -5 SHR 33
0044 FFFF            49   wval -5 SHR 16
0046 FFFB            50   wval -5 SHR 32
0048 007F            51   wval %7F SHR 0
004A 003F            52   wval %7F SHR 1
004C 0003            53   wval %7F SHR 5
004E 007F            54   wval %7F SHR 'A'
0050 0000            55   wval %7F SHR K
0052 0000            56   wval %7F SHR SIZEOF REC
0054 007F            57   wval %7F SHR 33
0056 0000            58   wval %7F SHR 16
0058 007F            59   wval %7F SHR 32
005A 00FF            60   wval %FF SHR 0
005C 007F            61   wval %FF SHR 1
005E 0007            62   wval %FF SHR 5
0060 00FF            63   wval %FF SHR 'A'
0062 0001            64   wval %FF SHR K
0064 0000            65   wval %FF SHR SIZEOF REC
0066 00FF            66   wval %FF SHR 33
0068 0000            67   wval %FF SHR 16
006A 00FF            68   wval %FF SHR 32
006C 7FFF            69   wval %7FFF SHR 0
006E 3FFF            70   wval %7FFF SHR 1
0070 03FF            71   wval %7FFF SHR 5
0072 7FFF            72   wval %7FFF SHR 'A'
0074 00FF            73   wval %7FFF SHR K
0076 007F            74   wval %7FFF SHR SIZEOF REC
0078 7FFF            75   wval %7FFF SHR 33
007A 0000            76   wval %7FFF SHR 16
007C 7FFF            77   wval %7FFF SHR 32
007E FFFF            78   wval %FFFF SHR 0
0080 7FFF            79   wval %FFFF SHR 1
0082 07FF            80   wval %FFFF SHR 5
0084 FFFF            81   wval %FFFF SHR 'A'
0086 01FF            82   wval %FFFF SHR K
0088 00FF            83   wval %FFFF SHR SIZEOF REC
008A FFFF            84   wval %FFFF SHR 33
008C 0000            85   wval %FFFF SHR 16
008E FFFF            86   wval %FFFF SHR 32
0090 8000            87   wval %8000 SHR 0
0092 4000            88   wval %8000 SHR 1
0094 0400            89   wval %8000 SHR 5
0096 8000            90   wval %8000 SHR 'A'
0098 0100            91   wval %8000 SHR K
009A 0080            92   wval %8000 SHR SIZEOF REC
009C 8000            93   wval %8000 SHR 33
009E 0000            94   wval %8000 SHR 16
00A0 8000            95   wval %8000 SHR 32
00A2 5678            96   wval %12345678 SHR 0
00A4 2B3C            97   wval %12345678 SHR 1
00A6 A2B3            98   wval %12345678 SHR 5
00A8 5678            99   wval %12345678 SHR 'A'
00AA 68AC           100   wval %12345678 SHR K
00AC 3456           101   wval %12345678 SHR SIZEOF REC
00AE 5678           102   wval %12345678 SHR 33
00B0 1234           103   wval %12345678 SHR 16
00B2 5678           104   wval %12345678 SHR 32
00B4 FFFF           105   wval %FFFFFFFF SHR 0
00B6 FFFF           106   wval %FFFFFFFF SHR 1
00B8 FFFF           107   wval %FFFFFFFF SHR 5
00BA FFFF           108   wval %FFFFFFFF SHR 'A'
00BC FFFF           109   wval %FFFFFFFF SHR K
00BE FFFF           110   wval %FFFFFFFF SHR SIZEOF REC
00C0 FFFF           111   wval %FFFFFFFF SHR 33
00C2 FFFF           112   wval %FFFFFFFF SHR 16
00C4 FFFF           113   wval %FFFFFFFF SHR 32
00C6 0041           114   wval 'A' SHR 0
00C8 0020           115   wval 'A' SHR 1
00CA 0002           116   wval 'A' SHR 5
00CC 0041           117   wval 'A' SHR 'A'
00CE 0000           118   wval 'A' SHR K
00D0 0000           119   wval 'A' SHR SIZEOF REC
00D2 0041           120   wval 'A' SHR 33
00D4 0000           121   wval 'A' SHR 16
00D6 0041           122   wval 'A' SHR 32
00D8 4142           123   wval 'AB' SHR 0
00DA 20A1           124   wval 'AB' SHR 1
00DC 020A           125   wval 'AB' SHR 5
00DE 4142           126   wval 'AB' SHR 'A'
00E0 0082           127   wval 'AB' SHR K
00E2 0041           128   wval 'AB' SHR SIZEOF REC
00E4 4142           129   wval 'AB' SHR 33
00E6 0000           130   wval 'AB' SHR 16
00E8 4142           131   wval 'AB' SHR 32
00EA 0007           132   wval K SHR 0
00EC 0003           133   wval K SHR 1
00EE 0000           134   wval K SHR 5
00F0 0007           135   wval K SHR 'A'
00F2 0000           136   wval K SHR K
00F4 0000           137   wval K SHR SIZEOF REC
00F6 0007           138   wval K SHR 33
00F8 0000           139   wval K SHR 16
00FA 0007           140   wval K SHR 32
00FC FFFD           141   wval KN SHR 0
00FE FFFE           142   wval KN SHR 1
0100 FFFF           143   wval KN SHR 5
0102 FFFD           144   wval KN SHR 'A'
0104 FFFF           145   wval KN SHR K
0106 FFFF           146   wval KN SHR SIZEOF REC
0108 FFFD           147   wval KN SHR 33
010A FFFF           148   wval KN SHR 16
010C FFFD           149   wval KN SHR 32
010E 0008           150   wval SIZEOF REC SHR 0
0110 0004           151   wval SIZEOF REC SHR 1
0112 0000           152   wval SIZEOF REC SHR 5
0114 0008           153   wval SIZEOF REC SHR 'A'
0116 0000           154   wval SIZEOF REC SHR K
0118 0000           155   wval SIZEOF REC SHR SIZEOF REC
011A 0008           156   wval SIZEOF REC SHR 33
011C 0000           157   wval SIZEOF REC SHR 16
011E 0008           158   wval SIZEOF REC SHR 32
0120 0000           159   wval back SHR 0
             **** ERROR  110
0122 0000           160   wval back SHR 1
             **** ERROR  110
0124 0000           161   wval back SHR 5
             **** ERROR  110
0126 0000           162   wval back SHR 'A'
             **** ERROR  110
0128 0000           163   wval back SHR K
             **** ERROR  110
012A 0000           164   wval back SHR SIZEOF REC
             **** ERROR  110
012C 0000           165   wval back SHR 33
             **** ERROR  110
012E 0000           166   wval back SHR 16
             **** ERROR  110
0130 0000           167   wval back SHR 32
             **** ERROR  110
0132 0000           168   wval fwd SHR 0
             **** ERROR  110
0134 0000           169   wval fwd SHR 1
             **** ERROR  110
0136 0000           170   wval fwd SHR 5
             **** ERROR  110
0138 0000           171   wval fwd SHR 'A'
             **** ERROR  110
013A 0000           172   wval fwd SHR K
             **** ERROR  110
013C 0000           173   wval fwd SHR SIZEOF REC
             **** ERROR  110
013E 0000           174   wval fwd SHR 33
             **** ERROR  110
0140 0000           175   wval fwd SHR 16
             **** ERROR  110
0142 0000           176   wval fwd SHR 32
             **** ERROR  110
0144 0000           177   wval xdat SHR 0
             **** ERROR  110
0146 0000           178   wval xdat SHR 1
             **** ERROR  110
0148 0000           179   wval xdat SHR 5
             **** ERROR  110
014A 0000           180   wval xdat SHR 'A'
             **** ERROR  110
014C 0000           181   wval xdat SHR K
             **** ERROR  110
014E 0000           182   wval xdat SHR SIZEOF REC
             **** ERROR  110
0150 0000           183   wval xdat SHR 33
             **** ERROR  110
0152 0000           184   wval xdat SHR 16
             **** ERROR  110
0154 0000           185   wval xdat SHR 32
             **** ERROR  110
0156 0000           186   wval other SHR 0
             **** ERROR  110
0158 0000           187   wval other SHR 1
             **** ERROR  110
015A 0000           188   wval other SHR 5
             **** ERROR  110
015C 0000           189   wval other SHR 'A'
             **** ERROR  110
015E 0000           190   wval other SHR K
             **** ERROR  110
0160 0000           191   wval other SHR SIZEOF REC
             **** ERROR  110
0162 0000           192   wval other SHR 33
             **** ERROR  110
0164 0000           193   wval other SHR 16
             **** ERROR  110
0166 0000           194   wval other SHR 32
             **** ERROR  110
0168 0000           195   wval 33 SHR 0
016A 0000           196   wval 33 SHR 1
016C 0000           197   wval 33 SHR 5
016E 0000           198   wval 33 SHR 'A'
0170 0000           199   wval 33 SHR K
0172 0000           200   wval 33 SHR SIZEOF REC
0174 0000           201   wval 33 SHR 33
0176 0000           202   wval 33 SHR 16
0178 0000           203   wval 33 SHR 32
017A 0000           204   wval 16 SHR 0
017C 0000           205   wval 16 SHR 1
017E 0000           206   wval 16 SHR 5
0180 0000           207   wval 16 SHR 'A'
0182 0000           208   wval 16 SHR K
0184 0000           209   wval 16 SHR SIZEOF REC
0186 0000           210   wval 16 SHR 33
0188 0000           211   wval 16 SHR 16
018A 0000           212   wval 16 SHR 32
018C 0000           213   wval 32 SHR 0
018E 0000           214   wval 32 SHR 1
0190 0000           215   wval 32 SHR 5
0192 0000           216   wval 32 SHR 'A'
0194 0000           217   wval 32 SHR K
0196 0000           218   wval 32 SHR SIZEOF REC
0198 0000           219   wval 32 SHR 33
019A 0000           220   wval 32 SHR 16
019C 0000           221   wval 32 SHR 32
                    222 fwd:
019E 9E08           223   ret
01A0                224 END tproc
                    225 END t

  36 errors
Assembly complete
