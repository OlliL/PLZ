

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
000A                 16   a000 ARRAY [0 SHL 1 BYTE]
000A                 17   a001 ARRAY [0 SHL 5 BYTE]
000A                 18   a002 ARRAY [0 SHL K BYTE]
000A                 19   a003 ARRAY [0 SHL SIZEOF REC BYTE]
000A                 20   a004 ARRAY [0 SHL 16 BYTE]
000A                 21   a005 ARRAY [1 SHL 1 BYTE]
000C                 22   a006 ARRAY [1 SHL 5 BYTE]
002C                 23   a007 ARRAY [1 SHL K BYTE]
00AC                 24   a008 ARRAY [1 SHL SIZEOF REC BYTE]
01AC                 25   a009 ARRAY [1 SHL 16 BYTE]
01AC                 26   a010 ARRAY [5 SHL 1 BYTE]
01B6                 27   a011 ARRAY [5 SHL 5 BYTE]
0256                 28   a012 ARRAY [5 SHL K BYTE]
04D6                 29   a013 ARRAY [5 SHL SIZEOF REC BYTE]
09D6                 30   a014 ARRAY [5 SHL 16 BYTE]
09D6                 31   a015 ARRAY [-5 SHL 1 BYTE]
09CC                 32   a016 ARRAY [-5 SHL 5 BYTE]
092C                 33   a017 ARRAY [-5 SHL K BYTE]
06AC                 34   a018 ARRAY [-5 SHL SIZEOF REC BYTE]
01AC                 35   a019 ARRAY [-5 SHL 16 BYTE]
01AC                 36   a020 ARRAY [%7F SHL 1 BYTE]
02AA                 37   a021 ARRAY [%7F SHL 5 BYTE]
128A                 38   a022 ARRAY [%7F SHL K BYTE]
520A                 39   a023 ARRAY [%7F SHL SIZEOF REC BYTE]
D10A                 40   a024 ARRAY [%7F SHL 16 BYTE]
D10A                 41   a025 ARRAY [%FF SHL 1 BYTE]
D308                 42   a026 ARRAY [%FF SHL 5 BYTE]
F2E8                 43   a027 ARRAY [%FF SHL K BYTE]
7268                 44   a028 ARRAY [%FF SHL SIZEOF REC BYTE]
7168                 45   a029 ARRAY [%FF SHL 16 BYTE]
7168                 46   a030 ARRAY [%7FFF SHL 1 BYTE]
7166                 47   a031 ARRAY [%7FFF SHL 5 BYTE]
7146                 48   a032 ARRAY [%7FFF SHL K BYTE]
70C6                 49   a033 ARRAY [%7FFF SHL SIZEOF REC BYTE]
6FC6                 50   a034 ARRAY [%7FFF SHL 16 BYTE]
6FC6                 51   a035 ARRAY [%FFFF SHL 1 BYTE]
6FC4                 52   a036 ARRAY [%FFFF SHL 5 BYTE]
6FA4                 53   a037 ARRAY [%FFFF SHL K BYTE]
6F24                 54   a038 ARRAY [%FFFF SHL SIZEOF REC BYTE]
6E24                 55   a039 ARRAY [%FFFF SHL 16 BYTE]
6E24                 56   a040 ARRAY [%8000 SHL 1 BYTE]
6E24                 57   a041 ARRAY [%8000 SHL 5 BYTE]
6E24                 58   a042 ARRAY [%8000 SHL K BYTE]
6E24                 59   a043 ARRAY [%8000 SHL SIZEOF REC BYTE]
6E24                 60   a044 ARRAY [%8000 SHL 16 BYTE]
6E24                 61   a045 ARRAY [%12345678 SHL 1 BYTE]
1B14                 62   a046 ARRAY [%12345678 SHL 5 BYTE]
EA14                 63   a047 ARRAY [%12345678 SHL K BYTE]
2614                 64   a048 ARRAY [%12345678 SHL SIZEOF REC BYTE]
9E14                 65   a049 ARRAY [%12345678 SHL 16 BYTE]
9E14                 66   a050 ARRAY [%FFFFFFFF SHL 1 BYTE]
9E12                 67   a051 ARRAY [%FFFFFFFF SHL 5 BYTE]
9DF2                 68   a052 ARRAY [%FFFFFFFF SHL K BYTE]
9D72                 69   a053 ARRAY [%FFFFFFFF SHL SIZEOF REC BYTE]
9C72                 70   a054 ARRAY [%FFFFFFFF SHL 16 BYTE]
9C72                 71   a055 ARRAY ['A' SHL 1 BYTE]
9CF4                 72   a056 ARRAY ['A' SHL 5 BYTE]
A514                 73   a057 ARRAY ['A' SHL K BYTE]
C594                 74   a058 ARRAY ['A' SHL SIZEOF REC BYTE]
0694                 75   a059 ARRAY ['A' SHL 16 BYTE]
0694                 76   a060 ARRAY ['AB' SHL 1 BYTE]
8918                 77   a061 ARRAY ['AB' SHL 5 BYTE]
B158                 78   a062 ARRAY ['AB' SHL K BYTE]
5258                 79   a063 ARRAY ['AB' SHL SIZEOF REC BYTE]
9458                 80   a064 ARRAY ['AB' SHL 16 BYTE]
9458                 81   a065 ARRAY [K SHL 1 BYTE]
9466                 82   a066 ARRAY [K SHL 5 BYTE]
9546                 83   a067 ARRAY [K SHL K BYTE]
98C6                 84   a068 ARRAY [K SHL SIZEOF REC BYTE]
9FC6                 85   a069 ARRAY [K SHL 16 BYTE]
9FC6                 86   a070 ARRAY [KN SHL 1 BYTE]
9FC0                 87   a071 ARRAY [KN SHL 5 BYTE]
9F60                 88   a072 ARRAY [KN SHL K BYTE]
9DE0                 89   a073 ARRAY [KN SHL SIZEOF REC BYTE]
9AE0                 90   a074 ARRAY [KN SHL 16 BYTE]
9AE0                 91   a075 ARRAY [SIZEOF REC SHL 1 BYTE]
9AF0                 92   a076 ARRAY [SIZEOF REC SHL 5 BYTE]
9BF0                 93   a077 ARRAY [SIZEOF REC SHL K BYTE]
9FF0                 94   a078 ARRAY [SIZEOF REC SHL SIZEOF REC BYTE]
A7F0                 95   a079 ARRAY [SIZEOF REC SHL 16 BYTE]
A7F0                 96   a080 ARRAY [xdat SHL 1 BYTE]
             **** ERROR   65
