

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
000A                 16   a000 ARRAY [0 / 0 BYTE]
000A                 17   a001 ARRAY [0 / 1 BYTE]
000A                 18   a002 ARRAY [0 / 5 BYTE]
000A                 19   a003 ARRAY [0 / %7F BYTE]
000A                 20   a004 ARRAY [0 / %FF BYTE]
000A                 21   a005 ARRAY [0 / %7FFF BYTE]
000A                 22   a006 ARRAY [0 / %FFFF BYTE]
000A                 23   a007 ARRAY [0 / %8000 BYTE]
000A                 24   a008 ARRAY [0 / %12345678 BYTE]
000A                 25   a009 ARRAY [0 / 'A' BYTE]
000A                 26   a010 ARRAY [0 / 'AB' BYTE]
000A                 27   a011 ARRAY [0 / K BYTE]
000A                 28   a012 ARRAY [0 / SIZEOF REC BYTE]
000A                 29   a013 ARRAY [0 / xdat BYTE]
             **** ERROR   65
000A                 30   a014 ARRAY [0 / other BYTE]
             **** ERROR   65
000A                 31   a015 ARRAY [0 / 33 BYTE]
000A                 32   a016 ARRAY [0 / 16 BYTE]
000A                 33   a017 ARRAY [0 / 32 BYTE]
000A                 34   a018 ARRAY [0 / dA BYTE]
             **** ERROR   65
000A                 35   a019 ARRAY [0 / dB BYTE]
             **** ERROR   65
000A                 36   a020 ARRAY [0 / dZ BYTE]
             **** ERROR   65
000A                 37   a021 ARRAY [0 / SIZEOF dB BYTE]
000A                 38   a022 ARRAY [1 / 0 BYTE]
000B                 39   a023 ARRAY [1 / 1 BYTE]
000C                 40   a024 ARRAY [1 / 5 BYTE]
000C                 41   a025 ARRAY [1 / %7F BYTE]
000C                 42   a026 ARRAY [1 / %FF BYTE]
000C                 43   a027 ARRAY [1 / %7FFF BYTE]
000C                 44   a028 ARRAY [1 / %FFFF BYTE]
000C                 45   a029 ARRAY [1 / %8000 BYTE]
000C                 46   a030 ARRAY [1 / %12345678 BYTE]
000C                 47   a031 ARRAY [1 / 'A' BYTE]
000C                 48   a032 ARRAY [1 / 'AB' BYTE]
000C                 49   a033 ARRAY [1 / K BYTE]
000C                 50   a034 ARRAY [1 / SIZEOF REC BYTE]
000C                 51   a035 ARRAY [1 / xdat BYTE]
             **** ERROR   65
000C                 52   a036 ARRAY [1 / other BYTE]
             **** ERROR   65
000C                 53   a037 ARRAY [1 / 33 BYTE]
000C                 54   a038 ARRAY [1 / 16 BYTE]
000C                 55   a039 ARRAY [1 / 32 BYTE]
000C                 56   a040 ARRAY [1 / dA BYTE]
             **** ERROR   65
000C                 57   a041 ARRAY [1 / dB BYTE]
             **** ERROR   65
000C                 58   a042 ARRAY [1 / dZ BYTE]
             **** ERROR   65
000C                 59   a043 ARRAY [1 / SIZEOF dB BYTE]
000C                 60   a044 ARRAY [5 / 0 BYTE]
0011                 61   a045 ARRAY [5 / 1 BYTE]
0016                 62   a046 ARRAY [5 / 5 BYTE]
0017                 63   a047 ARRAY [5 / %7F BYTE]
0017                 64   a048 ARRAY [5 / %FF BYTE]
0017                 65   a049 ARRAY [5 / %7FFF BYTE]
0017                 66   a050 ARRAY [5 / %FFFF BYTE]
0017                 67   a051 ARRAY [5 / %8000 BYTE]
0017                 68   a052 ARRAY [5 / %12345678 BYTE]
0017                 69   a053 ARRAY [5 / 'A' BYTE]
0017                 70   a054 ARRAY [5 / 'AB' BYTE]
0017                 71   a055 ARRAY [5 / K BYTE]
0017                 72   a056 ARRAY [5 / SIZEOF REC BYTE]
0017                 73   a057 ARRAY [5 / xdat BYTE]
             **** ERROR   65
0017                 74   a058 ARRAY [5 / other BYTE]
             **** ERROR   65
0017                 75   a059 ARRAY [5 / 33 BYTE]
0017                 76   a060 ARRAY [5 / 16 BYTE]
0017                 77   a061 ARRAY [5 / 32 BYTE]
0017                 78   a062 ARRAY [5 / dA BYTE]
             **** ERROR   65
0017                 79   a063 ARRAY [5 / dB BYTE]
             **** ERROR   65
0017                 80   a064 ARRAY [5 / dZ BYTE]
             **** ERROR   65
0017                 81   a065 ARRAY [5 / SIZEOF dB BYTE]
0017                 82   a066 ARRAY [-5 / 0 BYTE]
0012                 83   a067 ARRAY [-5 / 1 BYTE]
000D                 84   a068 ARRAY [-5 / 5 BYTE]
333F                 85   a069 ARRAY [-5 / %7F BYTE]
3B4F                 86   a070 ARRAY [-5 / %FF BYTE]
3C4F                 87   a071 ARRAY [-5 / %7FFF BYTE]
3C52                 88   a072 ARRAY [-5 / %FFFF BYTE]
3C52                 89   a073 ARRAY [-5 / %8000 BYTE]
3C51                 90   a074 ARRAY [-5 / %12345678 BYTE]
3C5F                 91   a075 ARRAY [-5 / 'A' BYTE]
7B62                 92   a076 ARRAY [-5 / 'AB' BYTE]
67A5                 93   a077 ARRAY [-5 / K BYTE]
B0C8                 94   a078 ARRAY [-5 / SIZEOF REC BYTE]
B0C7                 95   a079 ARRAY [-5 / xdat BYTE]
             **** ERROR   65
B0C7                 96   a080 ARRAY [-5 / other BYTE]
             **** ERROR   65
B0C7                 97   a081 ARRAY [-5 / 33 BYTE]
A142                 98   a082 ARRAY [-5 / 16 BYTE]
A141                 99   a083 ARRAY [-5 / 32 BYTE]
A140                100   a084 ARRAY [-5 / dA BYTE]
             **** ERROR   65
A140                101   a085 ARRAY [-5 / dB BYTE]
             **** ERROR   65
A140                102   a086 ARRAY [-5 / dZ BYTE]
             **** ERROR   65
A140                103   a087 ARRAY [-5 / SIZEOF dB BYTE]
4BE9                104   a088 ARRAY [%7F / 0 BYTE]
4C68                105   a089 ARRAY [%7F / 1 BYTE]
4CE7                106   a090 ARRAY [%7F / 5 BYTE]
4D00                107   a091 ARRAY [%7F / %7F BYTE]
4D01                108   a092 ARRAY [%7F / %FF BYTE]
4D01                109   a093 ARRAY [%7F / %7FFF BYTE]
4D01                110   a094 ARRAY [%7F / %FFFF BYTE]
4D01                111   a095 ARRAY [%7F / %8000 BYTE]
4D01                112   a096 ARRAY [%7F / %12345678 BYTE]
4D01                113   a097 ARRAY [%7F / 'A' BYTE]
4D02                114   a098 ARRAY [%7F / 'AB' BYTE]
4D02                115   a099 ARRAY [%7F / K BYTE]
4D14                116   a100 ARRAY [%7F / SIZEOF REC BYTE]
4D23                117   a101 ARRAY [%7F / xdat BYTE]
             **** ERROR   65
4D23                118   a102 ARRAY [%7F / other BYTE]
             **** ERROR   65
4D23                119   a103 ARRAY [%7F / 33 BYTE]
4D26                120   a104 ARRAY [%7F / 16 BYTE]
4D2D                121   a105 ARRAY [%7F / 32 BYTE]
4D30                122   a106 ARRAY [%7F / dA BYTE]
             **** ERROR   65
4D30                123   a107 ARRAY [%7F / dB BYTE]
             **** ERROR   65
4D30                124   a108 ARRAY [%7F / dZ BYTE]
             **** ERROR   65
4D30                125   a109 ARRAY [%7F / SIZEOF dB BYTE]
4D45                126   a110 ARRAY [%FF / 0 BYTE]
4E44                127   a111 ARRAY [%FF / 1 BYTE]
4F43                128   a112 ARRAY [%FF / 5 BYTE]
4F76                129   a113 ARRAY [%FF / %7F BYTE]
4F78                130   a114 ARRAY [%FF / %FF BYTE]
4F79                131   a115 ARRAY [%FF / %7FFF BYTE]
4F79                132   a116 ARRAY [%FF / %FFFF BYTE]
4F79                133   a117 ARRAY [%FF / %8000 BYTE]
4F79                134   a118 ARRAY [%FF / %12345678 BYTE]
4F79                135   a119 ARRAY [%FF / 'A' BYTE]
4F7C                136   a120 ARRAY [%FF / 'AB' BYTE]
4F7C                137   a121 ARRAY [%FF / K BYTE]
4FA0                138   a122 ARRAY [%FF / SIZEOF REC BYTE]
4FBF                139   a123 ARRAY [%FF / xdat BYTE]
             **** ERROR   65
4FBF                140   a124 ARRAY [%FF / other BYTE]
             **** ERROR   65
4FBF                141   a125 ARRAY [%FF / 33 BYTE]
4FC6                142   a126 ARRAY [%FF / 16 BYTE]
4FD5                143   a127 ARRAY [%FF / 32 BYTE]
4FDC                144   a128 ARRAY [%FF / dA BYTE]
             **** ERROR   65
4FDC                145   a129 ARRAY [%FF / dB BYTE]
             **** ERROR   65
4FDC                146   a130 ARRAY [%FF / dZ BYTE]
             **** ERROR   65
