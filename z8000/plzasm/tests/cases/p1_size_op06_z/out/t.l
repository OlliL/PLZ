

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
000A                 16   a000 ARRAY [0 SHR 0 BYTE]
000A                 17   a001 ARRAY [0 SHR 1 BYTE]
000A                 18   a002 ARRAY [0 SHR 5 BYTE]
000A                 19   a003 ARRAY [0 SHR 'A' BYTE]
000A                 20   a004 ARRAY [0 SHR K BYTE]
000A                 21   a005 ARRAY [0 SHR SIZEOF REC BYTE]
000A                 22   a006 ARRAY [0 SHR 33 BYTE]
000A                 23   a007 ARRAY [0 SHR 16 BYTE]
000A                 24   a008 ARRAY [0 SHR 32 BYTE]
000A                 25   a009 ARRAY [1 SHR 0 BYTE]
000A                 26   a010 ARRAY [1 SHR 1 BYTE]
000A                 27   a011 ARRAY [1 SHR 5 BYTE]
000A                 28   a012 ARRAY [1 SHR 'A' BYTE]
000B                 29   a013 ARRAY [1 SHR K BYTE]
000B                 30   a014 ARRAY [1 SHR SIZEOF REC BYTE]
000B                 31   a015 ARRAY [1 SHR 33 BYTE]
000C                 32   a016 ARRAY [1 SHR 16 BYTE]
000C                 33   a017 ARRAY [1 SHR 32 BYTE]
000D                 34   a018 ARRAY [5 SHR 0 BYTE]
000D                 35   a019 ARRAY [5 SHR 1 BYTE]
000F                 36   a020 ARRAY [5 SHR 5 BYTE]
000F                 37   a021 ARRAY [5 SHR 'A' BYTE]
0014                 38   a022 ARRAY [5 SHR K BYTE]
0014                 39   a023 ARRAY [5 SHR SIZEOF REC BYTE]
0014                 40   a024 ARRAY [5 SHR 33 BYTE]
0019                 41   a025 ARRAY [5 SHR 16 BYTE]
0019                 42   a026 ARRAY [5 SHR 32 BYTE]
001E                 43   a027 ARRAY [-5 SHR 0 BYTE]
001E                 44   a028 ARRAY [-5 SHR 1 BYTE]
001B                 45   a029 ARRAY [-5 SHR 5 BYTE]
001A                 46   a030 ARRAY [-5 SHR 'A' BYTE]
0015                 47   a031 ARRAY [-5 SHR K BYTE]
0014                 48   a032 ARRAY [-5 SHR SIZEOF REC BYTE]
0013                 49   a033 ARRAY [-5 SHR 33 BYTE]
000E                 50   a034 ARRAY [-5 SHR 16 BYTE]
000D                 51   a035 ARRAY [-5 SHR 32 BYTE]
0008                 52   a036 ARRAY [%7F SHR 0 BYTE]
0008                 53   a037 ARRAY [%7F SHR 1 BYTE]
0047                 54   a038 ARRAY [%7F SHR 5 BYTE]
004A                 55   a039 ARRAY [%7F SHR 'A' BYTE]
00C9                 56   a040 ARRAY [%7F SHR K BYTE]
00C9                 57   a041 ARRAY [%7F SHR SIZEOF REC BYTE]
00C9                 58   a042 ARRAY [%7F SHR 33 BYTE]
0148                 59   a043 ARRAY [%7F SHR 16 BYTE]
0148                 60   a044 ARRAY [%7F SHR 32 BYTE]
01C7                 61   a045 ARRAY [%FF SHR 0 BYTE]
01C7                 62   a046 ARRAY [%FF SHR 1 BYTE]
0246                 63   a047 ARRAY [%FF SHR 5 BYTE]
024D                 64   a048 ARRAY [%FF SHR 'A' BYTE]
034C                 65   a049 ARRAY [%FF SHR K BYTE]
034D                 66   a050 ARRAY [%FF SHR SIZEOF REC BYTE]
034D                 67   a051 ARRAY [%FF SHR 33 BYTE]
044C                 68   a052 ARRAY [%FF SHR 16 BYTE]
044C                 69   a053 ARRAY [%FF SHR 32 BYTE]
054B                 70   a054 ARRAY [%7FFF SHR 0 BYTE]
054B                 71   a055 ARRAY [%7FFF SHR 1 BYTE]
454A                 72   a056 ARRAY [%7FFF SHR 5 BYTE]
4949                 73   a057 ARRAY [%7FFF SHR 'A' BYTE]
C948                 74   a058 ARRAY [%7FFF SHR K BYTE]
CA47                 75   a059 ARRAY [%7FFF SHR SIZEOF REC BYTE]
CAC6                 76   a060 ARRAY [%7FFF SHR 33 BYTE]
4AC5                 77   a061 ARRAY [%7FFF SHR 16 BYTE]
4AC5                 78   a062 ARRAY [%7FFF SHR 32 BYTE]
CAC4                 79   a063 ARRAY [%FFFF SHR 0 BYTE]
CAC4                 80   a064 ARRAY [%FFFF SHR 1 BYTE]
4AC3                 81   a065 ARRAY [%FFFF SHR 5 BYTE]
52C2                 82   a066 ARRAY [%FFFF SHR 'A' BYTE]
52C1                 83   a067 ARRAY [%FFFF SHR K BYTE]
54C0                 84   a068 ARRAY [%FFFF SHR SIZEOF REC BYTE]
55BF                 85   a069 ARRAY [%FFFF SHR 33 BYTE]
55BE                 86   a070 ARRAY [%FFFF SHR 16 BYTE]
55BE                 87   a071 ARRAY [%FFFF SHR 32 BYTE]
55BD                 88   a072 ARRAY [%8000 SHR 0 BYTE]
55BD                 89   a073 ARRAY [%8000 SHR 1 BYTE]
95BD                 90   a074 ARRAY [%8000 SHR 5 BYTE]
99BD                 91   a075 ARRAY [%8000 SHR 'A' BYTE]
19BD                 92   a076 ARRAY [%8000 SHR K BYTE]
1ABD                 93   a077 ARRAY [%8000 SHR SIZEOF REC BYTE]
1B3D                 94   a078 ARRAY [%8000 SHR 33 BYTE]
9B3D                 95   a079 ARRAY [%8000 SHR 16 BYTE]
9B3D                 96   a080 ARRAY [%8000 SHR 32 BYTE]
1B3D                 97   a081 ARRAY [%12345678 SHR 0 BYTE]
1B3D                 98   a082 ARRAY [%12345678 SHR 1 BYTE]
4679                 99   a083 ARRAY [%12345678 SHR 5 BYTE]
E92C                100   a084 ARRAY [%12345678 SHR 'A' BYTE]
3FA4                101   a085 ARRAY [%12345678 SHR K BYTE]
A850                102   a086 ARRAY [%12345678 SHR SIZEOF REC BYTE]
DCA6                103   a087 ARRAY [%12345678 SHR 33 BYTE]
331E                104   a088 ARRAY [%12345678 SHR 16 BYTE]
4552                105   a089 ARRAY [%12345678 SHR 32 BYTE]
9BCA                106   a090 ARRAY [%FFFFFFFF SHR 0 BYTE]
9BCA                107   a091 ARRAY [%FFFFFFFF SHR 1 BYTE]
9BC9                108   a092 ARRAY [%FFFFFFFF SHR 5 BYTE]
9BC8                109   a093 ARRAY [%FFFFFFFF SHR 'A' BYTE]
9BC7                110   a094 ARRAY [%FFFFFFFF SHR K BYTE]
9BC6                111   a095 ARRAY [%FFFFFFFF SHR SIZEOF REC BYTE]
9BC5                112   a096 ARRAY [%FFFFFFFF SHR 33 BYTE]
9BC4                113   a097 ARRAY [%FFFFFFFF SHR 16 BYTE]
9BC3                114   a098 ARRAY [%FFFFFFFF SHR 32 BYTE]
9BC2                115   a099 ARRAY ['A' SHR 0 BYTE]
9BC2                116   a100 ARRAY ['A' SHR 1 BYTE]
9BE2                117   a101 ARRAY ['A' SHR 5 BYTE]
9BE4                118   a102 ARRAY ['A' SHR 'A' BYTE]
9C25                119   a103 ARRAY ['A' SHR K BYTE]
9C25                120   a104 ARRAY ['A' SHR SIZEOF REC BYTE]
9C25                121   a105 ARRAY ['A' SHR 33 BYTE]
9C66                122   a106 ARRAY ['A' SHR 16 BYTE]
9C66                123   a107 ARRAY ['A' SHR 32 BYTE]
9CA7                124   a108 ARRAY ['AB' SHR 0 BYTE]
9CA7                125   a109 ARRAY ['AB' SHR 1 BYTE]
BD48                126   a110 ARRAY ['AB' SHR 5 BYTE]
BF52                127   a111 ARRAY ['AB' SHR 'A' BYTE]
0094                128   a112 ARRAY ['AB' SHR K BYTE]
0116                129   a113 ARRAY ['AB' SHR SIZEOF REC BYTE]
0157                130   a114 ARRAY ['AB' SHR 33 BYTE]
4299                131   a115 ARRAY ['AB' SHR 16 BYTE]
4299                132   a116 ARRAY ['AB' SHR 32 BYTE]
83DB                133   a117 ARRAY [K SHR 0 BYTE]
83DB                134   a118 ARRAY [K SHR 1 BYTE]
83DE                135   a119 ARRAY [K SHR 5 BYTE]
83DE                136   a120 ARRAY [K SHR 'A' BYTE]
83E5                137   a121 ARRAY [K SHR K BYTE]
83E5                138   a122 ARRAY [K SHR SIZEOF REC BYTE]
83E5                139   a123 ARRAY [K SHR 33 BYTE]
83EC                140   a124 ARRAY [K SHR 16 BYTE]
83EC                141   a125 ARRAY [K SHR 32 BYTE]
83F3                142   a126 ARRAY [KN SHR 0 BYTE]
83F3                143   a127 ARRAY [KN SHR 1 BYTE]
83F1                144   a128 ARRAY [KN SHR 5 BYTE]
83F0                145   a129 ARRAY [KN SHR 'A' BYTE]
83ED                146   a130 ARRAY [KN SHR K BYTE]
83EC                147   a131 ARRAY [KN SHR SIZEOF REC BYTE]
83EB                148   a132 ARRAY [KN SHR 33 BYTE]
83E8                149   a133 ARRAY [KN SHR 16 BYTE]
83E7                150   a134 ARRAY [KN SHR 32 BYTE]
83E4                151   a135 ARRAY [SIZEOF REC SHR 0 BYTE]
83E4                152   a136 ARRAY [SIZEOF REC SHR 1 BYTE]
83E8                153   a137 ARRAY [SIZEOF REC SHR 5 BYTE]
83E8                154   a138 ARRAY [SIZEOF REC SHR 'A' BYTE]
83F0                155   a139 ARRAY [SIZEOF REC SHR K BYTE]
83F0                156   a140 ARRAY [SIZEOF REC SHR SIZEOF REC BYTE]
83F0                157   a141 ARRAY [SIZEOF REC SHR 33 BYTE]
83F8                158   a142 ARRAY [SIZEOF REC SHR 16 BYTE]
83F8                159   a143 ARRAY [SIZEOF REC SHR 32 BYTE]
8400                160   a144 ARRAY [xdat SHR 0 BYTE]
             **** ERROR   65
