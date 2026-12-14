

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 5E06  8000'     16   jp feq,back
0004 0000' 
0006 E6FC            17   jr feq,back
0008 9E06            18   ret feq
000A AF46            19   tcc feq,r4
000C EE01            20   IF feq THEN
000E 8D07            21   nop
                     22   FI
0010 FFFF  FFFF      23   call feq,back
             **** ERROR   91
             **** ERROR   91
0014 FFFF  FFFF      24   calr feq,back
             **** ERROR   91
             **** ERROR   91
0018 FFFF  FFFF      25   jp feq,@r4
             **** ERROR   91
001C 5E0E  8000'     26   jp fneu,back
0020 0000' 
0022 EEEE            27   jr fneu,back
0024 9E0E            28   ret fneu
0026 AF4E            29   tcc fneu,r4
0028 E601            30   IF fneu THEN
002A 8D07            31   nop
                     32   FI
002C FFFF  FFFF      33   call fneu,back
             **** ERROR   91
             **** ERROR   91
0030 FFFF  FFFF      34   calr fneu,back
             **** ERROR   91
             **** ERROR   91
0034 FFFF  FFFF      35   jp fneu,@r4
             **** ERROR   91
0038 5E07  8000'     36   jp flt,back
003C 0000' 
003E E7E0            37   jr flt,back
0040 9E07            38   ret flt
0042 AF47            39   tcc flt,r4
0044 EF01            40   IF flt THEN
0046 8D07            41   nop
                     42   FI
0048 FFFF  FFFF      43   call flt,back
             **** ERROR   91
             **** ERROR   91
004C FFFF  FFFF      44   calr flt,back
             **** ERROR   91
             **** ERROR   91
0050 FFFF  FFFF      45   jp flt,@r4
             **** ERROR   91
0054 5E03  8000'     46   jp fle,back
0058 0000' 
005A E3D2            47   jr fle,back
005C 9E03            48   ret fle
005E AF43            49   tcc fle,r4
0060 EB01            50   IF fle THEN
0062 8D07            51   nop
                     52   FI
0064 FFFF  FFFF      53   call fle,back
             **** ERROR   91
             **** ERROR   91
0068 FFFF  FFFF      54   calr fle,back
             **** ERROR   91
             **** ERROR   91
006C FFFF  FFFF      55   jp fle,@r4
             **** ERROR   91
0070 5E0A  8000'     56   jp fgt,back
0074 0000' 
0076 EAC4            57   jr fgt,back
0078 9E0A            58   ret fgt
007A AF4A            59   tcc fgt,r4
007C E201            60   IF fgt THEN
007E 8D07            61   nop
                     62   FI
0080 FFFF  FFFF      63   call fgt,back
             **** ERROR   91
             **** ERROR   91
0084 FFFF  FFFF      64   calr fgt,back
             **** ERROR   91
             **** ERROR   91
0088 FFFF  FFFF      65   jp fgt,@r4
             **** ERROR   91
008C 5E09  8000'     66   jp fge,back
0090 0000' 
0092 E9B6            67   jr fge,back
0094 9E09            68   ret fge
0096 AF49            69   tcc fge,r4
0098 E101            70   IF fge THEN
009A 8D07            71   nop
                     72   FI
009C FFFF  FFFF      73   call fge,back
             **** ERROR   91
             **** ERROR   91
00A0 FFFF  FFFF      74   calr fge,back
             **** ERROR   91
             **** ERROR   91
00A4 FFFF  FFFF      75   jp fge,@r4
             **** ERROR   91
00A8 5E01  8000'     76   jp flu,back
00AC 0000' 
00AE E1A8            77   jr flu,back
00B0 9E01            78   ret flu
00B2 AF41            79   tcc flu,r4
00B4 E901            80   IF flu THEN
00B6 8D07            81   nop
                     82   FI
00B8 FFFF  FFFF      83   call flu,back
             **** ERROR   91
             **** ERROR   91
00BC FFFF  FFFF      84   calr flu,back
             **** ERROR   91
             **** ERROR   91
00C0 FFFF  FFFF      85   jp flu,@r4
             **** ERROR   91
00C4 5E02  8000'     86   jp fleu,back
00C8 0000' 
00CA E29A            87   jr fleu,back
00CC 9E02            88   ret fleu
00CE AF42            89   tcc fleu,r4
00D0 EA01            90   IF fleu THEN
00D2 8D07            91   nop
                     92   FI
00D4 FFFF  FFFF      93   call fleu,back
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      94   calr fleu,back
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      95   jp fleu,@r4
             **** ERROR   91
00E0 5E0B  8000'     96   jp fgu,back
00E4 0000' 
00E6 EB8C            97   jr fgu,back
00E8 9E0B            98   ret fgu
00EA AF4B            99   tcc fgu,r4
00EC E301           100   IF fgu THEN
00EE 8D07           101   nop
                    102   FI
00F0 FFFF  FFFF     103   call fgu,back
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF     104   calr fgu,back
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF     105   jp fgu,@r4
             **** ERROR   91
00FC 5E0F  8000'    106   jp fgeu,back
0100 0000' 
0102 EF7E           107   jr fgeu,back
             **** ERROR  120
             **** ERROR   94
0104 9E0F           108   ret fgeu
0106 AF4F           109   tcc fgeu,r4
0108 E701           110   IF fgeu THEN
010A 8D07           111   nop
                    112   FI
010C FFFF  FFFF     113   call fgeu,back
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF     114   calr fgeu,back
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF     115   jp fgeu,@r4
             **** ERROR   91
0118 5E0C  8000'    116   jp ford,back
011C 0000' 
011E EC70           117   jr ford,back
             **** ERROR  120
             **** ERROR   94
0120 9E0C           118   ret ford
0122 AF4C           119   tcc ford,r4
0124 E401           120   IF ford THEN
0126 8D07           121   nop
                    122   FI
0128 FFFF  FFFF     123   call ford,back
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF     124   calr ford,back
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF     125   jp ford,@r4
             **** ERROR   91
0134 5E04  8000'    126   jp fun,back
0138 0000' 
013A E462           127   jr fun,back
             **** ERROR  120
             **** ERROR   94
013C 9E04           128   ret fun
013E AF44           129   tcc fun,r4
0140 EC01           130   IF fun THEN
0142 8D07           131   nop
                    132   FI
0144 FFFF  FFFF     133   call fun,back
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF     134   calr fun,back
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF     135   jp fun,@r4
             **** ERROR   91
0150 5E06  8000'    136   jp FEQ,back
0154 0000' 
0156 E654           137   jr FEQ,back
             **** ERROR  120
             **** ERROR   94
0158 9E06           138   ret FEQ
015A AF46           139   tcc FEQ,r4
015C EE01           140   IF FEQ THEN
015E 8D07           141   nop
                    142   FI
0160 FFFF  FFFF     143   call FEQ,back
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     144   calr FEQ,back
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     145   jp FEQ,@r4
             **** ERROR   91
016C 5E0E  8000'    146   jp nz,back
0170 0000' 
0172 EE46           147   jr nz,back
             **** ERROR  120
             **** ERROR   94
0174 9E0E           148   ret nz
0176 AF4E           149   tcc nz,r4
0178 E601           150   IF nz THEN
017A 8D07           151   nop
                    152   FI
017C FFFF  FFFF     153   call nz,back
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     154   calr nz,back
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     155   jp nz,@r4
             **** ERROR   91
                    156 fwd:
0188 9E08           157   ret
018A                158 END tproc
                    159 END t

  80 errors
Assembly complete