4FDC                147   a131 ARRAY [%FF / SIZEOF dB BYTE]
5006                148   a132 ARRAY [%7FFF / 0 BYTE]
D005                149   a133 ARRAY [%7FFF / 1 BYTE]
5004                150   a134 ARRAY [%7FFF / 5 BYTE]
699D                151   a135 ARRAY [%7FFF / %7F BYTE]
6A9F                152   a136 ARRAY [%7FFF / %FF BYTE]
6B1F                153   a137 ARRAY [%7FFF / %7FFF BYTE]
6B20                154   a138 ARRAY [%7FFF / %FFFF BYTE]
6B20                155   a139 ARRAY [%7FFF / %8000 BYTE]
6B20                156   a140 ARRAY [%7FFF / %12345678 BYTE]
6B20                157   a141 ARRAY [%7FFF / 'A' BYTE]
6D18                158   a142 ARRAY [%7FFF / 'AB' BYTE]
6D19                159   a143 ARRAY [%7FFF / K BYTE]
7F62                160   a144 ARRAY [%7FFF / SIZEOF REC BYTE]
8F61                161   a145 ARRAY [%7FFF / xdat BYTE]
             **** ERROR   65
8F61                162   a146 ARRAY [%7FFF / other BYTE]
             **** ERROR   65
8F61                163   a147 ARRAY [%7FFF / 33 BYTE]
9341                164   a148 ARRAY [%7FFF / 16 BYTE]
9B40                165   a149 ARRAY [%7FFF / 32 BYTE]
9F3F                166   a150 ARRAY [%7FFF / dA BYTE]
             **** ERROR   65
9F3F                167   a151 ARRAY [%7FFF / dB BYTE]
             **** ERROR   65
9F3F                168   a152 ARRAY [%7FFF / dZ BYTE]
             **** ERROR   65
9F3F                169   a153 ARRAY [%7FFF / SIZEOF dB BYTE]
B494                170   a154 ARRAY [%FFFF / 0 BYTE]
B493                171   a155 ARRAY [%FFFF / 1 BYTE]
B492                172   a156 ARRAY [%FFFF / 5 BYTE]
E7C5                173   a157 ARRAY [%FFFF / %7F BYTE]
E9C9                174   a158 ARRAY [%FFFF / %FF BYTE]
EACA                175   a159 ARRAY [%FFFF / %7FFF BYTE]
EACC                176   a160 ARRAY [%FFFF / %FFFF BYTE]
EACD                177   a161 ARRAY [%FFFF / %8000 BYTE]
EACE                178   a162 ARRAY [%FFFF / %12345678 BYTE]
EACE                179   a163 ARRAY [%FFFF / 'A' BYTE]
EEBE                180   a164 ARRAY [%FFFF / 'AB' BYTE]
EEC1                181   a165 ARRAY [%FFFF / K BYTE]
1353                182   a166 ARRAY [%FFFF / SIZEOF REC BYTE]
3352                183   a167 ARRAY [%FFFF / xdat BYTE]
             **** ERROR   65
3352                184   a168 ARRAY [%FFFF / other BYTE]
             **** ERROR   65
3352                185   a169 ARRAY [%FFFF / 33 BYTE]
3B13                186   a170 ARRAY [%FFFF / 16 BYTE]
4B12                187   a171 ARRAY [%FFFF / 32 BYTE]
5311                188   a172 ARRAY [%FFFF / dA BYTE]
             **** ERROR   65
5311                189   a173 ARRAY [%FFFF / dB BYTE]
             **** ERROR   65
5311                190   a174 ARRAY [%FFFF / dZ BYTE]
             **** ERROR   65
5311                191   a175 ARRAY [%FFFF / SIZEOF dB BYTE]
7DBB                192   a176 ARRAY [%8000 / 0 BYTE]
FDBB                193   a177 ARRAY [%8000 / 1 BYTE]
7DBB                194   a178 ARRAY [%8000 / 5 BYTE]
9754                195   a179 ARRAY [%8000 / %7F BYTE]
9856                196   a180 ARRAY [%8000 / %FF BYTE]
98D6                197   a181 ARRAY [%8000 / %7FFF BYTE]
98D7                198   a182 ARRAY [%8000 / %FFFF BYTE]
98D7                199   a183 ARRAY [%8000 / %8000 BYTE]
98D8                200   a184 ARRAY [%8000 / %12345678 BYTE]
98D8                201   a185 ARRAY [%8000 / 'A' BYTE]
9AD0                202   a186 ARRAY [%8000 / 'AB' BYTE]
9AD1                203   a187 ARRAY [%8000 / K BYTE]
AD1A                204   a188 ARRAY [%8000 / SIZEOF REC BYTE]
BD1A                205   a189 ARRAY [%8000 / xdat BYTE]
             **** ERROR   65
BD1A                206   a190 ARRAY [%8000 / other BYTE]
             **** ERROR   65
BD1A                207   a191 ARRAY [%8000 / 33 BYTE]
C0FA                208   a192 ARRAY [%8000 / 16 BYTE]
C8FA                209   a193 ARRAY [%8000 / 32 BYTE]
CCFA                210   a194 ARRAY [%8000 / dA BYTE]
             **** ERROR   65
CCFA                211   a195 ARRAY [%8000 / dB BYTE]
             **** ERROR   65
CCFA                212   a196 ARRAY [%8000 / dZ BYTE]
             **** ERROR   65
CCFA                213   a197 ARRAY [%8000 / SIZEOF dB BYTE]
E24F                214   a198 ARRAY [%12345678 / 0 BYTE]
38C7                215   a199 ARRAY [%12345678 / 1 BYTE]
8F3F                216   a200 ARRAY [%12345678 / 5 BYTE]
A08A                217   a201 ARRAY [%12345678 / %7F BYTE]
529B                218   a202 ARRAY [%12345678 / %FF BYTE]
9938                219   a203 ARRAY [%12345678 / %7FFF BYTE]
BDA0                220   a204 ARRAY [%12345678 / %FFFF BYTE]
CFD4                221   a205 ARRAY [%12345678 / %8000 BYTE]
F43C                222   a206 ARRAY [%12345678 / %12345678 BYTE]
F43D                223   a207 ARRAY [%12345678 / 'A' BYTE]
A6CC                224   a208 ARRAY [%12345678 / 'AB' BYTE]
EE36                225   a209 ARRAY [%12345678 / K BYTE]
B16B                226   a210 ARRAY [%12345678 / SIZEOF REC BYTE]
3C3A                227   a211 ARRAY [%12345678 / xdat BYTE]
             **** ERROR   65
3C3A                228   a212 ARRAY [%12345678 / other BYTE]
             **** ERROR   65
3C3A                229   a213 ARRAY [%12345678 / 33 BYTE]
7526                230   a214 ARRAY [%12345678 / 16 BYTE]
BA8D                231   a215 ARRAY [%12345678 / 32 BYTE]
5D40                232   a216 ARRAY [%12345678 / dA BYTE]
             **** ERROR   65
5D40                233   a217 ARRAY [%12345678 / dB BYTE]
             **** ERROR   65
5D40                234   a218 ARRAY [%12345678 / dZ BYTE]
             **** ERROR   65
5D40                235   a219 ARRAY [%12345678 / SIZEOF dB BYTE]
1654                236   a220 ARRAY [%FFFFFFFF / 0 BYTE]
1653                237   a221 ARRAY [%FFFFFFFF / 1 BYTE]
1652                238   a222 ARRAY [%FFFFFFFF / 5 BYTE]
4985                239   a223 ARRAY [%FFFFFFFF / %7F BYTE]
5195                240   a224 ARRAY [%FFFFFFFF / %FF BYTE]
5296                241   a225 ARRAY [%FFFFFFFF / %7FFF BYTE]
529A                242   a226 ARRAY [%FFFFFFFF / %FFFF BYTE]
529B                243   a227 ARRAY [%FFFFFFFF / %8000 BYTE]
529A                244   a228 ARRAY [%FFFFFFFF / %12345678 BYTE]
52A8                245   a229 ARRAY [%FFFFFFFF / 'A' BYTE]
91AB                246   a230 ARRAY [%FFFFFFFF / 'AB' BYTE]
7DEE                247   a231 ARRAY [%FFFFFFFF / K BYTE]
C712                248   a232 ARRAY [%FFFFFFFF / SIZEOF REC BYTE]
C711                249   a233 ARRAY [%FFFFFFFF / xdat BYTE]
             **** ERROR   65
C711                250   a234 ARRAY [%FFFFFFFF / other BYTE]
             **** ERROR   65
C711                251   a235 ARRAY [%FFFFFFFF / 33 BYTE]
B78D                252   a236 ARRAY [%FFFFFFFF / 16 BYTE]
B78C                253   a237 ARRAY [%FFFFFFFF / 32 BYTE]
B78B                254   a238 ARRAY [%FFFFFFFF / dA BYTE]
             **** ERROR   65
B78B                255   a239 ARRAY [%FFFFFFFF / dB BYTE]
             **** ERROR   65
B78B                256   a240 ARRAY [%FFFFFFFF / dZ BYTE]
             **** ERROR   65
B78B                257   a241 ARRAY [%FFFFFFFF / SIZEOF dB BYTE]
6235                258   a242 ARRAY ['A' / 0 BYTE]
6276                259   a243 ARRAY ['A' / 1 BYTE]
62B7                260   a244 ARRAY ['A' / 5 BYTE]
62C4                261   a245 ARRAY ['A' / %7F BYTE]
62C4                262   a246 ARRAY ['A' / %FF BYTE]
62C4                263   a247 ARRAY ['A' / %7FFF BYTE]
62C4                264   a248 ARRAY ['A' / %FFFF BYTE]
62C4                265   a249 ARRAY ['A' / %8000 BYTE]
62C4                266   a250 ARRAY ['A' / %12345678 BYTE]
62C4                267   a251 ARRAY ['A' / 'A' BYTE]
62C5                268   a252 ARRAY ['A' / 'AB' BYTE]
62C5                269   a253 ARRAY ['A' / K BYTE]
62CE                270   a254 ARRAY ['A' / SIZEOF REC BYTE]
62D6                271   a255 ARRAY ['A' / xdat BYTE]
             **** ERROR   65
62D6                272   a256 ARRAY ['A' / other BYTE]
             **** ERROR   65