A7F0                 97   a081 ARRAY [xdat SHL 5 BYTE]
             **** ERROR   65
A7F0                 98   a082 ARRAY [xdat SHL K BYTE]
             **** ERROR   65
A7F0                 99   a083 ARRAY [xdat SHL SIZEOF REC BYTE]
             **** ERROR   65
A7F0                100   a084 ARRAY [xdat SHL 16 BYTE]
             **** ERROR   65
A7F0                101   a085 ARRAY [other SHL 1 BYTE]
             **** ERROR   65
A7F0                102   a086 ARRAY [other SHL 5 BYTE]
             **** ERROR   65
A7F0                103   a087 ARRAY [other SHL K BYTE]
             **** ERROR   65
A7F0                104   a088 ARRAY [other SHL SIZEOF REC BYTE]
             **** ERROR   65
A7F0                105   a089 ARRAY [other SHL 16 BYTE]
             **** ERROR   65
A7F0                106   a090 ARRAY [33 SHL 1 BYTE]
A832                107   a091 ARRAY [33 SHL 5 BYTE]
AC52                108   a092 ARRAY [33 SHL K BYTE]
BCD2                109   a093 ARRAY [33 SHL SIZEOF REC BYTE]
DDD2                110   a094 ARRAY [33 SHL 16 BYTE]
DDD2                111   a095 ARRAY [16 SHL 1 BYTE]
DDF2                112   a096 ARRAY [16 SHL 5 BYTE]
DFF2                113   a097 ARRAY [16 SHL K BYTE]
E7F2                114   a098 ARRAY [16 SHL SIZEOF REC BYTE]
F7F2                115   a099 ARRAY [16 SHL 16 BYTE]
F7F2                116   a100 ARRAY [32 SHL 1 BYTE]
F832                117   a101 ARRAY [32 SHL 5 BYTE]
FC32                118   a102 ARRAY [32 SHL K BYTE]
0C32                119   a103 ARRAY [32 SHL SIZEOF REC BYTE]
2C32                120   a104 ARRAY [32 SHL 16 BYTE]
2C32                121   a105 ARRAY [dA SHL 1 BYTE]
             **** ERROR   65
