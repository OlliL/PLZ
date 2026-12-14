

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
                     11 CONSTANT
                     12 GLOBAL
0002                 13   dA WORD
0004                 14   dB ARRAY [3 WORD]
                     15 GLOBAL
000A                 16   a000 ARRAY [0 SHR 1 BYTE]
000A                 17   a001 ARRAY [0 SHR 5 BYTE]
000A                 18   a002 ARRAY [0 SHR K BYTE]
000A                 19   a003 ARRAY [0 SHR SIZEOF REC BYTE]
000A                 20   a004 ARRAY [0 SHR 16 BYTE]
000A                 21   a005 ARRAY [1 SHR 1 BYTE]
000A                 22   a006 ARRAY [1 SHR 5 BYTE]
000A                 23   a007 ARRAY [1 SHR K BYTE]
000A                 24   a008 ARRAY [1 SHR SIZEOF REC BYTE]
000A                 25   a009 ARRAY [1 SHR 16 BYTE]
000A                 26   a010 ARRAY [5 SHR 1 BYTE]
000C                 27   a011 ARRAY [5 SHR 5 BYTE]
000C                 28   a012 ARRAY [5 SHR K BYTE]
000C                 29   a013 ARRAY [5 SHR SIZEOF REC BYTE]
000C                 30   a014 ARRAY [5 SHR 16 BYTE]
000C                 31   a015 ARRAY [-5 SHR 1 BYTE]
0009                 32   a016 ARRAY [-5 SHR 5 BYTE]
0008                 33   a017 ARRAY [-5 SHR K BYTE]
0007                 34   a018 ARRAY [-5 SHR SIZEOF REC BYTE]
0006                 35   a019 ARRAY [-5 SHR 16 BYTE]
0005                 36   a020 ARRAY [%7F SHR 1 BYTE]
0044                 37   a021 ARRAY [%7F SHR 5 BYTE]
0047                 38   a022 ARRAY [%7F SHR K BYTE]
0047                 39   a023 ARRAY [%7F SHR SIZEOF REC BYTE]
0047                 40   a024 ARRAY [%7F SHR 16 BYTE]
0047                 41   a025 ARRAY [%FF SHR 1 BYTE]
00C6                 42   a026 ARRAY [%FF SHR 5 BYTE]
00CD                 43   a027 ARRAY [%FF SHR K BYTE]
00CE                 44   a028 ARRAY [%FF SHR SIZEOF REC BYTE]
00CE                 45   a029 ARRAY [%FF SHR 16 BYTE]
00CE                 46   a030 ARRAY [%7FFF SHR 1 BYTE]
40CD                 47   a031 ARRAY [%7FFF SHR 5 BYTE]
44CC                 48   a032 ARRAY [%7FFF SHR K BYTE]
45CB                 49   a033 ARRAY [%7FFF SHR SIZEOF REC BYTE]
464A                 50   a034 ARRAY [%7FFF SHR 16 BYTE]
464A                 51   a035 ARRAY [%FFFF SHR 1 BYTE]
C649                 52   a036 ARRAY [%FFFF SHR 5 BYTE]
CE48                 53   a037 ARRAY [%FFFF SHR K BYTE]
D047                 54   a038 ARRAY [%FFFF SHR SIZEOF REC BYTE]
D146                 55   a039 ARRAY [%FFFF SHR 16 BYTE]
D146                 56   a040 ARRAY [%8000 SHR 1 BYTE]
1146                 57   a041 ARRAY [%8000 SHR 5 BYTE]
1546                 58   a042 ARRAY [%8000 SHR K BYTE]
1646                 59   a043 ARRAY [%8000 SHR SIZEOF REC BYTE]
16C6                 60   a044 ARRAY [%8000 SHR 16 BYTE]
16C6                 61   a045 ARRAY [%12345678 SHR 1 BYTE]
4202                 62   a046 ARRAY [%12345678 SHR 5 BYTE]
E4B5                 63   a047 ARRAY [%12345678 SHR K BYTE]
4D61                 64   a048 ARRAY [%12345678 SHR SIZEOF REC BYTE]
81B7                 65   a049 ARRAY [%12345678 SHR 16 BYTE]
93EB                 66   a050 ARRAY [%FFFFFFFF SHR 1 BYTE]
93EA                 67   a051 ARRAY [%FFFFFFFF SHR 5 BYTE]
93E9                 68   a052 ARRAY [%FFFFFFFF SHR K BYTE]
93E8                 69   a053 ARRAY [%FFFFFFFF SHR SIZEOF REC BYTE]
93E7                 70   a054 ARRAY [%FFFFFFFF SHR 16 BYTE]
93E6                 71   a055 ARRAY ['A' SHR 1 BYTE]
9406                 72   a056 ARRAY ['A' SHR 5 BYTE]
9408                 73   a057 ARRAY ['A' SHR K BYTE]
9408                 74   a058 ARRAY ['A' SHR SIZEOF REC BYTE]
9408                 75   a059 ARRAY ['A' SHR 16 BYTE]
9408                 76   a060 ARRAY ['AB' SHR 1 BYTE]
B4A9                 77   a061 ARRAY ['AB' SHR 5 BYTE]
B6B3                 78   a062 ARRAY ['AB' SHR K BYTE]
B735                 79   a063 ARRAY ['AB' SHR SIZEOF REC BYTE]
B776                 80   a064 ARRAY ['AB' SHR 16 BYTE]
B776                 81   a065 ARRAY [K SHR 1 BYTE]
B779                 82   a066 ARRAY [K SHR 5 BYTE]
B779                 83   a067 ARRAY [K SHR K BYTE]
B779                 84   a068 ARRAY [K SHR SIZEOF REC BYTE]
B779                 85   a069 ARRAY [K SHR 16 BYTE]
B779                 86   a070 ARRAY [KN SHR 1 BYTE]
B777                 87   a071 ARRAY [KN SHR 5 BYTE]
B776                 88   a072 ARRAY [KN SHR K BYTE]
B775                 89   a073 ARRAY [KN SHR SIZEOF REC BYTE]
B774                 90   a074 ARRAY [KN SHR 16 BYTE]
B773                 91   a075 ARRAY [SIZEOF REC SHR 1 BYTE]
B777                 92   a076 ARRAY [SIZEOF REC SHR 5 BYTE]
B777                 93   a077 ARRAY [SIZEOF REC SHR K BYTE]
B777                 94   a078 ARRAY [SIZEOF REC SHR SIZEOF REC BYTE]
B777                 95   a079 ARRAY [SIZEOF REC SHR 16 BYTE]
B777                 96   a080 ARRAY [xdat SHR 1 BYTE]
             **** ERROR   65