62D6                273   a257 ARRAY ['A' / 33 BYTE]
62D7                274   a258 ARRAY ['A' / 16 BYTE]
62DB                275   a259 ARRAY ['A' / 32 BYTE]
62DD                276   a260 ARRAY ['A' / dA BYTE]
             **** ERROR   65
62DD                277   a261 ARRAY ['A' / dB BYTE]
             **** ERROR   65
62DD                278   a262 ARRAY ['A' / dZ BYTE]
             **** ERROR   65
62DD                279   a263 ARRAY ['A' / SIZEOF dB BYTE]
62E7                280   a264 ARRAY ['AB' / 0 BYTE]
A429                281   a265 ARRAY ['AB' / 1 BYTE]
E56B                282   a266 ARRAY ['AB' / 5 BYTE]
F278                283   a267 ARRAY ['AB' / %7F BYTE]
F2FB                284   a268 ARRAY ['AB' / %FF BYTE]
F33C                285   a269 ARRAY ['AB' / %7FFF BYTE]
F33C                286   a270 ARRAY ['AB' / %FFFF BYTE]
F33C                287   a271 ARRAY ['AB' / %8000 BYTE]
F33C                288   a272 ARRAY ['AB' / %12345678 BYTE]
F33C                289   a273 ARRAY ['AB' / 'A' BYTE]
F43D                290   a274 ARRAY ['AB' / 'AB' BYTE]
F43E                291   a275 ARRAY ['AB' / K BYTE]
FD90                292   a276 ARRAY ['AB' / SIZEOF REC BYTE]
05B8                293   a277 ARRAY ['AB' / xdat BYTE]
             **** ERROR   65
05B8                294   a278 ARRAY ['AB' / other BYTE]
             **** ERROR   65
05B8                295   a279 ARRAY ['AB' / 33 BYTE]
07B2                296   a280 ARRAY ['AB' / 16 BYTE]
0BC6                297   a281 ARRAY ['AB' / 32 BYTE]
0DD0                298   a282 ARRAY ['AB' / dA BYTE]
             **** ERROR   65
0DD0                299   a283 ARRAY ['AB' / dB BYTE]
             **** ERROR   65
0DD0                300   a284 ARRAY ['AB' / dZ BYTE]
             **** ERROR   65
0DD0                301   a285 ARRAY ['AB' / SIZEOF dB BYTE]
18B0                302   a286 ARRAY [K / 0 BYTE]
18B7                303   a287 ARRAY [K / 1 BYTE]
18BE                304   a288 ARRAY [K / 5 BYTE]
18BF                305   a289 ARRAY [K / %7F BYTE]
18BF                306   a290 ARRAY [K / %FF BYTE]
18BF                307   a291 ARRAY [K / %7FFF BYTE]
18BF                308   a292 ARRAY [K / %FFFF BYTE]
18BF                309   a293 ARRAY [K / %8000 BYTE]
18BF                310   a294 ARRAY [K / %12345678 BYTE]
18BF                311   a295 ARRAY [K / 'A' BYTE]
18BF                312   a296 ARRAY [K / 'AB' BYTE]
18BF                313   a297 ARRAY [K / K BYTE]
18C0                314   a298 ARRAY [K / SIZEOF REC BYTE]
18C0                315   a299 ARRAY [K / xdat BYTE]
             **** ERROR   65
18C0                316   a300 ARRAY [K / other BYTE]
             **** ERROR   65
18C0                317   a301 ARRAY [K / 33 BYTE]
18C0                318   a302 ARRAY [K / 16 BYTE]
18C0                319   a303 ARRAY [K / 32 BYTE]
18C0                320   a304 ARRAY [K / dA BYTE]
             **** ERROR   65
18C0                321   a305 ARRAY [K / dB BYTE]
             **** ERROR   65
18C0                322   a306 ARRAY [K / dZ BYTE]
             **** ERROR   65
18C0                323   a307 ARRAY [K / SIZEOF dB BYTE]
18C1                324   a308 ARRAY [KN / 0 BYTE]
18BE                325   a309 ARRAY [KN / 1 BYTE]
18BB                326   a310 ARRAY [KN / 5 BYTE]
4BED                327   a311 ARRAY [KN / %7F BYTE]
53FD                328   a312 ARRAY [KN / %FF BYTE]
54FD                329   a313 ARRAY [KN / %7FFF BYTE]
5501                330   a314 ARRAY [KN / %FFFF BYTE]
5501                331   a315 ARRAY [KN / %8000 BYTE]
5500                332   a316 ARRAY [KN / %12345678 BYTE]
550E                333   a317 ARRAY [KN / 'A' BYTE]
9411                334   a318 ARRAY [KN / 'AB' BYTE]
8054                335   a319 ARRAY [KN / K BYTE]
C978                336   a320 ARRAY [KN / SIZEOF REC BYTE]
C977                337   a321 ARRAY [KN / xdat BYTE]
             **** ERROR   65
C977                338   a322 ARRAY [KN / other BYTE]
             **** ERROR   65
C977                339   a323 ARRAY [KN / 33 BYTE]
B9F3                340   a324 ARRAY [KN / 16 BYTE]
B9F2                341   a325 ARRAY [KN / 32 BYTE]
B9F1                342   a326 ARRAY [KN / dA BYTE]
             **** ERROR   65
B9F1                343   a327 ARRAY [KN / dB BYTE]
             **** ERROR   65
B9F1                344   a328 ARRAY [KN / dZ BYTE]
             **** ERROR   65
B9F1                345   a329 ARRAY [KN / SIZEOF dB BYTE]
649B                346   a330 ARRAY [SIZEOF REC / 0 BYTE]
64A3                347   a331 ARRAY [SIZEOF REC / 1 BYTE]
64AB                348   a332 ARRAY [SIZEOF REC / 5 BYTE]
64AC                349   a333 ARRAY [SIZEOF REC / %7F BYTE]
64AC                350   a334 ARRAY [SIZEOF REC / %FF BYTE]
64AC                351   a335 ARRAY [SIZEOF REC / %7FFF BYTE]
64AC                352   a336 ARRAY [SIZEOF REC / %FFFF BYTE]
64AC                353   a337 ARRAY [SIZEOF REC / %8000 BYTE]
64AC                354   a338 ARRAY [SIZEOF REC / %12345678 BYTE]
64AC                355   a339 ARRAY [SIZEOF REC / 'A' BYTE]
64AC                356   a340 ARRAY [SIZEOF REC / 'AB' BYTE]
64AC                357   a341 ARRAY [SIZEOF REC / K BYTE]
64AD                358   a342 ARRAY [SIZEOF REC / SIZEOF REC BYTE]
64AE                359   a343 ARRAY [SIZEOF REC / xdat BYTE]
             **** ERROR   65
64AE                360   a344 ARRAY [SIZEOF REC / other BYTE]
             **** ERROR   65
64AE                361   a345 ARRAY [SIZEOF REC / 33 BYTE]
64AE                362   a346 ARRAY [SIZEOF REC / 16 BYTE]
64AE                363   a347 ARRAY [SIZEOF REC / 32 BYTE]
64AE                364   a348 ARRAY [SIZEOF REC / dA BYTE]
             **** ERROR   65
64AE                365   a349 ARRAY [SIZEOF REC / dB BYTE]
             **** ERROR   65
64AE                366   a350 ARRAY [SIZEOF REC / dZ BYTE]
             **** ERROR   65
64AE                367   a351 ARRAY [SIZEOF REC / SIZEOF dB BYTE]
64AF                368   a352 ARRAY [xdat / 0 BYTE]
             **** ERROR   65
64AF                369   a353 ARRAY [xdat / 1 BYTE]
             **** ERROR   65
64AF                370   a354 ARRAY [xdat / 5 BYTE]
             **** ERROR   65
64AF                371   a355 ARRAY [xdat / %7F BYTE]
             **** ERROR   65
64AF                372   a356 ARRAY [xdat / %FF BYTE]
             **** ERROR   65
64AF                373   a357 ARRAY [xdat / %7FFF BYTE]
             **** ERROR   65
64AF                374   a358 ARRAY [xdat / %FFFF BYTE]
             **** ERROR   65
64AF                375   a359 ARRAY [xdat / %8000 BYTE]
             **** ERROR   65
64AF                376   a360 ARRAY [xdat / %12345678 BYTE]
             **** ERROR   65
64AF                377   a361 ARRAY [xdat / 'A' BYTE]
             **** ERROR   65
64AF                378   a362 ARRAY [xdat / 'AB' BYTE]
             **** ERROR   65
64AF                379   a363 ARRAY [xdat / K BYTE]
             **** ERROR   65
64AF                380   a364 ARRAY [xdat / SIZEOF REC BYTE]
             **** ERROR   65
64AF                381   a365 ARRAY [xdat / xdat BYTE]
             **** ERROR   65
64AF                382   a366 ARRAY [xdat / other BYTE]
             **** ERROR   65
64AF                383   a367 ARRAY [xdat / 33 BYTE]
             **** ERROR   65
64AF                384   a368 ARRAY [xdat / 16 BYTE]
             **** ERROR   65
64AF                385   a369 ARRAY [xdat / 32 BYTE]
             **** ERROR   65
64AF                386   a370 ARRAY [xdat / dA BYTE]
             **** ERROR   65
64AF                387   a371 ARRAY [xdat / dB BYTE]
             **** ERROR   65
64AF                388   a372 ARRAY [xdat / dZ BYTE]
             **** ERROR   65
64AF                389   a373 ARRAY [xdat / SIZEOF dB BYTE]
             **** ERROR   65
64AF                390   a374 ARRAY [other / 0 BYTE]
             **** ERROR   65
64AF                391   a375 ARRAY [other / 1 BYTE]
             **** ERROR   65
64AF                392   a376 ARRAY [other / 5 BYTE]
             **** ERROR   65
64AF                393   a377 ARRAY [other / %7F BYTE]
             **** ERROR   65
64AF                394   a378 ARRAY [other / %FF BYTE]
             **** ERROR   65
64AF                395   a379 ARRAY [other / %7FFF BYTE]
             **** ERROR   65
64AF                396   a380 ARRAY [other / %FFFF BYTE]
             **** ERROR   65