8400                161   a145 ARRAY [xdat SHR 1 BYTE]
             **** ERROR   65
8400                162   a146 ARRAY [xdat SHR 5 BYTE]
             **** ERROR   65
8400                163   a147 ARRAY [xdat SHR 'A' BYTE]
             **** ERROR   65
8400                164   a148 ARRAY [xdat SHR K BYTE]
             **** ERROR   65
8400                165   a149 ARRAY [xdat SHR SIZEOF REC BYTE]
             **** ERROR   65
8400                166   a150 ARRAY [xdat SHR 33 BYTE]
             **** ERROR   65
8400                167   a151 ARRAY [xdat SHR 16 BYTE]
             **** ERROR   65
8400                168   a152 ARRAY [xdat SHR 32 BYTE]
             **** ERROR   65
8400                169   a153 ARRAY [other SHR 0 BYTE]
             **** ERROR   65
8400                170   a154 ARRAY [other SHR 1 BYTE]
             **** ERROR   65
8400                171   a155 ARRAY [other SHR 5 BYTE]
             **** ERROR   65
8400                172   a156 ARRAY [other SHR 'A' BYTE]
             **** ERROR   65
8400                173   a157 ARRAY [other SHR K BYTE]
             **** ERROR   65
8400                174   a158 ARRAY [other SHR SIZEOF REC BYTE]
             **** ERROR   65
