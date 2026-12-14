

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
000A                 16   a000 ARRAY [0 LAND 0 BYTE]
000A                 17   a001 ARRAY [0 LAND 1 BYTE]
000A                 18   a002 ARRAY [0 LAND 5 BYTE]
000A                 19   a003 ARRAY [0 LAND -5 BYTE]
000A                 20   a004 ARRAY [0 LAND %7F BYTE]
000A                 21   a005 ARRAY [0 LAND %FF BYTE]
000A                 22   a006 ARRAY [0 LAND %7FFF BYTE]
000A                 23   a007 ARRAY [0 LAND %FFFF BYTE]
000A                 24   a008 ARRAY [0 LAND %8000 BYTE]
000A                 25   a009 ARRAY [0 LAND %12345678 BYTE]
000A                 26   a010 ARRAY [0 LAND %FFFFFFFF BYTE]
000A                 27   a011 ARRAY [0 LAND 'A' BYTE]
000A                 28   a012 ARRAY [0 LAND 'AB' BYTE]
000A                 29   a013 ARRAY [0 LAND K BYTE]
000A                 30   a014 ARRAY [0 LAND KN BYTE]
000A                 31   a015 ARRAY [0 LAND SIZEOF REC BYTE]
000A                 32   a016 ARRAY [0 LAND xdat BYTE]
             **** ERROR   65
000A                 33   a017 ARRAY [0 LAND other BYTE]
             **** ERROR   65
000A                 34   a018 ARRAY [0 LAND 33 BYTE]
000A                 35   a019 ARRAY [0 LAND 16 BYTE]
000A                 36   a020 ARRAY [0 LAND 32 BYTE]
000A                 37   a021 ARRAY [0 LAND dA BYTE]
             **** ERROR   65
000A                 38   a022 ARRAY [0 LAND dB BYTE]
             **** ERROR   65
000A                 39   a023 ARRAY [0 LAND dZ BYTE]
             **** ERROR   65
000A                 40   a024 ARRAY [0 LAND SIZEOF dB BYTE]
000A                 41   a025 ARRAY [1 LAND 0 BYTE]
000A                 42   a026 ARRAY [1 LAND 1 BYTE]
000B                 43   a027 ARRAY [1 LAND 5 BYTE]
000C                 44   a028 ARRAY [1 LAND -5 BYTE]
000D                 45   a029 ARRAY [1 LAND %7F BYTE]
000E                 46   a030 ARRAY [1 LAND %FF BYTE]
000F                 47   a031 ARRAY [1 LAND %7FFF BYTE]
0010                 48   a032 ARRAY [1 LAND %FFFF BYTE]
0011                 49   a033 ARRAY [1 LAND %8000 BYTE]
0011                 50   a034 ARRAY [1 LAND %12345678 BYTE]
0011                 51   a035 ARRAY [1 LAND %FFFFFFFF BYTE]
0012                 52   a036 ARRAY [1 LAND 'A' BYTE]
0013                 53   a037 ARRAY [1 LAND 'AB' BYTE]
0013                 54   a038 ARRAY [1 LAND K BYTE]
0014                 55   a039 ARRAY [1 LAND KN BYTE]
0015                 56   a040 ARRAY [1 LAND SIZEOF REC BYTE]
0015                 57   a041 ARRAY [1 LAND xdat BYTE]
             **** ERROR   65
0015                 58   a042 ARRAY [1 LAND other BYTE]
             **** ERROR   65
0015                 59   a043 ARRAY [1 LAND 33 BYTE]
0016                 60   a044 ARRAY [1 LAND 16 BYTE]
0016                 61   a045 ARRAY [1 LAND 32 BYTE]
0016                 62   a046 ARRAY [1 LAND dA BYTE]
             **** ERROR   65
0016                 63   a047 ARRAY [1 LAND dB BYTE]
             **** ERROR   65
0016                 64   a048 ARRAY [1 LAND dZ BYTE]
             **** ERROR   65
0016                 65   a049 ARRAY [1 LAND SIZEOF dB BYTE]
0016                 66   a050 ARRAY [5 LAND 0 BYTE]
0016                 67   a051 ARRAY [5 LAND 1 BYTE]
0017                 68   a052 ARRAY [5 LAND 5 BYTE]
001C                 69   a053 ARRAY [5 LAND -5 BYTE]
001D                 70   a054 ARRAY [5 LAND %7F BYTE]
0022                 71   a055 ARRAY [5 LAND %FF BYTE]
0027                 72   a056 ARRAY [5 LAND %7FFF BYTE]
002C                 73   a057 ARRAY [5 LAND %FFFF BYTE]
0031                 74   a058 ARRAY [5 LAND %8000 BYTE]
0031                 75   a059 ARRAY [5 LAND %12345678 BYTE]
0031                 76   a060 ARRAY [5 LAND %FFFFFFFF BYTE]
0036                 77   a061 ARRAY [5 LAND 'A' BYTE]
0037                 78   a062 ARRAY [5 LAND 'AB' BYTE]
0037                 79   a063 ARRAY [5 LAND K BYTE]
003C                 80   a064 ARRAY [5 LAND KN BYTE]
0041                 81   a065 ARRAY [5 LAND SIZEOF REC BYTE]
0041                 82   a066 ARRAY [5 LAND xdat BYTE]
             **** ERROR   65
0041                 83   a067 ARRAY [5 LAND other BYTE]
             **** ERROR   65
0041                 84   a068 ARRAY [5 LAND 33 BYTE]
0042                 85   a069 ARRAY [5 LAND 16 BYTE]
0042                 86   a070 ARRAY [5 LAND 32 BYTE]
0042                 87   a071 ARRAY [5 LAND dA BYTE]
             **** ERROR   65
0042                 88   a072 ARRAY [5 LAND dB BYTE]
             **** ERROR   65
0042                 89   a073 ARRAY [5 LAND dZ BYTE]
             **** ERROR   65
0042                 90   a074 ARRAY [5 LAND SIZEOF dB BYTE]
0046                 91   a075 ARRAY [-5 LAND 0 BYTE]
0046                 92   a076 ARRAY [-5 LAND 1 BYTE]
0047                 93   a077 ARRAY [-5 LAND 5 BYTE]
0048                 94   a078 ARRAY [-5 LAND -5 BYTE]
0043                 95   a079 ARRAY [-5 LAND %7F BYTE]
00BE                 96   a080 ARRAY [-5 LAND %FF BYTE]
01B9                 97   a081 ARRAY [-5 LAND %7FFF BYTE]
81B4                 98   a082 ARRAY [-5 LAND %FFFF BYTE]
81AF                 99   a083 ARRAY [-5 LAND %8000 BYTE]
01AF                100   a084 ARRAY [-5 LAND %12345678 BYTE]
5827                101   a085 ARRAY [-5 LAND %FFFFFFFF BYTE]
5822                102   a086 ARRAY [-5 LAND 'A' BYTE]
5863                103   a087 ARRAY [-5 LAND 'AB' BYTE]
99A5                104   a088 ARRAY [-5 LAND K BYTE]
99A8                105   a089 ARRAY [-5 LAND KN BYTE]
99A1                106   a090 ARRAY [-5 LAND SIZEOF REC BYTE]
99A9                107   a091 ARRAY [-5 LAND xdat BYTE]
             **** ERROR   65
99A9                108   a092 ARRAY [-5 LAND other BYTE]
             **** ERROR   65
99A9                109   a093 ARRAY [-5 LAND 33 BYTE]
99CA                110   a094 ARRAY [-5 LAND 16 BYTE]
99DA                111   a095 ARRAY [-5 LAND 32 BYTE]
99FA                112   a096 ARRAY [-5 LAND dA BYTE]
             **** ERROR   65
99FA                113   a097 ARRAY [-5 LAND dB BYTE]
             **** ERROR   65
99FA                114   a098 ARRAY [-5 LAND dZ BYTE]
             **** ERROR   65
99FA                115   a099 ARRAY [-5 LAND SIZEOF dB BYTE]
99FC                116   a100 ARRAY [%7F LAND 0 BYTE]
99FC                117   a101 ARRAY [%7F LAND 1 BYTE]
99FD                118   a102 ARRAY [%7F LAND 5 BYTE]
9A02                119   a103 ARRAY [%7F LAND -5 BYTE]
9A7D                120   a104 ARRAY [%7F LAND %7F BYTE]
9AFC                121   a105 ARRAY [%7F LAND %FF BYTE]
9B7B                122   a106 ARRAY [%7F LAND %7FFF BYTE]
9BFA                123   a107 ARRAY [%7F LAND %FFFF BYTE]
9C79                124   a108 ARRAY [%7F LAND %8000 BYTE]
9C79                125   a109 ARRAY [%7F LAND %12345678 BYTE]
9CF1                126   a110 ARRAY [%7F LAND %FFFFFFFF BYTE]
9D70                127   a111 ARRAY [%7F LAND 'A' BYTE]
9DB1                128   a112 ARRAY [%7F LAND 'AB' BYTE]
9DF3                129   a113 ARRAY [%7F LAND K BYTE]
9DFA                130   a114 ARRAY [%7F LAND KN BYTE]
9E77                131   a115 ARRAY [%7F LAND SIZEOF REC BYTE]
9E7F                132   a116 ARRAY [%7F LAND xdat BYTE]
             **** ERROR   65
9E7F                133   a117 ARRAY [%7F LAND other BYTE]
             **** ERROR   65
9E7F                134   a118 ARRAY [%7F LAND 33 BYTE]
9EA0                135   a119 ARRAY [%7F LAND 16 BYTE]
9EB0                136   a120 ARRAY [%7F LAND 32 BYTE]
9ED0                137   a121 ARRAY [%7F LAND dA BYTE]
             **** ERROR   65
9ED0                138   a122 ARRAY [%7F LAND dB BYTE]
             **** ERROR   65
9ED0                139   a123 ARRAY [%7F LAND dZ BYTE]
             **** ERROR   65
9ED0                140   a124 ARRAY [%7F LAND SIZEOF dB BYTE]
9ED6                141   a125 ARRAY [%FF LAND 0 BYTE]
9ED6                142   a126 ARRAY [%FF LAND 1 BYTE]
9ED7                143   a127 ARRAY [%FF LAND 5 BYTE]
9EDC                144   a128 ARRAY [%FF LAND -5 BYTE]
9FD7                145   a129 ARRAY [%FF LAND %7F BYTE]
A056                146   a130 ARRAY [%FF LAND %FF BYTE]
A155                147   a131 ARRAY [%FF LAND %7FFF BYTE]
A254                148   a132 ARRAY [%FF LAND %FFFF BYTE]
A353                149   a133 ARRAY [%FF LAND %8000 BYTE]
A353                150   a134 ARRAY [%FF LAND %12345678 BYTE]
A3CB                151   a135 ARRAY [%FF LAND %FFFFFFFF BYTE]
A4CA                152   a136 ARRAY [%FF LAND 'A' BYTE]
A50B                153   a137 ARRAY [%FF LAND 'AB' BYTE]
A54D                154   a138 ARRAY [%FF LAND K BYTE]
A554                155   a139 ARRAY [%FF LAND KN BYTE]
A651                156   a140 ARRAY [%FF LAND SIZEOF REC BYTE]
A659                157   a141 ARRAY [%FF LAND xdat BYTE]
             **** ERROR   65
A659                158   a142 ARRAY [%FF LAND other BYTE]
             **** ERROR   65
A659                159   a143 ARRAY [%FF LAND 33 BYTE]
A67A                160   a144 ARRAY [%FF LAND 16 BYTE]
A68A                161   a145 ARRAY [%FF LAND 32 BYTE]
A6AA                162   a146 ARRAY [%FF LAND dA BYTE]
             **** ERROR   65
A6AA                163   a147 ARRAY [%FF LAND dB BYTE]
             **** ERROR   65