2C32                122   a106 ARRAY [dA SHL 5 BYTE]
             **** ERROR   65
2C32                123   a107 ARRAY [dA SHL K BYTE]
             **** ERROR   65
2C32                124   a108 ARRAY [dA SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                125   a109 ARRAY [dA SHL 16 BYTE]
             **** ERROR   65
2C32                126   a110 ARRAY [dB SHL 1 BYTE]
             **** ERROR   65
2C32                127   a111 ARRAY [dB SHL 5 BYTE]
             **** ERROR   65
2C32                128   a112 ARRAY [dB SHL K BYTE]
             **** ERROR   65
2C32                129   a113 ARRAY [dB SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                130   a114 ARRAY [dB SHL 16 BYTE]
             **** ERROR   65
2C32                131   a115 ARRAY [dZ SHL 1 BYTE]
             **** ERROR   65
2C32                132   a116 ARRAY [dZ SHL 5 BYTE]
             **** ERROR   65
2C32                133   a117 ARRAY [dZ SHL K BYTE]
             **** ERROR   65
2C32                134   a118 ARRAY [dZ SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                135   a119 ARRAY [dZ SHL 16 BYTE]
             **** ERROR   65
2C32                136   a120 ARRAY [SIZEOF dB SHL 1 BYTE]
2C3E                137   a121 ARRAY [SIZEOF dB SHL 5 BYTE]
2CFE                138   a122 ARRAY [SIZEOF dB SHL K BYTE]
2FFE                139   a123 ARRAY [SIZEOF dB SHL SIZEOF REC BYTE]
35FE                140   a124 ARRAY [SIZEOF dB SHL 16 BYTE]
0000                141 tproc PROCEDURE
                    142 ENTRY
                    143 back:
0000 2105  0000     144   ld r5,#SIZEOF a000
0004 2105  0000     145   ld r5,#SIZEOF a001
0008 2105  0000     146   ld r5,#SIZEOF a002
000C 2105  0000     147   ld r5,#SIZEOF a003
0010 2105  0000     148   ld r5,#SIZEOF a004
0014 2105  0002     149   ld r5,#SIZEOF a005
0018 2105  0020     150   ld r5,#SIZEOF a006
001C 2105  0080     151   ld r5,#SIZEOF a007
0020 2105  0100     152   ld r5,#SIZEOF a008
0024 2105  0000     153   ld r5,#SIZEOF a009
0028 2105  000A     154   ld r5,#SIZEOF a010
002C 2105  00A0     155   ld r5,#SIZEOF a011
0030 2105  0280     156   ld r5,#SIZEOF a012
0034 2105  0500     157   ld r5,#SIZEOF a013
0038 2105  0000     158   ld r5,#SIZEOF a014
003C 2105  FFF6     159   ld r5,#SIZEOF a015
0040 2105  FF60     160   ld r5,#SIZEOF a016
0044 2105  FD80     161   ld r5,#SIZEOF a017
0048 2105  FB00     162   ld r5,#SIZEOF a018
004C 2105  0000     163   ld r5,#SIZEOF a019
0050 2105  00FE     164   ld r5,#SIZEOF a020
0054 2105  0FE0     165   ld r5,#SIZEOF a021
0058 2105  3F80     166   ld r5,#SIZEOF a022
005C 2105  7F00     167   ld r5,#SIZEOF a023
0060 2105  0000     168   ld r5,#SIZEOF a024
0064 2105  01FE     169   ld r5,#SIZEOF a025
0068 2105  1FE0     170   ld r5,#SIZEOF a026
006C 2105  7F80     171   ld r5,#SIZEOF a027
0070 2105  FF00     172   ld r5,#SIZEOF a028
0074 2105  0000     173   ld r5,#SIZEOF a029
0078 2105  FFFE     174   ld r5,#SIZEOF a030
007C 2105  FFE0     175   ld r5,#SIZEOF a031
0080 2105  FF80     176   ld r5,#SIZEOF a032
0084 2105  FF00     177   ld r5,#SIZEOF a033
0088 2105  0000     178   ld r5,#SIZEOF a034
008C 2105  FFFE     179   ld r5,#SIZEOF a035
0090 2105  FFE0     180   ld r5,#SIZEOF a036
0094 2105  FF80     181   ld r5,#SIZEOF a037
0098 2105  FF00     182   ld r5,#SIZEOF a038
009C 2105  0000     183   ld r5,#SIZEOF a039
00A0 2105  0000     184   ld r5,#SIZEOF a040
00A4 2105  0000     185   ld r5,#SIZEOF a041
00A8 2105  0000     186   ld r5,#SIZEOF a042
00AC 2105  0000     187   ld r5,#SIZEOF a043
00B0 2105  0000     188   ld r5,#SIZEOF a044
00B4 2105  ACF0     189   ld r5,#SIZEOF a045
00B8 2105  CF00     190   ld r5,#SIZEOF a046
00BC 2105  3C00     191   ld r5,#SIZEOF a047
00C0 2105  7800     192   ld r5,#SIZEOF a048
00C4 2105  0000     193   ld r5,#SIZEOF a049
00C8 2105  FFFE     194   ld r5,#SIZEOF a050
00CC 2105  FFE0     195   ld r5,#SIZEOF a051
00D0 2105  FF80     196   ld r5,#SIZEOF a052
00D4 2105  FF00     197   ld r5,#SIZEOF a053
00D8 2105  0000     198   ld r5,#SIZEOF a054
00DC 2105  0082     199   ld r5,#SIZEOF a055
00E0 2105  0820     200   ld r5,#SIZEOF a056
00E4 2105  2080     201   ld r5,#SIZEOF a057
00E8 2105  4100     202   ld r5,#SIZEOF a058
00EC 2105  0000     203   ld r5,#SIZEOF a059
00F0 2105  8284     204   ld r5,#SIZEOF a060
00F4 2105  2840     205   ld r5,#SIZEOF a061
00F8 2105  A100     206   ld r5,#SIZEOF a062
00FC 2105  4200     207   ld r5,#SIZEOF a063
0100 2105  0000     208   ld r5,#SIZEOF a064
0104 2105  000E     209   ld r5,#SIZEOF a065
0108 2105  00E0     210   ld r5,#SIZEOF a066
010C 2105  0380     211   ld r5,#SIZEOF a067
0110 2105  0700     212   ld r5,#SIZEOF a068
0114 2105  0000     213   ld r5,#SIZEOF a069
0118 2105  FFFA     214   ld r5,#SIZEOF a070
011C 2105  FFA0     215   ld r5,#SIZEOF a071
0120 2105  FE80     216   ld r5,#SIZEOF a072
0124 2105  FD00     217   ld r5,#SIZEOF a073
0128 2105  0000     218   ld r5,#SIZEOF a074
012C 2105  0010     219   ld r5,#SIZEOF a075
0130 2105  0100     220   ld r5,#SIZEOF a076
0134 2105  0400     221   ld r5,#SIZEOF a077
0138 2105  0800     222   ld r5,#SIZEOF a078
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
0168 2105  0042     234   ld r5,#SIZEOF a090
016C 2105  0420     235   ld r5,#SIZEOF a091
0170 2105  1080     236   ld r5,#SIZEOF a092
0174 2105  2100     237   ld r5,#SIZEOF a093
0178 2105  0000     238   ld r5,#SIZEOF a094
017C 2105  0020     239   ld r5,#SIZEOF a095
0180 2105  0200     240   ld r5,#SIZEOF a096
0184 2105  0800     241   ld r5,#SIZEOF a097
0188 2105  1000     242   ld r5,#SIZEOF a098
018C 2105  0000     243   ld r5,#SIZEOF a099
0190 2105  0040     244   ld r5,#SIZEOF a100
0194 2105  0400     245   ld r5,#SIZEOF a101
0198 2105  1000     246   ld r5,#SIZEOF a102
019C 2105  2000     247   ld r5,#SIZEOF a103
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
01E0 2105  000C     264   ld r5,#SIZEOF a120
01E4 2105  00C0     265   ld r5,#SIZEOF a121
01E8 2105  0300     266   ld r5,#SIZEOF a122
01EC 2105  0600     267   ld r5,#SIZEOF a123
01F0 2105  0000     268   ld r5,#SIZEOF a124
                    269 fwd:
01F4 9E08           270   ret
01F6                271 END tproc
                    272 GLOBAL
35FE                273   dZ WORD
                    274 END t

  25 errors
Assembly complete