8400                175   a159 ARRAY [other SHR 33 BYTE]
             **** ERROR   65
8400                176   a160 ARRAY [other SHR 16 BYTE]
             **** ERROR   65
8400                177   a161 ARRAY [other SHR 32 BYTE]
             **** ERROR   65
8400                178   a162 ARRAY [33 SHR 0 BYTE]
8400                179   a163 ARRAY [33 SHR 1 BYTE]
8410                180   a164 ARRAY [33 SHR 5 BYTE]
8411                181   a165 ARRAY [33 SHR 'A' BYTE]
8432                182   a166 ARRAY [33 SHR K BYTE]
8432                183   a167 ARRAY [33 SHR SIZEOF REC BYTE]
8432                184   a168 ARRAY [33 SHR 33 BYTE]
8453                185   a169 ARRAY [33 SHR 16 BYTE]
8453                186   a170 ARRAY [33 SHR 32 BYTE]
8474                187   a171 ARRAY [16 SHR 0 BYTE]
8474                188   a172 ARRAY [16 SHR 1 BYTE]
847C                189   a173 ARRAY [16 SHR 5 BYTE]
847C                190   a174 ARRAY [16 SHR 'A' BYTE]
848C                191   a175 ARRAY [16 SHR K BYTE]
848C                192   a176 ARRAY [16 SHR SIZEOF REC BYTE]
848C                193   a177 ARRAY [16 SHR 33 BYTE]
849C                194   a178 ARRAY [16 SHR 16 BYTE]
849C                195   a179 ARRAY [16 SHR 32 BYTE]
84AC                196   a180 ARRAY [32 SHR 0 BYTE]
84AC                197   a181 ARRAY [32 SHR 1 BYTE]
84BC                198   a182 ARRAY [32 SHR 5 BYTE]
84BD                199   a183 ARRAY [32 SHR 'A' BYTE]
84DD                200   a184 ARRAY [32 SHR K BYTE]
84DD                201   a185 ARRAY [32 SHR SIZEOF REC BYTE]
84DD                202   a186 ARRAY [32 SHR 33 BYTE]
84FD                203   a187 ARRAY [32 SHR 16 BYTE]
84FD                204   a188 ARRAY [32 SHR 32 BYTE]
851D                205   a189 ARRAY [dA SHR 0 BYTE]
             **** ERROR   65
