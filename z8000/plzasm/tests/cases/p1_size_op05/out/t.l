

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
000A                 16   a000 ARRAY [0 SHL 0 BYTE]
000A                 17   a001 ARRAY [0 SHL 1 BYTE]
000A                 18   a002 ARRAY [0 SHL 5 BYTE]
000A                 19   a003 ARRAY [0 SHL 'A' BYTE]
000A                 20   a004 ARRAY [0 SHL K BYTE]
000A                 21   a005 ARRAY [0 SHL SIZEOF REC BYTE]
000A                 22   a006 ARRAY [0 SHL 33 BYTE]
000A                 23   a007 ARRAY [0 SHL 16 BYTE]
000A                 24   a008 ARRAY [0 SHL 32 BYTE]
000A                 25   a009 ARRAY [1 SHL 0 BYTE]
000A                 26   a010 ARRAY [1 SHL 1 BYTE]
000C                 27   a011 ARRAY [1 SHL 5 BYTE]
002C                 28   a012 ARRAY [1 SHL 'A' BYTE]
002C                 29   a013 ARRAY [1 SHL K BYTE]
00AC                 30   a014 ARRAY [1 SHL SIZEOF REC BYTE]
01AC                 31   a015 ARRAY [1 SHL 33 BYTE]
01AC                 32   a016 ARRAY [1 SHL 16 BYTE]
01AC                 33   a017 ARRAY [1 SHL 32 BYTE]
01AC                 34   a018 ARRAY [5 SHL 0 BYTE]
01AC                 35   a019 ARRAY [5 SHL 1 BYTE]
01B6                 36   a020 ARRAY [5 SHL 5 BYTE]
0256                 37   a021 ARRAY [5 SHL 'A' BYTE]
0256                 38   a022 ARRAY [5 SHL K BYTE]
04D6                 39   a023 ARRAY [5 SHL SIZEOF REC BYTE]
09D6                 40   a024 ARRAY [5 SHL 33 BYTE]
09D6                 41   a025 ARRAY [5 SHL 16 BYTE]
09D6                 42   a026 ARRAY [5 SHL 32 BYTE]
09D6                 43   a027 ARRAY [-5 SHL 0 BYTE]
09D6                 44   a028 ARRAY [-5 SHL 1 BYTE]
09CC                 45   a029 ARRAY [-5 SHL 5 BYTE]
092C                 46   a030 ARRAY [-5 SHL 'A' BYTE]
092C                 47   a031 ARRAY [-5 SHL K BYTE]
06AC                 48   a032 ARRAY [-5 SHL SIZEOF REC BYTE]
01AC                 49   a033 ARRAY [-5 SHL 33 BYTE]
01AC                 50   a034 ARRAY [-5 SHL 16 BYTE]
01AC                 51   a035 ARRAY [-5 SHL 32 BYTE]
01AC                 52   a036 ARRAY [%7F SHL 0 BYTE]
01AC                 53   a037 ARRAY [%7F SHL 1 BYTE]
02AA                 54   a038 ARRAY [%7F SHL 5 BYTE]
128A                 55   a039 ARRAY [%7F SHL 'A' BYTE]
128A                 56   a040 ARRAY [%7F SHL K BYTE]
520A                 57   a041 ARRAY [%7F SHL SIZEOF REC BYTE]
D10A                 58   a042 ARRAY [%7F SHL 33 BYTE]
D10A                 59   a043 ARRAY [%7F SHL 16 BYTE]
D10A                 60   a044 ARRAY [%7F SHL 32 BYTE]
D10A                 61   a045 ARRAY [%FF SHL 0 BYTE]
D10A                 62   a046 ARRAY [%FF SHL 1 BYTE]
D308                 63   a047 ARRAY [%FF SHL 5 BYTE]
F2E8                 64   a048 ARRAY [%FF SHL 'A' BYTE]
F2E8                 65   a049 ARRAY [%FF SHL K BYTE]
7268                 66   a050 ARRAY [%FF SHL SIZEOF REC BYTE]
7168                 67   a051 ARRAY [%FF SHL 33 BYTE]
7168                 68   a052 ARRAY [%FF SHL 16 BYTE]
7168                 69   a053 ARRAY [%FF SHL 32 BYTE]
7168                 70   a054 ARRAY [%7FFF SHL 0 BYTE]
7168                 71   a055 ARRAY [%7FFF SHL 1 BYTE]
7166                 72   a056 ARRAY [%7FFF SHL 5 BYTE]
7146                 73   a057 ARRAY [%7FFF SHL 'A' BYTE]
7146                 74   a058 ARRAY [%7FFF SHL K BYTE]
70C6                 75   a059 ARRAY [%7FFF SHL SIZEOF REC BYTE]
6FC6                 76   a060 ARRAY [%7FFF SHL 33 BYTE]
6FC6                 77   a061 ARRAY [%7FFF SHL 16 BYTE]
6FC6                 78   a062 ARRAY [%7FFF SHL 32 BYTE]
6FC6                 79   a063 ARRAY [%FFFF SHL 0 BYTE]
6FC6                 80   a064 ARRAY [%FFFF SHL 1 BYTE]
6FC4                 81   a065 ARRAY [%FFFF SHL 5 BYTE]
6FA4                 82   a066 ARRAY [%FFFF SHL 'A' BYTE]
6FA4                 83   a067 ARRAY [%FFFF SHL K BYTE]
6F24                 84   a068 ARRAY [%FFFF SHL SIZEOF REC BYTE]
6E24                 85   a069 ARRAY [%FFFF SHL 33 BYTE]
6E24                 86   a070 ARRAY [%FFFF SHL 16 BYTE]
6E24                 87   a071 ARRAY [%FFFF SHL 32 BYTE]
6E24                 88   a072 ARRAY [%8000 SHL 0 BYTE]
6E24                 89   a073 ARRAY [%8000 SHL 1 BYTE]
6E24                 90   a074 ARRAY [%8000 SHL 5 BYTE]
6E24                 91   a075 ARRAY [%8000 SHL 'A' BYTE]
6E24                 92   a076 ARRAY [%8000 SHL K BYTE]
6E24                 93   a077 ARRAY [%8000 SHL SIZEOF REC BYTE]
6E24                 94   a078 ARRAY [%8000 SHL 33 BYTE]
6E24                 95   a079 ARRAY [%8000 SHL 16 BYTE]
6E24                 96   a080 ARRAY [%8000 SHL 32 BYTE]
6E24                 97   a081 ARRAY [%12345678 SHL 0 BYTE]
6E24                 98   a082 ARRAY [%12345678 SHL 1 BYTE]
1B14                 99   a083 ARRAY [%12345678 SHL 5 BYTE]
EA14                100   a084 ARRAY [%12345678 SHL 'A' BYTE]
EA14                101   a085 ARRAY [%12345678 SHL K BYTE]
2614                102   a086 ARRAY [%12345678 SHL SIZEOF REC BYTE]
9E14                103   a087 ARRAY [%12345678 SHL 33 BYTE]
9E14                104   a088 ARRAY [%12345678 SHL 16 BYTE]
9E14                105   a089 ARRAY [%12345678 SHL 32 BYTE]
9E14                106   a090 ARRAY [%FFFFFFFF SHL 0 BYTE]
9E14                107   a091 ARRAY [%FFFFFFFF SHL 1 BYTE]
9E12                108   a092 ARRAY [%FFFFFFFF SHL 5 BYTE]
9DF2                109   a093 ARRAY [%FFFFFFFF SHL 'A' BYTE]
9DF2                110   a094 ARRAY [%FFFFFFFF SHL K BYTE]
9D72                111   a095 ARRAY [%FFFFFFFF SHL SIZEOF REC BYTE]
9C72                112   a096 ARRAY [%FFFFFFFF SHL 33 BYTE]
9C72                113   a097 ARRAY [%FFFFFFFF SHL 16 BYTE]
9C72                114   a098 ARRAY [%FFFFFFFF SHL 32 BYTE]
9C72                115   a099 ARRAY ['A' SHL 0 BYTE]
9C72                116   a100 ARRAY ['A' SHL 1 BYTE]
9CF4                117   a101 ARRAY ['A' SHL 5 BYTE]
A514                118   a102 ARRAY ['A' SHL 'A' BYTE]
A514                119   a103 ARRAY ['A' SHL K BYTE]
C594                120   a104 ARRAY ['A' SHL SIZEOF REC BYTE]
0694                121   a105 ARRAY ['A' SHL 33 BYTE]
0694                122   a106 ARRAY ['A' SHL 16 BYTE]
0694                123   a107 ARRAY ['A' SHL 32 BYTE]
0694                124   a108 ARRAY ['AB' SHL 0 BYTE]
0694                125   a109 ARRAY ['AB' SHL 1 BYTE]
8918                126   a110 ARRAY ['AB' SHL 5 BYTE]
B158                127   a111 ARRAY ['AB' SHL 'A' BYTE]
B158                128   a112 ARRAY ['AB' SHL K BYTE]
5258                129   a113 ARRAY ['AB' SHL SIZEOF REC BYTE]
9458                130   a114 ARRAY ['AB' SHL 33 BYTE]
9458                131   a115 ARRAY ['AB' SHL 16 BYTE]
9458                132   a116 ARRAY ['AB' SHL 32 BYTE]
9458                133   a117 ARRAY [K SHL 0 BYTE]
9458                134   a118 ARRAY [K SHL 1 BYTE]
9466                135   a119 ARRAY [K SHL 5 BYTE]
9546                136   a120 ARRAY [K SHL 'A' BYTE]
9546                137   a121 ARRAY [K SHL K BYTE]
98C6                138   a122 ARRAY [K SHL SIZEOF REC BYTE]
9FC6                139   a123 ARRAY [K SHL 33 BYTE]
9FC6                140   a124 ARRAY [K SHL 16 BYTE]
9FC6                141   a125 ARRAY [K SHL 32 BYTE]
9FC6                142   a126 ARRAY [KN SHL 0 BYTE]
9FC6                143   a127 ARRAY [KN SHL 1 BYTE]
9FC0                144   a128 ARRAY [KN SHL 5 BYTE]
9F60                145   a129 ARRAY [KN SHL 'A' BYTE]
9F60                146   a130 ARRAY [KN SHL K BYTE]
9DE0                147   a131 ARRAY [KN SHL SIZEOF REC BYTE]
9AE0                148   a132 ARRAY [KN SHL 33 BYTE]
9AE0                149   a133 ARRAY [KN SHL 16 BYTE]
9AE0                150   a134 ARRAY [KN SHL 32 BYTE]
9AE0                151   a135 ARRAY [SIZEOF REC SHL 0 BYTE]
9AE0                152   a136 ARRAY [SIZEOF REC SHL 1 BYTE]
9AF0                153   a137 ARRAY [SIZEOF REC SHL 5 BYTE]
9BF0                154   a138 ARRAY [SIZEOF REC SHL 'A' BYTE]
9BF0                155   a139 ARRAY [SIZEOF REC SHL K BYTE]
9FF0                156   a140 ARRAY [SIZEOF REC SHL SIZEOF REC BYTE]
A7F0                157   a141 ARRAY [SIZEOF REC SHL 33 BYTE]
A7F0                158   a142 ARRAY [SIZEOF REC SHL 16 BYTE]
A7F0                159   a143 ARRAY [SIZEOF REC SHL 32 BYTE]
A7F0                160   a144 ARRAY [xdat SHL 0 BYTE]
             **** ERROR   65
