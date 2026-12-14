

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
000A                 16   a000 ARRAY [0 >= 0 BYTE]
0109                 17   a001 ARRAY [0 >= 1 BYTE]
0109                 18   a002 ARRAY [0 >= 5 BYTE]
0109                 19   a003 ARRAY [0 >= -5 BYTE]
0109                 20   a004 ARRAY [0 >= %7F BYTE]
0109                 21   a005 ARRAY [0 >= %FF BYTE]
0109                 22   a006 ARRAY [0 >= %7FFF BYTE]
0109                 23   a007 ARRAY [0 >= %FFFF BYTE]
0109                 24   a008 ARRAY [0 >= %8000 BYTE]
0109                 25   a009 ARRAY [0 >= %12345678 BYTE]
0109                 26   a010 ARRAY [0 >= %FFFFFFFF BYTE]
0109                 27   a011 ARRAY [0 >= 'A' BYTE]
0109                 28   a012 ARRAY [0 >= 'AB' BYTE]
0109                 29   a013 ARRAY [0 >= K BYTE]
0109                 30   a014 ARRAY [0 >= KN BYTE]
0109                 31   a015 ARRAY [0 >= SIZEOF REC BYTE]
0109                 32   a016 ARRAY [0 >= xdat BYTE]
             **** ERROR   65
0109                 33   a017 ARRAY [0 >= other BYTE]
             **** ERROR   65
0109                 34   a018 ARRAY [0 >= 33 BYTE]
0109                 35   a019 ARRAY [0 >= 16 BYTE]
0109                 36   a020 ARRAY [0 >= 32 BYTE]
0109                 37   a021 ARRAY [0 >= dA BYTE]
             **** ERROR   65
0109                 38   a022 ARRAY [0 >= dB BYTE]
             **** ERROR   65
0109                 39   a023 ARRAY [0 >= dZ BYTE]
             **** ERROR   65
0109                 40   a024 ARRAY [0 >= SIZEOF dB BYTE]
0109                 41   a025 ARRAY [1 >= 0 BYTE]
0208                 42   a026 ARRAY [1 >= 1 BYTE]
0307                 43   a027 ARRAY [1 >= 5 BYTE]
0307                 44   a028 ARRAY [1 >= -5 BYTE]
0307                 45   a029 ARRAY [1 >= %7F BYTE]
0307                 46   a030 ARRAY [1 >= %FF BYTE]
0307                 47   a031 ARRAY [1 >= %7FFF BYTE]
0307                 48   a032 ARRAY [1 >= %FFFF BYTE]
0307                 49   a033 ARRAY [1 >= %8000 BYTE]
0307                 50   a034 ARRAY [1 >= %12345678 BYTE]
0307                 51   a035 ARRAY [1 >= %FFFFFFFF BYTE]
0307                 52   a036 ARRAY [1 >= 'A' BYTE]
0307                 53   a037 ARRAY [1 >= 'AB' BYTE]
0307                 54   a038 ARRAY [1 >= K BYTE]
0307                 55   a039 ARRAY [1 >= KN BYTE]
0307                 56   a040 ARRAY [1 >= SIZEOF REC BYTE]
0307                 57   a041 ARRAY [1 >= xdat BYTE]
             **** ERROR   65
0307                 58   a042 ARRAY [1 >= other BYTE]
             **** ERROR   65
0307                 59   a043 ARRAY [1 >= 33 BYTE]
0307                 60   a044 ARRAY [1 >= 16 BYTE]
0307                 61   a045 ARRAY [1 >= 32 BYTE]
0307                 62   a046 ARRAY [1 >= dA BYTE]
             **** ERROR   65
0307                 63   a047 ARRAY [1 >= dB BYTE]
             **** ERROR   65
0307                 64   a048 ARRAY [1 >= dZ BYTE]
             **** ERROR   65
0307                 65   a049 ARRAY [1 >= SIZEOF dB BYTE]
0307                 66   a050 ARRAY [5 >= 0 BYTE]
0406                 67   a051 ARRAY [5 >= 1 BYTE]
0505                 68   a052 ARRAY [5 >= 5 BYTE]
0604                 69   a053 ARRAY [5 >= -5 BYTE]
0604                 70   a054 ARRAY [5 >= %7F BYTE]
0604                 71   a055 ARRAY [5 >= %FF BYTE]
0604                 72   a056 ARRAY [5 >= %7FFF BYTE]
0604                 73   a057 ARRAY [5 >= %FFFF BYTE]
0604                 74   a058 ARRAY [5 >= %8000 BYTE]
0604                 75   a059 ARRAY [5 >= %12345678 BYTE]
0604                 76   a060 ARRAY [5 >= %FFFFFFFF BYTE]
0604                 77   a061 ARRAY [5 >= 'A' BYTE]
0604                 78   a062 ARRAY [5 >= 'AB' BYTE]
0604                 79   a063 ARRAY [5 >= K BYTE]
0604                 80   a064 ARRAY [5 >= KN BYTE]
0604                 81   a065 ARRAY [5 >= SIZEOF REC BYTE]
0604                 82   a066 ARRAY [5 >= xdat BYTE]
             **** ERROR   65
0604                 83   a067 ARRAY [5 >= other BYTE]
             **** ERROR   65
0604                 84   a068 ARRAY [5 >= 33 BYTE]
0604                 85   a069 ARRAY [5 >= 16 BYTE]
0604                 86   a070 ARRAY [5 >= 32 BYTE]
0604                 87   a071 ARRAY [5 >= dA BYTE]
             **** ERROR   65
0604                 88   a072 ARRAY [5 >= dB BYTE]
             **** ERROR   65
0604                 89   a073 ARRAY [5 >= dZ BYTE]
             **** ERROR   65
0604                 90   a074 ARRAY [5 >= SIZEOF dB BYTE]
0604                 91   a075 ARRAY [-5 >= 0 BYTE]
0703                 92   a076 ARRAY [-5 >= 1 BYTE]
0802                 93   a077 ARRAY [-5 >= 5 BYTE]
0901                 94   a078 ARRAY [-5 >= -5 BYTE]
0A00                 95   a079 ARRAY [-5 >= %7F BYTE]
0AFF                 96   a080 ARRAY [-5 >= %FF BYTE]
0BFE                 97   a081 ARRAY [-5 >= %7FFF BYTE]
0CFD                 98   a082 ARRAY [-5 >= %FFFF BYTE]
0DFC                 99   a083 ARRAY [-5 >= %8000 BYTE]
0EFB                100   a084 ARRAY [-5 >= %12345678 BYTE]
0FFA                101   a085 ARRAY [-5 >= %FFFFFFFF BYTE]
0FFA                102   a086 ARRAY [-5 >= 'A' BYTE]
10F9                103   a087 ARRAY [-5 >= 'AB' BYTE]
11F8                104   a088 ARRAY [-5 >= K BYTE]
12F7                105   a089 ARRAY [-5 >= KN BYTE]
12F7                106   a090 ARRAY [-5 >= SIZEOF REC BYTE]
13F6                107   a091 ARRAY [-5 >= xdat BYTE]
             **** ERROR   65
13F6                108   a092 ARRAY [-5 >= other BYTE]
             **** ERROR   65
13F6                109   a093 ARRAY [-5 >= 33 BYTE]
14F5                110   a094 ARRAY [-5 >= 16 BYTE]
15F4                111   a095 ARRAY [-5 >= 32 BYTE]
16F3                112   a096 ARRAY [-5 >= dA BYTE]
             **** ERROR   65
16F3                113   a097 ARRAY [-5 >= dB BYTE]
             **** ERROR   65
16F3                114   a098 ARRAY [-5 >= dZ BYTE]
             **** ERROR   65
16F3                115   a099 ARRAY [-5 >= SIZEOF dB BYTE]
17F2                116   a100 ARRAY [%7F >= 0 BYTE]
18F1                117   a101 ARRAY [%7F >= 1 BYTE]
19F0                118   a102 ARRAY [%7F >= 5 BYTE]
1AEF                119   a103 ARRAY [%7F >= -5 BYTE]
1AEF                120   a104 ARRAY [%7F >= %7F BYTE]
1BEE                121   a105 ARRAY [%7F >= %FF BYTE]
1BEE                122   a106 ARRAY [%7F >= %7FFF BYTE]
1BEE                123   a107 ARRAY [%7F >= %FFFF BYTE]
1BEE                124   a108 ARRAY [%7F >= %8000 BYTE]
1BEE                125   a109 ARRAY [%7F >= %12345678 BYTE]
1BEE                126   a110 ARRAY [%7F >= %FFFFFFFF BYTE]
1BEE                127   a111 ARRAY [%7F >= 'A' BYTE]
1CED                128   a112 ARRAY [%7F >= 'AB' BYTE]
1CED                129   a113 ARRAY [%7F >= K BYTE]
1DEC                130   a114 ARRAY [%7F >= KN BYTE]
1DEC                131   a115 ARRAY [%7F >= SIZEOF REC BYTE]
1EEB                132   a116 ARRAY [%7F >= xdat BYTE]
             **** ERROR   65
1EEB                133   a117 ARRAY [%7F >= other BYTE]
             **** ERROR   65
1EEB                134   a118 ARRAY [%7F >= 33 BYTE]
1FEA                135   a119 ARRAY [%7F >= 16 BYTE]
20E9                136   a120 ARRAY [%7F >= 32 BYTE]
21E8                137   a121 ARRAY [%7F >= dA BYTE]
             **** ERROR   65
21E8                138   a122 ARRAY [%7F >= dB BYTE]
             **** ERROR   65
21E8                139   a123 ARRAY [%7F >= dZ BYTE]
             **** ERROR   65
21E8                140   a124 ARRAY [%7F >= SIZEOF dB BYTE]
22E7                141   a125 ARRAY [%FF >= 0 BYTE]
23E6                142   a126 ARRAY [%FF >= 1 BYTE]
24E5                143   a127 ARRAY [%FF >= 5 BYTE]
25E4                144   a128 ARRAY [%FF >= -5 BYTE]
25E4                145   a129 ARRAY [%FF >= %7F BYTE]
26E3                146   a130 ARRAY [%FF >= %FF BYTE]
27E2                147   a131 ARRAY [%FF >= %7FFF BYTE]
27E2                148   a132 ARRAY [%FF >= %FFFF BYTE]
27E2                149   a133 ARRAY [%FF >= %8000 BYTE]
27E2                150   a134 ARRAY [%FF >= %12345678 BYTE]
27E2                151   a135 ARRAY [%FF >= %FFFFFFFF BYTE]
27E2                152   a136 ARRAY [%FF >= 'A' BYTE]
28E1                153   a137 ARRAY [%FF >= 'AB' BYTE]
28E1                154   a138 ARRAY [%FF >= K BYTE]
29E0                155   a139 ARRAY [%FF >= KN BYTE]
29E0                156   a140 ARRAY [%FF >= SIZEOF REC BYTE]
2ADF                157   a141 ARRAY [%FF >= xdat BYTE]
             **** ERROR   65