64AF                397   a381 ARRAY [other / %8000 BYTE]
             **** ERROR   65
64AF                398   a382 ARRAY [other / %12345678 BYTE]
             **** ERROR   65
64AF                399   a383 ARRAY [other / 'A' BYTE]
             **** ERROR   65
64AF                400   a384 ARRAY [other / 'AB' BYTE]
             **** ERROR   65
64AF                401   a385 ARRAY [other / K BYTE]
             **** ERROR   65
64AF                402   a386 ARRAY [other / SIZEOF REC BYTE]
             **** ERROR   65
64AF                403   a387 ARRAY [other / xdat BYTE]
             **** ERROR   65
64AF                404   a388 ARRAY [other / other BYTE]
             **** ERROR   65
64AF                405   a389 ARRAY [other / 33 BYTE]
             **** ERROR   65
64AF                406   a390 ARRAY [other / 16 BYTE]
             **** ERROR   65
64AF                407   a391 ARRAY [other / 32 BYTE]
             **** ERROR   65
64AF                408   a392 ARRAY [other / dA BYTE]
             **** ERROR   65
64AF                409   a393 ARRAY [other / dB BYTE]
             **** ERROR   65
64AF                410   a394 ARRAY [other / dZ BYTE]
             **** ERROR   65
64AF                411   a395 ARRAY [other / SIZEOF dB BYTE]
             **** ERROR   65
64AF                412   a396 ARRAY [33 / 0 BYTE]
64D0                413   a397 ARRAY [33 / 1 BYTE]
64F1                414   a398 ARRAY [33 / 5 BYTE]
64F7                415   a399 ARRAY [33 / %7F BYTE]
64F7                416   a400 ARRAY [33 / %FF BYTE]
64F7                417   a401 ARRAY [33 / %7FFF BYTE]
64F7                418   a402 ARRAY [33 / %FFFF BYTE]
64F7                419   a403 ARRAY [33 / %8000 BYTE]
64F7                420   a404 ARRAY [33 / %12345678 BYTE]
64F7                421   a405 ARRAY [33 / 'A' BYTE]
64F7                422   a406 ARRAY [33 / 'AB' BYTE]
64F7                423   a407 ARRAY [33 / K BYTE]
64FB                424   a408 ARRAY [33 / SIZEOF REC BYTE]
64FF                425   a409 ARRAY [33 / xdat BYTE]
             **** ERROR   65
64FF                426   a410 ARRAY [33 / other BYTE]
             **** ERROR   65
64FF                427   a411 ARRAY [33 / 33 BYTE]
6500                428   a412 ARRAY [33 / 16 BYTE]
6502                429   a413 ARRAY [33 / 32 BYTE]
6503                430   a414 ARRAY [33 / dA BYTE]
             **** ERROR   65
6503                431   a415 ARRAY [33 / dB BYTE]
             **** ERROR   65
6503                432   a416 ARRAY [33 / dZ BYTE]
             **** ERROR   65
6503                433   a417 ARRAY [33 / SIZEOF dB BYTE]
6508                434   a418 ARRAY [16 / 0 BYTE]
6518                435   a419 ARRAY [16 / 1 BYTE]
6528                436   a420 ARRAY [16 / 5 BYTE]
652B                437   a421 ARRAY [16 / %7F BYTE]
652B                438   a422 ARRAY [16 / %FF BYTE]
652B                439   a423 ARRAY [16 / %7FFF BYTE]
652B                440   a424 ARRAY [16 / %FFFF BYTE]
652B                441   a425 ARRAY [16 / %8000 BYTE]
652B                442   a426 ARRAY [16 / %12345678 BYTE]
652B                443   a427 ARRAY [16 / 'A' BYTE]
652B                444   a428 ARRAY [16 / 'AB' BYTE]
652B                445   a429 ARRAY [16 / K BYTE]
652D                446   a430 ARRAY [16 / SIZEOF REC BYTE]
652F                447   a431 ARRAY [16 / xdat BYTE]
             **** ERROR   65
652F                448   a432 ARRAY [16 / other BYTE]
             **** ERROR   65
652F                449   a433 ARRAY [16 / 33 BYTE]
652F                450   a434 ARRAY [16 / 16 BYTE]
6530                451   a435 ARRAY [16 / 32 BYTE]
6530                452   a436 ARRAY [16 / dA BYTE]
             **** ERROR   65
6530                453   a437 ARRAY [16 / dB BYTE]
             **** ERROR   65
6530                454   a438 ARRAY [16 / dZ BYTE]
             **** ERROR   65
6530                455   a439 ARRAY [16 / SIZEOF dB BYTE]
6532                456   a440 ARRAY [32 / 0 BYTE]
6552                457   a441 ARRAY [32 / 1 BYTE]
6572                458   a442 ARRAY [32 / 5 BYTE]
6578                459   a443 ARRAY [32 / %7F BYTE]
6578                460   a444 ARRAY [32 / %FF BYTE]
6578                461   a445 ARRAY [32 / %7FFF BYTE]
6578                462   a446 ARRAY [32 / %FFFF BYTE]
6578                463   a447 ARRAY [32 / %8000 BYTE]
6578                464   a448 ARRAY [32 / %12345678 BYTE]
6578                465   a449 ARRAY [32 / 'A' BYTE]
6578                466   a450 ARRAY [32 / 'AB' BYTE]
6578                467   a451 ARRAY [32 / K BYTE]
657C                468   a452 ARRAY [32 / SIZEOF REC BYTE]
6580                469   a453 ARRAY [32 / xdat BYTE]
             **** ERROR   65
6580                470   a454 ARRAY [32 / other BYTE]
             **** ERROR   65
6580                471   a455 ARRAY [32 / 33 BYTE]
6580                472   a456 ARRAY [32 / 16 BYTE]
6582                473   a457 ARRAY [32 / 32 BYTE]
6583                474   a458 ARRAY [32 / dA BYTE]
             **** ERROR   65
6583                475   a459 ARRAY [32 / dB BYTE]
             **** ERROR   65
6583                476   a460 ARRAY [32 / dZ BYTE]
             **** ERROR   65
6583                477   a461 ARRAY [32 / SIZEOF dB BYTE]
6588                478   a462 ARRAY [dA / 0 BYTE]
             **** ERROR   65
6588                479   a463 ARRAY [dA / 1 BYTE]
             **** ERROR   65
6588                480   a464 ARRAY [dA / 5 BYTE]
             **** ERROR   65
6588                481   a465 ARRAY [dA / %7F BYTE]
             **** ERROR   65
6588                482   a466 ARRAY [dA / %FF BYTE]
             **** ERROR   65
6588                483   a467 ARRAY [dA / %7FFF BYTE]
             **** ERROR   65
6588                484   a468 ARRAY [dA / %FFFF BYTE]
             **** ERROR   65
6588                485   a469 ARRAY [dA / %8000 BYTE]
             **** ERROR   65
6588                486   a470 ARRAY [dA / %12345678 BYTE]
             **** ERROR   65
6588                487   a471 ARRAY [dA / 'A' BYTE]
             **** ERROR   65
6588                488   a472 ARRAY [dA / 'AB' BYTE]
             **** ERROR   65
6588                489   a473 ARRAY [dA / K BYTE]
             **** ERROR   65
6588                490   a474 ARRAY [dA / SIZEOF REC BYTE]
             **** ERROR   65
6588                491   a475 ARRAY [dA / xdat BYTE]
             **** ERROR   65
6588                492   a476 ARRAY [dA / other BYTE]
             **** ERROR   65
6588                493   a477 ARRAY [dA / 33 BYTE]
             **** ERROR   65
6588                494   a478 ARRAY [dA / 16 BYTE]
             **** ERROR   65
6588                495   a479 ARRAY [dA / 32 BYTE]
             **** ERROR   65
6588                496   a480 ARRAY [dA / dA BYTE]
             **** ERROR   65
6588                497   a481 ARRAY [dA / dB BYTE]
             **** ERROR   65
6588                498   a482 ARRAY [dA / dZ BYTE]
             **** ERROR   65
6588                499   a483 ARRAY [dA / SIZEOF dB BYTE]
             **** ERROR   65
6588                500   a484 ARRAY [dB / 0 BYTE]
             **** ERROR   65
6588                501   a485 ARRAY [dB / 1 BYTE]
             **** ERROR   65
6588                502   a486 ARRAY [dB / 5 BYTE]
             **** ERROR   65
6588                503   a487 ARRAY [dB / %7F BYTE]
             **** ERROR   65
6588                504   a488 ARRAY [dB / %FF BYTE]
             **** ERROR   65
6588                505   a489 ARRAY [dB / %7FFF BYTE]
             **** ERROR   65
6588                506   a490 ARRAY [dB / %FFFF BYTE]
             **** ERROR   65
6588                507   a491 ARRAY [dB / %8000 BYTE]
             **** ERROR   65
6588                508   a492 ARRAY [dB / %12345678 BYTE]
             **** ERROR   65
6588                509   a493 ARRAY [dB / 'A' BYTE]
             **** ERROR   65
6588                510   a494 ARRAY [dB / 'AB' BYTE]
             **** ERROR   65
6588                511   a495 ARRAY [dB / K BYTE]
             **** ERROR   65
6588                512   a496 ARRAY [dB / SIZEOF REC BYTE]
             **** ERROR   65
6588                513   a497 ARRAY [dB / xdat BYTE]
             **** ERROR   65
6588                514   a498 ARRAY [dB / other BYTE]
             **** ERROR   65
6588                515   a499 ARRAY [dB / 33 BYTE]
             **** ERROR   65
6588                516   a500 ARRAY [dB / 16 BYTE]
             **** ERROR   65
6588                517   a501 ARRAY [dB / 32 BYTE]
             **** ERROR   65
6588                518   a502 ARRAY [dB / dA BYTE]
             **** ERROR   65
6588                519   a503 ARRAY [dB / dB BYTE]
             **** ERROR   65
6588                520   a504 ARRAY [dB / dZ BYTE]
             **** ERROR   65
6588                521   a505 ARRAY [dB / SIZEOF dB BYTE]
             **** ERROR   65