851D                206   a190 ARRAY [dA SHR 1 BYTE]
             **** ERROR   65
851D                207   a191 ARRAY [dA SHR 5 BYTE]
             **** ERROR   65
851D                208   a192 ARRAY [dA SHR 'A' BYTE]
             **** ERROR   65
851D                209   a193 ARRAY [dA SHR K BYTE]
             **** ERROR   65
851D                210   a194 ARRAY [dA SHR SIZEOF REC BYTE]
             **** ERROR   65
851D                211   a195 ARRAY [dA SHR 33 BYTE]
             **** ERROR   65
851D                212   a196 ARRAY [dA SHR 16 BYTE]
             **** ERROR   65
851D                213   a197 ARRAY [dA SHR 32 BYTE]
             **** ERROR   65
851D                214   a198 ARRAY [dB SHR 0 BYTE]
             **** ERROR   65
851D                215   a199 ARRAY [dB SHR 1 BYTE]
             **** ERROR   65
851D                216   a200 ARRAY [dB SHR 5 BYTE]
             **** ERROR   65
851D                217   a201 ARRAY [dB SHR 'A' BYTE]
             **** ERROR   65
851D                218   a202 ARRAY [dB SHR K BYTE]
             **** ERROR   65
851D                219   a203 ARRAY [dB SHR SIZEOF REC BYTE]
             **** ERROR   65
851D                220   a204 ARRAY [dB SHR 33 BYTE]
             **** ERROR   65
851D                221   a205 ARRAY [dB SHR 16 BYTE]
             **** ERROR   65
851D                222   a206 ARRAY [dB SHR 32 BYTE]
             **** ERROR   65
851D                223   a207 ARRAY [dZ SHR 0 BYTE]
             **** ERROR   65
851D                224   a208 ARRAY [dZ SHR 1 BYTE]
             **** ERROR   65
851D                225   a209 ARRAY [dZ SHR 5 BYTE]
             **** ERROR   65