2ADF                158   a142 ARRAY [%FF >= other BYTE]
             **** ERROR   65
2ADF                159   a143 ARRAY [%FF >= 33 BYTE]
2BDE                160   a144 ARRAY [%FF >= 16 BYTE]
2CDD                161   a145 ARRAY [%FF >= 32 BYTE]
2DDC                162   a146 ARRAY [%FF >= dA BYTE]
             **** ERROR   65
2DDC                163   a147 ARRAY [%FF >= dB BYTE]
             **** ERROR   65
2DDC                164   a148 ARRAY [%FF >= dZ BYTE]
             **** ERROR   65
2DDC                165   a149 ARRAY [%FF >= SIZEOF dB BYTE]
2EDB                166   a150 ARRAY [%7FFF >= 0 BYTE]
2FDA                167   a151 ARRAY [%7FFF >= 1 BYTE]
30D9                168   a152 ARRAY [%7FFF >= 5 BYTE]
31D8                169   a153 ARRAY [%7FFF >= -5 BYTE]
31D8                170   a154 ARRAY [%7FFF >= %7F BYTE]
32D7                171   a155 ARRAY [%7FFF >= %FF BYTE]
33D6                172   a156 ARRAY [%7FFF >= %7FFF BYTE]
34D5                173   a157 ARRAY [%7FFF >= %FFFF BYTE]
34D5                174   a158 ARRAY [%7FFF >= %8000 BYTE]
34D5                175   a159 ARRAY [%7FFF >= %12345678 BYTE]
34D5                176   a160 ARRAY [%7FFF >= %FFFFFFFF BYTE]
34D5                177   a161 ARRAY [%7FFF >= 'A' BYTE]
35D4                178   a162 ARRAY [%7FFF >= 'AB' BYTE]
36D3                179   a163 ARRAY [%7FFF >= K BYTE]
37D2                180   a164 ARRAY [%7FFF >= KN BYTE]
37D2                181   a165 ARRAY [%7FFF >= SIZEOF REC BYTE]
38D1                182   a166 ARRAY [%7FFF >= xdat BYTE]
             **** ERROR   65
38D1                183   a167 ARRAY [%7FFF >= other BYTE]
             **** ERROR   65
38D1                184   a168 ARRAY [%7FFF >= 33 BYTE]
39D0                185   a169 ARRAY [%7FFF >= 16 BYTE]
3ACF                186   a170 ARRAY [%7FFF >= 32 BYTE]
3BCE                187   a171 ARRAY [%7FFF >= dA BYTE]
             **** ERROR   65
3BCE                188   a172 ARRAY [%7FFF >= dB BYTE]
             **** ERROR   65
3BCE                189   a173 ARRAY [%7FFF >= dZ BYTE]
             **** ERROR   65
3BCE                190   a174 ARRAY [%7FFF >= SIZEOF dB BYTE]
3CCD                191   a175 ARRAY [%FFFF >= 0 BYTE]
3DCC                192   a176 ARRAY [%FFFF >= 1 BYTE]
3ECB                193   a177 ARRAY [%FFFF >= 5 BYTE]
3FCA                194   a178 ARRAY [%FFFF >= -5 BYTE]
3FCA                195   a179 ARRAY [%FFFF >= %7F BYTE]
40C9                196   a180 ARRAY [%FFFF >= %FF BYTE]
41C8                197   a181 ARRAY [%FFFF >= %7FFF BYTE]
42C7                198   a182 ARRAY [%FFFF >= %FFFF BYTE]
43C6                199   a183 ARRAY [%FFFF >= %8000 BYTE]
44C5                200   a184 ARRAY [%FFFF >= %12345678 BYTE]
44C5                201   a185 ARRAY [%FFFF >= %FFFFFFFF BYTE]
44C5                202   a186 ARRAY [%FFFF >= 'A' BYTE]
45C4                203   a187 ARRAY [%FFFF >= 'AB' BYTE]
46C3                204   a188 ARRAY [%FFFF >= K BYTE]
47C2                205   a189 ARRAY [%FFFF >= KN BYTE]
47C2                206   a190 ARRAY [%FFFF >= SIZEOF REC BYTE]
48C1                207   a191 ARRAY [%FFFF >= xdat BYTE]
             **** ERROR   65
48C1                208   a192 ARRAY [%FFFF >= other BYTE]
             **** ERROR   65
48C1                209   a193 ARRAY [%FFFF >= 33 BYTE]
49C0                210   a194 ARRAY [%FFFF >= 16 BYTE]
4ABF                211   a195 ARRAY [%FFFF >= 32 BYTE]
4BBE                212   a196 ARRAY [%FFFF >= dA BYTE]
             **** ERROR   65
4BBE                213   a197 ARRAY [%FFFF >= dB BYTE]
             **** ERROR   65
4BBE                214   a198 ARRAY [%FFFF >= dZ BYTE]
             **** ERROR   65
4BBE                215   a199 ARRAY [%FFFF >= SIZEOF dB BYTE]
4CBD                216   a200 ARRAY [%8000 >= 0 BYTE]
4DBC                217   a201 ARRAY [%8000 >= 1 BYTE]
4EBB                218   a202 ARRAY [%8000 >= 5 BYTE]
4FBA                219   a203 ARRAY [%8000 >= -5 BYTE]
4FBA                220   a204 ARRAY [%8000 >= %7F BYTE]
50B9                221   a205 ARRAY [%8000 >= %FF BYTE]
51B8                222   a206 ARRAY [%8000 >= %7FFF BYTE]
52B7                223   a207 ARRAY [%8000 >= %FFFF BYTE]
52B7                224   a208 ARRAY [%8000 >= %8000 BYTE]
53B6                225   a209 ARRAY [%8000 >= %12345678 BYTE]
53B6                226   a210 ARRAY [%8000 >= %FFFFFFFF BYTE]
53B6                227   a211 ARRAY [%8000 >= 'A' BYTE]
54B5                228   a212 ARRAY [%8000 >= 'AB' BYTE]
55B4                229   a213 ARRAY [%8000 >= K BYTE]
56B3                230   a214 ARRAY [%8000 >= KN BYTE]
56B3                231   a215 ARRAY [%8000 >= SIZEOF REC BYTE]
57B2                232   a216 ARRAY [%8000 >= xdat BYTE]
             **** ERROR   65
57B2                233   a217 ARRAY [%8000 >= other BYTE]
             **** ERROR   65
57B2                234   a218 ARRAY [%8000 >= 33 BYTE]
58B1                235   a219 ARRAY [%8000 >= 16 BYTE]
59B0                236   a220 ARRAY [%8000 >= 32 BYTE]
5AAF                237   a221 ARRAY [%8000 >= dA BYTE]
             **** ERROR   65
5AAF                238   a222 ARRAY [%8000 >= dB BYTE]
             **** ERROR   65
5AAF                239   a223 ARRAY [%8000 >= dZ BYTE]
             **** ERROR   65
5AAF                240   a224 ARRAY [%8000 >= SIZEOF dB BYTE]
5BAE                241   a225 ARRAY [%12345678 >= 0 BYTE]
5CAD                242   a226 ARRAY [%12345678 >= 1 BYTE]
5DAC                243   a227 ARRAY [%12345678 >= 5 BYTE]
5EAB                244   a228 ARRAY [%12345678 >= -5 BYTE]
5EAB                245   a229 ARRAY [%12345678 >= %7F BYTE]
5FAA                246   a230 ARRAY [%12345678 >= %FF BYTE]
60A9                247   a231 ARRAY [%12345678 >= %7FFF BYTE]
61A8                248   a232 ARRAY [%12345678 >= %FFFF BYTE]
62A7                249   a233 ARRAY [%12345678 >= %8000 BYTE]
63A6                250   a234 ARRAY [%12345678 >= %12345678 BYTE]
64A5                251   a235 ARRAY [%12345678 >= %FFFFFFFF BYTE]
64A5                252   a236 ARRAY [%12345678 >= 'A' BYTE]
65A4                253   a237 ARRAY [%12345678 >= 'AB' BYTE]
66A3                254   a238 ARRAY [%12345678 >= K BYTE]
67A2                255   a239 ARRAY [%12345678 >= KN BYTE]
67A2                256   a240 ARRAY [%12345678 >= SIZEOF REC BYTE]
68A1                257   a241 ARRAY [%12345678 >= xdat BYTE]
             **** ERROR   65
68A1                258   a242 ARRAY [%12345678 >= other BYTE]
             **** ERROR   65
68A1                259   a243 ARRAY [%12345678 >= 33 BYTE]
69A0                260   a244 ARRAY [%12345678 >= 16 BYTE]
6A9F                261   a245 ARRAY [%12345678 >= 32 BYTE]
6B9E                262   a246 ARRAY [%12345678 >= dA BYTE]
             **** ERROR   65
6B9E                263   a247 ARRAY [%12345678 >= dB BYTE]
             **** ERROR   65
6B9E                264   a248 ARRAY [%12345678 >= dZ BYTE]
             **** ERROR   65
6B9E                265   a249 ARRAY [%12345678 >= SIZEOF dB BYTE]
6C9D                266   a250 ARRAY [%FFFFFFFF >= 0 BYTE]
6D9C                267   a251 ARRAY [%FFFFFFFF >= 1 BYTE]
6E9B                268   a252 ARRAY [%FFFFFFFF >= 5 BYTE]
6F9A                269   a253 ARRAY [%FFFFFFFF >= -5 BYTE]
7099                270   a254 ARRAY [%FFFFFFFF >= %7F BYTE]
7198                271   a255 ARRAY [%FFFFFFFF >= %FF BYTE]
7297                272   a256 ARRAY [%FFFFFFFF >= %7FFF BYTE]
7396                273   a257 ARRAY [%FFFFFFFF >= %FFFF BYTE]
7495                274   a258 ARRAY [%FFFFFFFF >= %8000 BYTE]
7594                275   a259 ARRAY [%FFFFFFFF >= %12345678 BYTE]
7693                276   a260 ARRAY [%FFFFFFFF >= %FFFFFFFF BYTE]
7792                277   a261 ARRAY [%FFFFFFFF >= 'A' BYTE]
7891                278   a262 ARRAY [%FFFFFFFF >= 'AB' BYTE]
7990                279   a263 ARRAY [%FFFFFFFF >= K BYTE]
7A8F                280   a264 ARRAY [%FFFFFFFF >= KN BYTE]
7B8E                281   a265 ARRAY [%FFFFFFFF >= SIZEOF REC BYTE]
7C8D                282   a266 ARRAY [%FFFFFFFF >= xdat BYTE]
             **** ERROR   65