6588                522   a506 ARRAY [dZ / 0 BYTE]
             **** ERROR   65
6588                523   a507 ARRAY [dZ / 1 BYTE]
             **** ERROR   65
6588                524   a508 ARRAY [dZ / 5 BYTE]
             **** ERROR   65
6588                525   a509 ARRAY [dZ / %7F BYTE]
             **** ERROR   65
6588                526   a510 ARRAY [dZ / %FF BYTE]
             **** ERROR   65
6588                527   a511 ARRAY [dZ / %7FFF BYTE]
             **** ERROR   65
6588                528   a512 ARRAY [dZ / %FFFF BYTE]
             **** ERROR   65
6588                529   a513 ARRAY [dZ / %8000 BYTE]
             **** ERROR   65
6588                530   a514 ARRAY [dZ / %12345678 BYTE]
             **** ERROR   65
6588                531   a515 ARRAY [dZ / 'A' BYTE]
             **** ERROR   65
6588                532   a516 ARRAY [dZ / 'AB' BYTE]
             **** ERROR   65
6588                533   a517 ARRAY [dZ / K BYTE]
             **** ERROR   65
6588                534   a518 ARRAY [dZ / SIZEOF REC BYTE]
             **** ERROR   65
6588                535   a519 ARRAY [dZ / xdat BYTE]
             **** ERROR   65
6588                536   a520 ARRAY [dZ / other BYTE]
             **** ERROR   65
6588                537   a521 ARRAY [dZ / 33 BYTE]
             **** ERROR   65
6588                538   a522 ARRAY [dZ / 16 BYTE]
             **** ERROR   65
6588                539   a523 ARRAY [dZ / 32 BYTE]
             **** ERROR   65
6588                540   a524 ARRAY [dZ / dA BYTE]
             **** ERROR   65
6588                541   a525 ARRAY [dZ / dB BYTE]
             **** ERROR   65
6588                542   a526 ARRAY [dZ / dZ BYTE]
             **** ERROR   65
6588                543   a527 ARRAY [dZ / SIZEOF dB BYTE]
             **** ERROR   65
6588                544   a528 ARRAY [SIZEOF dB / 0 BYTE]
658E                545   a529 ARRAY [SIZEOF dB / 1 BYTE]
6594                546   a530 ARRAY [SIZEOF dB / 5 BYTE]
6595                547   a531 ARRAY [SIZEOF dB / %7F BYTE]
6595                548   a532 ARRAY [SIZEOF dB / %FF BYTE]
6595                549   a533 ARRAY [SIZEOF dB / %7FFF BYTE]
6595                550   a534 ARRAY [SIZEOF dB / %FFFF BYTE]
6595                551   a535 ARRAY [SIZEOF dB / %8000 BYTE]
6595                552   a536 ARRAY [SIZEOF dB / %12345678 BYTE]
6595                553   a537 ARRAY [SIZEOF dB / 'A' BYTE]
6595                554   a538 ARRAY [SIZEOF dB / 'AB' BYTE]
6595                555   a539 ARRAY [SIZEOF dB / K BYTE]
6595                556   a540 ARRAY [SIZEOF dB / SIZEOF REC BYTE]
6595                557   a541 ARRAY [SIZEOF dB / xdat BYTE]
             **** ERROR   65
6595                558   a542 ARRAY [SIZEOF dB / other BYTE]
             **** ERROR   65
6595                559   a543 ARRAY [SIZEOF dB / 33 BYTE]
6595                560   a544 ARRAY [SIZEOF dB / 16 BYTE]
6595                561   a545 ARRAY [SIZEOF dB / 32 BYTE]
6595                562   a546 ARRAY [SIZEOF dB / dA BYTE]
             **** ERROR   65
6595                563   a547 ARRAY [SIZEOF dB / dB BYTE]
             **** ERROR   65
6595                564   a548 ARRAY [SIZEOF dB / dZ BYTE]
             **** ERROR   65
6595                565   a549 ARRAY [SIZEOF dB / SIZEOF dB BYTE]
0000                566 tproc PROCEDURE
                    567 ENTRY
                    568 back:
0000 2105  0000     569   ld r5,#SIZEOF a000
0004 2105  0000     570   ld r5,#SIZEOF a001
0008 2105  0000     571   ld r5,#SIZEOF a002
000C 2105  0000     572   ld r5,#SIZEOF a003
0010 2105  0000     573   ld r5,#SIZEOF a004
0014 2105  0000     574   ld r5,#SIZEOF a005
0018 2105  0000     575   ld r5,#SIZEOF a006
001C 2105  0000     576   ld r5,#SIZEOF a007
0020 2105  0000     577   ld r5,#SIZEOF a008
0024 2105  0000     578   ld r5,#SIZEOF a009
0028 2105  0000     579   ld r5,#SIZEOF a010
002C 2105  0000     580   ld r5,#SIZEOF a011
0030 2105  0000     581   ld r5,#SIZEOF a012
0034 2105  0000     582   ld r5,#SIZEOF a013
0038 2105  0000     583   ld r5,#SIZEOF a014
003C 2105  0000     584   ld r5,#SIZEOF a015
0040 2105  0000     585   ld r5,#SIZEOF a016
0044 2105  0000     586   ld r5,#SIZEOF a017
0048 2105  0000     587   ld r5,#SIZEOF a018
004C 2105  0000     588   ld r5,#SIZEOF a019
0050 2105  0000     589   ld r5,#SIZEOF a020
0054 2105  0000     590   ld r5,#SIZEOF a021
0058 2105  0001     591   ld r5,#SIZEOF a022
005C 2105  0001     592   ld r5,#SIZEOF a023
0060 2105  0000     593   ld r5,#SIZEOF a024
0064 2105  0000     594   ld r5,#SIZEOF a025
0068 2105  0000     595   ld r5,#SIZEOF a026
006C 2105  0000     596   ld r5,#SIZEOF a027
0070 2105  0000     597   ld r5,#SIZEOF a028
0074 2105  0000     598   ld r5,#SIZEOF a029
0078 2105  0000     599   ld r5,#SIZEOF a030
007C 2105  0000     600   ld r5,#SIZEOF a031
0080 2105  0000     601   ld r5,#SIZEOF a032
0084 2105  0000     602   ld r5,#SIZEOF a033
0088 2105  0000     603   ld r5,#SIZEOF a034
008C 2105  0000     604   ld r5,#SIZEOF a035
0090 2105  0000     605   ld r5,#SIZEOF a036
0094 2105  0000     606   ld r5,#SIZEOF a037
0098 2105  0000     607   ld r5,#SIZEOF a038
009C 2105  0000     608   ld r5,#SIZEOF a039
00A0 2105  0000     609   ld r5,#SIZEOF a040
00A4 2105  0000     610   ld r5,#SIZEOF a041
00A8 2105  0000     611   ld r5,#SIZEOF a042
00AC 2105  0000     612   ld r5,#SIZEOF a043
00B0 2105  0005     613   ld r5,#SIZEOF a044
00B4 2105  0005     614   ld r5,#SIZEOF a045
00B8 2105  0001     615   ld r5,#SIZEOF a046
00BC 2105  0000     616   ld r5,#SIZEOF a047
00C0 2105  0000     617   ld r5,#SIZEOF a048
00C4 2105  0000     618   ld r5,#SIZEOF a049
00C8 2105  0000     619   ld r5,#SIZEOF a050
00CC 2105  0000     620   ld r5,#SIZEOF a051
00D0 2105  0000     621   ld r5,#SIZEOF a052
00D4 2105  0000     622   ld r5,#SIZEOF a053
00D8 2105  0000     623   ld r5,#SIZEOF a054
00DC 2105  0000     624   ld r5,#SIZEOF a055
00E0 2105  0000     625   ld r5,#SIZEOF a056
00E4 2105  0000     626   ld r5,#SIZEOF a057
00E8 2105  0000     627   ld r5,#SIZEOF a058
00EC 2105  0000     628   ld r5,#SIZEOF a059
00F0 2105  0000     629   ld r5,#SIZEOF a060
00F4 2105  0000     630   ld r5,#SIZEOF a061
00F8 2105  0000     631   ld r5,#SIZEOF a062
00FC 2105  0000     632   ld r5,#SIZEOF a063
0100 2105  0000     633   ld r5,#SIZEOF a064
0104 2105  0000     634   ld r5,#SIZEOF a065
0108 2105  FFFB     635   ld r5,#SIZEOF a066
010C 2105  FFFB     636   ld r5,#SIZEOF a067
0110 2105  3332     637   ld r5,#SIZEOF a068
0114 2105  0810     638   ld r5,#SIZEOF a069
0118 2105  0100     639   ld r5,#SIZEOF a070
011C 2105  0003     640   ld r5,#SIZEOF a071
0120 2105  0000     641   ld r5,#SIZEOF a072
0124 2105  FFFF     642   ld r5,#SIZEOF a073
0128 2105  000E     643   ld r5,#SIZEOF a074
012C 2105  3F03     644   ld r5,#SIZEOF a075
0130 2105  EC43     645   ld r5,#SIZEOF a076
0134 2105  4923     646   ld r5,#SIZEOF a077
0138 2105  FFFF     647   ld r5,#SIZEOF a078
013C 2105  0000     648   ld r5,#SIZEOF a079
0140 2105  0000     649   ld r5,#SIZEOF a080
0144 2105  F07B     650   ld r5,#SIZEOF a081
0148 2105  FFFF     651   ld r5,#SIZEOF a082
014C 2105  FFFF     652   ld r5,#SIZEOF a083
0150 2105  0000     653   ld r5,#SIZEOF a084
0154 2105  0000     654   ld r5,#SIZEOF a085
0158 2105  0000     655   ld r5,#SIZEOF a086
015C 2105  AAA9     656   ld r5,#SIZEOF a087
0160 2105  007F     657   ld r5,#SIZEOF a088
0164 2105  007F     658   ld r5,#SIZEOF a089
0168 2105  0019     659   ld r5,#SIZEOF a090
016C 2105  0001     660   ld r5,#SIZEOF a091
0170 2105  0000     661   ld r5,#SIZEOF a092
0174 2105  0000     662   ld r5,#SIZEOF a093
0178 2105  0000     663   ld r5,#SIZEOF a094
017C 2105  0000     664   ld r5,#SIZEOF a095
0180 2105  0000     665   ld r5,#SIZEOF a096
0184 2105  0001     666   ld r5,#SIZEOF a097
0188 2105  0000     667   ld r5,#SIZEOF a098
018C 2105  0012     668   ld r5,#SIZEOF a099
0190 2105  000F     669   ld r5,#SIZEOF a100
0194 2105  0000     670   ld r5,#SIZEOF a101
0198 2105  0000     671   ld r5,#SIZEOF a102
019C 2105  0003     672   ld r5,#SIZEOF a103
01A0 2105  0007     673   ld r5,#SIZEOF a104
01A4 2105  0003     674   ld r5,#SIZEOF a105
01A8 2105  0000     675   ld r5,#SIZEOF a106
01AC 2105  0000     676   ld r5,#SIZEOF a107
01B0 2105  0000     677   ld r5,#SIZEOF a108
01B4 2105  0015     678   ld r5,#SIZEOF a109
01B8 2105  00FF     679   ld r5,#SIZEOF a110
01BC 2105  00FF     680   ld r5,#SIZEOF a111
01C0 2105  0033     681   ld r5,#SIZEOF a112
01C4 2105  0002     682   ld r5,#SIZEOF a113
01C8 2105  0001     683   ld r5,#SIZEOF a114
01CC 2105  0000     684   ld r5,#SIZEOF a115
01D0 2105  0000     685   ld r5,#SIZEOF a116
01D4 2105  0000     686   ld r5,#SIZEOF a117
01D8 2105  0000     687   ld r5,#SIZEOF a118
01DC 2105  0003     688   ld r5,#SIZEOF a119
01E0 2105  0000     689   ld r5,#SIZEOF a120
01E4 2105  0024     690   ld r5,#SIZEOF a121
01E8 2105  001F     691   ld r5,#SIZEOF a122
01EC 2105  0000     692   ld r5,#SIZEOF a123
01F0 2105  0000     693   ld r5,#SIZEOF a124
01F4 2105  0007     694   ld r5,#SIZEOF a125
01F8 2105  000F     695   ld r5,#SIZEOF a126
01FC 2105  0007     696   ld r5,#SIZEOF a127
0200 2105  0000     697   ld r5,#SIZEOF a128
0204 2105  0000     698   ld r5,#SIZEOF a129
0208 2105  0000     699   ld r5,#SIZEOF a130
020C 2105  002A     700   ld r5,#SIZEOF a131
0210 2105  7FFF     701   ld r5,#SIZEOF a132
0214 2105  7FFF     702   ld r5,#SIZEOF a133
0218 2105  1999     703   ld r5,#SIZEOF a134
021C 2105  0102     704   ld r5,#SIZEOF a135
0220 2105  0080     705   ld r5,#SIZEOF a136
0224 2105  0001     706   ld r5,#SIZEOF a137
0228 2105  0000     707   ld r5,#SIZEOF a138
022C 2105  0000     708   ld r5,#SIZEOF a139
0230 2105  0000     709   ld r5,#SIZEOF a140
0234 2105  01F8     710   ld r5,#SIZEOF a141
0238 2105  0001     711   ld r5,#SIZEOF a142
023C 2105  1249     712   ld r5,#SIZEOF a143
0240 2105  0FFF     713   ld r5,#SIZEOF a144
0244 2105  0000     714   ld r5,#SIZEOF a145
0248 2105  0000     715   ld r5,#SIZEOF a146
024C 2105  03E0     716   ld r5,#SIZEOF a147
0250 2105  07FF     717   ld r5,#SIZEOF a148
0254 2105  03FF     718   ld r5,#SIZEOF a149
0258 2105  0000     719   ld r5,#SIZEOF a150
025C 2105  0000     720   ld r5,#SIZEOF a151
0260 2105  0000     721   ld r5,#SIZEOF a152
0264 2105  1555     722   ld r5,#SIZEOF a153
0268 2105  FFFF     723   ld r5,#SIZEOF a154
026C 2105  FFFF     724   ld r5,#SIZEOF a155
0270 2105  3333     725   ld r5,#SIZEOF a156
0274 2105  0204     726   ld r5,#SIZEOF a157
0278 2105  0101     727   ld r5,#SIZEOF a158
027C 2105  0002     728   ld r5,#SIZEOF a159
0280 2105  0001     729   ld r5,#SIZEOF a160
0284 2105  0001     730   ld r5,#SIZEOF a161
0288 2105  0000     731   ld r5,#SIZEOF a162
028C 2105  03F0     732   ld r5,#SIZEOF a163
0290 2105  0003     733   ld r5,#SIZEOF a164
0294 2105  2492     734   ld r5,#SIZEOF a165
0298 2105  1FFF     735   ld r5,#SIZEOF a166
029C 2105  0000     736   ld r5,#SIZEOF a167
02A0 2105  0000     737   ld r5,#SIZEOF a168
02A4 2105  07C1     738   ld r5,#SIZEOF a169
02A8 2105  0FFF     739   ld r5,#SIZEOF a170
02AC 2105  07FF     740   ld r5,#SIZEOF a171
02B0 2105  0000     741   ld r5,#SIZEOF a172
02B4 2105  0000     742   ld r5,#SIZEOF a173
02B8 2105  0000     743   ld r5,#SIZEOF a174
02BC 2105  2AAA     744   ld r5,#SIZEOF a175
02C0 2105  8000     745   ld r5,#SIZEOF a176
02C4 2105  8000     746   ld r5,#SIZEOF a177
02C8 2105  1999     747   ld r5,#SIZEOF a178
02CC 2105  0102     748   ld r5,#SIZEOF a179
02D0 2105  0080     749   ld r5,#SIZEOF a180
02D4 2105  0001     750   ld r5,#SIZEOF a181
02D8 2105  0000     751   ld r5,#SIZEOF a182
02DC 2105  0001     752   ld r5,#SIZEOF a183
02E0 2105  0000     753   ld r5,#SIZEOF a184
02E4 2105  01F8     754   ld r5,#SIZEOF a185
02E8 2105  0001     755   ld r5,#SIZEOF a186
02EC 2105  1249     756   ld r5,#SIZEOF a187
02F0 2105  1000     757   ld r5,#SIZEOF a188
02F4 2105  0000     758   ld r5,#SIZEOF a189
02F8 2105  0000     759   ld r5,#SIZEOF a190
02FC 2105  03E0     760   ld r5,#SIZEOF a191
0300 2105  0800     761   ld r5,#SIZEOF a192
0304 2105  0400     762   ld r5,#SIZEOF a193
0308 2105  0000     763   ld r5,#SIZEOF a194
030C 2105  0000     764   ld r5,#SIZEOF a195
0310 2105  0000     765   ld r5,#SIZEOF a196
0314 2105  1555     766   ld r5,#SIZEOF a197
0318 2105  5678     767   ld r5,#SIZEOF a198
031C 2105  5678     768   ld r5,#SIZEOF a199
0320 2105  114B     769   ld r5,#SIZEOF a200
0324 2105  B211     770   ld r5,#SIZEOF a201
0328 2105  469D     771   ld r5,#SIZEOF a202
032C 2105  2468     772   ld r5,#SIZEOF a203
0330 2105  1234     773   ld r5,#SIZEOF a204
0334 2105  2468     774   ld r5,#SIZEOF a205
0338 2105  0001     775   ld r5,#SIZEOF a206
033C 2105  B28F     776   ld r5,#SIZEOF a207
0340 2105  476A     777   ld r5,#SIZEOF a208
0344 2105  C335     778   ld r5,#SIZEOF a209
0348 2105  8ACF     779   ld r5,#SIZEOF a210
034C 2105  0000     780   ld r5,#SIZEOF a211
0350 2105  0000     781   ld r5,#SIZEOF a212
0354 2105  38EC     782   ld r5,#SIZEOF a213
0358 2105  4567     783   ld r5,#SIZEOF a214
035C 2105  A2B3     784   ld r5,#SIZEOF a215
0360 2105  0000     785   ld r5,#SIZEOF a216
0364 2105  0000     786   ld r5,#SIZEOF a217
0368 2105  0000     787   ld r5,#SIZEOF a218
036C 2105  B914     788   ld r5,#SIZEOF a219
0370 2105  FFFF     789   ld r5,#SIZEOF a220
0374 2105  FFFF     790   ld r5,#SIZEOF a221
0378 2105  3333     791   ld r5,#SIZEOF a222
037C 2105  0810     792   ld r5,#SIZEOF a223
0380 2105  0101     793   ld r5,#SIZEOF a224
0384 2105  0004     794   ld r5,#SIZEOF a225
0388 2105  0001     795   ld r5,#SIZEOF a226
038C 2105  FFFF     796   ld r5,#SIZEOF a227
0390 2105  000E     797   ld r5,#SIZEOF a228
0394 2105  3F03     798   ld r5,#SIZEOF a229
0398 2105  EC43     799   ld r5,#SIZEOF a230
039C 2105  4924     800   ld r5,#SIZEOF a231
03A0 2105  FFFF     801   ld r5,#SIZEOF a232
03A4 2105  0000     802   ld r5,#SIZEOF a233
03A8 2105  0000     803   ld r5,#SIZEOF a234
03AC 2105  F07C     804   ld r5,#SIZEOF a235
03B0 2105  FFFF     805   ld r5,#SIZEOF a236
03B4 2105  FFFF     806   ld r5,#SIZEOF a237
03B8 2105  0000     807   ld r5,#SIZEOF a238
03BC 2105  0000     808   ld r5,#SIZEOF a239
03C0 2105  0000     809   ld r5,#SIZEOF a240
03C4 2105  AAAA     810   ld r5,#SIZEOF a241
03C8 2105  0041     811   ld r5,#SIZEOF a242
03CC 2105  0041     812   ld r5,#SIZEOF a243
03D0 2105  000D     813   ld r5,#SIZEOF a244
03D4 2105  0000     814   ld r5,#SIZEOF a245
03D8 2105  0000     815   ld r5,#SIZEOF a246
03DC 2105  0000     816   ld r5,#SIZEOF a247
03E0 2105  0000     817   ld r5,#SIZEOF a248
03E4 2105  0000     818   ld r5,#SIZEOF a249
03E8 2105  0000     819   ld r5,#SIZEOF a250
03EC 2105  0001     820   ld r5,#SIZEOF a251
03F0 2105  0000     821   ld r5,#SIZEOF a252
03F4 2105  0009     822   ld r5,#SIZEOF a253
03F8 2105  0008     823   ld r5,#SIZEOF a254
03FC 2105  0000     824   ld r5,#SIZEOF a255
0400 2105  0000     825   ld r5,#SIZEOF a256
0404 2105  0001     826   ld r5,#SIZEOF a257
0408 2105  0004     827   ld r5,#SIZEOF a258
040C 2105  0002     828   ld r5,#SIZEOF a259
0410 2105  0000     829   ld r5,#SIZEOF a260
0414 2105  0000     830   ld r5,#SIZEOF a261
0418 2105  0000     831   ld r5,#SIZEOF a262
041C 2105  000A     832   ld r5,#SIZEOF a263
0420 2105  4142     833   ld r5,#SIZEOF a264
0424 2105  4142     834   ld r5,#SIZEOF a265
0428 2105  0D0D     835   ld r5,#SIZEOF a266
042C 2105  0083     836   ld r5,#SIZEOF a267
0430 2105  0041     837   ld r5,#SIZEOF a268
0434 2105  0000     838   ld r5,#SIZEOF a269
0438 2105  0000     839   ld r5,#SIZEOF a270
043C 2105  0000     840   ld r5,#SIZEOF a271
0440 2105  0000     841   ld r5,#SIZEOF a272
0444 2105  0101     842   ld r5,#SIZEOF a273
0448 2105  0001     843   ld r5,#SIZEOF a274
044C 2105  0952     844   ld r5,#SIZEOF a275
0450 2105  0828     845   ld r5,#SIZEOF a276
0454 2105  0000     846   ld r5,#SIZEOF a277
0458 2105  0000     847   ld r5,#SIZEOF a278
045C 2105  01FA     848   ld r5,#SIZEOF a279
0460 2105  0414     849   ld r5,#SIZEOF a280
0464 2105  020A     850   ld r5,#SIZEOF a281
0468 2105  0000     851   ld r5,#SIZEOF a282
046C 2105  0000     852   ld r5,#SIZEOF a283
0470 2105  0000     853   ld r5,#SIZEOF a284
0474 2105  0AE0     854   ld r5,#SIZEOF a285
0478 2105  0007     855   ld r5,#SIZEOF a286
047C 2105  0007     856   ld r5,#SIZEOF a287
0480 2105  0001     857   ld r5,#SIZEOF a288
0484 2105  0000     858   ld r5,#SIZEOF a289
0488 2105  0000     859   ld r5,#SIZEOF a290
048C 2105  0000     860   ld r5,#SIZEOF a291
0490 2105  0000     861   ld r5,#SIZEOF a292
0494 2105  0000     862   ld r5,#SIZEOF a293
0498 2105  0000     863   ld r5,#SIZEOF a294
049C 2105  0000     864   ld r5,#SIZEOF a295
04A0 2105  0000     865   ld r5,#SIZEOF a296
04A4 2105  0001     866   ld r5,#SIZEOF a297
04A8 2105  0000     867   ld r5,#SIZEOF a298
04AC 2105  0000     868   ld r5,#SIZEOF a299
04B0 2105  0000     869   ld r5,#SIZEOF a300
04B4 2105  0000     870   ld r5,#SIZEOF a301
04B8 2105  0000     871   ld r5,#SIZEOF a302
04BC 2105  0000     872   ld r5,#SIZEOF a303
04C0 2105  0000     873   ld r5,#SIZEOF a304
04C4 2105  0000     874   ld r5,#SIZEOF a305
04C8 2105  0000     875   ld r5,#SIZEOF a306
04CC 2105  0001     876   ld r5,#SIZEOF a307
04D0 2105  FFFD     877   ld r5,#SIZEOF a308
04D4 2105  FFFD     878   ld r5,#SIZEOF a309
04D8 2105  3332     879   ld r5,#SIZEOF a310
04DC 2105  0810     880   ld r5,#SIZEOF a311
04E0 2105  0100     881   ld r5,#SIZEOF a312
04E4 2105  0004     882   ld r5,#SIZEOF a313
04E8 2105  0000     883   ld r5,#SIZEOF a314
04EC 2105  FFFF     884   ld r5,#SIZEOF a315
04F0 2105  000E     885   ld r5,#SIZEOF a316
04F4 2105  3F03     886   ld r5,#SIZEOF a317
04F8 2105  EC43     887   ld r5,#SIZEOF a318
04FC 2105  4924     888   ld r5,#SIZEOF a319
0500 2105  FFFF     889   ld r5,#SIZEOF a320
0504 2105  0000     890   ld r5,#SIZEOF a321
0508 2105  0000     891   ld r5,#SIZEOF a322
050C 2105  F07C     892   ld r5,#SIZEOF a323
0510 2105  FFFF     893   ld r5,#SIZEOF a324
0514 2105  FFFF     894   ld r5,#SIZEOF a325
0518 2105  0000     895   ld r5,#SIZEOF a326
051C 2105  0000     896   ld r5,#SIZEOF a327
0520 2105  0000     897   ld r5,#SIZEOF a328
0524 2105  AAAA     898   ld r5,#SIZEOF a329
0528 2105  0008     899   ld r5,#SIZEOF a330
052C 2105  0008     900   ld r5,#SIZEOF a331
0530 2105  0001     901   ld r5,#SIZEOF a332
0534 2105  0000     902   ld r5,#SIZEOF a333
0538 2105  0000     903   ld r5,#SIZEOF a334
053C 2105  0000     904   ld r5,#SIZEOF a335
0540 2105  0000     905   ld r5,#SIZEOF a336
0544 2105  0000     906   ld r5,#SIZEOF a337
0548 2105  0000     907   ld r5,#SIZEOF a338
054C 2105  0000     908   ld r5,#SIZEOF a339
0550 2105  0000     909   ld r5,#SIZEOF a340
0554 2105  0001     910   ld r5,#SIZEOF a341
0558 2105  0001     911   ld r5,#SIZEOF a342
055C 2105  0000     912   ld r5,#SIZEOF a343
0560 2105  0000     913   ld r5,#SIZEOF a344
0564 2105  0000     914   ld r5,#SIZEOF a345
0568 2105  0000     915   ld r5,#SIZEOF a346
056C 2105  0000     916   ld r5,#SIZEOF a347
0570 2105  0000     917   ld r5,#SIZEOF a348
0574 2105  0000     918   ld r5,#SIZEOF a349
0578 2105  0000     919   ld r5,#SIZEOF a350
057C 2105  0001     920   ld r5,#SIZEOF a351
0580 2105  0000     921   ld r5,#SIZEOF a352
0584 2105  0000     922   ld r5,#SIZEOF a353
0588 2105  0000     923   ld r5,#SIZEOF a354
058C 2105  0000     924   ld r5,#SIZEOF a355
0590 2105  0000     925   ld r5,#SIZEOF a356
0594 2105  0000     926   ld r5,#SIZEOF a357
0598 2105  0000     927   ld r5,#SIZEOF a358
059C 2105  0000     928   ld r5,#SIZEOF a359
05A0 2105  0000     929   ld r5,#SIZEOF a360
05A4 2105  0000     930   ld r5,#SIZEOF a361
05A8 2105  0000     931   ld r5,#SIZEOF a362
05AC 2105  0000     932   ld r5,#SIZEOF a363
05B0 2105  0000     933   ld r5,#SIZEOF a364
05B4 2105  0000     934   ld r5,#SIZEOF a365
05B8 2105  0000     935   ld r5,#SIZEOF a366
05BC 2105  0000     936   ld r5,#SIZEOF a367
05C0 2105  0000     937   ld r5,#SIZEOF a368
05C4 2105  0000     938   ld r5,#SIZEOF a369
05C8 2105  0000     939   ld r5,#SIZEOF a370
05CC 2105  0000     940   ld r5,#SIZEOF a371
05D0 2105  0000     941   ld r5,#SIZEOF a372
05D4 2105  0000     942   ld r5,#SIZEOF a373
05D8 2105  0000     943   ld r5,#SIZEOF a374
05DC 2105  0000     944   ld r5,#SIZEOF a375
05E0 2105  0000     945   ld r5,#SIZEOF a376
05E4 2105  0000     946   ld r5,#SIZEOF a377
05E8 2105  0000     947   ld r5,#SIZEOF a378
05EC 2105  0000     948   ld r5,#SIZEOF a379
05F0 2105  0000     949   ld r5,#SIZEOF a380
05F4 2105  0000     950   ld r5,#SIZEOF a381
05F8 2105  0000     951   ld r5,#SIZEOF a382
05FC 2105  0000     952   ld r5,#SIZEOF a383
0600 2105  0000     953   ld r5,#SIZEOF a384
0604 2105  0000     954   ld r5,#SIZEOF a385
0608 2105  0000     955   ld r5,#SIZEOF a386
060C 2105  0000     956   ld r5,#SIZEOF a387
0610 2105  0000     957   ld r5,#SIZEOF a388
0614 2105  0000     958   ld r5,#SIZEOF a389
0618 2105  0000     959   ld r5,#SIZEOF a390
061C 2105  0000     960   ld r5,#SIZEOF a391
0620 2105  0000     961   ld r5,#SIZEOF a392
0624 2105  0000     962   ld r5,#SIZEOF a393
0628 2105  0000     963   ld r5,#SIZEOF a394
062C 2105  0000     964   ld r5,#SIZEOF a395
0630 2105  0021     965   ld r5,#SIZEOF a396
0634 2105  0021     966   ld r5,#SIZEOF a397
0638 2105  0006     967   ld r5,#SIZEOF a398
063C 2105  0000     968   ld r5,#SIZEOF a399
0640 2105  0000     969   ld r5,#SIZEOF a400
0644 2105  0000     970   ld r5,#SIZEOF a401
0648 2105  0000     971   ld r5,#SIZEOF a402
064C 2105  0000     972   ld r5,#SIZEOF a403
0650 2105  0000     973   ld r5,#SIZEOF a404
0654 2105  0000     974   ld r5,#SIZEOF a405
0658 2105  0000     975   ld r5,#SIZEOF a406
065C 2105  0004     976   ld r5,#SIZEOF a407
0660 2105  0004     977   ld r5,#SIZEOF a408
0664 2105  0000     978   ld r5,#SIZEOF a409
0668 2105  0000     979   ld r5,#SIZEOF a410
066C 2105  0001     980   ld r5,#SIZEOF a411
0670 2105  0002     981   ld r5,#SIZEOF a412
0674 2105  0001     982   ld r5,#SIZEOF a413
0678 2105  0000     983   ld r5,#SIZEOF a414
067C 2105  0000     984   ld r5,#SIZEOF a415
0680 2105  0000     985   ld r5,#SIZEOF a416
0684 2105  0005     986   ld r5,#SIZEOF a417
0688 2105  0010     987   ld r5,#SIZEOF a418
068C 2105  0010     988   ld r5,#SIZEOF a419
0690 2105  0003     989   ld r5,#SIZEOF a420
0694 2105  0000     990   ld r5,#SIZEOF a421
0698 2105  0000     991   ld r5,#SIZEOF a422
069C 2105  0000     992   ld r5,#SIZEOF a423
06A0 2105  0000     993   ld r5,#SIZEOF a424
06A4 2105  0000     994   ld r5,#SIZEOF a425
06A8 2105  0000     995   ld r5,#SIZEOF a426
06AC 2105  0000     996   ld r5,#SIZEOF a427
06B0 2105  0000     997   ld r5,#SIZEOF a428
06B4 2105  0002     998   ld r5,#SIZEOF a429
06B8 2105  0002     999   ld r5,#SIZEOF a430
06BC 2105  0000    1000   ld r5,#SIZEOF a431
06C0 2105  0000    1001   ld r5,#SIZEOF a432
06C4 2105  0000    1002   ld r5,#SIZEOF a433
06C8 2105  0001    1003   ld r5,#SIZEOF a434
06CC 2105  0000    1004   ld r5,#SIZEOF a435
06D0 2105  0000    1005   ld r5,#SIZEOF a436
06D4 2105  0000    1006   ld r5,#SIZEOF a437
06D8 2105  0000    1007   ld r5,#SIZEOF a438
06DC 2105  0002    1008   ld r5,#SIZEOF a439
06E0 2105  0020    1009   ld r5,#SIZEOF a440
06E4 2105  0020    1010   ld r5,#SIZEOF a441
06E8 2105  0006    1011   ld r5,#SIZEOF a442
06EC 2105  0000    1012   ld r5,#SIZEOF a443
06F0 2105  0000    1013   ld r5,#SIZEOF a444
06F4 2105  0000    1014   ld r5,#SIZEOF a445
06F8 2105  0000    1015   ld r5,#SIZEOF a446
06FC 2105  0000    1016   ld r5,#SIZEOF a447
0700 2105  0000    1017   ld r5,#SIZEOF a448
0704 2105  0000    1018   ld r5,#SIZEOF a449
0708 2105  0000    1019   ld r5,#SIZEOF a450
070C 2105  0004    1020   ld r5,#SIZEOF a451
0710 2105  0004    1021   ld r5,#SIZEOF a452
0714 2105  0000    1022   ld r5,#SIZEOF a453
0718 2105  0000    1023   ld r5,#SIZEOF a454
071C 2105  0000    1024   ld r5,#SIZEOF a455
0720 2105  0002    1025   ld r5,#SIZEOF a456
0724 2105  0001    1026   ld r5,#SIZEOF a457
0728 2105  0000    1027   ld r5,#SIZEOF a458
072C 2105  0000    1028   ld r5,#SIZEOF a459
0730 2105  0000    1029   ld r5,#SIZEOF a460
0734 2105  0005    1030   ld r5,#SIZEOF a461
0738 2105  0000    1031   ld r5,#SIZEOF a462
073C 2105  0000    1032   ld r5,#SIZEOF a463
0740 2105  0000    1033   ld r5,#SIZEOF a464
0744 2105  0000    1034   ld r5,#SIZEOF a465
0748 2105  0000    1035   ld r5,#SIZEOF a466
074C 2105  0000    1036   ld r5,#SIZEOF a467
0750 2105  0000    1037   ld r5,#SIZEOF a468
0754 2105  0000    1038   ld r5,#SIZEOF a469
0758 2105  0000    1039   ld r5,#SIZEOF a470
075C 2105  0000    1040   ld r5,#SIZEOF a471
0760 2105  0000    1041   ld r5,#SIZEOF a472
0764 2105  0000    1042   ld r5,#SIZEOF a473
0768 2105  0000    1043   ld r5,#SIZEOF a474
076C 2105  0000    1044   ld r5,#SIZEOF a475
0770 2105  0000    1045   ld r5,#SIZEOF a476
0774 2105  0000    1046   ld r5,#SIZEOF a477
0778 2105  0000    1047   ld r5,#SIZEOF a478
077C 2105  0000    1048   ld r5,#SIZEOF a479
0780 2105  0000    1049   ld r5,#SIZEOF a480
0784 2105  0000    1050   ld r5,#SIZEOF a481
0788 2105  0000    1051   ld r5,#SIZEOF a482
078C 2105  0000    1052   ld r5,#SIZEOF a483
0790 2105  0000    1053   ld r5,#SIZEOF a484
0794 2105  0000    1054   ld r5,#SIZEOF a485
0798 2105  0000    1055   ld r5,#SIZEOF a486
079C 2105  0000    1056   ld r5,#SIZEOF a487
07A0 2105  0000    1057   ld r5,#SIZEOF a488
07A4 2105  0000    1058   ld r5,#SIZEOF a489
07A8 2105  0000    1059   ld r5,#SIZEOF a490
07AC 2105  0000    1060   ld r5,#SIZEOF a491
07B0 2105  0000    1061   ld r5,#SIZEOF a492
07B4 2105  0000    1062   ld r5,#SIZEOF a493
07B8 2105  0000    1063   ld r5,#SIZEOF a494
07BC 2105  0000    1064   ld r5,#SIZEOF a495
07C0 2105  0000    1065   ld r5,#SIZEOF a496
07C4 2105  0000    1066   ld r5,#SIZEOF a497
07C8 2105  0000    1067   ld r5,#SIZEOF a498
07CC 2105  0000    1068   ld r5,#SIZEOF a499
07D0 2105  0000    1069   ld r5,#SIZEOF a500
07D4 2105  0000    1070   ld r5,#SIZEOF a501
07D8 2105  0000    1071   ld r5,#SIZEOF a502
07DC 2105  0000    1072   ld r5,#SIZEOF a503
07E0 2105  0000    1073   ld r5,#SIZEOF a504
07E4 2105  0000    1074   ld r5,#SIZEOF a505
07E8 2105  0000    1075   ld r5,#SIZEOF a506
07EC 2105  0000    1076   ld r5,#SIZEOF a507
07F0 2105  0000    1077   ld r5,#SIZEOF a508
07F4 2105  0000    1078   ld r5,#SIZEOF a509
07F8 2105  0000    1079   ld r5,#SIZEOF a510
07FC 2105  0000    1080   ld r5,#SIZEOF a511
0800 2105  0000    1081   ld r5,#SIZEOF a512
0804 2105  0000    1082   ld r5,#SIZEOF a513
0808 2105  0000    1083   ld r5,#SIZEOF a514
080C 2105  0000    1084   ld r5,#SIZEOF a515
0810 2105  0000    1085   ld r5,#SIZEOF a516
0814 2105  0000    1086   ld r5,#SIZEOF a517
0818 2105  0000    1087   ld r5,#SIZEOF a518
081C 2105  0000    1088   ld r5,#SIZEOF a519
0820 2105  0000    1089   ld r5,#SIZEOF a520
0824 2105  0000    1090   ld r5,#SIZEOF a521
0828 2105  0000    1091   ld r5,#SIZEOF a522
082C 2105  0000    1092   ld r5,#SIZEOF a523
0830 2105  0000    1093   ld r5,#SIZEOF a524
0834 2105  0000    1094   ld r5,#SIZEOF a525
0838 2105  0000    1095   ld r5,#SIZEOF a526
083C 2105  0000    1096   ld r5,#SIZEOF a527
0840 2105  0006    1097   ld r5,#SIZEOF a528
0844 2105  0006    1098   ld r5,#SIZEOF a529
0848 2105  0001    1099   ld r5,#SIZEOF a530
084C 2105  0000    1100   ld r5,#SIZEOF a531
0850 2105  0000    1101   ld r5,#SIZEOF a532
0854 2105  0000    1102   ld r5,#SIZEOF a533
0858 2105  0000    1103   ld r5,#SIZEOF a534
085C 2105  0000    1104   ld r5,#SIZEOF a535
0860 2105  0000    1105   ld r5,#SIZEOF a536
0864 2105  0000    1106   ld r5,#SIZEOF a537
0868 2105  0000    1107   ld r5,#SIZEOF a538
086C 2105  0000    1108   ld r5,#SIZEOF a539
0870 2105  0000    1109   ld r5,#SIZEOF a540
0874 2105  0000    1110   ld r5,#SIZEOF a541
0878 2105  0000    1111   ld r5,#SIZEOF a542
087C 2105  0000    1112   ld r5,#SIZEOF a543
0880 2105  0000    1113   ld r5,#SIZEOF a544
0884 2105  0000    1114   ld r5,#SIZEOF a545
0888 2105  0000    1115   ld r5,#SIZEOF a546
088C 2105  0000    1116   ld r5,#SIZEOF a547
0890 2105  0000    1117   ld r5,#SIZEOF a548
0894 2105  0001    1118   ld r5,#SIZEOF a549
                   1119 fwd:
0898 9E08          1120   ret
089A               1121 END tproc
                   1122 GLOBAL
6596               1123   dZ WORD
                   1124 END t

 210 errors
Assembly complete