851D                226   a210 ARRAY [dZ SHR 'A' BYTE]
             **** ERROR   65
851D                227   a211 ARRAY [dZ SHR K BYTE]
             **** ERROR   65
851D                228   a212 ARRAY [dZ SHR SIZEOF REC BYTE]
             **** ERROR   65
851D                229   a213 ARRAY [dZ SHR 33 BYTE]
             **** ERROR   65
851D                230   a214 ARRAY [dZ SHR 16 BYTE]
             **** ERROR   65
851D                231   a215 ARRAY [dZ SHR 32 BYTE]
             **** ERROR   65
851D                232   a216 ARRAY [SIZEOF dB SHR 0 BYTE]
851D                233   a217 ARRAY [SIZEOF dB SHR 1 BYTE]
8520                234   a218 ARRAY [SIZEOF dB SHR 5 BYTE]
8520                235   a219 ARRAY [SIZEOF dB SHR 'A' BYTE]
8526                236   a220 ARRAY [SIZEOF dB SHR K BYTE]
8526                237   a221 ARRAY [SIZEOF dB SHR SIZEOF REC BYTE]
8526                238   a222 ARRAY [SIZEOF dB SHR 33 BYTE]
852C                239   a223 ARRAY [SIZEOF dB SHR 16 BYTE]
852C                240   a224 ARRAY [SIZEOF dB SHR 32 BYTE]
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
0028 2105  0000     254   ld r5,#SIZEOF a010
002C 2105  0000     255   ld r5,#SIZEOF a011
0030 2105  0001     256   ld r5,#SIZEOF a012
0034 2105  0000     257   ld r5,#SIZEOF a013
0038 2105  0000     258   ld r5,#SIZEOF a014
003C 2105  0001     259   ld r5,#SIZEOF a015
0040 2105  0000     260   ld r5,#SIZEOF a016
0044 2105  0001     261   ld r5,#SIZEOF a017
0048 2105  0000     262   ld r5,#SIZEOF a018
004C 2105  0002     263   ld r5,#SIZEOF a019
0050 2105  0000     264   ld r5,#SIZEOF a020
0054 2105  0005     265   ld r5,#SIZEOF a021
0058 2105  0000     266   ld r5,#SIZEOF a022
005C 2105  0000     267   ld r5,#SIZEOF a023
0060 2105  0005     268   ld r5,#SIZEOF a024
0064 2105  0000     269   ld r5,#SIZEOF a025
0068 2105  0005     270   ld r5,#SIZEOF a026
006C 2105  0000     271   ld r5,#SIZEOF a027
0070 2105  FFFD     272   ld r5,#SIZEOF a028
0074 2105  FFFF     273   ld r5,#SIZEOF a029
0078 2105  FFFB     274   ld r5,#SIZEOF a030
007C 2105  FFFF     275   ld r5,#SIZEOF a031
0080 2105  FFFF     276   ld r5,#SIZEOF a032
0084 2105  FFFB     277   ld r5,#SIZEOF a033
0088 2105  FFFF     278   ld r5,#SIZEOF a034
008C 2105  FFFB     279   ld r5,#SIZEOF a035
0090 2105  0000     280   ld r5,#SIZEOF a036
0094 2105  003F     281   ld r5,#SIZEOF a037
0098 2105  0003     282   ld r5,#SIZEOF a038
009C 2105  007F     283   ld r5,#SIZEOF a039
00A0 2105  0000     284   ld r5,#SIZEOF a040
00A4 2105  0000     285   ld r5,#SIZEOF a041
00A8 2105  007F     286   ld r5,#SIZEOF a042
00AC 2105  0000     287   ld r5,#SIZEOF a043
00B0 2105  007F     288   ld r5,#SIZEOF a044
00B4 2105  0000     289   ld r5,#SIZEOF a045
00B8 2105  007F     290   ld r5,#SIZEOF a046
00BC 2105  0007     291   ld r5,#SIZEOF a047
00C0 2105  00FF     292   ld r5,#SIZEOF a048
00C4 2105  0001     293   ld r5,#SIZEOF a049
00C8 2105  0000     294   ld r5,#SIZEOF a050
00CC 2105  00FF     295   ld r5,#SIZEOF a051
00D0 2105  0000     296   ld r5,#SIZEOF a052
00D4 2105  00FF     297   ld r5,#SIZEOF a053
00D8 2105  0000     298   ld r5,#SIZEOF a054
00DC 2105  3FFF     299   ld r5,#SIZEOF a055
00E0 2105  03FF     300   ld r5,#SIZEOF a056
00E4 2105  7FFF     301   ld r5,#SIZEOF a057
00E8 2105  00FF     302   ld r5,#SIZEOF a058
00EC 2105  007F     303   ld r5,#SIZEOF a059
00F0 2105  7FFF     304   ld r5,#SIZEOF a060
00F4 2105  0000     305   ld r5,#SIZEOF a061
00F8 2105  7FFF     306   ld r5,#SIZEOF a062
00FC 2105  0000     307   ld r5,#SIZEOF a063
0100 2105  7FFF     308   ld r5,#SIZEOF a064
0104 2105  07FF     309   ld r5,#SIZEOF a065
0108 2105  FFFF     310   ld r5,#SIZEOF a066
010C 2105  01FF     311   ld r5,#SIZEOF a067
0110 2105  00FF     312   ld r5,#SIZEOF a068
0114 2105  FFFF     313   ld r5,#SIZEOF a069
0118 2105  0000     314   ld r5,#SIZEOF a070
011C 2105  FFFF     315   ld r5,#SIZEOF a071
0120 2105  0000     316   ld r5,#SIZEOF a072
0124 2105  4000     317   ld r5,#SIZEOF a073
0128 2105  0400     318   ld r5,#SIZEOF a074
012C 2105  8000     319   ld r5,#SIZEOF a075
0130 2105  0100     320   ld r5,#SIZEOF a076
0134 2105  0080     321   ld r5,#SIZEOF a077
0138 2105  8000     322   ld r5,#SIZEOF a078
013C 2105  0000     323   ld r5,#SIZEOF a079
0140 2105  8000     324   ld r5,#SIZEOF a080
0144 2105  0000     325   ld r5,#SIZEOF a081
0148 2105  2B3C     326   ld r5,#SIZEOF a082
014C 2105  A2B3     327   ld r5,#SIZEOF a083
0150 2105  5678     328   ld r5,#SIZEOF a084
0154 2105  68AC     329   ld r5,#SIZEOF a085
0158 2105  3456     330   ld r5,#SIZEOF a086
015C 2105  5678     331   ld r5,#SIZEOF a087
0160 2105  1234     332   ld r5,#SIZEOF a088
0164 2105  5678     333   ld r5,#SIZEOF a089
0168 2105  0000     334   ld r5,#SIZEOF a090
016C 2105  FFFF     335   ld r5,#SIZEOF a091
0170 2105  FFFF     336   ld r5,#SIZEOF a092
0174 2105  FFFF     337   ld r5,#SIZEOF a093
0178 2105  FFFF     338   ld r5,#SIZEOF a094
017C 2105  FFFF     339   ld r5,#SIZEOF a095
0180 2105  FFFF     340   ld r5,#SIZEOF a096
0184 2105  FFFF     341   ld r5,#SIZEOF a097
0188 2105  FFFF     342   ld r5,#SIZEOF a098
018C 2105  0000     343   ld r5,#SIZEOF a099
0190 2105  0020     344   ld r5,#SIZEOF a100
0194 2105  0002     345   ld r5,#SIZEOF a101
0198 2105  0041     346   ld r5,#SIZEOF a102
019C 2105  0000     347   ld r5,#SIZEOF a103
01A0 2105  0000     348   ld r5,#SIZEOF a104
01A4 2105  0041     349   ld r5,#SIZEOF a105
01A8 2105  0000     350   ld r5,#SIZEOF a106
01AC 2105  0041     351   ld r5,#SIZEOF a107
01B0 2105  0000     352   ld r5,#SIZEOF a108
01B4 2105  20A1     353   ld r5,#SIZEOF a109
01B8 2105  020A     354   ld r5,#SIZEOF a110
01BC 2105  4142     355   ld r5,#SIZEOF a111
01C0 2105  0082     356   ld r5,#SIZEOF a112
01C4 2105  0041     357   ld r5,#SIZEOF a113
01C8 2105  4142     358   ld r5,#SIZEOF a114
01CC 2105  0000     359   ld r5,#SIZEOF a115
01D0 2105  4142     360   ld r5,#SIZEOF a116
01D4 2105  0000     361   ld r5,#SIZEOF a117
01D8 2105  0003     362   ld r5,#SIZEOF a118
01DC 2105  0000     363   ld r5,#SIZEOF a119
01E0 2105  0007     364   ld r5,#SIZEOF a120
01E4 2105  0000     365   ld r5,#SIZEOF a121
01E8 2105  0000     366   ld r5,#SIZEOF a122
01EC 2105  0007     367   ld r5,#SIZEOF a123
01F0 2105  0000     368   ld r5,#SIZEOF a124
01F4 2105  0007     369   ld r5,#SIZEOF a125
01F8 2105  0000     370   ld r5,#SIZEOF a126
01FC 2105  FFFE     371   ld r5,#SIZEOF a127
0200 2105  FFFF     372   ld r5,#SIZEOF a128
0204 2105  FFFD     373   ld r5,#SIZEOF a129
0208 2105  FFFF     374   ld r5,#SIZEOF a130
020C 2105  FFFF     375   ld r5,#SIZEOF a131
0210 2105  FFFD     376   ld r5,#SIZEOF a132
0214 2105  FFFF     377   ld r5,#SIZEOF a133
0218 2105  FFFD     378   ld r5,#SIZEOF a134
021C 2105  0000     379   ld r5,#SIZEOF a135
0220 2105  0004     380   ld r5,#SIZEOF a136
0224 2105  0000     381   ld r5,#SIZEOF a137
0228 2105  0008     382   ld r5,#SIZEOF a138
022C 2105  0000     383   ld r5,#SIZEOF a139
0230 2105  0000     384   ld r5,#SIZEOF a140
0234 2105  0008     385   ld r5,#SIZEOF a141
0238 2105  0000     386   ld r5,#SIZEOF a142
023C 2105  0008     387   ld r5,#SIZEOF a143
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
028C 2105  0010     407   ld r5,#SIZEOF a163
0290 2105  0001     408   ld r5,#SIZEOF a164
0294 2105  0021     409   ld r5,#SIZEOF a165
0298 2105  0000     410   ld r5,#SIZEOF a166
029C 2105  0000     411   ld r5,#SIZEOF a167
02A0 2105  0021     412   ld r5,#SIZEOF a168
02A4 2105  0000     413   ld r5,#SIZEOF a169
02A8 2105  0021     414   ld r5,#SIZEOF a170
02AC 2105  0000     415   ld r5,#SIZEOF a171
02B0 2105  0008     416   ld r5,#SIZEOF a172
02B4 2105  0000     417   ld r5,#SIZEOF a173
02B8 2105  0010     418   ld r5,#SIZEOF a174
02BC 2105  0000     419   ld r5,#SIZEOF a175
02C0 2105  0000     420   ld r5,#SIZEOF a176
02C4 2105  0010     421   ld r5,#SIZEOF a177
02C8 2105  0000     422   ld r5,#SIZEOF a178
02CC 2105  0010     423   ld r5,#SIZEOF a179
02D0 2105  0000     424   ld r5,#SIZEOF a180
02D4 2105  0010     425   ld r5,#SIZEOF a181
02D8 2105  0001     426   ld r5,#SIZEOF a182
02DC 2105  0020     427   ld r5,#SIZEOF a183
02E0 2105  0000     428   ld r5,#SIZEOF a184
02E4 2105  0000     429   ld r5,#SIZEOF a185
02E8 2105  0020     430   ld r5,#SIZEOF a186
02EC 2105  0000     431   ld r5,#SIZEOF a187
02F0 2105  0020     432   ld r5,#SIZEOF a188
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
0364 2105  0003     461   ld r5,#SIZEOF a217
0368 2105  0000     462   ld r5,#SIZEOF a218
036C 2105  0006     463   ld r5,#SIZEOF a219
0370 2105  0000     464   ld r5,#SIZEOF a220
0374 2105  0000     465   ld r5,#SIZEOF a221
0378 2105  0006     466   ld r5,#SIZEOF a222
037C 2105  0000     467   ld r5,#SIZEOF a223
0380 2105  0006     468   ld r5,#SIZEOF a224
                    469 fwd:
0384 9E08           470   ret
0386                471 END tproc
                    472 GLOBAL
8532                473   dZ WORD
                    474 END t

  45 errors
Assembly complete