A6AA                164   a148 ARRAY [%FF LAND dZ BYTE]
             **** ERROR   65
A6AA                165   a149 ARRAY [%FF LAND SIZEOF dB BYTE]
A6B0                166   a150 ARRAY [%7FFF LAND 0 BYTE]
A6B0                167   a151 ARRAY [%7FFF LAND 1 BYTE]
A6B1                168   a152 ARRAY [%7FFF LAND 5 BYTE]
A6B6                169   a153 ARRAY [%7FFF LAND -5 BYTE]
26B1                170   a154 ARRAY [%7FFF LAND %7F BYTE]
2730                171   a155 ARRAY [%7FFF LAND %FF BYTE]
282F                172   a156 ARRAY [%7FFF LAND %7FFF BYTE]
A82E                173   a157 ARRAY [%7FFF LAND %FFFF BYTE]
282D                174   a158 ARRAY [%7FFF LAND %8000 BYTE]
282D                175   a159 ARRAY [%7FFF LAND %12345678 BYTE]
7EA5                176   a160 ARRAY [%7FFF LAND %FFFFFFFF BYTE]
FEA4                177   a161 ARRAY [%7FFF LAND 'A' BYTE]
FEE5                178   a162 ARRAY [%7FFF LAND 'AB' BYTE]
4027                179   a163 ARRAY [%7FFF LAND K BYTE]
402E                180   a164 ARRAY [%7FFF LAND KN BYTE]
C02B                181   a165 ARRAY [%7FFF LAND SIZEOF REC BYTE]
C033                182   a166 ARRAY [%7FFF LAND xdat BYTE]
             **** ERROR   65
C033                183   a167 ARRAY [%7FFF LAND other BYTE]
             **** ERROR   65
C033                184   a168 ARRAY [%7FFF LAND 33 BYTE]
C054                185   a169 ARRAY [%7FFF LAND 16 BYTE]
C064                186   a170 ARRAY [%7FFF LAND 32 BYTE]
C084                187   a171 ARRAY [%7FFF LAND dA BYTE]
             **** ERROR   65
C084                188   a172 ARRAY [%7FFF LAND dB BYTE]
             **** ERROR   65
C084                189   a173 ARRAY [%7FFF LAND dZ BYTE]
             **** ERROR   65
C084                190   a174 ARRAY [%7FFF LAND SIZEOF dB BYTE]
C08A                191   a175 ARRAY [%FFFF LAND 0 BYTE]
C08A                192   a176 ARRAY [%FFFF LAND 1 BYTE]
C08B                193   a177 ARRAY [%FFFF LAND 5 BYTE]
C090                194   a178 ARRAY [%FFFF LAND -5 BYTE]
C08B                195   a179 ARRAY [%FFFF LAND %7F BYTE]
C10A                196   a180 ARRAY [%FFFF LAND %FF BYTE]
C209                197   a181 ARRAY [%FFFF LAND %7FFF BYTE]
4208                198   a182 ARRAY [%FFFF LAND %FFFF BYTE]
4207                199   a183 ARRAY [%FFFF LAND %8000 BYTE]
C207                200   a184 ARRAY [%FFFF LAND %12345678 BYTE]
187F                201   a185 ARRAY [%FFFF LAND %FFFFFFFF BYTE]
187E                202   a186 ARRAY [%FFFF LAND 'A' BYTE]
18BF                203   a187 ARRAY [%FFFF LAND 'AB' BYTE]
5A01                204   a188 ARRAY [%FFFF LAND K BYTE]
5A08                205   a189 ARRAY [%FFFF LAND KN BYTE]
5A05                206   a190 ARRAY [%FFFF LAND SIZEOF REC BYTE]
5A0D                207   a191 ARRAY [%FFFF LAND xdat BYTE]
             **** ERROR   65
5A0D                208   a192 ARRAY [%FFFF LAND other BYTE]
             **** ERROR   65
5A0D                209   a193 ARRAY [%FFFF LAND 33 BYTE]
5A2E                210   a194 ARRAY [%FFFF LAND 16 BYTE]
5A3E                211   a195 ARRAY [%FFFF LAND 32 BYTE]
5A5E                212   a196 ARRAY [%FFFF LAND dA BYTE]
             **** ERROR   65
5A5E                213   a197 ARRAY [%FFFF LAND dB BYTE]
             **** ERROR   65
5A5E                214   a198 ARRAY [%FFFF LAND dZ BYTE]
             **** ERROR   65
5A5E                215   a199 ARRAY [%FFFF LAND SIZEOF dB BYTE]
5A64                216   a200 ARRAY [%8000 LAND 0 BYTE]
5A64                217   a201 ARRAY [%8000 LAND 1 BYTE]
5A64                218   a202 ARRAY [%8000 LAND 5 BYTE]
5A64                219   a203 ARRAY [%8000 LAND -5 BYTE]
DA64                220   a204 ARRAY [%8000 LAND %7F BYTE]
DA64                221   a205 ARRAY [%8000 LAND %FF BYTE]
DA64                222   a206 ARRAY [%8000 LAND %7FFF BYTE]
DA64                223   a207 ARRAY [%8000 LAND %FFFF BYTE]
5A64                224   a208 ARRAY [%8000 LAND %8000 BYTE]
DA64                225   a209 ARRAY [%8000 LAND %12345678 BYTE]
DA64                226   a210 ARRAY [%8000 LAND %FFFFFFFF BYTE]
5A64                227   a211 ARRAY [%8000 LAND 'A' BYTE]
5A64                228   a212 ARRAY [%8000 LAND 'AB' BYTE]
5A64                229   a213 ARRAY [%8000 LAND K BYTE]
5A64                230   a214 ARRAY [%8000 LAND KN BYTE]
DA64                231   a215 ARRAY [%8000 LAND SIZEOF REC BYTE]
DA64                232   a216 ARRAY [%8000 LAND xdat BYTE]
             **** ERROR   65
DA64                233   a217 ARRAY [%8000 LAND other BYTE]
             **** ERROR   65
DA64                234   a218 ARRAY [%8000 LAND 33 BYTE]
DA64                235   a219 ARRAY [%8000 LAND 16 BYTE]
DA64                236   a220 ARRAY [%8000 LAND 32 BYTE]
DA64                237   a221 ARRAY [%8000 LAND dA BYTE]
             **** ERROR   65
DA64                238   a222 ARRAY [%8000 LAND dB BYTE]
             **** ERROR   65
DA64                239   a223 ARRAY [%8000 LAND dZ BYTE]
             **** ERROR   65
DA64                240   a224 ARRAY [%8000 LAND SIZEOF dB BYTE]
DA64                241   a225 ARRAY [%12345678 LAND 0 BYTE]
DA64                242   a226 ARRAY [%12345678 LAND 1 BYTE]
DA64                243   a227 ARRAY [%12345678 LAND 5 BYTE]
DA64                244   a228 ARRAY [%12345678 LAND -5 BYTE]
30DC                245   a229 ARRAY [%12345678 LAND %7F BYTE]
3154                246   a230 ARRAY [%12345678 LAND %FF BYTE]
31CC                247   a231 ARRAY [%12345678 LAND %7FFF BYTE]
8844                248   a232 ARRAY [%12345678 LAND %FFFF BYTE]
DEBC                249   a233 ARRAY [%12345678 LAND %8000 BYTE]
DEBC                250   a234 ARRAY [%12345678 LAND %12345678 BYTE]
3534                251   a235 ARRAY [%12345678 LAND %FFFFFFFF BYTE]
8BAC                252   a236 ARRAY [%12345678 LAND 'A' BYTE]
8BEC                253   a237 ARRAY [%12345678 LAND 'AB' BYTE]
CC2C                254   a238 ARRAY [%12345678 LAND K BYTE]
CC2C                255   a239 ARRAY [%12345678 LAND KN BYTE]
22A4                256   a240 ARRAY [%12345678 LAND SIZEOF REC BYTE]
22AC                257   a241 ARRAY [%12345678 LAND xdat BYTE]
             **** ERROR   65
22AC                258   a242 ARRAY [%12345678 LAND other BYTE]
             **** ERROR   65
22AC                259   a243 ARRAY [%12345678 LAND 33 BYTE]
22CC                260   a244 ARRAY [%12345678 LAND 16 BYTE]
22DC                261   a245 ARRAY [%12345678 LAND 32 BYTE]
22FC                262   a246 ARRAY [%12345678 LAND dA BYTE]
             **** ERROR   65
22FC                263   a247 ARRAY [%12345678 LAND dB BYTE]
             **** ERROR   65
22FC                264   a248 ARRAY [%12345678 LAND dZ BYTE]
             **** ERROR   65
22FC                265   a249 ARRAY [%12345678 LAND SIZEOF dB BYTE]
22FC                266   a250 ARRAY [%FFFFFFFF LAND 0 BYTE]
22FC                267   a251 ARRAY [%FFFFFFFF LAND 1 BYTE]
22FD                268   a252 ARRAY [%FFFFFFFF LAND 5 BYTE]
2302                269   a253 ARRAY [%FFFFFFFF LAND -5 BYTE]
22FD                270   a254 ARRAY [%FFFFFFFF LAND %7F BYTE]
237C                271   a255 ARRAY [%FFFFFFFF LAND %FF BYTE]
247B                272   a256 ARRAY [%FFFFFFFF LAND %7FFF BYTE]
A47A                273   a257 ARRAY [%FFFFFFFF LAND %FFFF BYTE]
A479                274   a258 ARRAY [%FFFFFFFF LAND %8000 BYTE]
2479                275   a259 ARRAY [%FFFFFFFF LAND %12345678 BYTE]
7AF1                276   a260 ARRAY [%FFFFFFFF LAND %FFFFFFFF BYTE]
7AF0                277   a261 ARRAY [%FFFFFFFF LAND 'A' BYTE]
7B31                278   a262 ARRAY [%FFFFFFFF LAND 'AB' BYTE]
BC73                279   a263 ARRAY [%FFFFFFFF LAND K BYTE]
BC7A                280   a264 ARRAY [%FFFFFFFF LAND KN BYTE]
BC77                281   a265 ARRAY [%FFFFFFFF LAND SIZEOF REC BYTE]
BC7F                282   a266 ARRAY [%FFFFFFFF LAND xdat BYTE]
             **** ERROR   65
BC7F                283   a267 ARRAY [%FFFFFFFF LAND other BYTE]
             **** ERROR   65
BC7F                284   a268 ARRAY [%FFFFFFFF LAND 33 BYTE]
BCA0                285   a269 ARRAY [%FFFFFFFF LAND 16 BYTE]
BCB0                286   a270 ARRAY [%FFFFFFFF LAND 32 BYTE]
BCD0                287   a271 ARRAY [%FFFFFFFF LAND dA BYTE]
             **** ERROR   65
BCD0                288   a272 ARRAY [%FFFFFFFF LAND dB BYTE]
             **** ERROR   65
BCD0                289   a273 ARRAY [%FFFFFFFF LAND dZ BYTE]
             **** ERROR   65
BCD0                290   a274 ARRAY [%FFFFFFFF LAND SIZEOF dB BYTE]
BCD6                291   a275 ARRAY ['A' LAND 0 BYTE]
BCD6                292   a276 ARRAY ['A' LAND 1 BYTE]
BCD7                293   a277 ARRAY ['A' LAND 5 BYTE]
BCD8                294   a278 ARRAY ['A' LAND -5 BYTE]
BD19                295   a279 ARRAY ['A' LAND %7F BYTE]
BD5A                296   a280 ARRAY ['A' LAND %FF BYTE]
BD9B                297   a281 ARRAY ['A' LAND %7FFF BYTE]
BDDC                298   a282 ARRAY ['A' LAND %FFFF BYTE]
BE1D                299   a283 ARRAY ['A' LAND %8000 BYTE]
BE1D                300   a284 ARRAY ['A' LAND %12345678 BYTE]
BE5D                301   a285 ARRAY ['A' LAND %FFFFFFFF BYTE]
BE9E                302   a286 ARRAY ['A' LAND 'A' BYTE]
BEDF                303   a287 ARRAY ['A' LAND 'AB' BYTE]
BF1F                304   a288 ARRAY ['A' LAND K BYTE]
BF20                305   a289 ARRAY ['A' LAND KN BYTE]
BF61                306   a290 ARRAY ['A' LAND SIZEOF REC BYTE]
BF61                307   a291 ARRAY ['A' LAND xdat BYTE]
             **** ERROR   65
