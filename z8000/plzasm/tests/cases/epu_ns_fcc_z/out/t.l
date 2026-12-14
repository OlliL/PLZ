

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
0000 5E06  0000'     15   jp feq,back
0004 E6FD            16   jr feq,back
0006 9E06            17   ret feq
0008 AF46            18   tcc feq,r4
000A EE01            19   IF feq THEN
000C 8D07            20   nop
                     21   FI
000E FFFF  FFFF      22   call feq,back
             **** ERROR   91
             **** ERROR   91
0012 FFFF  FFFF      23   calr feq,back
             **** ERROR   91
             **** ERROR   91
0016 1E46            24   jp feq,@r4
0018 5E0E  0000'     25   jp fneu,back
001C EEF1            26   jr fneu,back
001E 9E0E            27   ret fneu
0020 AF4E            28   tcc fneu,r4
0022 E601            29   IF fneu THEN
0024 8D07            30   nop
                     31   FI
0026 FFFF  FFFF      32   call fneu,back
             **** ERROR   91
             **** ERROR   91
002A FFFF  FFFF      33   calr fneu,back
             **** ERROR   91
             **** ERROR   91
002E 1E4E            34   jp fneu,@r4
0030 5E07  0000'     35   jp flt,back
0034 E7E5            36   jr flt,back
0036 9E07            37   ret flt
0038 AF47            38   tcc flt,r4
003A EF01            39   IF flt THEN
003C 8D07            40   nop
                     41   FI
003E FFFF  FFFF      42   call flt,back
             **** ERROR   91
             **** ERROR   91
0042 FFFF  FFFF      43   calr flt,back
             **** ERROR   91
             **** ERROR   91
0046 1E47            44   jp flt,@r4
0048 5E03  0000'     45   jp fle,back
004C E3D9            46   jr fle,back
004E 9E03            47   ret fle
0050 AF43            48   tcc fle,r4
0052 EB01            49   IF fle THEN
0054 8D07            50   nop
                     51   FI
0056 FFFF  FFFF      52   call fle,back
             **** ERROR   91
             **** ERROR   91
005A FFFF  FFFF      53   calr fle,back
             **** ERROR   91
             **** ERROR   91
005E 1E43            54   jp fle,@r4
0060 5E0A  0000'     55   jp fgt,back
0064 EACD            56   jr fgt,back
0066 9E0A            57   ret fgt
0068 AF4A            58   tcc fgt,r4
006A E201            59   IF fgt THEN
006C 8D07            60   nop
                     61   FI
006E FFFF  FFFF      62   call fgt,back
             **** ERROR   91
             **** ERROR   91
0072 FFFF  FFFF      63   calr fgt,back
             **** ERROR   91
             **** ERROR   91
0076 1E4A            64   jp fgt,@r4
0078 5E09  0000'     65   jp fge,back
007C E9C1            66   jr fge,back
007E 9E09            67   ret fge
0080 AF49            68   tcc fge,r4
0082 E101            69   IF fge THEN
0084 8D07            70   nop
                     71   FI
0086 FFFF  FFFF      72   call fge,back
             **** ERROR   91
             **** ERROR   91
008A FFFF  FFFF      73   calr fge,back
             **** ERROR   91
             **** ERROR   91
008E 1E49            74   jp fge,@r4
0090 5E01  0000'     75   jp flu,back
0094 E1B5            76   jr flu,back
0096 9E01            77   ret flu
0098 AF41            78   tcc flu,r4
009A E901            79   IF flu THEN
009C 8D07            80   nop
                     81   FI
009E FFFF  FFFF      82   call flu,back
             **** ERROR   91
             **** ERROR   91
00A2 FFFF  FFFF      83   calr flu,back
             **** ERROR   91
             **** ERROR   91
00A6 1E41            84   jp flu,@r4
00A8 5E02  0000'     85   jp fleu,back
00AC E2A9            86   jr fleu,back
00AE 9E02            87   ret fleu
00B0 AF42            88   tcc fleu,r4
00B2 EA01            89   IF fleu THEN
00B4 8D07            90   nop
                     91   FI