A7F0                161   a145 ARRAY [xdat SHL 1 BYTE]
             **** ERROR   65
A7F0                162   a146 ARRAY [xdat SHL 5 BYTE]
             **** ERROR   65
A7F0                163   a147 ARRAY [xdat SHL 'A' BYTE]
             **** ERROR   65
A7F0                164   a148 ARRAY [xdat SHL K BYTE]
             **** ERROR   65
A7F0                165   a149 ARRAY [xdat SHL SIZEOF REC BYTE]
             **** ERROR   65
A7F0                166   a150 ARRAY [xdat SHL 33 BYTE]
             **** ERROR   65
A7F0                167   a151 ARRAY [xdat SHL 16 BYTE]
             **** ERROR   65
A7F0                168   a152 ARRAY [xdat SHL 32 BYTE]
             **** ERROR   65
A7F0                169   a153 ARRAY [other SHL 0 BYTE]
             **** ERROR   65
A7F0                170   a154 ARRAY [other SHL 1 BYTE]
             **** ERROR   65
A7F0                171   a155 ARRAY [other SHL 5 BYTE]
             **** ERROR   65
A7F0                172   a156 ARRAY [other SHL 'A' BYTE]
             **** ERROR   65
A7F0                173   a157 ARRAY [other SHL K BYTE]
             **** ERROR   65