BF61                308   a292 ARRAY ['A' LAND other BYTE]
             **** ERROR   65
BF61                309   a293 ARRAY ['A' LAND 33 BYTE]
BF62                310   a294 ARRAY ['A' LAND 16 BYTE]
BF62                311   a295 ARRAY ['A' LAND 32 BYTE]
BF62                312   a296 ARRAY ['A' LAND dA BYTE]
             **** ERROR   65
BF62                313   a297 ARRAY ['A' LAND dB BYTE]
             **** ERROR   65
BF62                314   a298 ARRAY ['A' LAND dZ BYTE]
             **** ERROR   65
BF62                315   a299 ARRAY ['A' LAND SIZEOF dB BYTE]
BF62                316   a300 ARRAY ['AB' LAND 0 BYTE]
BF62                317   a301 ARRAY ['AB' LAND 1 BYTE]
BF62                318   a302 ARRAY ['AB' LAND 5 BYTE]
BF62                319   a303 ARRAY ['AB' LAND -5 BYTE]
00A4                320   a304 ARRAY ['AB' LAND %7F BYTE]
00E6                321   a305 ARRAY ['AB' LAND %FF BYTE]
0128                322   a306 ARRAY ['AB' LAND %7FFF BYTE]
426A                323   a307 ARRAY ['AB' LAND %FFFF BYTE]
83AC                324   a308 ARRAY ['AB' LAND %8000 BYTE]
83AC                325   a309 ARRAY ['AB' LAND %12345678 BYTE]
C3EC                326   a310 ARRAY ['AB' LAND %FFFFFFFF BYTE]
052E                327   a311 ARRAY ['AB' LAND 'A' BYTE]
056E                328   a312 ARRAY ['AB' LAND 'AB' BYTE]
46B0                329   a313 ARRAY ['AB' LAND K BYTE]
46B2                330   a314 ARRAY ['AB' LAND KN BYTE]
87F2                331   a315 ARRAY ['AB' LAND SIZEOF REC BYTE]
87F2                332   a316 ARRAY ['AB' LAND xdat BYTE]
             **** ERROR   65
87F2                333   a317 ARRAY ['AB' LAND other BYTE]
             **** ERROR   65
87F2                334   a318 ARRAY ['AB' LAND 33 BYTE]
87F2                335   a319 ARRAY ['AB' LAND 16 BYTE]
87F2                336   a320 ARRAY ['AB' LAND 32 BYTE]
87F2                337   a321 ARRAY ['AB' LAND dA BYTE]
             **** ERROR   65
87F2                338   a322 ARRAY ['AB' LAND dB BYTE]
             **** ERROR   65
87F2                339   a323 ARRAY ['AB' LAND dZ BYTE]
             **** ERROR   65
87F2                340   a324 ARRAY ['AB' LAND SIZEOF dB BYTE]
87F4                341   a325 ARRAY [K LAND 0 BYTE]
87F4                342   a326 ARRAY [K LAND 1 BYTE]
87F5                343   a327 ARRAY [K LAND 5 BYTE]
87FA                344   a328 ARRAY [K LAND -5 BYTE]
87FD                345   a329 ARRAY [K LAND %7F BYTE]
8804                346   a330 ARRAY [K LAND %FF BYTE]
880B                347   a331 ARRAY [K LAND %7FFF BYTE]
8812                348   a332 ARRAY [K LAND %FFFF BYTE]
8819                349   a333 ARRAY [K LAND %8000 BYTE]
8819                350   a334 ARRAY [K LAND %12345678 BYTE]
8819                351   a335 ARRAY [K LAND %FFFFFFFF BYTE]
8820                352   a336 ARRAY [K LAND 'A' BYTE]
8821                353   a337 ARRAY [K LAND 'AB' BYTE]
8823                354   a338 ARRAY [K LAND K BYTE]
882A                355   a339 ARRAY [K LAND KN BYTE]
882F                356   a340 ARRAY [K LAND SIZEOF REC BYTE]
882F                357   a341 ARRAY [K LAND xdat BYTE]
             **** ERROR   65
882F                358   a342 ARRAY [K LAND other BYTE]
             **** ERROR   65
882F                359   a343 ARRAY [K LAND 33 BYTE]
8830                360   a344 ARRAY [K LAND 16 BYTE]
8830                361   a345 ARRAY [K LAND 32 BYTE]
8830                362   a346 ARRAY [K LAND dA BYTE]
             **** ERROR   65
8830                363   a347 ARRAY [K LAND dB BYTE]
             **** ERROR   65
8830                364   a348 ARRAY [K LAND dZ BYTE]
             **** ERROR   65
8830                365   a349 ARRAY [K LAND SIZEOF dB BYTE]
8836                366   a350 ARRAY [KN LAND 0 BYTE]
8836                367   a351 ARRAY [KN LAND 1 BYTE]
8837                368   a352 ARRAY [KN LAND 5 BYTE]
883C                369   a353 ARRAY [KN LAND -5 BYTE]
8835                370   a354 ARRAY [KN LAND %7F BYTE]
88B2                371   a355 ARRAY [KN LAND %FF BYTE]
89AF                372   a356 ARRAY [KN LAND %7FFF BYTE]
09AC                373   a357 ARRAY [KN LAND %FFFF BYTE]
09A9                374   a358 ARRAY [KN LAND %8000 BYTE]
89A9                375   a359 ARRAY [KN LAND %12345678 BYTE]
E021                376   a360 ARRAY [KN LAND %FFFFFFFF BYTE]
E01E                377   a361 ARRAY [KN LAND 'A' BYTE]
E05F                378   a362 ARRAY [KN LAND 'AB' BYTE]
219F                379   a363 ARRAY [KN LAND K BYTE]
21A4                380   a364 ARRAY [KN LAND KN BYTE]
21A1                381   a365 ARRAY [KN LAND SIZEOF REC BYTE]
21A9                382   a366 ARRAY [KN LAND xdat BYTE]
             **** ERROR   65
21A9                383   a367 ARRAY [KN LAND other BYTE]
             **** ERROR   65
21A9                384   a368 ARRAY [KN LAND 33 BYTE]
21CA                385   a369 ARRAY [KN LAND 16 BYTE]
21DA                386   a370 ARRAY [KN LAND 32 BYTE]
21FA                387   a371 ARRAY [KN LAND dA BYTE]
             **** ERROR   65
21FA                388   a372 ARRAY [KN LAND dB BYTE]
             **** ERROR   65
21FA                389   a373 ARRAY [KN LAND dZ BYTE]
             **** ERROR   65
21FA                390   a374 ARRAY [KN LAND SIZEOF dB BYTE]
21FE                391   a375 ARRAY [SIZEOF REC LAND 0 BYTE]
21FE                392   a376 ARRAY [SIZEOF REC LAND 1 BYTE]
21FE                393   a377 ARRAY [SIZEOF REC LAND 5 BYTE]
21FE                394   a378 ARRAY [SIZEOF REC LAND -5 BYTE]
2206                395   a379 ARRAY [SIZEOF REC LAND %7F BYTE]
220E                396   a380 ARRAY [SIZEOF REC LAND %FF BYTE]
2216                397   a381 ARRAY [SIZEOF REC LAND %7FFF BYTE]
221E                398   a382 ARRAY [SIZEOF REC LAND %FFFF BYTE]
2226                399   a383 ARRAY [SIZEOF REC LAND %8000 BYTE]
2226                400   a384 ARRAY [SIZEOF REC LAND %12345678 BYTE]
222E                401   a385 ARRAY [SIZEOF REC LAND %FFFFFFFF BYTE]
2236                402   a386 ARRAY [SIZEOF REC LAND 'A' BYTE]
2236                403   a387 ARRAY [SIZEOF REC LAND 'AB' BYTE]
2236                404   a388 ARRAY [SIZEOF REC LAND K BYTE]
2236                405   a389 ARRAY [SIZEOF REC LAND KN BYTE]
223E                406   a390 ARRAY [SIZEOF REC LAND SIZEOF REC BYTE]
2246                407   a391 ARRAY [SIZEOF REC LAND xdat BYTE]
             **** ERROR   65
2246                408   a392 ARRAY [SIZEOF REC LAND other BYTE]
             **** ERROR   65
2246                409   a393 ARRAY [SIZEOF REC LAND 33 BYTE]
2246                410   a394 ARRAY [SIZEOF REC LAND 16 BYTE]
2246                411   a395 ARRAY [SIZEOF REC LAND 32 BYTE]
2246                412   a396 ARRAY [SIZEOF REC LAND dA BYTE]
             **** ERROR   65
2246                413   a397 ARRAY [SIZEOF REC LAND dB BYTE]
             **** ERROR   65
2246                414   a398 ARRAY [SIZEOF REC LAND dZ BYTE]
             **** ERROR   65
2246                415   a399 ARRAY [SIZEOF REC LAND SIZEOF dB BYTE]
2246                416   a400 ARRAY [xdat LAND 0 BYTE]
             **** ERROR   65
2246                417   a401 ARRAY [xdat LAND 1 BYTE]
             **** ERROR   65
2246                418   a402 ARRAY [xdat LAND 5 BYTE]
             **** ERROR   65
2246                419   a403 ARRAY [xdat LAND -5 BYTE]
             **** ERROR   65
2246                420   a404 ARRAY [xdat LAND %7F BYTE]
             **** ERROR   65
2246                421   a405 ARRAY [xdat LAND %FF BYTE]
             **** ERROR   65
2246                422   a406 ARRAY [xdat LAND %7FFF BYTE]
             **** ERROR   65
2246                423   a407 ARRAY [xdat LAND %FFFF BYTE]
             **** ERROR   65
2246                424   a408 ARRAY [xdat LAND %8000 BYTE]
             **** ERROR   65
2246                425   a409 ARRAY [xdat LAND %12345678 BYTE]
             **** ERROR   65
2246                426   a410 ARRAY [xdat LAND %FFFFFFFF BYTE]
             **** ERROR   65
2246                427   a411 ARRAY [xdat LAND 'A' BYTE]
             **** ERROR   65
2246                428   a412 ARRAY [xdat LAND 'AB' BYTE]
             **** ERROR   65
2246                429   a413 ARRAY [xdat LAND K BYTE]
             **** ERROR   65
2246                430   a414 ARRAY [xdat LAND KN BYTE]
             **** ERROR   65
2246                431   a415 ARRAY [xdat LAND SIZEOF REC BYTE]
             **** ERROR   65
2246                432   a416 ARRAY [xdat LAND xdat BYTE]
             **** ERROR   65
2246                433   a417 ARRAY [xdat LAND other BYTE]
             **** ERROR   65
2246                434   a418 ARRAY [xdat LAND 33 BYTE]
             **** ERROR   65
2246                435   a419 ARRAY [xdat LAND 16 BYTE]
             **** ERROR   65
2246                436   a420 ARRAY [xdat LAND 32 BYTE]
             **** ERROR   65
2246                437   a421 ARRAY [xdat LAND dA BYTE]
             **** ERROR   65
2246                438   a422 ARRAY [xdat LAND dB BYTE]
             **** ERROR   65
2246                439   a423 ARRAY [xdat LAND dZ BYTE]
             **** ERROR   65
2246                440   a424 ARRAY [xdat LAND SIZEOF dB BYTE]
             **** ERROR   65