B777                 97   a081 ARRAY [xdat SHR 5 BYTE]
             **** ERROR   65
B777                 98   a082 ARRAY [xdat SHR K BYTE]
             **** ERROR   65
B777                 99   a083 ARRAY [xdat SHR SIZEOF REC BYTE]
             **** ERROR   65
B777                100   a084 ARRAY [xdat SHR 16 BYTE]
             **** ERROR   65
B777                101   a085 ARRAY [other SHR 1 BYTE]
             **** ERROR   65
B777                102   a086 ARRAY [other SHR 5 BYTE]
             **** ERROR   65
B777                103   a087 ARRAY [other SHR K BYTE]
             **** ERROR   65
B777                104   a088 ARRAY [other SHR SIZEOF REC BYTE]
             **** ERROR   65
B777                105   a089 ARRAY [other SHR 16 BYTE]
             **** ERROR   65
B777                106   a090 ARRAY [33 SHR 1 BYTE]
B787                107   a091 ARRAY [33 SHR 5 BYTE]
B788                108   a092 ARRAY [33 SHR K BYTE]
B788                109   a093 ARRAY [33 SHR SIZEOF REC BYTE]
B788                110   a094 ARRAY [33 SHR 16 BYTE]
B788                111   a095 ARRAY [16 SHR 1 BYTE]
B790                112   a096 ARRAY [16 SHR 5 BYTE]
B790                113   a097 ARRAY [16 SHR K BYTE]
B790                114   a098 ARRAY [16 SHR SIZEOF REC BYTE]
B790                115   a099 ARRAY [16 SHR 16 BYTE]
B790                116   a100 ARRAY [32 SHR 1 BYTE]
B7A0                117   a101 ARRAY [32 SHR 5 BYTE]
B7A1                118   a102 ARRAY [32 SHR K BYTE]
B7A1                119   a103 ARRAY [32 SHR SIZEOF REC BYTE]
B7A1                120   a104 ARRAY [32 SHR 16 BYTE]
B7A1                121   a105 ARRAY [dA SHR 1 BYTE]
             **** ERROR   65