A7F0                174   a158 ARRAY [other SHL SIZEOF REC BYTE]
             **** ERROR   65
A7F0                175   a159 ARRAY [other SHL 33 BYTE]
             **** ERROR   65
A7F0                176   a160 ARRAY [other SHL 16 BYTE]
             **** ERROR   65
A7F0                177   a161 ARRAY [other SHL 32 BYTE]
             **** ERROR   65
A7F0                178   a162 ARRAY [33 SHL 0 BYTE]
A7F0                179   a163 ARRAY [33 SHL 1 BYTE]
A832                180   a164 ARRAY [33 SHL 5 BYTE]
AC52                181   a165 ARRAY [33 SHL 'A' BYTE]
AC52                182   a166 ARRAY [33 SHL K BYTE]
BCD2                183   a167 ARRAY [33 SHL SIZEOF REC BYTE]
DDD2                184   a168 ARRAY [33 SHL 33 BYTE]
DDD2                185   a169 ARRAY [33 SHL 16 BYTE]
DDD2                186   a170 ARRAY [33 SHL 32 BYTE]
DDD2                187   a171 ARRAY [16 SHL 0 BYTE]
DDD2                188   a172 ARRAY [16 SHL 1 BYTE]
DDF2                189   a173 ARRAY [16 SHL 5 BYTE]
DFF2                190   a174 ARRAY [16 SHL 'A' BYTE]
DFF2                191   a175 ARRAY [16 SHL K BYTE]
E7F2                192   a176 ARRAY [16 SHL SIZEOF REC BYTE]
F7F2                193   a177 ARRAY [16 SHL 33 BYTE]
F7F2                194   a178 ARRAY [16 SHL 16 BYTE]
F7F2                195   a179 ARRAY [16 SHL 32 BYTE]
F7F2                196   a180 ARRAY [32 SHL 0 BYTE]
F7F2                197   a181 ARRAY [32 SHL 1 BYTE]
F832                198   a182 ARRAY [32 SHL 5 BYTE]
FC32                199   a183 ARRAY [32 SHL 'A' BYTE]
FC32                200   a184 ARRAY [32 SHL K BYTE]
0C32                201   a185 ARRAY [32 SHL SIZEOF REC BYTE]
2C32                202   a186 ARRAY [32 SHL 33 BYTE]
2C32                203   a187 ARRAY [32 SHL 16 BYTE]
2C32                204   a188 ARRAY [32 SHL 32 BYTE]
2C32                205   a189 ARRAY [dA SHL 0 BYTE]
             **** ERROR   65