2246                441   a425 ARRAY [other LAND 0 BYTE]
             **** ERROR   65
2246                442   a426 ARRAY [other LAND 1 BYTE]
             **** ERROR   65
2246                443   a427 ARRAY [other LAND 5 BYTE]
             **** ERROR   65
2246                444   a428 ARRAY [other LAND -5 BYTE]
             **** ERROR   65
2246                445   a429 ARRAY [other LAND %7F BYTE]
             **** ERROR   65
2246                446   a430 ARRAY [other LAND %FF BYTE]
             **** ERROR   65
2246                447   a431 ARRAY [other LAND %7FFF BYTE]
             **** ERROR   65
2246                448   a432 ARRAY [other LAND %FFFF BYTE]
             **** ERROR   65
2246                449   a433 ARRAY [other LAND %8000 BYTE]
             **** ERROR   65
2246                450   a434 ARRAY [other LAND %12345678 BYTE]
             **** ERROR   65
2246                451   a435 ARRAY [other LAND %FFFFFFFF BYTE]
             **** ERROR   65
2246                452   a436 ARRAY [other LAND 'A' BYTE]
             **** ERROR   65
2246                453   a437 ARRAY [other LAND 'AB' BYTE]
             **** ERROR   65
2246                454   a438 ARRAY [other LAND K BYTE]
             **** ERROR   65
2246                455   a439 ARRAY [other LAND KN BYTE]
             **** ERROR   65
2246                456   a440 ARRAY [other LAND SIZEOF REC BYTE]
             **** ERROR   65
2246                457   a441 ARRAY [other LAND xdat BYTE]
             **** ERROR   65
2246                458   a442 ARRAY [other LAND other BYTE]
             **** ERROR   65
2246                459   a443 ARRAY [other LAND 33 BYTE]
             **** ERROR   65
2246                460   a444 ARRAY [other LAND 16 BYTE]
             **** ERROR   65
2246                461   a445 ARRAY [other LAND 32 BYTE]
             **** ERROR   65
2246                462   a446 ARRAY [other LAND dA BYTE]
             **** ERROR   65
2246                463   a447 ARRAY [other LAND dB BYTE]
             **** ERROR   65
2246                464   a448 ARRAY [other LAND dZ BYTE]
             **** ERROR   65
2246                465   a449 ARRAY [other LAND SIZEOF dB BYTE]
             **** ERROR   65
2246                466   a450 ARRAY [33 LAND 0 BYTE]
2246                467   a451 ARRAY [33 LAND 1 BYTE]
2247                468   a452 ARRAY [33 LAND 5 BYTE]
2248                469   a453 ARRAY [33 LAND -5 BYTE]
2269                470   a454 ARRAY [33 LAND %7F BYTE]
228A                471   a455 ARRAY [33 LAND %FF BYTE]
22AB                472   a456 ARRAY [33 LAND %7FFF BYTE]
22CC                473   a457 ARRAY [33 LAND %FFFF BYTE]
22ED                474   a458 ARRAY [33 LAND %8000 BYTE]
22ED                475   a459 ARRAY [33 LAND %12345678 BYTE]
230D                476   a460 ARRAY [33 LAND %FFFFFFFF BYTE]
232E                477   a461 ARRAY [33 LAND 'A' BYTE]
232F                478   a462 ARRAY [33 LAND 'AB' BYTE]
232F                479   a463 ARRAY [33 LAND K BYTE]
2330                480   a464 ARRAY [33 LAND KN BYTE]
2351                481   a465 ARRAY [33 LAND SIZEOF REC BYTE]
2351                482   a466 ARRAY [33 LAND xdat BYTE]
             **** ERROR   65
2351                483   a467 ARRAY [33 LAND other BYTE]
             **** ERROR   65
2351                484   a468 ARRAY [33 LAND 33 BYTE]
2372                485   a469 ARRAY [33 LAND 16 BYTE]
2372                486   a470 ARRAY [33 LAND 32 BYTE]
2392                487   a471 ARRAY [33 LAND dA BYTE]
             **** ERROR   65
2392                488   a472 ARRAY [33 LAND dB BYTE]
             **** ERROR   65
2392                489   a473 ARRAY [33 LAND dZ BYTE]
             **** ERROR   65
2392                490   a474 ARRAY [33 LAND SIZEOF dB BYTE]
2392                491   a475 ARRAY [16 LAND 0 BYTE]
2392                492   a476 ARRAY [16 LAND 1 BYTE]
2392                493   a477 ARRAY [16 LAND 5 BYTE]
2392                494   a478 ARRAY [16 LAND -5 BYTE]
23A2                495   a479 ARRAY [16 LAND %7F BYTE]
23B2                496   a480 ARRAY [16 LAND %FF BYTE]
23C2                497   a481 ARRAY [16 LAND %7FFF BYTE]
23D2                498   a482 ARRAY [16 LAND %FFFF BYTE]
23E2                499   a483 ARRAY [16 LAND %8000 BYTE]
23E2                500   a484 ARRAY [16 LAND %12345678 BYTE]
23F2                501   a485 ARRAY [16 LAND %FFFFFFFF BYTE]
2402                502   a486 ARRAY [16 LAND 'A' BYTE]
2402                503   a487 ARRAY [16 LAND 'AB' BYTE]
2402                504   a488 ARRAY [16 LAND K BYTE]
2402                505   a489 ARRAY [16 LAND KN BYTE]
2412                506   a490 ARRAY [16 LAND SIZEOF REC BYTE]
2412                507   a491 ARRAY [16 LAND xdat BYTE]
             **** ERROR   65
2412                508   a492 ARRAY [16 LAND other BYTE]
             **** ERROR   65
2412                509   a493 ARRAY [16 LAND 33 BYTE]
2412                510   a494 ARRAY [16 LAND 16 BYTE]
2422                511   a495 ARRAY [16 LAND 32 BYTE]
2422                512   a496 ARRAY [16 LAND dA BYTE]
             **** ERROR   65
2422                513   a497 ARRAY [16 LAND dB BYTE]
             **** ERROR   65
2422                514   a498 ARRAY [16 LAND dZ BYTE]
             **** ERROR   65
2422                515   a499 ARRAY [16 LAND SIZEOF dB BYTE]
2422                516   a500 ARRAY [32 LAND 0 BYTE]
2422                517   a501 ARRAY [32 LAND 1 BYTE]
2422                518   a502 ARRAY [32 LAND 5 BYTE]
2422                519   a503 ARRAY [32 LAND -5 BYTE]
2442                520   a504 ARRAY [32 LAND %7F BYTE]
2462                521   a505 ARRAY [32 LAND %FF BYTE]
2482                522   a506 ARRAY [32 LAND %7FFF BYTE]
24A2                523   a507 ARRAY [32 LAND %FFFF BYTE]
24C2                524   a508 ARRAY [32 LAND %8000 BYTE]
24C2                525   a509 ARRAY [32 LAND %12345678 BYTE]
24E2                526   a510 ARRAY [32 LAND %FFFFFFFF BYTE]
2502                527   a511 ARRAY [32 LAND 'A' BYTE]
2502                528   a512 ARRAY [32 LAND 'AB' BYTE]
2502                529   a513 ARRAY [32 LAND K BYTE]
2502                530   a514 ARRAY [32 LAND KN BYTE]
2522                531   a515 ARRAY [32 LAND SIZEOF REC BYTE]
2522                532   a516 ARRAY [32 LAND xdat BYTE]
             **** ERROR   65
2522                533   a517 ARRAY [32 LAND other BYTE]
             **** ERROR   65
2522                534   a518 ARRAY [32 LAND 33 BYTE]
2542                535   a519 ARRAY [32 LAND 16 BYTE]
2542                536   a520 ARRAY [32 LAND 32 BYTE]
2562                537   a521 ARRAY [32 LAND dA BYTE]
             **** ERROR   65
2562                538   a522 ARRAY [32 LAND dB BYTE]
             **** ERROR   65
2562                539   a523 ARRAY [32 LAND dZ BYTE]
             **** ERROR   65
2562                540   a524 ARRAY [32 LAND SIZEOF dB BYTE]
2562                541   a525 ARRAY [dA LAND 0 BYTE]
             **** ERROR   65
2562                542   a526 ARRAY [dA LAND 1 BYTE]
             **** ERROR   65
2562                543   a527 ARRAY [dA LAND 5 BYTE]
             **** ERROR   65
2562                544   a528 ARRAY [dA LAND -5 BYTE]
             **** ERROR   65
2562                545   a529 ARRAY [dA LAND %7F BYTE]
             **** ERROR   65
2562                546   a530 ARRAY [dA LAND %FF BYTE]
             **** ERROR   65
2562                547   a531 ARRAY [dA LAND %7FFF BYTE]
             **** ERROR   65
2562                548   a532 ARRAY [dA LAND %FFFF BYTE]
             **** ERROR   65
2562                549   a533 ARRAY [dA LAND %8000 BYTE]
             **** ERROR   65
2562                550   a534 ARRAY [dA LAND %12345678 BYTE]
             **** ERROR   65
2562                551   a535 ARRAY [dA LAND %FFFFFFFF BYTE]
             **** ERROR   65
2562                552   a536 ARRAY [dA LAND 'A' BYTE]
             **** ERROR   65
2562                553   a537 ARRAY [dA LAND 'AB' BYTE]
             **** ERROR   65
2562                554   a538 ARRAY [dA LAND K BYTE]
             **** ERROR   65
2562                555   a539 ARRAY [dA LAND KN BYTE]
             **** ERROR   65
2562                556   a540 ARRAY [dA LAND SIZEOF REC BYTE]
             **** ERROR   65
2562                557   a541 ARRAY [dA LAND xdat BYTE]
             **** ERROR   65
2562                558   a542 ARRAY [dA LAND other BYTE]
             **** ERROR   65
2562                559   a543 ARRAY [dA LAND 33 BYTE]
             **** ERROR   65
2562                560   a544 ARRAY [dA LAND 16 BYTE]
             **** ERROR   65
2562                561   a545 ARRAY [dA LAND 32 BYTE]
             **** ERROR   65
2562                562   a546 ARRAY [dA LAND dA BYTE]
             **** ERROR   65
2562                563   a547 ARRAY [dA LAND dB BYTE]
             **** ERROR   65
2562                564   a548 ARRAY [dA LAND dZ BYTE]
             **** ERROR   65
2562                565   a549 ARRAY [dA LAND SIZEOF dB BYTE]
             **** ERROR   65
2562                566   a550 ARRAY [dB LAND 0 BYTE]
             **** ERROR   65
2562                567   a551 ARRAY [dB LAND 1 BYTE]
             **** ERROR   65
2562                568   a552 ARRAY [dB LAND 5 BYTE]
             **** ERROR   65
2562                569   a553 ARRAY [dB LAND -5 BYTE]
             **** ERROR   65
2562                570   a554 ARRAY [dB LAND %7F BYTE]
             **** ERROR   65
2562                571   a555 ARRAY [dB LAND %FF BYTE]
             **** ERROR   65
2562                572   a556 ARRAY [dB LAND %7FFF BYTE]
             **** ERROR   65
2562                573   a557 ARRAY [dB LAND %FFFF BYTE]
             **** ERROR   65
2562                574   a558 ARRAY [dB LAND %8000 BYTE]
             **** ERROR   65
2562                575   a559 ARRAY [dB LAND %12345678 BYTE]
             **** ERROR   65
2562                576   a560 ARRAY [dB LAND %FFFFFFFF BYTE]
             **** ERROR   65
2562                577   a561 ARRAY [dB LAND 'A' BYTE]
             **** ERROR   65
2562                578   a562 ARRAY [dB LAND 'AB' BYTE]
             **** ERROR   65
2562                579   a563 ARRAY [dB LAND K BYTE]
             **** ERROR   65
2562                580   a564 ARRAY [dB LAND KN BYTE]
             **** ERROR   65