7C8D                283   a267 ARRAY [%FFFFFFFF >= other BYTE]
             **** ERROR   65
7C8D                284   a268 ARRAY [%FFFFFFFF >= 33 BYTE]
7D8C                285   a269 ARRAY [%FFFFFFFF >= 16 BYTE]
7E8B                286   a270 ARRAY [%FFFFFFFF >= 32 BYTE]
7F8A                287   a271 ARRAY [%FFFFFFFF >= dA BYTE]
             **** ERROR   65
7F8A                288   a272 ARRAY [%FFFFFFFF >= dB BYTE]
             **** ERROR   65
7F8A                289   a273 ARRAY [%FFFFFFFF >= dZ BYTE]
             **** ERROR   65
7F8A                290   a274 ARRAY [%FFFFFFFF >= SIZEOF dB BYTE]
8089                291   a275 ARRAY ['A' >= 0 BYTE]
8188                292   a276 ARRAY ['A' >= 1 BYTE]
8287                293   a277 ARRAY ['A' >= 5 BYTE]
8386                294   a278 ARRAY ['A' >= -5 BYTE]
8386                295   a279 ARRAY ['A' >= %7F BYTE]
8386                296   a280 ARRAY ['A' >= %FF BYTE]
8386                297   a281 ARRAY ['A' >= %7FFF BYTE]
8386                298   a282 ARRAY ['A' >= %FFFF BYTE]
8386                299   a283 ARRAY ['A' >= %8000 BYTE]
8386                300   a284 ARRAY ['A' >= %12345678 BYTE]
8386                301   a285 ARRAY ['A' >= %FFFFFFFF BYTE]
8386                302   a286 ARRAY ['A' >= 'A' BYTE]
8485                303   a287 ARRAY ['A' >= 'AB' BYTE]
8485                304   a288 ARRAY ['A' >= K BYTE]
8584                305   a289 ARRAY ['A' >= KN BYTE]
8584                306   a290 ARRAY ['A' >= SIZEOF REC BYTE]
8683                307   a291 ARRAY ['A' >= xdat BYTE]
             **** ERROR   65
8683                308   a292 ARRAY ['A' >= other BYTE]
             **** ERROR   65
8683                309   a293 ARRAY ['A' >= 33 BYTE]
8782                310   a294 ARRAY ['A' >= 16 BYTE]
8881                311   a295 ARRAY ['A' >= 32 BYTE]
8980                312   a296 ARRAY ['A' >= dA BYTE]
             **** ERROR   65
8980                313   a297 ARRAY ['A' >= dB BYTE]
             **** ERROR   65
8980                314   a298 ARRAY ['A' >= dZ BYTE]
             **** ERROR   65
8980                315   a299 ARRAY ['A' >= SIZEOF dB BYTE]
8A7F                316   a300 ARRAY ['AB' >= 0 BYTE]
8B7E                317   a301 ARRAY ['AB' >= 1 BYTE]
8C7D                318   a302 ARRAY ['AB' >= 5 BYTE]
8D7C                319   a303 ARRAY ['AB' >= -5 BYTE]
8D7C                320   a304 ARRAY ['AB' >= %7F BYTE]
8E7B                321   a305 ARRAY ['AB' >= %FF BYTE]
8F7A                322   a306 ARRAY ['AB' >= %7FFF BYTE]
8F7A                323   a307 ARRAY ['AB' >= %FFFF BYTE]
8F7A                324   a308 ARRAY ['AB' >= %8000 BYTE]
8F7A                325   a309 ARRAY ['AB' >= %12345678 BYTE]
8F7A                326   a310 ARRAY ['AB' >= %FFFFFFFF BYTE]
8F7A                327   a311 ARRAY ['AB' >= 'A' BYTE]
9079                328   a312 ARRAY ['AB' >= 'AB' BYTE]
9178                329   a313 ARRAY ['AB' >= K BYTE]
9277                330   a314 ARRAY ['AB' >= KN BYTE]
9277                331   a315 ARRAY ['AB' >= SIZEOF REC BYTE]
9376                332   a316 ARRAY ['AB' >= xdat BYTE]
             **** ERROR   65
9376                333   a317 ARRAY ['AB' >= other BYTE]
             **** ERROR   65
9376                334   a318 ARRAY ['AB' >= 33 BYTE]
9475                335   a319 ARRAY ['AB' >= 16 BYTE]
9574                336   a320 ARRAY ['AB' >= 32 BYTE]
9673                337   a321 ARRAY ['AB' >= dA BYTE]
             **** ERROR   65
9673                338   a322 ARRAY ['AB' >= dB BYTE]
             **** ERROR   65
9673                339   a323 ARRAY ['AB' >= dZ BYTE]
             **** ERROR   65
9673                340   a324 ARRAY ['AB' >= SIZEOF dB BYTE]
9772                341   a325 ARRAY [K >= 0 BYTE]
9871                342   a326 ARRAY [K >= 1 BYTE]
9970                343   a327 ARRAY [K >= 5 BYTE]
9A6F                344   a328 ARRAY [K >= -5 BYTE]
9A6F                345   a329 ARRAY [K >= %7F BYTE]
9A6F                346   a330 ARRAY [K >= %FF BYTE]
9A6F                347   a331 ARRAY [K >= %7FFF BYTE]
9A6F                348   a332 ARRAY [K >= %FFFF BYTE]
9A6F                349   a333 ARRAY [K >= %8000 BYTE]
9A6F                350   a334 ARRAY [K >= %12345678 BYTE]
9A6F                351   a335 ARRAY [K >= %FFFFFFFF BYTE]
9A6F                352   a336 ARRAY [K >= 'A' BYTE]
9A6F                353   a337 ARRAY [K >= 'AB' BYTE]
9A6F                354   a338 ARRAY [K >= K BYTE]
9B6E                355   a339 ARRAY [K >= KN BYTE]
9B6E                356   a340 ARRAY [K >= SIZEOF REC BYTE]
9B6E                357   a341 ARRAY [K >= xdat BYTE]
             **** ERROR   65
9B6E                358   a342 ARRAY [K >= other BYTE]
             **** ERROR   65
9B6E                359   a343 ARRAY [K >= 33 BYTE]
9B6E                360   a344 ARRAY [K >= 16 BYTE]
9B6E                361   a345 ARRAY [K >= 32 BYTE]
9B6E                362   a346 ARRAY [K >= dA BYTE]
             **** ERROR   65
9B6E                363   a347 ARRAY [K >= dB BYTE]
             **** ERROR   65
9B6E                364   a348 ARRAY [K >= dZ BYTE]
             **** ERROR   65
9B6E                365   a349 ARRAY [K >= SIZEOF dB BYTE]
9C6D                366   a350 ARRAY [KN >= 0 BYTE]
9D6C                367   a351 ARRAY [KN >= 1 BYTE]
9E6B                368   a352 ARRAY [KN >= 5 BYTE]
9F6A                369   a353 ARRAY [KN >= -5 BYTE]
A069                370   a354 ARRAY [KN >= %7F BYTE]
A168                371   a355 ARRAY [KN >= %FF BYTE]
A267                372   a356 ARRAY [KN >= %7FFF BYTE]
A366                373   a357 ARRAY [KN >= %FFFF BYTE]
A465                374   a358 ARRAY [KN >= %8000 BYTE]
A564                375   a359 ARRAY [KN >= %12345678 BYTE]
A663                376   a360 ARRAY [KN >= %FFFFFFFF BYTE]
A663                377   a361 ARRAY [KN >= 'A' BYTE]
A762                378   a362 ARRAY [KN >= 'AB' BYTE]
A861                379   a363 ARRAY [KN >= K BYTE]
A960                380   a364 ARRAY [KN >= KN BYTE]
AA5F                381   a365 ARRAY [KN >= SIZEOF REC BYTE]
AB5E                382   a366 ARRAY [KN >= xdat BYTE]
             **** ERROR   65
AB5E                383   a367 ARRAY [KN >= other BYTE]
             **** ERROR   65
AB5E                384   a368 ARRAY [KN >= 33 BYTE]
AC5D                385   a369 ARRAY [KN >= 16 BYTE]
AD5C                386   a370 ARRAY [KN >= 32 BYTE]
AE5B                387   a371 ARRAY [KN >= dA BYTE]
             **** ERROR   65
AE5B                388   a372 ARRAY [KN >= dB BYTE]
             **** ERROR   65
AE5B                389   a373 ARRAY [KN >= dZ BYTE]
             **** ERROR   65
AE5B                390   a374 ARRAY [KN >= SIZEOF dB BYTE]
AF5A                391   a375 ARRAY [SIZEOF REC >= 0 BYTE]
B059                392   a376 ARRAY [SIZEOF REC >= 1 BYTE]
B158                393   a377 ARRAY [SIZEOF REC >= 5 BYTE]
B257                394   a378 ARRAY [SIZEOF REC >= -5 BYTE]
B257                395   a379 ARRAY [SIZEOF REC >= %7F BYTE]
B257                396   a380 ARRAY [SIZEOF REC >= %FF BYTE]
B257                397   a381 ARRAY [SIZEOF REC >= %7FFF BYTE]
B257                398   a382 ARRAY [SIZEOF REC >= %FFFF BYTE]
B257                399   a383 ARRAY [SIZEOF REC >= %8000 BYTE]
B257                400   a384 ARRAY [SIZEOF REC >= %12345678 BYTE]
B257                401   a385 ARRAY [SIZEOF REC >= %FFFFFFFF BYTE]
B257                402   a386 ARRAY [SIZEOF REC >= 'A' BYTE]
B257                403   a387 ARRAY [SIZEOF REC >= 'AB' BYTE]
B257                404   a388 ARRAY [SIZEOF REC >= K BYTE]
B356                405   a389 ARRAY [SIZEOF REC >= KN BYTE]
B356                406   a390 ARRAY [SIZEOF REC >= SIZEOF REC BYTE]
B455                407   a391 ARRAY [SIZEOF REC >= xdat BYTE]
             **** ERROR   65
B455                408   a392 ARRAY [SIZEOF REC >= other BYTE]
             **** ERROR   65
B455                409   a393 ARRAY [SIZEOF REC >= 33 BYTE]
B455                410   a394 ARRAY [SIZEOF REC >= 16 BYTE]
B455                411   a395 ARRAY [SIZEOF REC >= 32 BYTE]
B455                412   a396 ARRAY [SIZEOF REC >= dA BYTE]
             **** ERROR   65