00B6 FFFF  FFFF      92   call fleu,back
             **** ERROR   91
             **** ERROR   91
00BA FFFF  FFFF      93   calr fleu,back
             **** ERROR   91
             **** ERROR   91
00BE 1E42            94   jp fleu,@r4
00C0 5E0B  0000'     95   jp fgu,back
00C4 EB9D            96   jr fgu,back
00C6 9E0B            97   ret fgu
00C8 AF4B            98   tcc fgu,r4
00CA E301            99   IF fgu THEN
00CC 8D07           100   nop
                    101   FI
00CE FFFF  FFFF     102   call fgu,back
             **** ERROR   91
             **** ERROR   91
00D2 FFFF  FFFF     103   calr fgu,back
             **** ERROR   91
             **** ERROR   91
00D6 1E4B           104   jp fgu,@r4
00D8 5E0F  0000'    105   jp fgeu,back
00DC EF91           106   jr fgeu,back
00DE 9E0F           107   ret fgeu
00E0 AF4F           108   tcc fgeu,r4
00E2 E701           109   IF fgeu THEN
00E4 8D07           110   nop
                    111   FI
00E6 FFFF  FFFF     112   call fgeu,back
             **** ERROR   91
             **** ERROR   91
00EA FFFF  FFFF     113   calr fgeu,back
             **** ERROR   91
             **** ERROR   91
00EE 1E4F           114   jp fgeu,@r4
00F0 5E0C  0000'    115   jp ford,back
00F4 EC85           116   jr ford,back
00F6 9E0C           117   ret ford
00F8 AF4C           118   tcc ford,r4
00FA E401           119   IF ford THEN
00FC 8D07           120   nop
                    121   FI
00FE FFFF  FFFF     122   call ford,back
             **** ERROR   91
             **** ERROR   91
0102 FFFF  FFFF     123   calr ford,back
             **** ERROR   91
             **** ERROR   91
0106 1E4C           124   jp ford,@r4
0108 5E04  0000'    125   jp fun,back
010C E479           126   jr fun,back
             **** ERROR  120
             **** ERROR   94
010E 9E04           127   ret fun
0110 AF44           128   tcc fun,r4
0112 EC01           129   IF fun THEN
0114 8D07           130   nop
                    131   FI
0116 FFFF  FFFF     132   call fun,back
             **** ERROR   91
             **** ERROR   91
011A FFFF  FFFF     133   calr fun,back
             **** ERROR   91
             **** ERROR   91
011E 1E44           134   jp fun,@r4
0120 5E06  0000'    135   jp FEQ,back
0124 E66D           136   jr FEQ,back
             **** ERROR  120
             **** ERROR   94
0126 9E06           137   ret FEQ
0128 AF46           138   tcc FEQ,r4
012A EE01           139   IF FEQ THEN
012C 8D07           140   nop
                    141   FI
012E FFFF  FFFF     142   call FEQ,back
             **** ERROR   91
             **** ERROR   91
0132 FFFF  FFFF     143   calr FEQ,back
             **** ERROR   91
             **** ERROR   91
0136 1E46           144   jp FEQ,@r4
0138 5E0E  0000'    145   jp nz,back
013C EE61           146   jr nz,back
             **** ERROR  120
             **** ERROR   94
013E 9E0E           147   ret nz
0140 AF4E           148   tcc nz,r4
0142 E601           149   IF nz THEN
0144 8D07           150   nop
                    151   FI
0146 FFFF  FFFF     152   call nz,back
             **** ERROR   91
             **** ERROR   91
014A FFFF  FFFF     153   calr nz,back
             **** ERROR   91
             **** ERROR   91
014E 1E4E           154   jp nz,@r4
                    155 fwd:
0150 9E08           156   ret
0152                157 END tproc
                    158 END t

  62 errors
Assembly complete