B7A1                122   a106 ARRAY [dA SHR 5 BYTE]
             **** ERROR   65
B7A1                123   a107 ARRAY [dA SHR K BYTE]
             **** ERROR   65
B7A1                124   a108 ARRAY [dA SHR SIZEOF REC BYTE]
             **** ERROR   65
B7A1                125   a109 ARRAY [dA SHR 16 BYTE]
             **** ERROR   65
B7A1                126   a110 ARRAY [dB SHR 1 BYTE]
             **** ERROR   65
B7A1                127   a111 ARRAY [dB SHR 5 BYTE]
             **** ERROR   65
B7A1                128   a112 ARRAY [dB SHR K BYTE]
             **** ERROR   65
B7A1                129   a113 ARRAY [dB SHR SIZEOF REC BYTE]
             **** ERROR   65
B7A1                130   a114 ARRAY [dB SHR 16 BYTE]
             **** ERROR   65
B7A1                131   a115 ARRAY [dZ SHR 1 BYTE]
             **** ERROR   65
B7A1                132   a116 ARRAY [dZ SHR 5 BYTE]
             **** ERROR   65
B7A1                133   a117 ARRAY [dZ SHR K BYTE]
             **** ERROR   65
B7A1                134   a118 ARRAY [dZ SHR SIZEOF REC BYTE]
             **** ERROR   65
B7A1                135   a119 ARRAY [dZ SHR 16 BYTE]
             **** ERROR   65
B7A1                136   a120 ARRAY [SIZEOF dB SHR 1 BYTE]
B7A4                137   a121 ARRAY [SIZEOF dB SHR 5 BYTE]
B7A4                138   a122 ARRAY [SIZEOF dB SHR K BYTE]
B7A4                139   a123 ARRAY [SIZEOF dB SHR SIZEOF REC BYTE]
B7A4                140   a124 ARRAY [SIZEOF dB SHR 16 BYTE]
0000                141 tproc PROCEDURE
                    142 ENTRY
                    143 back:
0000 2105  0000     144   ld r5,#SIZEOF a000
0004 2105  0000     145   ld r5,#SIZEOF a001
0008 2105  0000     146   ld r5,#SIZEOF a002
000C 2105  0000     147   ld r5,#SIZEOF a003
0010 2105  0000     148   ld r5,#SIZEOF a004
0014 2105  0000     149   ld r5,#SIZEOF a005
0018 2105  0000     150   ld r5,#SIZEOF a006
001C 2105  0000     151   ld r5,#SIZEOF a007
0020 2105  0000     152   ld r5,#SIZEOF a008
0024 2105  0000     153   ld r5,#SIZEOF a009
0028 2105  0002     154   ld r5,#SIZEOF a010
002C 2105  0000     155   ld r5,#SIZEOF a011
0030 2105  0000     156   ld r5,#SIZEOF a012
0034 2105  0000     157   ld r5,#SIZEOF a013
0038 2105  0000     158   ld r5,#SIZEOF a014
003C 2105  FFFD     159   ld r5,#SIZEOF a015
0040 2105  FFFF     160   ld r5,#SIZEOF a016
0044 2105  FFFF     161   ld r5,#SIZEOF a017
0048 2105  FFFF     162   ld r5,#SIZEOF a018
004C 2105  FFFF     163   ld r5,#SIZEOF a019
0050 2105  003F     164   ld r5,#SIZEOF a020
0054 2105  0003     165   ld r5,#SIZEOF a021
0058 2105  0000     166   ld r5,#SIZEOF a022
005C 2105  0000     167   ld r5,#SIZEOF a023
0060 2105  0000     168   ld r5,#SIZEOF a024
0064 2105  007F     169   ld r5,#SIZEOF a025
0068 2105  0007     170   ld r5,#SIZEOF a026
006C 2105  0001     171   ld r5,#SIZEOF a027
0070 2105  0000     172   ld r5,#SIZEOF a028
0074 2105  0000     173   ld r5,#SIZEOF a029
0078 2105  3FFF     174   ld r5,#SIZEOF a030
007C 2105  03FF     175   ld r5,#SIZEOF a031
0080 2105  00FF     176   ld r5,#SIZEOF a032
0084 2105  007F     177   ld r5,#SIZEOF a033
0088 2105  0000     178   ld r5,#SIZEOF a034
008C 2105  7FFF     179   ld r5,#SIZEOF a035
0090 2105  07FF     180   ld r5,#SIZEOF a036
0094 2105  01FF     181   ld r5,#SIZEOF a037
0098 2105  00FF     182   ld r5,#SIZEOF a038
009C 2105  0000     183   ld r5,#SIZEOF a039
00A0 2105  4000     184   ld r5,#SIZEOF a040
00A4 2105  0400     185   ld r5,#SIZEOF a041
00A8 2105  0100     186   ld r5,#SIZEOF a042
00AC 2105  0080     187   ld r5,#SIZEOF a043
00B0 2105  0000     188   ld r5,#SIZEOF a044
00B4 2105  2B3C     189   ld r5,#SIZEOF a045
00B8 2105  A2B3     190   ld r5,#SIZEOF a046
00BC 2105  68AC     191   ld r5,#SIZEOF a047
00C0 2105  3456     192   ld r5,#SIZEOF a048
00C4 2105  1234     193   ld r5,#SIZEOF a049
00C8 2105  FFFF     194   ld r5,#SIZEOF a050
00CC 2105  FFFF     195   ld r5,#SIZEOF a051
00D0 2105  FFFF     196   ld r5,#SIZEOF a052
00D4 2105  FFFF     197   ld r5,#SIZEOF a053
00D8 2105  FFFF     198   ld r5,#SIZEOF a054
00DC 2105  0020     199   ld r5,#SIZEOF a055
00E0 2105  0002     200   ld r5,#SIZEOF a056
00E4 2105  0000     201   ld r5,#SIZEOF a057
00E8 2105  0000     202   ld r5,#SIZEOF a058
00EC 2105  0000     203   ld r5,#SIZEOF a059
00F0 2105  20A1     204   ld r5,#SIZEOF a060
00F4 2105  020A     205   ld r5,#SIZEOF a061
00F8 2105  0082     206   ld r5,#SIZEOF a062
00FC 2105  0041     207   ld r5,#SIZEOF a063
0100 2105  0000     208   ld r5,#SIZEOF a064
0104 2105  0003     209   ld r5,#SIZEOF a065
0108 2105  0000     210   ld r5,#SIZEOF a066
010C 2105  0000     211   ld r5,#SIZEOF a067
0110 2105  0000     212   ld r5,#SIZEOF a068
0114 2105  0000     213   ld r5,#SIZEOF a069
0118 2105  FFFE     214   ld r5,#SIZEOF a070
011C 2105  FFFF     215   ld r5,#SIZEOF a071
0120 2105  FFFF     216   ld r5,#SIZEOF a072
0124 2105  FFFF     217   ld r5,#SIZEOF a073
0128 2105  FFFF     218   ld r5,#SIZEOF a074
012C 2105  0004     219   ld r5,#SIZEOF a075
0130 2105  0000     220   ld r5,#SIZEOF a076
0134 2105  0000     221   ld r5,#SIZEOF a077
0138 2105  0000     222   ld r5,#SIZEOF a078
013C 2105  0000     223   ld r5,#SIZEOF a079
0140 2105  0000     224   ld r5,#SIZEOF a080
0144 2105  0000     225   ld r5,#SIZEOF a081
0148 2105  0000     226   ld r5,#SIZEOF a082
014C 2105  0000     227   ld r5,#SIZEOF a083
0150 2105  0000     228   ld r5,#SIZEOF a084
0154 2105  0000     229   ld r5,#SIZEOF a085
0158 2105  0000     230   ld r5,#SIZEOF a086
015C 2105  0000     231   ld r5,#SIZEOF a087
0160 2105  0000     232   ld r5,#SIZEOF a088
0164 2105  0000     233   ld r5,#SIZEOF a089
0168 2105  0010     234   ld r5,#SIZEOF a090
016C 2105  0001     235   ld r5,#SIZEOF a091
0170 2105  0000     236   ld r5,#SIZEOF a092
0174 2105  0000     237   ld r5,#SIZEOF a093
0178 2105  0000     238   ld r5,#SIZEOF a094
017C 2105  0008     239   ld r5,#SIZEOF a095
0180 2105  0000     240   ld r5,#SIZEOF a096
0184 2105  0000     241   ld r5,#SIZEOF a097
0188 2105  0000     242   ld r5,#SIZEOF a098
018C 2105  0000     243   ld r5,#SIZEOF a099
0190 2105  0010     244   ld r5,#SIZEOF a100
0194 2105  0001     245   ld r5,#SIZEOF a101
0198 2105  0000     246   ld r5,#SIZEOF a102
019C 2105  0000     247   ld r5,#SIZEOF a103
01A0 2105  0000     248   ld r5,#SIZEOF a104
01A4 2105  0000     249   ld r5,#SIZEOF a105
01A8 2105  0000     250   ld r5,#SIZEOF a106
01AC 2105  0000     251   ld r5,#SIZEOF a107
01B0 2105  0000     252   ld r5,#SIZEOF a108
01B4 2105  0000     253   ld r5,#SIZEOF a109
01B8 2105  0000     254   ld r5,#SIZEOF a110
01BC 2105  0000     255   ld r5,#SIZEOF a111
01C0 2105  0000     256   ld r5,#SIZEOF a112
01C4 2105  0000     257   ld r5,#SIZEOF a113
01C8 2105  0000     258   ld r5,#SIZEOF a114
01CC 2105  0000     259   ld r5,#SIZEOF a115
01D0 2105  0000     260   ld r5,#SIZEOF a116
01D4 2105  0000     261   ld r5,#SIZEOF a117
01D8 2105  0000     262   ld r5,#SIZEOF a118
01DC 2105  0000     263   ld r5,#SIZEOF a119
01E0 2105  0003     264   ld r5,#SIZEOF a120
01E4 2105  0000     265   ld r5,#SIZEOF a121
01E8 2105  0000     266   ld r5,#SIZEOF a122
01EC 2105  0000     267   ld r5,#SIZEOF a123
01F0 2105  0000     268   ld r5,#SIZEOF a124
                    269 fwd:
01F4 9E08           270   ret
01F6                271 END tproc
                    272 GLOBAL
B7A4                273   dZ WORD
                    274 END t

  25 errors
Assembly complete