B455                413   a397 ARRAY [SIZEOF REC >= dB BYTE]
             **** ERROR   65
B455                414   a398 ARRAY [SIZEOF REC >= dZ BYTE]
             **** ERROR   65
B455                415   a399 ARRAY [SIZEOF REC >= SIZEOF dB BYTE]
B554                416   a400 ARRAY [xdat >= 0 BYTE]
             **** ERROR   65
B554                417   a401 ARRAY [xdat >= 1 BYTE]
             **** ERROR   65
B554                418   a402 ARRAY [xdat >= 5 BYTE]
             **** ERROR   65
B554                419   a403 ARRAY [xdat >= -5 BYTE]
             **** ERROR   65
B554                420   a404 ARRAY [xdat >= %7F BYTE]
             **** ERROR   65
B554                421   a405 ARRAY [xdat >= %FF BYTE]
             **** ERROR   65
B554                422   a406 ARRAY [xdat >= %7FFF BYTE]
             **** ERROR   65
B554                423   a407 ARRAY [xdat >= %FFFF BYTE]
             **** ERROR   65
B554                424   a408 ARRAY [xdat >= %8000 BYTE]
             **** ERROR   65
B554                425   a409 ARRAY [xdat >= %12345678 BYTE]
             **** ERROR   65
B554                426   a410 ARRAY [xdat >= %FFFFFFFF BYTE]
             **** ERROR   65
B554                427   a411 ARRAY [xdat >= 'A' BYTE]
             **** ERROR   65
B554                428   a412 ARRAY [xdat >= 'AB' BYTE]
             **** ERROR   65
B554                429   a413 ARRAY [xdat >= K BYTE]
             **** ERROR   65
B554                430   a414 ARRAY [xdat >= KN BYTE]
             **** ERROR   65
B554                431   a415 ARRAY [xdat >= SIZEOF REC BYTE]
             **** ERROR   65
B554                432   a416 ARRAY [xdat >= xdat BYTE]
B653                433   a417 ARRAY [xdat >= other BYTE]
             **** ERROR   65
B653                434   a418 ARRAY [xdat >= 33 BYTE]
             **** ERROR   65
B653                435   a419 ARRAY [xdat >= 16 BYTE]
             **** ERROR   65
B653                436   a420 ARRAY [xdat >= 32 BYTE]
             **** ERROR   65
B653                437   a421 ARRAY [xdat >= dA BYTE]
             **** ERROR   65
B653                438   a422 ARRAY [xdat >= dB BYTE]
             **** ERROR   65
B653                439   a423 ARRAY [xdat >= dZ BYTE]
             **** ERROR   65
B653                440   a424 ARRAY [xdat >= SIZEOF dB BYTE]
             **** ERROR   65
B653                441   a425 ARRAY [other >= 0 BYTE]
             **** ERROR   65
B653                442   a426 ARRAY [other >= 1 BYTE]
             **** ERROR   65
B653                443   a427 ARRAY [other >= 5 BYTE]
             **** ERROR   65
B653                444   a428 ARRAY [other >= -5 BYTE]
             **** ERROR   65
B653                445   a429 ARRAY [other >= %7F BYTE]
             **** ERROR   65
B653                446   a430 ARRAY [other >= %FF BYTE]
             **** ERROR   65
B653                447   a431 ARRAY [other >= %7FFF BYTE]
             **** ERROR   65
B653                448   a432 ARRAY [other >= %FFFF BYTE]
             **** ERROR   65
B653                449   a433 ARRAY [other >= %8000 BYTE]
             **** ERROR   65
B653                450   a434 ARRAY [other >= %12345678 BYTE]
             **** ERROR   65
B653                451   a435 ARRAY [other >= %FFFFFFFF BYTE]
             **** ERROR   65
B653                452   a436 ARRAY [other >= 'A' BYTE]
             **** ERROR   65
B653                453   a437 ARRAY [other >= 'AB' BYTE]
             **** ERROR   65
B653                454   a438 ARRAY [other >= K BYTE]
             **** ERROR   65
B653                455   a439 ARRAY [other >= KN BYTE]
             **** ERROR   65
B653                456   a440 ARRAY [other >= SIZEOF REC BYTE]
             **** ERROR   65
B653                457   a441 ARRAY [other >= xdat BYTE]
             **** ERROR   65
B653                458   a442 ARRAY [other >= other BYTE]
B752                459   a443 ARRAY [other >= 33 BYTE]
             **** ERROR   65
B752                460   a444 ARRAY [other >= 16 BYTE]
             **** ERROR   65
B752                461   a445 ARRAY [other >= 32 BYTE]
             **** ERROR   65
B752                462   a446 ARRAY [other >= dA BYTE]
B752                463   a447 ARRAY [other >= dB BYTE]
B752                464   a448 ARRAY [other >= dZ BYTE]
             **** ERROR   65
B752                465   a449 ARRAY [other >= SIZEOF dB BYTE]
             **** ERROR   65
B752                466   a450 ARRAY [33 >= 0 BYTE]
B851                467   a451 ARRAY [33 >= 1 BYTE]
B950                468   a452 ARRAY [33 >= 5 BYTE]
BA4F                469   a453 ARRAY [33 >= -5 BYTE]
BA4F                470   a454 ARRAY [33 >= %7F BYTE]
BA4F                471   a455 ARRAY [33 >= %FF BYTE]
BA4F                472   a456 ARRAY [33 >= %7FFF BYTE]
BA4F                473   a457 ARRAY [33 >= %FFFF BYTE]
BA4F                474   a458 ARRAY [33 >= %8000 BYTE]
BA4F                475   a459 ARRAY [33 >= %12345678 BYTE]
BA4F                476   a460 ARRAY [33 >= %FFFFFFFF BYTE]
BA4F                477   a461 ARRAY [33 >= 'A' BYTE]
BA4F                478   a462 ARRAY [33 >= 'AB' BYTE]
BA4F                479   a463 ARRAY [33 >= K BYTE]
BB4E                480   a464 ARRAY [33 >= KN BYTE]
BB4E                481   a465 ARRAY [33 >= SIZEOF REC BYTE]
BC4D                482   a466 ARRAY [33 >= xdat BYTE]
             **** ERROR   65
BC4D                483   a467 ARRAY [33 >= other BYTE]
             **** ERROR   65
BC4D                484   a468 ARRAY [33 >= 33 BYTE]
BD4C                485   a469 ARRAY [33 >= 16 BYTE]
BE4B                486   a470 ARRAY [33 >= 32 BYTE]
BF4A                487   a471 ARRAY [33 >= dA BYTE]
             **** ERROR   65
BF4A                488   a472 ARRAY [33 >= dB BYTE]
             **** ERROR   65
BF4A                489   a473 ARRAY [33 >= dZ BYTE]
             **** ERROR   65
BF4A                490   a474 ARRAY [33 >= SIZEOF dB BYTE]
C049                491   a475 ARRAY [16 >= 0 BYTE]
C148                492   a476 ARRAY [16 >= 1 BYTE]
C247                493   a477 ARRAY [16 >= 5 BYTE]
C346                494   a478 ARRAY [16 >= -5 BYTE]
C346                495   a479 ARRAY [16 >= %7F BYTE]
C346                496   a480 ARRAY [16 >= %FF BYTE]
C346                497   a481 ARRAY [16 >= %7FFF BYTE]
C346                498   a482 ARRAY [16 >= %FFFF BYTE]
C346                499   a483 ARRAY [16 >= %8000 BYTE]
C346                500   a484 ARRAY [16 >= %12345678 BYTE]
C346                501   a485 ARRAY [16 >= %FFFFFFFF BYTE]
C346                502   a486 ARRAY [16 >= 'A' BYTE]
C346                503   a487 ARRAY [16 >= 'AB' BYTE]
C346                504   a488 ARRAY [16 >= K BYTE]
C445                505   a489 ARRAY [16 >= KN BYTE]
C445                506   a490 ARRAY [16 >= SIZEOF REC BYTE]
C544                507   a491 ARRAY [16 >= xdat BYTE]
             **** ERROR   65
C544                508   a492 ARRAY [16 >= other BYTE]
             **** ERROR   65
C544                509   a493 ARRAY [16 >= 33 BYTE]
C544                510   a494 ARRAY [16 >= 16 BYTE]
C643                511   a495 ARRAY [16 >= 32 BYTE]
C643                512   a496 ARRAY [16 >= dA BYTE]
             **** ERROR   65
C643                513   a497 ARRAY [16 >= dB BYTE]
             **** ERROR   65
C643                514   a498 ARRAY [16 >= dZ BYTE]
             **** ERROR   65
C643                515   a499 ARRAY [16 >= SIZEOF dB BYTE]
C742                516   a500 ARRAY [32 >= 0 BYTE]
C841                517   a501 ARRAY [32 >= 1 BYTE]
C940                518   a502 ARRAY [32 >= 5 BYTE]
CA3F                519   a503 ARRAY [32 >= -5 BYTE]
CA3F                520   a504 ARRAY [32 >= %7F BYTE]
CA3F                521   a505 ARRAY [32 >= %FF BYTE]
CA3F                522   a506 ARRAY [32 >= %7FFF BYTE]
CA3F                523   a507 ARRAY [32 >= %FFFF BYTE]
CA3F                524   a508 ARRAY [32 >= %8000 BYTE]
CA3F                525   a509 ARRAY [32 >= %12345678 BYTE]
CA3F                526   a510 ARRAY [32 >= %FFFFFFFF BYTE]
CA3F                527   a511 ARRAY [32 >= 'A' BYTE]
CA3F                528   a512 ARRAY [32 >= 'AB' BYTE]
CA3F                529   a513 ARRAY [32 >= K BYTE]
CB3E                530   a514 ARRAY [32 >= KN BYTE]
CB3E                531   a515 ARRAY [32 >= SIZEOF REC BYTE]
CC3D                532   a516 ARRAY [32 >= xdat BYTE]
             **** ERROR   65
CC3D                533   a517 ARRAY [32 >= other BYTE]
             **** ERROR   65
CC3D                534   a518 ARRAY [32 >= 33 BYTE]
CC3D                535   a519 ARRAY [32 >= 16 BYTE]
CD3C                536   a520 ARRAY [32 >= 32 BYTE]
CE3B                537   a521 ARRAY [32 >= dA BYTE]
             **** ERROR   65
CE3B                538   a522 ARRAY [32 >= dB BYTE]
             **** ERROR   65
CE3B                539   a523 ARRAY [32 >= dZ BYTE]
             **** ERROR   65
CE3B                540   a524 ARRAY [32 >= SIZEOF dB BYTE]
CF3A                541   a525 ARRAY [dA >= 0 BYTE]
             **** ERROR   65