2C32                206   a190 ARRAY [dA SHL 1 BYTE]
             **** ERROR   65
2C32                207   a191 ARRAY [dA SHL 5 BYTE]
             **** ERROR   65
2C32                208   a192 ARRAY [dA SHL 'A' BYTE]
             **** ERROR   65
2C32                209   a193 ARRAY [dA SHL K BYTE]
             **** ERROR   65
2C32                210   a194 ARRAY [dA SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                211   a195 ARRAY [dA SHL 33 BYTE]
             **** ERROR   65
2C32                212   a196 ARRAY [dA SHL 16 BYTE]
             **** ERROR   65
2C32                213   a197 ARRAY [dA SHL 32 BYTE]
             **** ERROR   65
2C32                214   a198 ARRAY [dB SHL 0 BYTE]
             **** ERROR   65
2C32                215   a199 ARRAY [dB SHL 1 BYTE]
             **** ERROR   65
2C32                216   a200 ARRAY [dB SHL 5 BYTE]
             **** ERROR   65
2C32                217   a201 ARRAY [dB SHL 'A' BYTE]
             **** ERROR   65
2C32                218   a202 ARRAY [dB SHL K BYTE]
             **** ERROR   65
2C32                219   a203 ARRAY [dB SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                220   a204 ARRAY [dB SHL 33 BYTE]
             **** ERROR   65
2C32                221   a205 ARRAY [dB SHL 16 BYTE]
             **** ERROR   65
2C32                222   a206 ARRAY [dB SHL 32 BYTE]
             **** ERROR   65
2C32                223   a207 ARRAY [dZ SHL 0 BYTE]
             **** ERROR   65
2C32                224   a208 ARRAY [dZ SHL 1 BYTE]
             **** ERROR   65
2C32                225   a209 ARRAY [dZ SHL 5 BYTE]
             **** ERROR   65
2C32                226   a210 ARRAY [dZ SHL 'A' BYTE]
             **** ERROR   65
2C32                227   a211 ARRAY [dZ SHL K BYTE]
             **** ERROR   65
2C32                228   a212 ARRAY [dZ SHL SIZEOF REC BYTE]
             **** ERROR   65
2C32                229   a213 ARRAY [dZ SHL 33 BYTE]
             **** ERROR   65
2C32                230   a214 ARRAY [dZ SHL 16 BYTE]
             **** ERROR   65
2C32                231   a215 ARRAY [dZ SHL 32 BYTE]
             **** ERROR   65
2C32                232   a216 ARRAY [SIZEOF dB SHL 0 BYTE]
2C32                233   a217 ARRAY [SIZEOF dB SHL 1 BYTE]
2C3E                234   a218 ARRAY [SIZEOF dB SHL 5 BYTE]
2CFE                235   a219 ARRAY [SIZEOF dB SHL 'A' BYTE]
2CFE                236   a220 ARRAY [SIZEOF dB SHL K BYTE]
2FFE                237   a221 ARRAY [SIZEOF dB SHL SIZEOF REC BYTE]
35FE                238   a222 ARRAY [SIZEOF dB SHL 33 BYTE]
35FE                239   a223 ARRAY [SIZEOF dB SHL 16 BYTE]
35FE                240   a224 ARRAY [SIZEOF dB SHL 32 BYTE]
0000                241 tproc PROCEDURE
                    242 ENTRY
                    243 back:
0000 2105  0000     244   ld r5,#SIZEOF a000
0004 2105  0000     245   ld r5,#SIZEOF a001
0008 2105  0000     246   ld r5,#SIZEOF a002
000C 2105  0000     247   ld r5,#SIZEOF a003
0010 2105  0000     248   ld r5,#SIZEOF a004
0014 2105  0000     249   ld r5,#SIZEOF a005
0018 2105  0000     250   ld r5,#SIZEOF a006
001C 2105  0000     251   ld r5,#SIZEOF a007
0020 2105  0000     252   ld r5,#SIZEOF a008
0024 2105  0000     253   ld r5,#SIZEOF a009
0028 2105  0002     254   ld r5,#SIZEOF a010
002C 2105  0020     255   ld r5,#SIZEOF a011
0030 2105  0000     256   ld r5,#SIZEOF a012
0034 2105  0080     257   ld r5,#SIZEOF a013
0038 2105  0100     258   ld r5,#SIZEOF a014
003C 2105  0000     259   ld r5,#SIZEOF a015
0040 2105  0000     260   ld r5,#SIZEOF a016
0044 2105  0000     261   ld r5,#SIZEOF a017
0048 2105  0000     262   ld r5,#SIZEOF a018
004C 2105  000A     263   ld r5,#SIZEOF a019
0050 2105  00A0     264   ld r5,#SIZEOF a020
0054 2105  0000     265   ld r5,#SIZEOF a021
0058 2105  0280     266   ld r5,#SIZEOF a022
005C 2105  0500     267   ld r5,#SIZEOF a023
0060 2105  0000     268   ld r5,#SIZEOF a024
0064 2105  0000     269   ld r5,#SIZEOF a025
0068 2105  0000     270   ld r5,#SIZEOF a026
006C 2105  0000     271   ld r5,#SIZEOF a027
0070 2105  FFF6     272   ld r5,#SIZEOF a028
0074 2105  FF60     273   ld r5,#SIZEOF a029
0078 2105  0000     274   ld r5,#SIZEOF a030
007C 2105  FD80     275   ld r5,#SIZEOF a031
0080 2105  FB00     276   ld r5,#SIZEOF a032
0084 2105  0000     277   ld r5,#SIZEOF a033
0088 2105  0000     278   ld r5,#SIZEOF a034
008C 2105  0000     279   ld r5,#SIZEOF a035
0090 2105  0000     280   ld r5,#SIZEOF a036
0094 2105  00FE     281   ld r5,#SIZEOF a037
0098 2105  0FE0     282   ld r5,#SIZEOF a038
009C 2105  0000     283   ld r5,#SIZEOF a039
00A0 2105  3F80     284   ld r5,#SIZEOF a040
00A4 2105  7F00     285   ld r5,#SIZEOF a041
00A8 2105  0000     286   ld r5,#SIZEOF a042
00AC 2105  0000     287   ld r5,#SIZEOF a043
00B0 2105  0000     288   ld r5,#SIZEOF a044
00B4 2105  0000     289   ld r5,#SIZEOF a045
00B8 2105  01FE     290   ld r5,#SIZEOF a046
00BC 2105  1FE0     291   ld r5,#SIZEOF a047
00C0 2105  0000     292   ld r5,#SIZEOF a048
00C4 2105  7F80     293   ld r5,#SIZEOF a049
00C8 2105  FF00     294   ld r5,#SIZEOF a050
00CC 2105  0000     295   ld r5,#SIZEOF a051
00D0 2105  0000     296   ld r5,#SIZEOF a052
00D4 2105  0000     297   ld r5,#SIZEOF a053
00D8 2105  0000     298   ld r5,#SIZEOF a054
00DC 2105  FFFE     299   ld r5,#SIZEOF a055
00E0 2105  FFE0     300   ld r5,#SIZEOF a056
00E4 2105  0000     301   ld r5,#SIZEOF a057
00E8 2105  FF80     302   ld r5,#SIZEOF a058
00EC 2105  FF00     303   ld r5,#SIZEOF a059
00F0 2105  0000     304   ld r5,#SIZEOF a060
00F4 2105  0000     305   ld r5,#SIZEOF a061
00F8 2105  0000     306   ld r5,#SIZEOF a062
00FC 2105  0000     307   ld r5,#SIZEOF a063
0100 2105  FFFE     308   ld r5,#SIZEOF a064
0104 2105  FFE0     309   ld r5,#SIZEOF a065
0108 2105  0000     310   ld r5,#SIZEOF a066
010C 2105  FF80     311   ld r5,#SIZEOF a067
0110 2105  FF00     312   ld r5,#SIZEOF a068
0114 2105  0000     313   ld r5,#SIZEOF a069
0118 2105  0000     314   ld r5,#SIZEOF a070
011C 2105  0000     315   ld r5,#SIZEOF a071
0120 2105  0000     316   ld r5,#SIZEOF a072
0124 2105  0000     317   ld r5,#SIZEOF a073
0128 2105  0000     318   ld r5,#SIZEOF a074
012C 2105  0000     319   ld r5,#SIZEOF a075
0130 2105  0000     320   ld r5,#SIZEOF a076
0134 2105  0000     321   ld r5,#SIZEOF a077
0138 2105  0000     322   ld r5,#SIZEOF a078
013C 2105  0000     323   ld r5,#SIZEOF a079
0140 2105  0000     324   ld r5,#SIZEOF a080
0144 2105  0000     325   ld r5,#SIZEOF a081
0148 2105  ACF0     326   ld r5,#SIZEOF a082
014C 2105  CF00     327   ld r5,#SIZEOF a083
0150 2105  0000     328   ld r5,#SIZEOF a084
0154 2105  3C00     329   ld r5,#SIZEOF a085
0158 2105  7800     330   ld r5,#SIZEOF a086
015C 2105  0000     331   ld r5,#SIZEOF a087
0160 2105  0000     332   ld r5,#SIZEOF a088
0164 2105  0000     333   ld r5,#SIZEOF a089
0168 2105  0000     334   ld r5,#SIZEOF a090
016C 2105  FFFE     335   ld r5,#SIZEOF a091
0170 2105  FFE0     336   ld r5,#SIZEOF a092
0174 2105  0000     337   ld r5,#SIZEOF a093
0178 2105  FF80     338   ld r5,#SIZEOF a094
017C 2105  FF00     339   ld r5,#SIZEOF a095
0180 2105  0000     340   ld r5,#SIZEOF a096
0184 2105  0000     341   ld r5,#SIZEOF a097
0188 2105  0000     342   ld r5,#SIZEOF a098
018C 2105  0000     343   ld r5,#SIZEOF a099
0190 2105  0082     344   ld r5,#SIZEOF a100
0194 2105  0820     345   ld r5,#SIZEOF a101
0198 2105  0000     346   ld r5,#SIZEOF a102
019C 2105  2080     347   ld r5,#SIZEOF a103
01A0 2105  4100     348   ld r5,#SIZEOF a104
01A4 2105  0000     349   ld r5,#SIZEOF a105
01A8 2105  0000     350   ld r5,#SIZEOF a106
01AC 2105  0000     351   ld r5,#SIZEOF a107
01B0 2105  0000     352   ld r5,#SIZEOF a108
01B4 2105  8284     353   ld r5,#SIZEOF a109
01B8 2105  2840     354   ld r5,#SIZEOF a110
01BC 2105  0000     355   ld r5,#SIZEOF a111
01C0 2105  A100     356   ld r5,#SIZEOF a112
01C4 2105  4200     357   ld r5,#SIZEOF a113
01C8 2105  0000     358   ld r5,#SIZEOF a114
01CC 2105  0000     359   ld r5,#SIZEOF a115
01D0 2105  0000     360   ld r5,#SIZEOF a116
01D4 2105  0000     361   ld r5,#SIZEOF a117
01D8 2105  000E     362   ld r5,#SIZEOF a118
01DC 2105  00E0     363   ld r5,#SIZEOF a119
01E0 2105  0000     364   ld r5,#SIZEOF a120
01E4 2105  0380     365   ld r5,#SIZEOF a121
01E8 2105  0700     366   ld r5,#SIZEOF a122
01EC 2105  0000     367   ld r5,#SIZEOF a123
01F0 2105  0000     368   ld r5,#SIZEOF a124
01F4 2105  0000     369   ld r5,#SIZEOF a125
01F8 2105  0000     370   ld r5,#SIZEOF a126
01FC 2105  FFFA     371   ld r5,#SIZEOF a127
0200 2105  FFA0     372   ld r5,#SIZEOF a128
0204 2105  0000     373   ld r5,#SIZEOF a129
0208 2105  FE80     374   ld r5,#SIZEOF a130
020C 2105  FD00     375   ld r5,#SIZEOF a131
0210 2105  0000     376   ld r5,#SIZEOF a132
0214 2105  0000     377   ld r5,#SIZEOF a133
0218 2105  0000     378   ld r5,#SIZEOF a134
021C 2105  0000     379   ld r5,#SIZEOF a135
0220 2105  0010     380   ld r5,#SIZEOF a136
0224 2105  0100     381   ld r5,#SIZEOF a137
0228 2105  0000     382   ld r5,#SIZEOF a138
022C 2105  0400     383   ld r5,#SIZEOF a139
0230 2105  0800     384   ld r5,#SIZEOF a140
0234 2105  0000     385   ld r5,#SIZEOF a141
0238 2105  0000     386   ld r5,#SIZEOF a142
023C 2105  0000     387   ld r5,#SIZEOF a143
0240 2105  0000     388   ld r5,#SIZEOF a144
0244 2105  0000     389   ld r5,#SIZEOF a145
0248 2105  0000     390   ld r5,#SIZEOF a146
024C 2105  0000     391   ld r5,#SIZEOF a147
0250 2105  0000     392   ld r5,#SIZEOF a148
0254 2105  0000     393   ld r5,#SIZEOF a149
0258 2105  0000     394   ld r5,#SIZEOF a150
025C 2105  0000     395   ld r5,#SIZEOF a151
0260 2105  0000     396   ld r5,#SIZEOF a152
0264 2105  0000     397   ld r5,#SIZEOF a153
0268 2105  0000     398   ld r5,#SIZEOF a154
026C 2105  0000     399   ld r5,#SIZEOF a155
0270 2105  0000     400   ld r5,#SIZEOF a156
0274 2105  0000     401   ld r5,#SIZEOF a157
0278 2105  0000     402   ld r5,#SIZEOF a158
027C 2105  0000     403   ld r5,#SIZEOF a159
0280 2105  0000     404   ld r5,#SIZEOF a160
0284 2105  0000     405   ld r5,#SIZEOF a161
0288 2105  0000     406   ld r5,#SIZEOF a162
028C 2105  0042     407   ld r5,#SIZEOF a163
0290 2105  0420     408   ld r5,#SIZEOF a164
0294 2105  0000     409   ld r5,#SIZEOF a165
0298 2105  1080     410   ld r5,#SIZEOF a166
029C 2105  2100     411   ld r5,#SIZEOF a167
02A0 2105  0000     412   ld r5,#SIZEOF a168
02A4 2105  0000     413   ld r5,#SIZEOF a169
02A8 2105  0000     414   ld r5,#SIZEOF a170
02AC 2105  0000     415   ld r5,#SIZEOF a171
02B0 2105  0020     416   ld r5,#SIZEOF a172
02B4 2105  0200     417   ld r5,#SIZEOF a173
02B8 2105  0000     418   ld r5,#SIZEOF a174
02BC 2105  0800     419   ld r5,#SIZEOF a175
02C0 2105  1000     420   ld r5,#SIZEOF a176
02C4 2105  0000     421   ld r5,#SIZEOF a177
02C8 2105  0000     422   ld r5,#SIZEOF a178
02CC 2105  0000     423   ld r5,#SIZEOF a179
02D0 2105  0000     424   ld r5,#SIZEOF a180
02D4 2105  0040     425   ld r5,#SIZEOF a181
02D8 2105  0400     426   ld r5,#SIZEOF a182
02DC 2105  0000     427   ld r5,#SIZEOF a183
02E0 2105  1000     428   ld r5,#SIZEOF a184
02E4 2105  2000     429   ld r5,#SIZEOF a185
02E8 2105  0000     430   ld r5,#SIZEOF a186
02EC 2105  0000     431   ld r5,#SIZEOF a187
02F0 2105  0000     432   ld r5,#SIZEOF a188
02F4 2105  0000     433   ld r5,#SIZEOF a189
02F8 2105  0000     434   ld r5,#SIZEOF a190
02FC 2105  0000     435   ld r5,#SIZEOF a191
0300 2105  0000     436   ld r5,#SIZEOF a192
0304 2105  0000     437   ld r5,#SIZEOF a193
0308 2105  0000     438   ld r5,#SIZEOF a194
030C 2105  0000     439   ld r5,#SIZEOF a195
0310 2105  0000     440   ld r5,#SIZEOF a196
0314 2105  0000     441   ld r5,#SIZEOF a197
0318 2105  0000     442   ld r5,#SIZEOF a198
031C 2105  0000     443   ld r5,#SIZEOF a199
0320 2105  0000     444   ld r5,#SIZEOF a200
0324 2105  0000     445   ld r5,#SIZEOF a201
0328 2105  0000     446   ld r5,#SIZEOF a202
032C 2105  0000     447   ld r5,#SIZEOF a203
0330 2105  0000     448   ld r5,#SIZEOF a204
0334 2105  0000     449   ld r5,#SIZEOF a205
0338 2105  0000     450   ld r5,#SIZEOF a206
033C 2105  0000     451   ld r5,#SIZEOF a207
0340 2105  0000     452   ld r5,#SIZEOF a208
0344 2105  0000     453   ld r5,#SIZEOF a209
0348 2105  0000     454   ld r5,#SIZEOF a210
034C 2105  0000     455   ld r5,#SIZEOF a211
0350 2105  0000     456   ld r5,#SIZEOF a212
0354 2105  0000     457   ld r5,#SIZEOF a213
0358 2105  0000     458   ld r5,#SIZEOF a214
035C 2105  0000     459   ld r5,#SIZEOF a215
0360 2105  0000     460   ld r5,#SIZEOF a216
0364 2105  000C     461   ld r5,#SIZEOF a217
0368 2105  00C0     462   ld r5,#SIZEOF a218
036C 2105  0000     463   ld r5,#SIZEOF a219
0370 2105  0300     464   ld r5,#SIZEOF a220
0374 2105  0600     465   ld r5,#SIZEOF a221
0378 2105  0000     466   ld r5,#SIZEOF a222
037C 2105  0000     467   ld r5,#SIZEOF a223
0380 2105  0000     468   ld r5,#SIZEOF a224
                    469 fwd:
0384 9E08           470   ret
0386                471 END tproc
                    472 GLOBAL
35FE                473   dZ WORD
                    474 END t

  45 errors
Assembly complete