2562                581   a565 ARRAY [dB LAND SIZEOF REC BYTE]
             **** ERROR   65
2562                582   a566 ARRAY [dB LAND xdat BYTE]
             **** ERROR   65
2562                583   a567 ARRAY [dB LAND other BYTE]
             **** ERROR   65
2562                584   a568 ARRAY [dB LAND 33 BYTE]
             **** ERROR   65
2562                585   a569 ARRAY [dB LAND 16 BYTE]
             **** ERROR   65
2562                586   a570 ARRAY [dB LAND 32 BYTE]
             **** ERROR   65
2562                587   a571 ARRAY [dB LAND dA BYTE]
             **** ERROR   65
2562                588   a572 ARRAY [dB LAND dB BYTE]
             **** ERROR   65
2562                589   a573 ARRAY [dB LAND dZ BYTE]
             **** ERROR   65
2562                590   a574 ARRAY [dB LAND SIZEOF dB BYTE]
             **** ERROR   65
2562                591   a575 ARRAY [dZ LAND 0 BYTE]
             **** ERROR   65
2562                592   a576 ARRAY [dZ LAND 1 BYTE]
             **** ERROR   65
2562                593   a577 ARRAY [dZ LAND 5 BYTE]
             **** ERROR   65
2562                594   a578 ARRAY [dZ LAND -5 BYTE]
             **** ERROR   65
2562                595   a579 ARRAY [dZ LAND %7F BYTE]
             **** ERROR   65
2562                596   a580 ARRAY [dZ LAND %FF BYTE]
             **** ERROR   65
2562                597   a581 ARRAY [dZ LAND %7FFF BYTE]
             **** ERROR   65
2562                598   a582 ARRAY [dZ LAND %FFFF BYTE]
             **** ERROR   65
2562                599   a583 ARRAY [dZ LAND %8000 BYTE]
             **** ERROR   65
2562                600   a584 ARRAY [dZ LAND %12345678 BYTE]
             **** ERROR   65
2562                601   a585 ARRAY [dZ LAND %FFFFFFFF BYTE]
             **** ERROR   65
2562                602   a586 ARRAY [dZ LAND 'A' BYTE]
             **** ERROR   65
2562                603   a587 ARRAY [dZ LAND 'AB' BYTE]
             **** ERROR   65
2562                604   a588 ARRAY [dZ LAND K BYTE]
             **** ERROR   65
2562                605   a589 ARRAY [dZ LAND KN BYTE]
             **** ERROR   65
2562                606   a590 ARRAY [dZ LAND SIZEOF REC BYTE]
             **** ERROR   65
2562                607   a591 ARRAY [dZ LAND xdat BYTE]
             **** ERROR   65
2562                608   a592 ARRAY [dZ LAND other BYTE]
             **** ERROR   65
2562                609   a593 ARRAY [dZ LAND 33 BYTE]
             **** ERROR   65
2562                610   a594 ARRAY [dZ LAND 16 BYTE]
             **** ERROR   65
2562                611   a595 ARRAY [dZ LAND 32 BYTE]
             **** ERROR   65
2562                612   a596 ARRAY [dZ LAND dA BYTE]
             **** ERROR   65
2562                613   a597 ARRAY [dZ LAND dB BYTE]
             **** ERROR   65
2562                614   a598 ARRAY [dZ LAND dZ BYTE]
             **** ERROR   65
2562                615   a599 ARRAY [dZ LAND SIZEOF dB BYTE]
             **** ERROR   65
2562                616   a600 ARRAY [SIZEOF dB LAND 0 BYTE]
2562                617   a601 ARRAY [SIZEOF dB LAND 1 BYTE]
2562                618   a602 ARRAY [SIZEOF dB LAND 5 BYTE]
2566                619   a603 ARRAY [SIZEOF dB LAND -5 BYTE]
2568                620   a604 ARRAY [SIZEOF dB LAND %7F BYTE]
256E                621   a605 ARRAY [SIZEOF dB LAND %FF BYTE]
2574                622   a606 ARRAY [SIZEOF dB LAND %7FFF BYTE]
257A                623   a607 ARRAY [SIZEOF dB LAND %FFFF BYTE]
2580                624   a608 ARRAY [SIZEOF dB LAND %8000 BYTE]
2580                625   a609 ARRAY [SIZEOF dB LAND %12345678 BYTE]
2580                626   a610 ARRAY [SIZEOF dB LAND %FFFFFFFF BYTE]
2586                627   a611 ARRAY [SIZEOF dB LAND 'A' BYTE]
2586                628   a612 ARRAY [SIZEOF dB LAND 'AB' BYTE]
2588                629   a613 ARRAY [SIZEOF dB LAND K BYTE]
258E                630   a614 ARRAY [SIZEOF dB LAND KN BYTE]
2592                631   a615 ARRAY [SIZEOF dB LAND SIZEOF REC BYTE]
2592                632   a616 ARRAY [SIZEOF dB LAND xdat BYTE]
             **** ERROR   65
2592                633   a617 ARRAY [SIZEOF dB LAND other BYTE]
             **** ERROR   65
2592                634   a618 ARRAY [SIZEOF dB LAND 33 BYTE]
2592                635   a619 ARRAY [SIZEOF dB LAND 16 BYTE]
2592                636   a620 ARRAY [SIZEOF dB LAND 32 BYTE]
2592                637   a621 ARRAY [SIZEOF dB LAND dA BYTE]
             **** ERROR   65
2592                638   a622 ARRAY [SIZEOF dB LAND dB BYTE]
             **** ERROR   65
2592                639   a623 ARRAY [SIZEOF dB LAND dZ BYTE]
             **** ERROR   65
2592                640   a624 ARRAY [SIZEOF dB LAND SIZEOF dB BYTE]
0000                641 tproc PROCEDURE
                    642 ENTRY
                    643 back:
0000 2105  0000     644   ld r5,#SIZEOF a000
0004 2105  0000     645   ld r5,#SIZEOF a001
0008 2105  0000     646   ld r5,#SIZEOF a002
000C 2105  0000     647   ld r5,#SIZEOF a003
0010 2105  0000     648   ld r5,#SIZEOF a004
0014 2105  0000     649   ld r5,#SIZEOF a005
0018 2105  0000     650   ld r5,#SIZEOF a006
001C 2105  0000     651   ld r5,#SIZEOF a007
0020 2105  0000     652   ld r5,#SIZEOF a008
0024 2105  0000     653   ld r5,#SIZEOF a009
0028 2105  0000     654   ld r5,#SIZEOF a010
002C 2105  0000     655   ld r5,#SIZEOF a011
0030 2105  0000     656   ld r5,#SIZEOF a012
0034 2105  0000     657   ld r5,#SIZEOF a013
0038 2105  0000     658   ld r5,#SIZEOF a014
003C 2105  0000     659   ld r5,#SIZEOF a015
0040 2105  0000     660   ld r5,#SIZEOF a016
0044 2105  0000     661   ld r5,#SIZEOF a017
0048 2105  0000     662   ld r5,#SIZEOF a018
004C 2105  0000     663   ld r5,#SIZEOF a019
0050 2105  0000     664   ld r5,#SIZEOF a020
0054 2105  0000     665   ld r5,#SIZEOF a021
0058 2105  0000     666   ld r5,#SIZEOF a022
005C 2105  0000     667   ld r5,#SIZEOF a023
0060 2105  0000     668   ld r5,#SIZEOF a024
0064 2105  0000     669   ld r5,#SIZEOF a025
0068 2105  0001     670   ld r5,#SIZEOF a026
006C 2105  0001     671   ld r5,#SIZEOF a027
0070 2105  0001     672   ld r5,#SIZEOF a028
0074 2105  0001     673   ld r5,#SIZEOF a029
0078 2105  0001     674   ld r5,#SIZEOF a030
007C 2105  0001     675   ld r5,#SIZEOF a031
0080 2105  0001     676   ld r5,#SIZEOF a032
0084 2105  0000     677   ld r5,#SIZEOF a033
0088 2105  0000     678   ld r5,#SIZEOF a034
008C 2105  0001     679   ld r5,#SIZEOF a035
0090 2105  0001     680   ld r5,#SIZEOF a036
0094 2105  0000     681   ld r5,#SIZEOF a037
0098 2105  0001     682   ld r5,#SIZEOF a038
009C 2105  0001     683   ld r5,#SIZEOF a039
00A0 2105  0000     684   ld r5,#SIZEOF a040
00A4 2105  0000     685   ld r5,#SIZEOF a041
00A8 2105  0000     686   ld r5,#SIZEOF a042
00AC 2105  0001     687   ld r5,#SIZEOF a043
00B0 2105  0000     688   ld r5,#SIZEOF a044
00B4 2105  0000     689   ld r5,#SIZEOF a045
00B8 2105  0000     690   ld r5,#SIZEOF a046
00BC 2105  0000     691   ld r5,#SIZEOF a047
00C0 2105  0000     692   ld r5,#SIZEOF a048
00C4 2105  0000     693   ld r5,#SIZEOF a049
00C8 2105  0000     694   ld r5,#SIZEOF a050
00CC 2105  0001     695   ld r5,#SIZEOF a051
00D0 2105  0005     696   ld r5,#SIZEOF a052
00D4 2105  0001     697   ld r5,#SIZEOF a053
00D8 2105  0005     698   ld r5,#SIZEOF a054
00DC 2105  0005     699   ld r5,#SIZEOF a055
00E0 2105  0005     700   ld r5,#SIZEOF a056
00E4 2105  0005     701   ld r5,#SIZEOF a057
00E8 2105  0000     702   ld r5,#SIZEOF a058
00EC 2105  0000     703   ld r5,#SIZEOF a059
00F0 2105  0005     704   ld r5,#SIZEOF a060
00F4 2105  0001     705   ld r5,#SIZEOF a061
00F8 2105  0000     706   ld r5,#SIZEOF a062
00FC 2105  0005     707   ld r5,#SIZEOF a063
0100 2105  0005     708   ld r5,#SIZEOF a064
0104 2105  0000     709   ld r5,#SIZEOF a065
0108 2105  0000     710   ld r5,#SIZEOF a066
010C 2105  0000     711   ld r5,#SIZEOF a067
0110 2105  0001     712   ld r5,#SIZEOF a068
0114 2105  0000     713   ld r5,#SIZEOF a069
0118 2105  0000     714   ld r5,#SIZEOF a070
011C 2105  0000     715   ld r5,#SIZEOF a071
0120 2105  0000     716   ld r5,#SIZEOF a072
0124 2105  0000     717   ld r5,#SIZEOF a073
0128 2105  0004     718   ld r5,#SIZEOF a074
012C 2105  0000     719   ld r5,#SIZEOF a075
0130 2105  0001     720   ld r5,#SIZEOF a076
0134 2105  0001     721   ld r5,#SIZEOF a077
0138 2105  FFFB     722   ld r5,#SIZEOF a078
013C 2105  007B     723   ld r5,#SIZEOF a079
0140 2105  00FB     724   ld r5,#SIZEOF a080
0144 2105  7FFB     725   ld r5,#SIZEOF a081
0148 2105  FFFB     726   ld r5,#SIZEOF a082
014C 2105  8000     727   ld r5,#SIZEOF a083
0150 2105  5678     728   ld r5,#SIZEOF a084
0154 2105  FFFB     729   ld r5,#SIZEOF a085
0158 2105  0041     730   ld r5,#SIZEOF a086
015C 2105  4142     731   ld r5,#SIZEOF a087
0160 2105  0003     732   ld r5,#SIZEOF a088
0164 2105  FFF9     733   ld r5,#SIZEOF a089
0168 2105  0008     734   ld r5,#SIZEOF a090
016C 2105  0000     735   ld r5,#SIZEOF a091
0170 2105  0000     736   ld r5,#SIZEOF a092
0174 2105  0021     737   ld r5,#SIZEOF a093
0178 2105  0010     738   ld r5,#SIZEOF a094
017C 2105  0020     739   ld r5,#SIZEOF a095
0180 2105  0000     740   ld r5,#SIZEOF a096
0184 2105  0000     741   ld r5,#SIZEOF a097
0188 2105  0000     742   ld r5,#SIZEOF a098
018C 2105  0002     743   ld r5,#SIZEOF a099
0190 2105  0000     744   ld r5,#SIZEOF a100
0194 2105  0001     745   ld r5,#SIZEOF a101
0198 2105  0005     746   ld r5,#SIZEOF a102
019C 2105  007B     747   ld r5,#SIZEOF a103
01A0 2105  007F     748   ld r5,#SIZEOF a104
01A4 2105  007F     749   ld r5,#SIZEOF a105
01A8 2105  007F     750   ld r5,#SIZEOF a106
01AC 2105  007F     751   ld r5,#SIZEOF a107
01B0 2105  0000     752   ld r5,#SIZEOF a108
01B4 2105  0078     753   ld r5,#SIZEOF a109
01B8 2105  007F     754   ld r5,#SIZEOF a110
01BC 2105  0041     755   ld r5,#SIZEOF a111
01C0 2105  0042     756   ld r5,#SIZEOF a112
01C4 2105  0007     757   ld r5,#SIZEOF a113
01C8 2105  007D     758   ld r5,#SIZEOF a114
01CC 2105  0008     759   ld r5,#SIZEOF a115
01D0 2105  0000     760   ld r5,#SIZEOF a116
01D4 2105  0000     761   ld r5,#SIZEOF a117
01D8 2105  0021     762   ld r5,#SIZEOF a118
01DC 2105  0010     763   ld r5,#SIZEOF a119
01E0 2105  0020     764   ld r5,#SIZEOF a120
01E4 2105  0000     765   ld r5,#SIZEOF a121
01E8 2105  0000     766   ld r5,#SIZEOF a122
01EC 2105  0000     767   ld r5,#SIZEOF a123
01F0 2105  0006     768   ld r5,#SIZEOF a124
01F4 2105  0000     769   ld r5,#SIZEOF a125
01F8 2105  0001     770   ld r5,#SIZEOF a126
01FC 2105  0005     771   ld r5,#SIZEOF a127
0200 2105  00FB     772   ld r5,#SIZEOF a128
0204 2105  007F     773   ld r5,#SIZEOF a129
0208 2105  00FF     774   ld r5,#SIZEOF a130
020C 2105  00FF     775   ld r5,#SIZEOF a131
0210 2105  00FF     776   ld r5,#SIZEOF a132
0214 2105  0000     777   ld r5,#SIZEOF a133
0218 2105  0078     778   ld r5,#SIZEOF a134
021C 2105  00FF     779   ld r5,#SIZEOF a135
0220 2105  0041     780   ld r5,#SIZEOF a136
0224 2105  0042     781   ld r5,#SIZEOF a137
0228 2105  0007     782   ld r5,#SIZEOF a138
022C 2105  00FD     783   ld r5,#SIZEOF a139
0230 2105  0008     784   ld r5,#SIZEOF a140
0234 2105  0000     785   ld r5,#SIZEOF a141
0238 2105  0000     786   ld r5,#SIZEOF a142
023C 2105  0021     787   ld r5,#SIZEOF a143
0240 2105  0010     788   ld r5,#SIZEOF a144
0244 2105  0020     789   ld r5,#SIZEOF a145
0248 2105  0000     790   ld r5,#SIZEOF a146
024C 2105  0000     791   ld r5,#SIZEOF a147
0250 2105  0000     792   ld r5,#SIZEOF a148
0254 2105  0006     793   ld r5,#SIZEOF a149
0258 2105  0000     794   ld r5,#SIZEOF a150
025C 2105  0001     795   ld r5,#SIZEOF a151
0260 2105  0005     796   ld r5,#SIZEOF a152
0264 2105  7FFB     797   ld r5,#SIZEOF a153
0268 2105  007F     798   ld r5,#SIZEOF a154
026C 2105  00FF     799   ld r5,#SIZEOF a155
0270 2105  7FFF     800   ld r5,#SIZEOF a156
0274 2105  7FFF     801   ld r5,#SIZEOF a157
0278 2105  0000     802   ld r5,#SIZEOF a158
027C 2105  5678     803   ld r5,#SIZEOF a159
0280 2105  7FFF     804   ld r5,#SIZEOF a160
0284 2105  0041     805   ld r5,#SIZEOF a161
0288 2105  4142     806   ld r5,#SIZEOF a162
028C 2105  0007     807   ld r5,#SIZEOF a163
0290 2105  7FFD     808   ld r5,#SIZEOF a164
0294 2105  0008     809   ld r5,#SIZEOF a165
0298 2105  0000     810   ld r5,#SIZEOF a166
029C 2105  0000     811   ld r5,#SIZEOF a167
02A0 2105  0021     812   ld r5,#SIZEOF a168
02A4 2105  0010     813   ld r5,#SIZEOF a169
02A8 2105  0020     814   ld r5,#SIZEOF a170
02AC 2105  0000     815   ld r5,#SIZEOF a171
02B0 2105  0000     816   ld r5,#SIZEOF a172
02B4 2105  0000     817   ld r5,#SIZEOF a173
02B8 2105  0006     818   ld r5,#SIZEOF a174
02BC 2105  0000     819   ld r5,#SIZEOF a175
02C0 2105  0001     820   ld r5,#SIZEOF a176
02C4 2105  0005     821   ld r5,#SIZEOF a177
02C8 2105  FFFB     822   ld r5,#SIZEOF a178
02CC 2105  007F     823   ld r5,#SIZEOF a179
02D0 2105  00FF     824   ld r5,#SIZEOF a180
02D4 2105  7FFF     825   ld r5,#SIZEOF a181
02D8 2105  FFFF     826   ld r5,#SIZEOF a182
02DC 2105  8000     827   ld r5,#SIZEOF a183
02E0 2105  5678     828   ld r5,#SIZEOF a184
02E4 2105  FFFF     829   ld r5,#SIZEOF a185
02E8 2105  0041     830   ld r5,#SIZEOF a186
02EC 2105  4142     831   ld r5,#SIZEOF a187
02F0 2105  0007     832   ld r5,#SIZEOF a188
02F4 2105  FFFD     833   ld r5,#SIZEOF a189
02F8 2105  0008     834   ld r5,#SIZEOF a190
02FC 2105  0000     835   ld r5,#SIZEOF a191
0300 2105  0000     836   ld r5,#SIZEOF a192
0304 2105  0021     837   ld r5,#SIZEOF a193
0308 2105  0010     838   ld r5,#SIZEOF a194
030C 2105  0020     839   ld r5,#SIZEOF a195
0310 2105  0000     840   ld r5,#SIZEOF a196
0314 2105  0000     841   ld r5,#SIZEOF a197
0318 2105  0000     842   ld r5,#SIZEOF a198
031C 2105  0006     843   ld r5,#SIZEOF a199
0320 2105  0000     844   ld r5,#SIZEOF a200
0324 2105  0000     845   ld r5,#SIZEOF a201
0328 2105  0000     846   ld r5,#SIZEOF a202
032C 2105  8000     847   ld r5,#SIZEOF a203
0330 2105  0000     848   ld r5,#SIZEOF a204
0334 2105  0000     849   ld r5,#SIZEOF a205
0338 2105  0000     850   ld r5,#SIZEOF a206
033C 2105  8000     851   ld r5,#SIZEOF a207
0340 2105  8000     852   ld r5,#SIZEOF a208
0344 2105  0000     853   ld r5,#SIZEOF a209
0348 2105  8000     854   ld r5,#SIZEOF a210
034C 2105  0000     855   ld r5,#SIZEOF a211
0350 2105  0000     856   ld r5,#SIZEOF a212
0354 2105  0000     857   ld r5,#SIZEOF a213
0358 2105  8000     858   ld r5,#SIZEOF a214
035C 2105  0000     859   ld r5,#SIZEOF a215
0360 2105  0000     860   ld r5,#SIZEOF a216
0364 2105  0000     861   ld r5,#SIZEOF a217
0368 2105  0000     862   ld r5,#SIZEOF a218
036C 2105  0000     863   ld r5,#SIZEOF a219
0370 2105  0000     864   ld r5,#SIZEOF a220
0374 2105  0000     865   ld r5,#SIZEOF a221
0378 2105  0000     866   ld r5,#SIZEOF a222
037C 2105  0000     867   ld r5,#SIZEOF a223
0380 2105  0000     868   ld r5,#SIZEOF a224
0384 2105  0000     869   ld r5,#SIZEOF a225
0388 2105  0000     870   ld r5,#SIZEOF a226
038C 2105  0000     871   ld r5,#SIZEOF a227
0390 2105  5678     872   ld r5,#SIZEOF a228
0394 2105  0078     873   ld r5,#SIZEOF a229
0398 2105  0078     874   ld r5,#SIZEOF a230
039C 2105  5678     875   ld r5,#SIZEOF a231
03A0 2105  5678     876   ld r5,#SIZEOF a232
03A4 2105  0000     877   ld r5,#SIZEOF a233
03A8 2105  5678     878   ld r5,#SIZEOF a234
03AC 2105  5678     879   ld r5,#SIZEOF a235
03B0 2105  0040     880   ld r5,#SIZEOF a236
03B4 2105  4040     881   ld r5,#SIZEOF a237
03B8 2105  0000     882   ld r5,#SIZEOF a238
03BC 2105  5678     883   ld r5,#SIZEOF a239
03C0 2105  0008     884   ld r5,#SIZEOF a240
03C4 2105  0000     885   ld r5,#SIZEOF a241
03C8 2105  0000     886   ld r5,#SIZEOF a242
03CC 2105  0020     887   ld r5,#SIZEOF a243
03D0 2105  0010     888   ld r5,#SIZEOF a244
03D4 2105  0020     889   ld r5,#SIZEOF a245
03D8 2105  0000     890   ld r5,#SIZEOF a246
03DC 2105  0000     891   ld r5,#SIZEOF a247
03E0 2105  0000     892   ld r5,#SIZEOF a248
03E4 2105  0000     893   ld r5,#SIZEOF a249
03E8 2105  0000     894   ld r5,#SIZEOF a250
03EC 2105  0001     895   ld r5,#SIZEOF a251
03F0 2105  0005     896   ld r5,#SIZEOF a252
03F4 2105  FFFB     897   ld r5,#SIZEOF a253
03F8 2105  007F     898   ld r5,#SIZEOF a254
03FC 2105  00FF     899   ld r5,#SIZEOF a255
0400 2105  7FFF     900   ld r5,#SIZEOF a256
0404 2105  FFFF     901   ld r5,#SIZEOF a257
0408 2105  8000     902   ld r5,#SIZEOF a258
040C 2105  5678     903   ld r5,#SIZEOF a259
0410 2105  FFFF     904   ld r5,#SIZEOF a260
0414 2105  0041     905   ld r5,#SIZEOF a261
0418 2105  4142     906   ld r5,#SIZEOF a262
041C 2105  0007     907   ld r5,#SIZEOF a263
0420 2105  FFFD     908   ld r5,#SIZEOF a264
0424 2105  0008     909   ld r5,#SIZEOF a265
0428 2105  0000     910   ld r5,#SIZEOF a266
042C 2105  0000     911   ld r5,#SIZEOF a267
0430 2105  0021     912   ld r5,#SIZEOF a268
0434 2105  0010     913   ld r5,#SIZEOF a269
0438 2105  0020     914   ld r5,#SIZEOF a270
043C 2105  0000     915   ld r5,#SIZEOF a271
0440 2105  0000     916   ld r5,#SIZEOF a272
0444 2105  0000     917   ld r5,#SIZEOF a273
0448 2105  0006     918   ld r5,#SIZEOF a274
044C 2105  0000     919   ld r5,#SIZEOF a275
0450 2105  0001     920   ld r5,#SIZEOF a276
0454 2105  0001     921   ld r5,#SIZEOF a277
0458 2105  0041     922   ld r5,#SIZEOF a278
045C 2105  0041     923   ld r5,#SIZEOF a279
0460 2105  0041     924   ld r5,#SIZEOF a280
0464 2105  0041     925   ld r5,#SIZEOF a281
0468 2105  0041     926   ld r5,#SIZEOF a282
046C 2105  0000     927   ld r5,#SIZEOF a283
0470 2105  0040     928   ld r5,#SIZEOF a284
0474 2105  0041     929   ld r5,#SIZEOF a285
0478 2105  0041     930   ld r5,#SIZEOF a286
047C 2105  0040     931   ld r5,#SIZEOF a287
0480 2105  0001     932   ld r5,#SIZEOF a288
0484 2105  0041     933   ld r5,#SIZEOF a289
0488 2105  0000     934   ld r5,#SIZEOF a290
048C 2105  0000     935   ld r5,#SIZEOF a291
0490 2105  0000     936   ld r5,#SIZEOF a292
0494 2105  0001     937   ld r5,#SIZEOF a293
0498 2105  0000     938   ld r5,#SIZEOF a294
049C 2105  0000     939   ld r5,#SIZEOF a295
04A0 2105  0000     940   ld r5,#SIZEOF a296
04A4 2105  0000     941   ld r5,#SIZEOF a297
04A8 2105  0000     942   ld r5,#SIZEOF a298
04AC 2105  0000     943   ld r5,#SIZEOF a299
04B0 2105  0000     944   ld r5,#SIZEOF a300
04B4 2105  0000     945   ld r5,#SIZEOF a301
04B8 2105  0000     946   ld r5,#SIZEOF a302
04BC 2105  4142     947   ld r5,#SIZEOF a303
04C0 2105  0042     948   ld r5,#SIZEOF a304
04C4 2105  0042     949   ld r5,#SIZEOF a305
04C8 2105  4142     950   ld r5,#SIZEOF a306
04CC 2105  4142     951   ld r5,#SIZEOF a307
04D0 2105  0000     952   ld r5,#SIZEOF a308
04D4 2105  4040     953   ld r5,#SIZEOF a309
04D8 2105  4142     954   ld r5,#SIZEOF a310
04DC 2105  0040     955   ld r5,#SIZEOF a311
04E0 2105  4142     956   ld r5,#SIZEOF a312
04E4 2105  0002     957   ld r5,#SIZEOF a313
04E8 2105  4140     958   ld r5,#SIZEOF a314
04EC 2105  0000     959   ld r5,#SIZEOF a315
04F0 2105  0000     960   ld r5,#SIZEOF a316
04F4 2105  0000     961   ld r5,#SIZEOF a317
04F8 2105  0000     962   ld r5,#SIZEOF a318
04FC 2105  0000     963   ld r5,#SIZEOF a319
0500 2105  0000     964   ld r5,#SIZEOF a320
0504 2105  0000     965   ld r5,#SIZEOF a321
0508 2105  0000     966   ld r5,#SIZEOF a322
050C 2105  0000     967   ld r5,#SIZEOF a323
0510 2105  0002     968   ld r5,#SIZEOF a324
0514 2105  0000     969   ld r5,#SIZEOF a325
0518 2105  0001     970   ld r5,#SIZEOF a326
051C 2105  0005     971   ld r5,#SIZEOF a327
0520 2105  0003     972   ld r5,#SIZEOF a328
0524 2105  0007     973   ld r5,#SIZEOF a329
0528 2105  0007     974   ld r5,#SIZEOF a330
052C 2105  0007     975   ld r5,#SIZEOF a331
0530 2105  0007     976   ld r5,#SIZEOF a332
0534 2105  0000     977   ld r5,#SIZEOF a333
0538 2105  0000     978   ld r5,#SIZEOF a334
053C 2105  0007     979   ld r5,#SIZEOF a335
0540 2105  0001     980   ld r5,#SIZEOF a336
0544 2105  0002     981   ld r5,#SIZEOF a337
0548 2105  0007     982   ld r5,#SIZEOF a338
054C 2105  0005     983   ld r5,#SIZEOF a339
0550 2105  0000     984   ld r5,#SIZEOF a340
0554 2105  0000     985   ld r5,#SIZEOF a341
0558 2105  0000     986   ld r5,#SIZEOF a342
055C 2105  0001     987   ld r5,#SIZEOF a343
0560 2105  0000     988   ld r5,#SIZEOF a344
0564 2105  0000     989   ld r5,#SIZEOF a345
0568 2105  0000     990   ld r5,#SIZEOF a346
056C 2105  0000     991   ld r5,#SIZEOF a347
0570 2105  0000     992   ld r5,#SIZEOF a348
0574 2105  0006     993   ld r5,#SIZEOF a349
0578 2105  0000     994   ld r5,#SIZEOF a350
057C 2105  0001     995   ld r5,#SIZEOF a351
0580 2105  0005     996   ld r5,#SIZEOF a352
0584 2105  FFF9     997   ld r5,#SIZEOF a353
0588 2105  007D     998   ld r5,#SIZEOF a354
058C 2105  00FD     999   ld r5,#SIZEOF a355
0590 2105  7FFD    1000   ld r5,#SIZEOF a356
0594 2105  FFFD    1001   ld r5,#SIZEOF a357
0598 2105  8000    1002   ld r5,#SIZEOF a358
059C 2105  5678    1003   ld r5,#SIZEOF a359
05A0 2105  FFFD    1004   ld r5,#SIZEOF a360
05A4 2105  0041    1005   ld r5,#SIZEOF a361
05A8 2105  4140    1006   ld r5,#SIZEOF a362
05AC 2105  0005    1007   ld r5,#SIZEOF a363
05B0 2105  FFFD    1008   ld r5,#SIZEOF a364
05B4 2105  0008    1009   ld r5,#SIZEOF a365
05B8 2105  0000    1010   ld r5,#SIZEOF a366
05BC 2105  0000    1011   ld r5,#SIZEOF a367
05C0 2105  0021    1012   ld r5,#SIZEOF a368
05C4 2105  0010    1013   ld r5,#SIZEOF a369
05C8 2105  0020    1014   ld r5,#SIZEOF a370
05CC 2105  0000    1015   ld r5,#SIZEOF a371
05D0 2105  0000    1016   ld r5,#SIZEOF a372
05D4 2105  0000    1017   ld r5,#SIZEOF a373
05D8 2105  0004    1018   ld r5,#SIZEOF a374
05DC 2105  0000    1019   ld r5,#SIZEOF a375
05E0 2105  0000    1020   ld r5,#SIZEOF a376
05E4 2105  0000    1021   ld r5,#SIZEOF a377
05E8 2105  0008    1022   ld r5,#SIZEOF a378
05EC 2105  0008    1023   ld r5,#SIZEOF a379
05F0 2105  0008    1024   ld r5,#SIZEOF a380
05F4 2105  0008    1025   ld r5,#SIZEOF a381
05F8 2105  0008    1026   ld r5,#SIZEOF a382
05FC 2105  0000    1027   ld r5,#SIZEOF a383
0600 2105  0008    1028   ld r5,#SIZEOF a384
0604 2105  0008    1029   ld r5,#SIZEOF a385
0608 2105  0000    1030   ld r5,#SIZEOF a386
060C 2105  0000    1031   ld r5,#SIZEOF a387
0610 2105  0000    1032   ld r5,#SIZEOF a388
0614 2105  0008    1033   ld r5,#SIZEOF a389
0618 2105  0008    1034   ld r5,#SIZEOF a390
061C 2105  0000    1035   ld r5,#SIZEOF a391
0620 2105  0000    1036   ld r5,#SIZEOF a392
0624 2105  0000    1037   ld r5,#SIZEOF a393
0628 2105  0000    1038   ld r5,#SIZEOF a394
062C 2105  0000    1039   ld r5,#SIZEOF a395
0630 2105  0000    1040   ld r5,#SIZEOF a396
0634 2105  0000    1041   ld r5,#SIZEOF a397
0638 2105  0000    1042   ld r5,#SIZEOF a398
063C 2105  0000    1043   ld r5,#SIZEOF a399
0640 2105  0000    1044   ld r5,#SIZEOF a400
0644 2105  0000    1045   ld r5,#SIZEOF a401
0648 2105  0000    1046   ld r5,#SIZEOF a402
064C 2105  0000    1047   ld r5,#SIZEOF a403
0650 2105  0000    1048   ld r5,#SIZEOF a404
0654 2105  0000    1049   ld r5,#SIZEOF a405
0658 2105  0000    1050   ld r5,#SIZEOF a406
065C 2105  0000    1051   ld r5,#SIZEOF a407
0660 2105  0000    1052   ld r5,#SIZEOF a408
0664 2105  0000    1053   ld r5,#SIZEOF a409
0668 2105  0000    1054   ld r5,#SIZEOF a410
066C 2105  0000    1055   ld r5,#SIZEOF a411
0670 2105  0000    1056   ld r5,#SIZEOF a412
0674 2105  0000    1057   ld r5,#SIZEOF a413
0678 2105  0000    1058   ld r5,#SIZEOF a414
067C 2105  0000    1059   ld r5,#SIZEOF a415
0680 2105  0000    1060   ld r5,#SIZEOF a416
0684 2105  0000    1061   ld r5,#SIZEOF a417
0688 2105  0000    1062   ld r5,#SIZEOF a418
068C 2105  0000    1063   ld r5,#SIZEOF a419
0690 2105  0000    1064   ld r5,#SIZEOF a420
0694 2105  0000    1065   ld r5,#SIZEOF a421
0698 2105  0000    1066   ld r5,#SIZEOF a422
069C 2105  0000    1067   ld r5,#SIZEOF a423
06A0 2105  0000    1068   ld r5,#SIZEOF a424
06A4 2105  0000    1069   ld r5,#SIZEOF a425
06A8 2105  0000    1070   ld r5,#SIZEOF a426
06AC 2105  0000    1071   ld r5,#SIZEOF a427
06B0 2105  0000    1072   ld r5,#SIZEOF a428
06B4 2105  0000    1073   ld r5,#SIZEOF a429
06B8 2105  0000    1074   ld r5,#SIZEOF a430
06BC 2105  0000    1075   ld r5,#SIZEOF a431
06C0 2105  0000    1076   ld r5,#SIZEOF a432
06C4 2105  0000    1077   ld r5,#SIZEOF a433
06C8 2105  0000    1078   ld r5,#SIZEOF a434
06CC 2105  0000    1079   ld r5,#SIZEOF a435
06D0 2105  0000    1080   ld r5,#SIZEOF a436
06D4 2105  0000    1081   ld r5,#SIZEOF a437
06D8 2105  0000    1082   ld r5,#SIZEOF a438
06DC 2105  0000    1083   ld r5,#SIZEOF a439
06E0 2105  0000    1084   ld r5,#SIZEOF a440
06E4 2105  0000    1085   ld r5,#SIZEOF a441
06E8 2105  0000    1086   ld r5,#SIZEOF a442
06EC 2105  0000    1087   ld r5,#SIZEOF a443
06F0 2105  0000    1088   ld r5,#SIZEOF a444
06F4 2105  0000    1089   ld r5,#SIZEOF a445
06F8 2105  0000    1090   ld r5,#SIZEOF a446
06FC 2105  0000    1091   ld r5,#SIZEOF a447
0700 2105  0000    1092   ld r5,#SIZEOF a448
0704 2105  0000    1093   ld r5,#SIZEOF a449
0708 2105  0000    1094   ld r5,#SIZEOF a450
070C 2105  0001    1095   ld r5,#SIZEOF a451
0710 2105  0001    1096   ld r5,#SIZEOF a452
0714 2105  0021    1097   ld r5,#SIZEOF a453
0718 2105  0021    1098   ld r5,#SIZEOF a454
071C 2105  0021    1099   ld r5,#SIZEOF a455
0720 2105  0021    1100   ld r5,#SIZEOF a456
0724 2105  0021    1101   ld r5,#SIZEOF a457
0728 2105  0000    1102   ld r5,#SIZEOF a458
072C 2105  0020    1103   ld r5,#SIZEOF a459
0730 2105  0021    1104   ld r5,#SIZEOF a460
0734 2105  0001    1105   ld r5,#SIZEOF a461
0738 2105  0000    1106   ld r5,#SIZEOF a462
073C 2105  0001    1107   ld r5,#SIZEOF a463
0740 2105  0021    1108   ld r5,#SIZEOF a464
0744 2105  0000    1109   ld r5,#SIZEOF a465
0748 2105  0000    1110   ld r5,#SIZEOF a466
074C 2105  0000    1111   ld r5,#SIZEOF a467
0750 2105  0021    1112   ld r5,#SIZEOF a468
0754 2105  0000    1113   ld r5,#SIZEOF a469
0758 2105  0020    1114   ld r5,#SIZEOF a470
075C 2105  0000    1115   ld r5,#SIZEOF a471
0760 2105  0000    1116   ld r5,#SIZEOF a472
0764 2105  0000    1117   ld r5,#SIZEOF a473
0768 2105  0000    1118   ld r5,#SIZEOF a474
076C 2105  0000    1119   ld r5,#SIZEOF a475
0770 2105  0000    1120   ld r5,#SIZEOF a476
0774 2105  0000    1121   ld r5,#SIZEOF a477
0778 2105  0010    1122   ld r5,#SIZEOF a478
077C 2105  0010    1123   ld r5,#SIZEOF a479
0780 2105  0010    1124   ld r5,#SIZEOF a480
0784 2105  0010    1125   ld r5,#SIZEOF a481
0788 2105  0010    1126   ld r5,#SIZEOF a482
078C 2105  0000    1127   ld r5,#SIZEOF a483
0790 2105  0010    1128   ld r5,#SIZEOF a484
0794 2105  0010    1129   ld r5,#SIZEOF a485
0798 2105  0000    1130   ld r5,#SIZEOF a486
079C 2105  0000    1131   ld r5,#SIZEOF a487
07A0 2105  0000    1132   ld r5,#SIZEOF a488
07A4 2105  0010    1133   ld r5,#SIZEOF a489
07A8 2105  0000    1134   ld r5,#SIZEOF a490
07AC 2105  0000    1135   ld r5,#SIZEOF a491
07B0 2105  0000    1136   ld r5,#SIZEOF a492
07B4 2105  0000    1137   ld r5,#SIZEOF a493
07B8 2105  0010    1138   ld r5,#SIZEOF a494
07BC 2105  0000    1139   ld r5,#SIZEOF a495
07C0 2105  0000    1140   ld r5,#SIZEOF a496
07C4 2105  0000    1141   ld r5,#SIZEOF a497
07C8 2105  0000    1142   ld r5,#SIZEOF a498
07CC 2105  0000    1143   ld r5,#SIZEOF a499
07D0 2105  0000    1144   ld r5,#SIZEOF a500
07D4 2105  0000    1145   ld r5,#SIZEOF a501
07D8 2105  0000    1146   ld r5,#SIZEOF a502
07DC 2105  0020    1147   ld r5,#SIZEOF a503
07E0 2105  0020    1148   ld r5,#SIZEOF a504
07E4 2105  0020    1149   ld r5,#SIZEOF a505
07E8 2105  0020    1150   ld r5,#SIZEOF a506
07EC 2105  0020    1151   ld r5,#SIZEOF a507
07F0 2105  0000    1152   ld r5,#SIZEOF a508
07F4 2105  0020    1153   ld r5,#SIZEOF a509
07F8 2105  0020    1154   ld r5,#SIZEOF a510
07FC 2105  0000    1155   ld r5,#SIZEOF a511
0800 2105  0000    1156   ld r5,#SIZEOF a512
0804 2105  0000    1157   ld r5,#SIZEOF a513
0808 2105  0020    1158   ld r5,#SIZEOF a514
080C 2105  0000    1159   ld r5,#SIZEOF a515
0810 2105  0000    1160   ld r5,#SIZEOF a516
0814 2105  0000    1161   ld r5,#SIZEOF a517
0818 2105  0020    1162   ld r5,#SIZEOF a518
081C 2105  0000    1163   ld r5,#SIZEOF a519
0820 2105  0020    1164   ld r5,#SIZEOF a520
0824 2105  0000    1165   ld r5,#SIZEOF a521
0828 2105  0000    1166   ld r5,#SIZEOF a522
082C 2105  0000    1167   ld r5,#SIZEOF a523
0830 2105  0000    1168   ld r5,#SIZEOF a524
0834 2105  0000    1169   ld r5,#SIZEOF a525
0838 2105  0000    1170   ld r5,#SIZEOF a526
083C 2105  0000    1171   ld r5,#SIZEOF a527
0840 2105  0000    1172   ld r5,#SIZEOF a528
0844 2105  0000    1173   ld r5,#SIZEOF a529
0848 2105  0000    1174   ld r5,#SIZEOF a530
084C 2105  0000    1175   ld r5,#SIZEOF a531
0850 2105  0000    1176   ld r5,#SIZEOF a532
0854 2105  0000    1177   ld r5,#SIZEOF a533
0858 2105  0000    1178   ld r5,#SIZEOF a534
085C 2105  0000    1179   ld r5,#SIZEOF a535
0860 2105  0000    1180   ld r5,#SIZEOF a536
0864 2105  0000    1181   ld r5,#SIZEOF a537
0868 2105  0000    1182   ld r5,#SIZEOF a538
086C 2105  0000    1183   ld r5,#SIZEOF a539
0870 2105  0000    1184   ld r5,#SIZEOF a540
0874 2105  0000    1185   ld r5,#SIZEOF a541
0878 2105  0000    1186   ld r5,#SIZEOF a542
087C 2105  0000    1187   ld r5,#SIZEOF a543
0880 2105  0000    1188   ld r5,#SIZEOF a544
0884 2105  0000    1189   ld r5,#SIZEOF a545
0888 2105  0000    1190   ld r5,#SIZEOF a546
088C 2105  0000    1191   ld r5,#SIZEOF a547
0890 2105  0000    1192   ld r5,#SIZEOF a548
0894 2105  0000    1193   ld r5,#SIZEOF a549
0898 2105  0000    1194   ld r5,#SIZEOF a550
089C 2105  0000    1195   ld r5,#SIZEOF a551
08A0 2105  0000    1196   ld r5,#SIZEOF a552
08A4 2105  0000    1197   ld r5,#SIZEOF a553
08A8 2105  0000    1198   ld r5,#SIZEOF a554
08AC 2105  0000    1199   ld r5,#SIZEOF a555
08B0 2105  0000    1200   ld r5,#SIZEOF a556
08B4 2105  0000    1201   ld r5,#SIZEOF a557
08B8 2105  0000    1202   ld r5,#SIZEOF a558
08BC 2105  0000    1203   ld r5,#SIZEOF a559
08C0 2105  0000    1204   ld r5,#SIZEOF a560
08C4 2105  0000    1205   ld r5,#SIZEOF a561
08C8 2105  0000    1206   ld r5,#SIZEOF a562
08CC 2105  0000    1207   ld r5,#SIZEOF a563
08D0 2105  0000    1208   ld r5,#SIZEOF a564
08D4 2105  0000    1209   ld r5,#SIZEOF a565
08D8 2105  0000    1210   ld r5,#SIZEOF a566
08DC 2105  0000    1211   ld r5,#SIZEOF a567
08E0 2105  0000    1212   ld r5,#SIZEOF a568
08E4 2105  0000    1213   ld r5,#SIZEOF a569
08E8 2105  0000    1214   ld r5,#SIZEOF a570
08EC 2105  0000    1215   ld r5,#SIZEOF a571
08F0 2105  0000    1216   ld r5,#SIZEOF a572
08F4 2105  0000    1217   ld r5,#SIZEOF a573
08F8 2105  0000    1218   ld r5,#SIZEOF a574
08FC 2105  0000    1219   ld r5,#SIZEOF a575
0900 2105  0000    1220   ld r5,#SIZEOF a576
0904 2105  0000    1221   ld r5,#SIZEOF a577
0908 2105  0000    1222   ld r5,#SIZEOF a578
090C 2105  0000    1223   ld r5,#SIZEOF a579
0910 2105  0000    1224   ld r5,#SIZEOF a580
0914 2105  0000    1225   ld r5,#SIZEOF a581
0918 2105  0000    1226   ld r5,#SIZEOF a582
091C 2105  0000    1227   ld r5,#SIZEOF a583
0920 2105  0000    1228   ld r5,#SIZEOF a584
0924 2105  0000    1229   ld r5,#SIZEOF a585
0928 2105  0000    1230   ld r5,#SIZEOF a586
092C 2105  0000    1231   ld r5,#SIZEOF a587
0930 2105  0000    1232   ld r5,#SIZEOF a588
0934 2105  0000    1233   ld r5,#SIZEOF a589
0938 2105  0000    1234   ld r5,#SIZEOF a590
093C 2105  0000    1235   ld r5,#SIZEOF a591
0940 2105  0000    1236   ld r5,#SIZEOF a592
0944 2105  0000    1237   ld r5,#SIZEOF a593
0948 2105  0000    1238   ld r5,#SIZEOF a594
094C 2105  0000    1239   ld r5,#SIZEOF a595
0950 2105  0000    1240   ld r5,#SIZEOF a596
0954 2105  0000    1241   ld r5,#SIZEOF a597
0958 2105  0000    1242   ld r5,#SIZEOF a598
095C 2105  0000    1243   ld r5,#SIZEOF a599
0960 2105  0000    1244   ld r5,#SIZEOF a600
0964 2105  0000    1245   ld r5,#SIZEOF a601
0968 2105  0004    1246   ld r5,#SIZEOF a602
096C 2105  0002    1247   ld r5,#SIZEOF a603
0970 2105  0006    1248   ld r5,#SIZEOF a604
0974 2105  0006    1249   ld r5,#SIZEOF a605
0978 2105  0006    1250   ld r5,#SIZEOF a606
097C 2105  0006    1251   ld r5,#SIZEOF a607
0980 2105  0000    1252   ld r5,#SIZEOF a608
0984 2105  0000    1253   ld r5,#SIZEOF a609
0988 2105  0006    1254   ld r5,#SIZEOF a610
098C 2105  0000    1255   ld r5,#SIZEOF a611
0990 2105  0002    1256   ld r5,#SIZEOF a612
0994 2105  0006    1257   ld r5,#SIZEOF a613
0998 2105  0004    1258   ld r5,#SIZEOF a614
099C 2105  0000    1259   ld r5,#SIZEOF a615
09A0 2105  0000    1260   ld r5,#SIZEOF a616
09A4 2105  0000    1261   ld r5,#SIZEOF a617
09A8 2105  0000    1262   ld r5,#SIZEOF a618
09AC 2105  0000    1263   ld r5,#SIZEOF a619
09B0 2105  0000    1264   ld r5,#SIZEOF a620
09B4 2105  0000    1265   ld r5,#SIZEOF a621
09B8 2105  0000    1266   ld r5,#SIZEOF a622
09BC 2105  0000    1267   ld r5,#SIZEOF a623
09C0 2105  0006    1268   ld r5,#SIZEOF a624
                   1269 fwd:
09C4 9E08          1270   ret
09C6               1271 END tproc
                   1272 GLOBAL
2598               1273   dZ WORD
                   1274 END t

 225 errors
Assembly complete