CF3A                542   a526 ARRAY [dA >= 1 BYTE]
             **** ERROR   65
CF3A                543   a527 ARRAY [dA >= 5 BYTE]
             **** ERROR   65
CF3A                544   a528 ARRAY [dA >= -5 BYTE]
             **** ERROR   65
CF3A                545   a529 ARRAY [dA >= %7F BYTE]
             **** ERROR   65
CF3A                546   a530 ARRAY [dA >= %FF BYTE]
             **** ERROR   65
CF3A                547   a531 ARRAY [dA >= %7FFF BYTE]
             **** ERROR   65
CF3A                548   a532 ARRAY [dA >= %FFFF BYTE]
             **** ERROR   65
CF3A                549   a533 ARRAY [dA >= %8000 BYTE]
             **** ERROR   65
CF3A                550   a534 ARRAY [dA >= %12345678 BYTE]
             **** ERROR   65
CF3A                551   a535 ARRAY [dA >= %FFFFFFFF BYTE]
             **** ERROR   65
CF3A                552   a536 ARRAY [dA >= 'A' BYTE]
             **** ERROR   65
CF3A                553   a537 ARRAY [dA >= 'AB' BYTE]
             **** ERROR   65
CF3A                554   a538 ARRAY [dA >= K BYTE]
             **** ERROR   65
CF3A                555   a539 ARRAY [dA >= KN BYTE]
             **** ERROR   65
CF3A                556   a540 ARRAY [dA >= SIZEOF REC BYTE]
             **** ERROR   65
CF3A                557   a541 ARRAY [dA >= xdat BYTE]
             **** ERROR   65
CF3A                558   a542 ARRAY [dA >= other BYTE]
D039                559   a543 ARRAY [dA >= 33 BYTE]
             **** ERROR   65
D039                560   a544 ARRAY [dA >= 16 BYTE]
             **** ERROR   65
D039                561   a545 ARRAY [dA >= 32 BYTE]
             **** ERROR   65
D039                562   a546 ARRAY [dA >= dA BYTE]
D138                563   a547 ARRAY [dA >= dB BYTE]
D138                564   a548 ARRAY [dA >= dZ BYTE]
             **** ERROR   65
D138                565   a549 ARRAY [dA >= SIZEOF dB BYTE]
             **** ERROR   65
D138                566   a550 ARRAY [dB >= 0 BYTE]
             **** ERROR   65
D138                567   a551 ARRAY [dB >= 1 BYTE]
             **** ERROR   65
D138                568   a552 ARRAY [dB >= 5 BYTE]
             **** ERROR   65
D138                569   a553 ARRAY [dB >= -5 BYTE]
             **** ERROR   65
D138                570   a554 ARRAY [dB >= %7F BYTE]
             **** ERROR   65
D138                571   a555 ARRAY [dB >= %FF BYTE]
             **** ERROR   65
D138                572   a556 ARRAY [dB >= %7FFF BYTE]
             **** ERROR   65
D138                573   a557 ARRAY [dB >= %FFFF BYTE]
             **** ERROR   65
D138                574   a558 ARRAY [dB >= %8000 BYTE]
             **** ERROR   65
D138                575   a559 ARRAY [dB >= %12345678 BYTE]
             **** ERROR   65
D138                576   a560 ARRAY [dB >= %FFFFFFFF BYTE]
             **** ERROR   65
D138                577   a561 ARRAY [dB >= 'A' BYTE]
             **** ERROR   65
D138                578   a562 ARRAY [dB >= 'AB' BYTE]
             **** ERROR   65
D138                579   a563 ARRAY [dB >= K BYTE]
             **** ERROR   65
D138                580   a564 ARRAY [dB >= KN BYTE]
             **** ERROR   65
D138                581   a565 ARRAY [dB >= SIZEOF REC BYTE]
             **** ERROR   65
D138                582   a566 ARRAY [dB >= xdat BYTE]
             **** ERROR   65
D138                583   a567 ARRAY [dB >= other BYTE]
D237                584   a568 ARRAY [dB >= 33 BYTE]
             **** ERROR   65
D237                585   a569 ARRAY [dB >= 16 BYTE]
             **** ERROR   65
D237                586   a570 ARRAY [dB >= 32 BYTE]
             **** ERROR   65
D237                587   a571 ARRAY [dB >= dA BYTE]
D336                588   a572 ARRAY [dB >= dB BYTE]
D435                589   a573 ARRAY [dB >= dZ BYTE]
             **** ERROR   65
D435                590   a574 ARRAY [dB >= SIZEOF dB BYTE]
             **** ERROR   65
D435                591   a575 ARRAY [dZ >= 0 BYTE]
             **** ERROR   65
D435                592   a576 ARRAY [dZ >= 1 BYTE]
             **** ERROR   65
D435                593   a577 ARRAY [dZ >= 5 BYTE]
             **** ERROR   65
D435                594   a578 ARRAY [dZ >= -5 BYTE]
             **** ERROR   65
D435                595   a579 ARRAY [dZ >= %7F BYTE]
             **** ERROR   65
D435                596   a580 ARRAY [dZ >= %FF BYTE]
             **** ERROR   65
D435                597   a581 ARRAY [dZ >= %7FFF BYTE]
             **** ERROR   65
D435                598   a582 ARRAY [dZ >= %FFFF BYTE]
             **** ERROR   65
D435                599   a583 ARRAY [dZ >= %8000 BYTE]
             **** ERROR   65
D435                600   a584 ARRAY [dZ >= %12345678 BYTE]
             **** ERROR   65
D435                601   a585 ARRAY [dZ >= %FFFFFFFF BYTE]
             **** ERROR   65
D435                602   a586 ARRAY [dZ >= 'A' BYTE]
             **** ERROR   65
D435                603   a587 ARRAY [dZ >= 'AB' BYTE]
             **** ERROR   65
D435                604   a588 ARRAY [dZ >= K BYTE]
             **** ERROR   65
D435                605   a589 ARRAY [dZ >= KN BYTE]
             **** ERROR   65
D435                606   a590 ARRAY [dZ >= SIZEOF REC BYTE]
             **** ERROR   65
D435                607   a591 ARRAY [dZ >= xdat BYTE]
             **** ERROR   65
D435                608   a592 ARRAY [dZ >= other BYTE]
             **** ERROR   65
D435                609   a593 ARRAY [dZ >= 33 BYTE]
             **** ERROR   65
D435                610   a594 ARRAY [dZ >= 16 BYTE]
             **** ERROR   65
D435                611   a595 ARRAY [dZ >= 32 BYTE]
             **** ERROR   65
D435                612   a596 ARRAY [dZ >= dA BYTE]
             **** ERROR   65
D435                613   a597 ARRAY [dZ >= dB BYTE]
             **** ERROR   65
D435                614   a598 ARRAY [dZ >= dZ BYTE]
             **** ERROR   65
D435                615   a599 ARRAY [dZ >= SIZEOF dB BYTE]
             **** ERROR   65
D435                616   a600 ARRAY [SIZEOF dB >= 0 BYTE]
D534                617   a601 ARRAY [SIZEOF dB >= 1 BYTE]
D633                618   a602 ARRAY [SIZEOF dB >= 5 BYTE]
D732                619   a603 ARRAY [SIZEOF dB >= -5 BYTE]
D732                620   a604 ARRAY [SIZEOF dB >= %7F BYTE]
D732                621   a605 ARRAY [SIZEOF dB >= %FF BYTE]
D732                622   a606 ARRAY [SIZEOF dB >= %7FFF BYTE]
D732                623   a607 ARRAY [SIZEOF dB >= %FFFF BYTE]
D732                624   a608 ARRAY [SIZEOF dB >= %8000 BYTE]
D732                625   a609 ARRAY [SIZEOF dB >= %12345678 BYTE]
D732                626   a610 ARRAY [SIZEOF dB >= %FFFFFFFF BYTE]
D732                627   a611 ARRAY [SIZEOF dB >= 'A' BYTE]
D732                628   a612 ARRAY [SIZEOF dB >= 'AB' BYTE]
D732                629   a613 ARRAY [SIZEOF dB >= K BYTE]
D732                630   a614 ARRAY [SIZEOF dB >= KN BYTE]
D732                631   a615 ARRAY [SIZEOF dB >= SIZEOF REC BYTE]
D732                632   a616 ARRAY [SIZEOF dB >= xdat BYTE]
             **** ERROR   65
D732                633   a617 ARRAY [SIZEOF dB >= other BYTE]
             **** ERROR   65
D732                634   a618 ARRAY [SIZEOF dB >= 33 BYTE]
D732                635   a619 ARRAY [SIZEOF dB >= 16 BYTE]
D732                636   a620 ARRAY [SIZEOF dB >= 32 BYTE]
D732                637   a621 ARRAY [SIZEOF dB >= dA BYTE]
             **** ERROR   65
D732                638   a622 ARRAY [SIZEOF dB >= dB BYTE]
             **** ERROR   65
D732                639   a623 ARRAY [SIZEOF dB >= dZ BYTE]
             **** ERROR   65
D732                640   a624 ARRAY [SIZEOF dB >= SIZEOF dB BYTE]
0000                641 tproc PROCEDURE
                    642 ENTRY
                    643 back:
0000 2105  00FF     644   ld r5,#SIZEOF a000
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
0064 2105  00FF     669   ld r5,#SIZEOF a025
0068 2105  00FF     670   ld r5,#SIZEOF a026
006C 2105  0000     671   ld r5,#SIZEOF a027
0070 2105  0000     672   ld r5,#SIZEOF a028
0074 2105  0000     673   ld r5,#SIZEOF a029
0078 2105  0000     674   ld r5,#SIZEOF a030
007C 2105  0000     675   ld r5,#SIZEOF a031
0080 2105  0000     676   ld r5,#SIZEOF a032
0084 2105  0000     677   ld r5,#SIZEOF a033
0088 2105  0000     678   ld r5,#SIZEOF a034
008C 2105  0000     679   ld r5,#SIZEOF a035
0090 2105  0000     680   ld r5,#SIZEOF a036
0094 2105  0000     681   ld r5,#SIZEOF a037
0098 2105  0000     682   ld r5,#SIZEOF a038
009C 2105  0000     683   ld r5,#SIZEOF a039
00A0 2105  0000     684   ld r5,#SIZEOF a040
00A4 2105  0000     685   ld r5,#SIZEOF a041
00A8 2105  0000     686   ld r5,#SIZEOF a042
00AC 2105  0000     687   ld r5,#SIZEOF a043
00B0 2105  0000     688   ld r5,#SIZEOF a044
00B4 2105  0000     689   ld r5,#SIZEOF a045
00B8 2105  0000     690   ld r5,#SIZEOF a046
00BC 2105  0000     691   ld r5,#SIZEOF a047
00C0 2105  0000     692   ld r5,#SIZEOF a048
00C4 2105  0000     693   ld r5,#SIZEOF a049
00C8 2105  00FF     694   ld r5,#SIZEOF a050
00CC 2105  00FF     695   ld r5,#SIZEOF a051
00D0 2105  00FF     696   ld r5,#SIZEOF a052
00D4 2105  0000     697   ld r5,#SIZEOF a053
00D8 2105  0000     698   ld r5,#SIZEOF a054
00DC 2105  0000     699   ld r5,#SIZEOF a055
00E0 2105  0000     700   ld r5,#SIZEOF a056
00E4 2105  0000     701   ld r5,#SIZEOF a057
00E8 2105  0000     702   ld r5,#SIZEOF a058
00EC 2105  0000     703   ld r5,#SIZEOF a059
00F0 2105  0000     704   ld r5,#SIZEOF a060
00F4 2105  0000     705   ld r5,#SIZEOF a061
00F8 2105  0000     706   ld r5,#SIZEOF a062
00FC 2105  0000     707   ld r5,#SIZEOF a063
0100 2105  0000     708   ld r5,#SIZEOF a064
0104 2105  0000     709   ld r5,#SIZEOF a065
0108 2105  0000     710   ld r5,#SIZEOF a066
010C 2105  0000     711   ld r5,#SIZEOF a067
0110 2105  0000     712   ld r5,#SIZEOF a068
0114 2105  0000     713   ld r5,#SIZEOF a069
0118 2105  0000     714   ld r5,#SIZEOF a070
011C 2105  0000     715   ld r5,#SIZEOF a071
0120 2105  0000     716   ld r5,#SIZEOF a072
0124 2105  0000     717   ld r5,#SIZEOF a073
0128 2105  0000     718   ld r5,#SIZEOF a074
012C 2105  00FF     719   ld r5,#SIZEOF a075
0130 2105  00FF     720   ld r5,#SIZEOF a076
0134 2105  00FF     721   ld r5,#SIZEOF a077
0138 2105  00FF     722   ld r5,#SIZEOF a078
013C 2105  00FF     723   ld r5,#SIZEOF a079
0140 2105  00FF     724   ld r5,#SIZEOF a080
0144 2105  00FF     725   ld r5,#SIZEOF a081
0148 2105  00FF     726   ld r5,#SIZEOF a082
014C 2105  00FF     727   ld r5,#SIZEOF a083
0150 2105  00FF     728   ld r5,#SIZEOF a084
0154 2105  0000     729   ld r5,#SIZEOF a085
0158 2105  00FF     730   ld r5,#SIZEOF a086
015C 2105  00FF     731   ld r5,#SIZEOF a087
0160 2105  00FF     732   ld r5,#SIZEOF a088
0164 2105  0000     733   ld r5,#SIZEOF a089
0168 2105  00FF     734   ld r5,#SIZEOF a090
016C 2105  0000     735   ld r5,#SIZEOF a091
0170 2105  0000     736   ld r5,#SIZEOF a092
0174 2105  00FF     737   ld r5,#SIZEOF a093
0178 2105  00FF     738   ld r5,#SIZEOF a094
017C 2105  00FF     739   ld r5,#SIZEOF a095
0180 2105  0000     740   ld r5,#SIZEOF a096
0184 2105  0000     741   ld r5,#SIZEOF a097
0188 2105  0000     742   ld r5,#SIZEOF a098
018C 2105  00FF     743   ld r5,#SIZEOF a099
0190 2105  00FF     744   ld r5,#SIZEOF a100
0194 2105  00FF     745   ld r5,#SIZEOF a101
0198 2105  00FF     746   ld r5,#SIZEOF a102
019C 2105  0000     747   ld r5,#SIZEOF a103
01A0 2105  00FF     748   ld r5,#SIZEOF a104
01A4 2105  0000     749   ld r5,#SIZEOF a105
01A8 2105  0000     750   ld r5,#SIZEOF a106
01AC 2105  0000     751   ld r5,#SIZEOF a107
01B0 2105  0000     752   ld r5,#SIZEOF a108
01B4 2105  0000     753   ld r5,#SIZEOF a109
01B8 2105  0000     754   ld r5,#SIZEOF a110
01BC 2105  00FF     755   ld r5,#SIZEOF a111
01C0 2105  0000     756   ld r5,#SIZEOF a112
01C4 2105  00FF     757   ld r5,#SIZEOF a113
01C8 2105  0000     758   ld r5,#SIZEOF a114
01CC 2105  00FF     759   ld r5,#SIZEOF a115
01D0 2105  0000     760   ld r5,#SIZEOF a116
01D4 2105  0000     761   ld r5,#SIZEOF a117
01D8 2105  00FF     762   ld r5,#SIZEOF a118
01DC 2105  00FF     763   ld r5,#SIZEOF a119
01E0 2105  00FF     764   ld r5,#SIZEOF a120
01E4 2105  0000     765   ld r5,#SIZEOF a121
01E8 2105  0000     766   ld r5,#SIZEOF a122
01EC 2105  0000     767   ld r5,#SIZEOF a123
01F0 2105  00FF     768   ld r5,#SIZEOF a124
01F4 2105  00FF     769   ld r5,#SIZEOF a125
01F8 2105  00FF     770   ld r5,#SIZEOF a126
01FC 2105  00FF     771   ld r5,#SIZEOF a127
0200 2105  0000     772   ld r5,#SIZEOF a128
0204 2105  00FF     773   ld r5,#SIZEOF a129
0208 2105  00FF     774   ld r5,#SIZEOF a130
020C 2105  0000     775   ld r5,#SIZEOF a131
0210 2105  0000     776   ld r5,#SIZEOF a132
0214 2105  0000     777   ld r5,#SIZEOF a133
0218 2105  0000     778   ld r5,#SIZEOF a134
021C 2105  0000     779   ld r5,#SIZEOF a135
0220 2105  00FF     780   ld r5,#SIZEOF a136
0224 2105  0000     781   ld r5,#SIZEOF a137
0228 2105  00FF     782   ld r5,#SIZEOF a138
022C 2105  0000     783   ld r5,#SIZEOF a139
0230 2105  00FF     784   ld r5,#SIZEOF a140
0234 2105  0000     785   ld r5,#SIZEOF a141
0238 2105  0000     786   ld r5,#SIZEOF a142
023C 2105  00FF     787   ld r5,#SIZEOF a143
0240 2105  00FF     788   ld r5,#SIZEOF a144
0244 2105  00FF     789   ld r5,#SIZEOF a145
0248 2105  0000     790   ld r5,#SIZEOF a146
024C 2105  0000     791   ld r5,#SIZEOF a147
0250 2105  0000     792   ld r5,#SIZEOF a148
0254 2105  00FF     793   ld r5,#SIZEOF a149
0258 2105  00FF     794   ld r5,#SIZEOF a150
025C 2105  00FF     795   ld r5,#SIZEOF a151
0260 2105  00FF     796   ld r5,#SIZEOF a152
0264 2105  0000     797   ld r5,#SIZEOF a153
0268 2105  00FF     798   ld r5,#SIZEOF a154
026C 2105  00FF     799   ld r5,#SIZEOF a155
0270 2105  00FF     800   ld r5,#SIZEOF a156
0274 2105  0000     801   ld r5,#SIZEOF a157
0278 2105  0000     802   ld r5,#SIZEOF a158
027C 2105  0000     803   ld r5,#SIZEOF a159
0280 2105  0000     804   ld r5,#SIZEOF a160
0284 2105  00FF     805   ld r5,#SIZEOF a161
0288 2105  00FF     806   ld r5,#SIZEOF a162
028C 2105  00FF     807   ld r5,#SIZEOF a163
0290 2105  0000     808   ld r5,#SIZEOF a164
0294 2105  00FF     809   ld r5,#SIZEOF a165
0298 2105  0000     810   ld r5,#SIZEOF a166
029C 2105  0000     811   ld r5,#SIZEOF a167
02A0 2105  00FF     812   ld r5,#SIZEOF a168
02A4 2105  00FF     813   ld r5,#SIZEOF a169
02A8 2105  00FF     814   ld r5,#SIZEOF a170
02AC 2105  0000     815   ld r5,#SIZEOF a171
02B0 2105  0000     816   ld r5,#SIZEOF a172
02B4 2105  0000     817   ld r5,#SIZEOF a173
02B8 2105  00FF     818   ld r5,#SIZEOF a174
02BC 2105  00FF     819   ld r5,#SIZEOF a175
02C0 2105  00FF     820   ld r5,#SIZEOF a176
02C4 2105  00FF     821   ld r5,#SIZEOF a177
02C8 2105  0000     822   ld r5,#SIZEOF a178
02CC 2105  00FF     823   ld r5,#SIZEOF a179
02D0 2105  00FF     824   ld r5,#SIZEOF a180
02D4 2105  00FF     825   ld r5,#SIZEOF a181
02D8 2105  00FF     826   ld r5,#SIZEOF a182
02DC 2105  00FF     827   ld r5,#SIZEOF a183
02E0 2105  0000     828   ld r5,#SIZEOF a184
02E4 2105  0000     829   ld r5,#SIZEOF a185
02E8 2105  00FF     830   ld r5,#SIZEOF a186
02EC 2105  00FF     831   ld r5,#SIZEOF a187
02F0 2105  00FF     832   ld r5,#SIZEOF a188
02F4 2105  0000     833   ld r5,#SIZEOF a189
02F8 2105  00FF     834   ld r5,#SIZEOF a190
02FC 2105  0000     835   ld r5,#SIZEOF a191
0300 2105  0000     836   ld r5,#SIZEOF a192
0304 2105  00FF     837   ld r5,#SIZEOF a193
0308 2105  00FF     838   ld r5,#SIZEOF a194
030C 2105  00FF     839   ld r5,#SIZEOF a195
0310 2105  0000     840   ld r5,#SIZEOF a196
0314 2105  0000     841   ld r5,#SIZEOF a197
0318 2105  0000     842   ld r5,#SIZEOF a198
031C 2105  00FF     843   ld r5,#SIZEOF a199
0320 2105  00FF     844   ld r5,#SIZEOF a200
0324 2105  00FF     845   ld r5,#SIZEOF a201
0328 2105  00FF     846   ld r5,#SIZEOF a202
032C 2105  0000     847   ld r5,#SIZEOF a203
0330 2105  00FF     848   ld r5,#SIZEOF a204
0334 2105  00FF     849   ld r5,#SIZEOF a205
0338 2105  00FF     850   ld r5,#SIZEOF a206
033C 2105  0000     851   ld r5,#SIZEOF a207
0340 2105  00FF     852   ld r5,#SIZEOF a208
0344 2105  0000     853   ld r5,#SIZEOF a209
0348 2105  0000     854   ld r5,#SIZEOF a210
034C 2105  00FF     855   ld r5,#SIZEOF a211
0350 2105  00FF     856   ld r5,#SIZEOF a212
0354 2105  00FF     857   ld r5,#SIZEOF a213
0358 2105  0000     858   ld r5,#SIZEOF a214
035C 2105  00FF     859   ld r5,#SIZEOF a215
0360 2105  0000     860   ld r5,#SIZEOF a216
0364 2105  0000     861   ld r5,#SIZEOF a217
0368 2105  00FF     862   ld r5,#SIZEOF a218
036C 2105  00FF     863   ld r5,#SIZEOF a219
0370 2105  00FF     864   ld r5,#SIZEOF a220
0374 2105  0000     865   ld r5,#SIZEOF a221
0378 2105  0000     866   ld r5,#SIZEOF a222
037C 2105  0000     867   ld r5,#SIZEOF a223
0380 2105  00FF     868   ld r5,#SIZEOF a224
0384 2105  00FF     869   ld r5,#SIZEOF a225
0388 2105  00FF     870   ld r5,#SIZEOF a226
038C 2105  00FF     871   ld r5,#SIZEOF a227
0390 2105  0000     872   ld r5,#SIZEOF a228
0394 2105  00FF     873   ld r5,#SIZEOF a229
0398 2105  00FF     874   ld r5,#SIZEOF a230
039C 2105  00FF     875   ld r5,#SIZEOF a231
03A0 2105  00FF     876   ld r5,#SIZEOF a232
03A4 2105  00FF     877   ld r5,#SIZEOF a233
03A8 2105  00FF     878   ld r5,#SIZEOF a234
03AC 2105  0000     879   ld r5,#SIZEOF a235
03B0 2105  00FF     880   ld r5,#SIZEOF a236
03B4 2105  00FF     881   ld r5,#SIZEOF a237
03B8 2105  00FF     882   ld r5,#SIZEOF a238
03BC 2105  0000     883   ld r5,#SIZEOF a239
03C0 2105  00FF     884   ld r5,#SIZEOF a240
03C4 2105  0000     885   ld r5,#SIZEOF a241
03C8 2105  0000     886   ld r5,#SIZEOF a242
03CC 2105  00FF     887   ld r5,#SIZEOF a243
03D0 2105  00FF     888   ld r5,#SIZEOF a244
03D4 2105  00FF     889   ld r5,#SIZEOF a245
03D8 2105  0000     890   ld r5,#SIZEOF a246
03DC 2105  0000     891   ld r5,#SIZEOF a247
03E0 2105  0000     892   ld r5,#SIZEOF a248
03E4 2105  00FF     893   ld r5,#SIZEOF a249
03E8 2105  00FF     894   ld r5,#SIZEOF a250
03EC 2105  00FF     895   ld r5,#SIZEOF a251
03F0 2105  00FF     896   ld r5,#SIZEOF a252
03F4 2105  00FF     897   ld r5,#SIZEOF a253
03F8 2105  00FF     898   ld r5,#SIZEOF a254
03FC 2105  00FF     899   ld r5,#SIZEOF a255
0400 2105  00FF     900   ld r5,#SIZEOF a256
0404 2105  00FF     901   ld r5,#SIZEOF a257
0408 2105  00FF     902   ld r5,#SIZEOF a258
040C 2105  00FF     903   ld r5,#SIZEOF a259
0410 2105  00FF     904   ld r5,#SIZEOF a260
0414 2105  00FF     905   ld r5,#SIZEOF a261
0418 2105  00FF     906   ld r5,#SIZEOF a262
041C 2105  00FF     907   ld r5,#SIZEOF a263
0420 2105  00FF     908   ld r5,#SIZEOF a264
0424 2105  00FF     909   ld r5,#SIZEOF a265
0428 2105  0000     910   ld r5,#SIZEOF a266
042C 2105  0000     911   ld r5,#SIZEOF a267
0430 2105  00FF     912   ld r5,#SIZEOF a268
0434 2105  00FF     913   ld r5,#SIZEOF a269
0438 2105  00FF     914   ld r5,#SIZEOF a270
043C 2105  0000     915   ld r5,#SIZEOF a271
0440 2105  0000     916   ld r5,#SIZEOF a272
0444 2105  0000     917   ld r5,#SIZEOF a273
0448 2105  00FF     918   ld r5,#SIZEOF a274
044C 2105  00FF     919   ld r5,#SIZEOF a275
0450 2105  00FF     920   ld r5,#SIZEOF a276
0454 2105  00FF     921   ld r5,#SIZEOF a277
0458 2105  0000     922   ld r5,#SIZEOF a278
045C 2105  0000     923   ld r5,#SIZEOF a279
0460 2105  0000     924   ld r5,#SIZEOF a280
0464 2105  0000     925   ld r5,#SIZEOF a281
0468 2105  0000     926   ld r5,#SIZEOF a282
046C 2105  0000     927   ld r5,#SIZEOF a283
0470 2105  0000     928   ld r5,#SIZEOF a284
0474 2105  0000     929   ld r5,#SIZEOF a285
0478 2105  00FF     930   ld r5,#SIZEOF a286
047C 2105  0000     931   ld r5,#SIZEOF a287
0480 2105  00FF     932   ld r5,#SIZEOF a288
0484 2105  0000     933   ld r5,#SIZEOF a289
0488 2105  00FF     934   ld r5,#SIZEOF a290
048C 2105  0000     935   ld r5,#SIZEOF a291
0490 2105  0000     936   ld r5,#SIZEOF a292
0494 2105  00FF     937   ld r5,#SIZEOF a293
0498 2105  00FF     938   ld r5,#SIZEOF a294
049C 2105  00FF     939   ld r5,#SIZEOF a295
04A0 2105  0000     940   ld r5,#SIZEOF a296
04A4 2105  0000     941   ld r5,#SIZEOF a297
04A8 2105  0000     942   ld r5,#SIZEOF a298
04AC 2105  00FF     943   ld r5,#SIZEOF a299
04B0 2105  00FF     944   ld r5,#SIZEOF a300
04B4 2105  00FF     945   ld r5,#SIZEOF a301
04B8 2105  00FF     946   ld r5,#SIZEOF a302
04BC 2105  0000     947   ld r5,#SIZEOF a303
04C0 2105  00FF     948   ld r5,#SIZEOF a304
04C4 2105  00FF     949   ld r5,#SIZEOF a305
04C8 2105  0000     950   ld r5,#SIZEOF a306
04CC 2105  0000     951   ld r5,#SIZEOF a307
04D0 2105  0000     952   ld r5,#SIZEOF a308
04D4 2105  0000     953   ld r5,#SIZEOF a309
04D8 2105  0000     954   ld r5,#SIZEOF a310
04DC 2105  00FF     955   ld r5,#SIZEOF a311
04E0 2105  00FF     956   ld r5,#SIZEOF a312
04E4 2105  00FF     957   ld r5,#SIZEOF a313
04E8 2105  0000     958   ld r5,#SIZEOF a314
04EC 2105  00FF     959   ld r5,#SIZEOF a315
04F0 2105  0000     960   ld r5,#SIZEOF a316
04F4 2105  0000     961   ld r5,#SIZEOF a317
04F8 2105  00FF     962   ld r5,#SIZEOF a318
04FC 2105  00FF     963   ld r5,#SIZEOF a319
0500 2105  00FF     964   ld r5,#SIZEOF a320
0504 2105  0000     965   ld r5,#SIZEOF a321
0508 2105  0000     966   ld r5,#SIZEOF a322
050C 2105  0000     967   ld r5,#SIZEOF a323
0510 2105  00FF     968   ld r5,#SIZEOF a324
0514 2105  00FF     969   ld r5,#SIZEOF a325
0518 2105  00FF     970   ld r5,#SIZEOF a326
051C 2105  00FF     971   ld r5,#SIZEOF a327
0520 2105  0000     972   ld r5,#SIZEOF a328
0524 2105  0000     973   ld r5,#SIZEOF a329
0528 2105  0000     974   ld r5,#SIZEOF a330
052C 2105  0000     975   ld r5,#SIZEOF a331
0530 2105  0000     976   ld r5,#SIZEOF a332
0534 2105  0000     977   ld r5,#SIZEOF a333
0538 2105  0000     978   ld r5,#SIZEOF a334
053C 2105  0000     979   ld r5,#SIZEOF a335
0540 2105  0000     980   ld r5,#SIZEOF a336
0544 2105  0000     981   ld r5,#SIZEOF a337
0548 2105  00FF     982   ld r5,#SIZEOF a338
054C 2105  0000     983   ld r5,#SIZEOF a339
0550 2105  0000     984   ld r5,#SIZEOF a340
0554 2105  0000     985   ld r5,#SIZEOF a341
0558 2105  0000     986   ld r5,#SIZEOF a342
055C 2105  0000     987   ld r5,#SIZEOF a343
0560 2105  0000     988   ld r5,#SIZEOF a344
0564 2105  0000     989   ld r5,#SIZEOF a345
0568 2105  0000     990   ld r5,#SIZEOF a346
056C 2105  0000     991   ld r5,#SIZEOF a347
0570 2105  0000     992   ld r5,#SIZEOF a348
0574 2105  00FF     993   ld r5,#SIZEOF a349
0578 2105  00FF     994   ld r5,#SIZEOF a350
057C 2105  00FF     995   ld r5,#SIZEOF a351
0580 2105  00FF     996   ld r5,#SIZEOF a352
0584 2105  00FF     997   ld r5,#SIZEOF a353
0588 2105  00FF     998   ld r5,#SIZEOF a354
058C 2105  00FF     999   ld r5,#SIZEOF a355
0590 2105  00FF    1000   ld r5,#SIZEOF a356
0594 2105  00FF    1001   ld r5,#SIZEOF a357
0598 2105  00FF    1002   ld r5,#SIZEOF a358
059C 2105  00FF    1003   ld r5,#SIZEOF a359
05A0 2105  0000    1004   ld r5,#SIZEOF a360
05A4 2105  00FF    1005   ld r5,#SIZEOF a361
05A8 2105  00FF    1006   ld r5,#SIZEOF a362
05AC 2105  00FF    1007   ld r5,#SIZEOF a363
05B0 2105  00FF    1008   ld r5,#SIZEOF a364
05B4 2105  00FF    1009   ld r5,#SIZEOF a365
05B8 2105  0000    1010   ld r5,#SIZEOF a366
05BC 2105  0000    1011   ld r5,#SIZEOF a367
05C0 2105  00FF    1012   ld r5,#SIZEOF a368
05C4 2105  00FF    1013   ld r5,#SIZEOF a369
05C8 2105  00FF    1014   ld r5,#SIZEOF a370
05CC 2105  0000    1015   ld r5,#SIZEOF a371
05D0 2105  0000    1016   ld r5,#SIZEOF a372
05D4 2105  0000    1017   ld r5,#SIZEOF a373
05D8 2105  00FF    1018   ld r5,#SIZEOF a374
05DC 2105  00FF    1019   ld r5,#SIZEOF a375
05E0 2105  00FF    1020   ld r5,#SIZEOF a376
05E4 2105  00FF    1021   ld r5,#SIZEOF a377
05E8 2105  0000    1022   ld r5,#SIZEOF a378
05EC 2105  0000    1023   ld r5,#SIZEOF a379
05F0 2105  0000    1024   ld r5,#SIZEOF a380
05F4 2105  0000    1025   ld r5,#SIZEOF a381
05F8 2105  0000    1026   ld r5,#SIZEOF a382
05FC 2105  0000    1027   ld r5,#SIZEOF a383
0600 2105  0000    1028   ld r5,#SIZEOF a384
0604 2105  0000    1029   ld r5,#SIZEOF a385
0608 2105  0000    1030   ld r5,#SIZEOF a386
060C 2105  0000    1031   ld r5,#SIZEOF a387
0610 2105  00FF    1032   ld r5,#SIZEOF a388
0614 2105  0000    1033   ld r5,#SIZEOF a389
0618 2105  00FF    1034   ld r5,#SIZEOF a390
061C 2105  0000    1035   ld r5,#SIZEOF a391
0620 2105  0000    1036   ld r5,#SIZEOF a392
0624 2105  0000    1037   ld r5,#SIZEOF a393
0628 2105  0000    1038   ld r5,#SIZEOF a394
062C 2105  0000    1039   ld r5,#SIZEOF a395
0630 2105  0000    1040   ld r5,#SIZEOF a396
0634 2105  0000    1041   ld r5,#SIZEOF a397
0638 2105  0000    1042   ld r5,#SIZEOF a398
063C 2105  00FF    1043   ld r5,#SIZEOF a399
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
0680 2105  00FF    1060   ld r5,#SIZEOF a416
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
06E8 2105  00FF    1086   ld r5,#SIZEOF a442
06EC 2105  0000    1087   ld r5,#SIZEOF a443
06F0 2105  0000    1088   ld r5,#SIZEOF a444
06F4 2105  0000    1089   ld r5,#SIZEOF a445
06F8 2105  0000    1090   ld r5,#SIZEOF a446
06FC 2105  0000    1091   ld r5,#SIZEOF a447
0700 2105  0000    1092   ld r5,#SIZEOF a448
0704 2105  0000    1093   ld r5,#SIZEOF a449
0708 2105  00FF    1094   ld r5,#SIZEOF a450
070C 2105  00FF    1095   ld r5,#SIZEOF a451
0710 2105  00FF    1096   ld r5,#SIZEOF a452
0714 2105  0000    1097   ld r5,#SIZEOF a453
0718 2105  0000    1098   ld r5,#SIZEOF a454
071C 2105  0000    1099   ld r5,#SIZEOF a455
0720 2105  0000    1100   ld r5,#SIZEOF a456
0724 2105  0000    1101   ld r5,#SIZEOF a457
0728 2105  0000    1102   ld r5,#SIZEOF a458
072C 2105  0000    1103   ld r5,#SIZEOF a459
0730 2105  0000    1104   ld r5,#SIZEOF a460
0734 2105  0000    1105   ld r5,#SIZEOF a461
0738 2105  0000    1106   ld r5,#SIZEOF a462
073C 2105  00FF    1107   ld r5,#SIZEOF a463
0740 2105  0000    1108   ld r5,#SIZEOF a464
0744 2105  00FF    1109   ld r5,#SIZEOF a465
0748 2105  0000    1110   ld r5,#SIZEOF a466
074C 2105  0000    1111   ld r5,#SIZEOF a467
0750 2105  00FF    1112   ld r5,#SIZEOF a468
0754 2105  00FF    1113   ld r5,#SIZEOF a469
0758 2105  00FF    1114   ld r5,#SIZEOF a470
075C 2105  0000    1115   ld r5,#SIZEOF a471
0760 2105  0000    1116   ld r5,#SIZEOF a472
0764 2105  0000    1117   ld r5,#SIZEOF a473
0768 2105  00FF    1118   ld r5,#SIZEOF a474
076C 2105  00FF    1119   ld r5,#SIZEOF a475
0770 2105  00FF    1120   ld r5,#SIZEOF a476
0774 2105  00FF    1121   ld r5,#SIZEOF a477
0778 2105  0000    1122   ld r5,#SIZEOF a478
077C 2105  0000    1123   ld r5,#SIZEOF a479
0780 2105  0000    1124   ld r5,#SIZEOF a480
0784 2105  0000    1125   ld r5,#SIZEOF a481
0788 2105  0000    1126   ld r5,#SIZEOF a482
078C 2105  0000    1127   ld r5,#SIZEOF a483
0790 2105  0000    1128   ld r5,#SIZEOF a484
0794 2105  0000    1129   ld r5,#SIZEOF a485
0798 2105  0000    1130   ld r5,#SIZEOF a486
079C 2105  0000    1131   ld r5,#SIZEOF a487
07A0 2105  00FF    1132   ld r5,#SIZEOF a488
07A4 2105  0000    1133   ld r5,#SIZEOF a489
07A8 2105  00FF    1134   ld r5,#SIZEOF a490
07AC 2105  0000    1135   ld r5,#SIZEOF a491
07B0 2105  0000    1136   ld r5,#SIZEOF a492
07B4 2105  0000    1137   ld r5,#SIZEOF a493
07B8 2105  00FF    1138   ld r5,#SIZEOF a494
07BC 2105  0000    1139   ld r5,#SIZEOF a495
07C0 2105  0000    1140   ld r5,#SIZEOF a496
07C4 2105  0000    1141   ld r5,#SIZEOF a497
07C8 2105  0000    1142   ld r5,#SIZEOF a498
07CC 2105  00FF    1143   ld r5,#SIZEOF a499
07D0 2105  00FF    1144   ld r5,#SIZEOF a500
07D4 2105  00FF    1145   ld r5,#SIZEOF a501
07D8 2105  00FF    1146   ld r5,#SIZEOF a502
07DC 2105  0000    1147   ld r5,#SIZEOF a503
07E0 2105  0000    1148   ld r5,#SIZEOF a504
07E4 2105  0000    1149   ld r5,#SIZEOF a505
07E8 2105  0000    1150   ld r5,#SIZEOF a506
07EC 2105  0000    1151   ld r5,#SIZEOF a507
07F0 2105  0000    1152   ld r5,#SIZEOF a508
07F4 2105  0000    1153   ld r5,#SIZEOF a509
07F8 2105  0000    1154   ld r5,#SIZEOF a510
07FC 2105  0000    1155   ld r5,#SIZEOF a511
0800 2105  0000    1156   ld r5,#SIZEOF a512
0804 2105  00FF    1157   ld r5,#SIZEOF a513
0808 2105  0000    1158   ld r5,#SIZEOF a514
080C 2105  00FF    1159   ld r5,#SIZEOF a515
0810 2105  0000    1160   ld r5,#SIZEOF a516
0814 2105  0000    1161   ld r5,#SIZEOF a517
0818 2105  0000    1162   ld r5,#SIZEOF a518
081C 2105  00FF    1163   ld r5,#SIZEOF a519
0820 2105  00FF    1164   ld r5,#SIZEOF a520
0824 2105  0000    1165   ld r5,#SIZEOF a521
0828 2105  0000    1166   ld r5,#SIZEOF a522
082C 2105  0000    1167   ld r5,#SIZEOF a523
0830 2105  00FF    1168   ld r5,#SIZEOF a524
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
0878 2105  00FF    1186   ld r5,#SIZEOF a542
087C 2105  0000    1187   ld r5,#SIZEOF a543
0880 2105  0000    1188   ld r5,#SIZEOF a544
0884 2105  0000    1189   ld r5,#SIZEOF a545
0888 2105  00FF    1190   ld r5,#SIZEOF a546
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
08DC 2105  00FF    1211   ld r5,#SIZEOF a567
08E0 2105  0000    1212   ld r5,#SIZEOF a568
08E4 2105  0000    1213   ld r5,#SIZEOF a569
08E8 2105  0000    1214   ld r5,#SIZEOF a570
08EC 2105  00FF    1215   ld r5,#SIZEOF a571
08F0 2105  00FF    1216   ld r5,#SIZEOF a572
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
0960 2105  00FF    1244   ld r5,#SIZEOF a600
0964 2105  00FF    1245   ld r5,#SIZEOF a601
0968 2105  00FF    1246   ld r5,#SIZEOF a602
096C 2105  0000    1247   ld r5,#SIZEOF a603
0970 2105  0000    1248   ld r5,#SIZEOF a604
0974 2105  0000    1249   ld r5,#SIZEOF a605
0978 2105  0000    1250   ld r5,#SIZEOF a606
097C 2105  0000    1251   ld r5,#SIZEOF a607
0980 2105  0000    1252   ld r5,#SIZEOF a608
0984 2105  0000    1253   ld r5,#SIZEOF a609
0988 2105  0000    1254   ld r5,#SIZEOF a610
098C 2105  0000    1255   ld r5,#SIZEOF a611
0990 2105  0000    1256   ld r5,#SIZEOF a612
0994 2105  0000    1257   ld r5,#SIZEOF a613
0998 2105  0000    1258   ld r5,#SIZEOF a614
099C 2105  0000    1259   ld r5,#SIZEOF a615
09A0 2105  0000    1260   ld r5,#SIZEOF a616
09A4 2105  0000    1261   ld r5,#SIZEOF a617
09A8 2105  0000    1262   ld r5,#SIZEOF a618
09AC 2105  0000    1263   ld r5,#SIZEOF a619
09B0 2105  0000    1264   ld r5,#SIZEOF a620
09B4 2105  0000    1265   ld r5,#SIZEOF a621
09B8 2105  0000    1266   ld r5,#SIZEOF a622
09BC 2105  0000    1267   ld r5,#SIZEOF a623
09C0 2105  00FF    1268   ld r5,#SIZEOF a624
                   1269 fwd:
09C4 9E08          1270   ret
09C6               1271 END tproc
                   1272 GLOBAL
D832               1273   dZ WORD
                   1274 END t

 215 errors
Assembly complete
