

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
000A                 16   a000 ARRAY [0 LOR 0 BYTE]
000A                 17   a001 ARRAY [0 LOR 1 BYTE]
000B                 18   a002 ARRAY [0 LOR 5 BYTE]
0010                 19   a003 ARRAY [0 LOR -5 BYTE]
000B                 20   a004 ARRAY [0 LOR %7F BYTE]
008A                 21   a005 ARRAY [0 LOR %FF BYTE]
0189                 22   a006 ARRAY [0 LOR %7FFF BYTE]
8188                 23   a007 ARRAY [0 LOR %FFFF BYTE]
8187                 24   a008 ARRAY [0 LOR %8000 BYTE]
0187                 25   a009 ARRAY [0 LOR %12345678 BYTE]
57FF                 26   a010 ARRAY [0 LOR %FFFFFFFF BYTE]
57FE                 27   a011 ARRAY [0 LOR 'A' BYTE]
583F                 28   a012 ARRAY [0 LOR 'AB' BYTE]
9981                 29   a013 ARRAY [0 LOR K BYTE]
9988                 30   a014 ARRAY [0 LOR KN BYTE]
9985                 31   a015 ARRAY [0 LOR SIZEOF REC BYTE]
998D                 32   a016 ARRAY [0 LOR xdat BYTE]
             **** ERROR   65
998D                 33   a017 ARRAY [0 LOR other BYTE]
             **** ERROR   65
998D                 34   a018 ARRAY [0 LOR 33 BYTE]
99AE                 35   a019 ARRAY [0 LOR 16 BYTE]
99BE                 36   a020 ARRAY [0 LOR 32 BYTE]
99DE                 37   a021 ARRAY [0 LOR dA BYTE]
             **** ERROR   65
99DE                 38   a022 ARRAY [0 LOR dB BYTE]
             **** ERROR   65
99DE                 39   a023 ARRAY [0 LOR dZ BYTE]
             **** ERROR   65
99DE                 40   a024 ARRAY [0 LOR SIZEOF dB BYTE]
99E4                 41   a025 ARRAY [1 LOR 0 BYTE]
99E5                 42   a026 ARRAY [1 LOR 1 BYTE]
99E6                 43   a027 ARRAY [1 LOR 5 BYTE]
99EB                 44   a028 ARRAY [1 LOR -5 BYTE]
99E6                 45   a029 ARRAY [1 LOR %7F BYTE]
9A65                 46   a030 ARRAY [1 LOR %FF BYTE]
9B64                 47   a031 ARRAY [1 LOR %7FFF BYTE]
1B63                 48   a032 ARRAY [1 LOR %FFFF BYTE]
1B62                 49   a033 ARRAY [1 LOR %8000 BYTE]
9B63                 50   a034 ARRAY [1 LOR %12345678 BYTE]
F1DC                 51   a035 ARRAY [1 LOR %FFFFFFFF BYTE]
F1DB                 52   a036 ARRAY [1 LOR 'A' BYTE]
F21C                 53   a037 ARRAY [1 LOR 'AB' BYTE]
335F                 54   a038 ARRAY [1 LOR K BYTE]
3366                 55   a039 ARRAY [1 LOR KN BYTE]
3363                 56   a040 ARRAY [1 LOR SIZEOF REC BYTE]
336C                 57   a041 ARRAY [1 LOR xdat BYTE]
             **** ERROR   65
336C                 58   a042 ARRAY [1 LOR other BYTE]
             **** ERROR   65
336C                 59   a043 ARRAY [1 LOR 33 BYTE]
338D                 60   a044 ARRAY [1 LOR 16 BYTE]
339E                 61   a045 ARRAY [1 LOR 32 BYTE]
33BF                 62   a046 ARRAY [1 LOR dA BYTE]
             **** ERROR   65
33BF                 63   a047 ARRAY [1 LOR dB BYTE]
             **** ERROR   65
33BF                 64   a048 ARRAY [1 LOR dZ BYTE]
             **** ERROR   65
33BF                 65   a049 ARRAY [1 LOR SIZEOF dB BYTE]
33C6                 66   a050 ARRAY [5 LOR 0 BYTE]
33CB                 67   a051 ARRAY [5 LOR 1 BYTE]
33D0                 68   a052 ARRAY [5 LOR 5 BYTE]
33D5                 69   a053 ARRAY [5 LOR -5 BYTE]
33D4                 70   a054 ARRAY [5 LOR %7F BYTE]
3453                 71   a055 ARRAY [5 LOR %FF BYTE]
3552                 72   a056 ARRAY [5 LOR %7FFF BYTE]
B551                 73   a057 ARRAY [5 LOR %FFFF BYTE]
B550                 74   a058 ARRAY [5 LOR %8000 BYTE]
3555                 75   a059 ARRAY [5 LOR %12345678 BYTE]
8BD2                 76   a060 ARRAY [5 LOR %FFFFFFFF BYTE]
8BD1                 77   a061 ARRAY [5 LOR 'A' BYTE]
8C16                 78   a062 ARRAY [5 LOR 'AB' BYTE]
CD5D                 79   a063 ARRAY [5 LOR K BYTE]
CD64                 80   a064 ARRAY [5 LOR KN BYTE]
CD61                 81   a065 ARRAY [5 LOR SIZEOF REC BYTE]
CD6E                 82   a066 ARRAY [5 LOR xdat BYTE]
             **** ERROR   65
CD6E                 83   a067 ARRAY [5 LOR other BYTE]
             **** ERROR   65
CD6E                 84   a068 ARRAY [5 LOR 33 BYTE]
CD93                 85   a069 ARRAY [5 LOR 16 BYTE]
CDA8                 86   a070 ARRAY [5 LOR 32 BYTE]
CDCD                 87   a071 ARRAY [5 LOR dA BYTE]
             **** ERROR   65
CDCD                 88   a072 ARRAY [5 LOR dB BYTE]
             **** ERROR   65
CDCD                 89   a073 ARRAY [5 LOR dZ BYTE]
             **** ERROR   65
CDCD                 90   a074 ARRAY [5 LOR SIZEOF dB BYTE]
CDD4                 91   a075 ARRAY [-5 LOR 0 BYTE]
CDCF                 92   a076 ARRAY [-5 LOR 1 BYTE]
CDCA                 93   a077 ARRAY [-5 LOR 5 BYTE]
CDC9                 94   a078 ARRAY [-5 LOR -5 BYTE]
CDC4                 95   a079 ARRAY [-5 LOR %7F BYTE]
CDC3                 96   a080 ARRAY [-5 LOR %FF BYTE]
CDC2                 97   a081 ARRAY [-5 LOR %7FFF BYTE]
CDC1                 98   a082 ARRAY [-5 LOR %FFFF BYTE]
CDC0                 99   a083 ARRAY [-5 LOR %8000 BYTE]
CDBB                100   a084 ARRAY [-5 LOR %12345678 BYTE]
CDB6                101   a085 ARRAY [-5 LOR %FFFFFFFF BYTE]
CDB5                102   a086 ARRAY [-5 LOR 'A' BYTE]
CDB0                103   a087 ARRAY [-5 LOR 'AB' BYTE]
CDAB                104   a088 ARRAY [-5 LOR K BYTE]
CDAA                105   a089 ARRAY [-5 LOR KN BYTE]
CDA9                106   a090 ARRAY [-5 LOR SIZEOF REC BYTE]
CDA4                107   a091 ARRAY [-5 LOR xdat BYTE]
             **** ERROR   65
CDA4                108   a092 ARRAY [-5 LOR other BYTE]
             **** ERROR   65
CDA4                109   a093 ARRAY [-5 LOR 33 BYTE]
CD9F                110   a094 ARRAY [-5 LOR 16 BYTE]
CD9A                111   a095 ARRAY [-5 LOR 32 BYTE]
CD95                112   a096 ARRAY [-5 LOR dA BYTE]
             **** ERROR   65
CD95                113   a097 ARRAY [-5 LOR dB BYTE]
             **** ERROR   65
CD95                114   a098 ARRAY [-5 LOR dZ BYTE]
             **** ERROR   65
CD95                115   a099 ARRAY [-5 LOR SIZEOF dB BYTE]
CD94                116   a100 ARRAY [%7F LOR 0 BYTE]
CE13                117   a101 ARRAY [%7F LOR 1 BYTE]
CE92                118   a102 ARRAY [%7F LOR 5 BYTE]
CF11                119   a103 ARRAY [%7F LOR -5 BYTE]
CF10                120   a104 ARRAY [%7F LOR %7F BYTE]
CF8F                121   a105 ARRAY [%7F LOR %FF BYTE]
D08E                122   a106 ARRAY [%7F LOR %7FFF BYTE]
508D                123   a107 ARRAY [%7F LOR %FFFF BYTE]
508C                124   a108 ARRAY [%7F LOR %8000 BYTE]
D10B                125   a109 ARRAY [%7F LOR %12345678 BYTE]
278A                126   a110 ARRAY [%7F LOR %FFFFFFFF BYTE]
2789                127   a111 ARRAY [%7F LOR 'A' BYTE]
2808                128   a112 ARRAY [%7F LOR 'AB' BYTE]
6987                129   a113 ARRAY [%7F LOR K BYTE]
6A06                130   a114 ARRAY [%7F LOR KN BYTE]
6A05                131   a115 ARRAY [%7F LOR SIZEOF REC BYTE]
6A84                132   a116 ARRAY [%7F LOR xdat BYTE]
             **** ERROR   65
6A84                133   a117 ARRAY [%7F LOR other BYTE]
             **** ERROR   65
6A84                134   a118 ARRAY [%7F LOR 33 BYTE]
6B03                135   a119 ARRAY [%7F LOR 16 BYTE]
6B82                136   a120 ARRAY [%7F LOR 32 BYTE]
6C01                137   a121 ARRAY [%7F LOR dA BYTE]
             **** ERROR   65
6C01                138   a122 ARRAY [%7F LOR dB BYTE]
             **** ERROR   65
6C01                139   a123 ARRAY [%7F LOR dZ BYTE]
             **** ERROR   65
6C01                140   a124 ARRAY [%7F LOR SIZEOF dB BYTE]
6C80                141   a125 ARRAY [%FF LOR 0 BYTE]
6D7F                142   a126 ARRAY [%FF LOR 1 BYTE]
6E7E                143   a127 ARRAY [%FF LOR 5 BYTE]
6F7D                144   a128 ARRAY [%FF LOR -5 BYTE]
6F7C                145   a129 ARRAY [%FF LOR %7F BYTE]
707B                146   a130 ARRAY [%FF LOR %FF BYTE]
717A                147   a131 ARRAY [%FF LOR %7FFF BYTE]
F179                148   a132 ARRAY [%FF LOR %FFFF BYTE]
F178                149   a133 ARRAY [%FF LOR %8000 BYTE]
7277                150   a134 ARRAY [%FF LOR %12345678 BYTE]
C976                151   a135 ARRAY [%FF LOR %FFFFFFFF BYTE]
C975                152   a136 ARRAY [%FF LOR 'A' BYTE]
CA74                153   a137 ARRAY [%FF LOR 'AB' BYTE]
0C73                154   a138 ARRAY [%FF LOR K BYTE]
0D72                155   a139 ARRAY [%FF LOR KN BYTE]
0D71                156   a140 ARRAY [%FF LOR SIZEOF REC BYTE]
0E70                157   a141 ARRAY [%FF LOR xdat BYTE]
             **** ERROR   65
0E70                158   a142 ARRAY [%FF LOR other BYTE]
             **** ERROR   65
0E70                159   a143 ARRAY [%FF LOR 33 BYTE]
0F6F                160   a144 ARRAY [%FF LOR 16 BYTE]
106E                161   a145 ARRAY [%FF LOR 32 BYTE]
116D                162   a146 ARRAY [%FF LOR dA BYTE]
             **** ERROR   65
116D                163   a147 ARRAY [%FF LOR dB BYTE]
             **** ERROR   65
116D                164   a148 ARRAY [%FF LOR dZ BYTE]
             **** ERROR   65
116D                165   a149 ARRAY [%FF LOR SIZEOF dB BYTE]
126C                166   a150 ARRAY [%7FFF LOR 0 BYTE]
926B                167   a151 ARRAY [%7FFF LOR 1 BYTE]
126A                168   a152 ARRAY [%7FFF LOR 5 BYTE]
9269                169   a153 ARRAY [%7FFF LOR -5 BYTE]
9268                170   a154 ARRAY [%7FFF LOR %7F BYTE]
1267                171   a155 ARRAY [%7FFF LOR %FF BYTE]
9266                172   a156 ARRAY [%7FFF LOR %7FFF BYTE]
1265                173   a157 ARRAY [%7FFF LOR %FFFF BYTE]
1264                174   a158 ARRAY [%7FFF LOR %8000 BYTE]
1263                175   a159 ARRAY [%7FFF LOR %12345678 BYTE]
9262                176   a160 ARRAY [%7FFF LOR %FFFFFFFF BYTE]
9261                177   a161 ARRAY [%7FFF LOR 'A' BYTE]
1260                178   a162 ARRAY [%7FFF LOR 'AB' BYTE]
925F                179   a163 ARRAY [%7FFF LOR K BYTE]
125E                180   a164 ARRAY [%7FFF LOR KN BYTE]
125D                181   a165 ARRAY [%7FFF LOR SIZEOF REC BYTE]
925C                182   a166 ARRAY [%7FFF LOR xdat BYTE]
             **** ERROR   65
925C                183   a167 ARRAY [%7FFF LOR other BYTE]
             **** ERROR   65
925C                184   a168 ARRAY [%7FFF LOR 33 BYTE]
125B                185   a169 ARRAY [%7FFF LOR 16 BYTE]
925A                186   a170 ARRAY [%7FFF LOR 32 BYTE]
1259                187   a171 ARRAY [%7FFF LOR dA BYTE]
             **** ERROR   65
1259                188   a172 ARRAY [%7FFF LOR dB BYTE]
             **** ERROR   65
1259                189   a173 ARRAY [%7FFF LOR dZ BYTE]
             **** ERROR   65
1259                190   a174 ARRAY [%7FFF LOR SIZEOF dB BYTE]
9258                191   a175 ARRAY [%FFFF LOR 0 BYTE]
9257                192   a176 ARRAY [%FFFF LOR 1 BYTE]
9256                193   a177 ARRAY [%FFFF LOR 5 BYTE]
9255                194   a178 ARRAY [%FFFF LOR -5 BYTE]
9254                195   a179 ARRAY [%FFFF LOR %7F BYTE]
9253                196   a180 ARRAY [%FFFF LOR %FF BYTE]
9252                197   a181 ARRAY [%FFFF LOR %7FFF BYTE]
9251                198   a182 ARRAY [%FFFF LOR %FFFF BYTE]
9250                199   a183 ARRAY [%FFFF LOR %8000 BYTE]
924F                200   a184 ARRAY [%FFFF LOR %12345678 BYTE]
924E                201   a185 ARRAY [%FFFF LOR %FFFFFFFF BYTE]
924D                202   a186 ARRAY [%FFFF LOR 'A' BYTE]
924C                203   a187 ARRAY [%FFFF LOR 'AB' BYTE]
924B                204   a188 ARRAY [%FFFF LOR K BYTE]
924A                205   a189 ARRAY [%FFFF LOR KN BYTE]
9249                206   a190 ARRAY [%FFFF LOR SIZEOF REC BYTE]
9248                207   a191 ARRAY [%FFFF LOR xdat BYTE]
             **** ERROR   65
9248                208   a192 ARRAY [%FFFF LOR other BYTE]
             **** ERROR   65
9248                209   a193 ARRAY [%FFFF LOR 33 BYTE]
9247                210   a194 ARRAY [%FFFF LOR 16 BYTE]
9246                211   a195 ARRAY [%FFFF LOR 32 BYTE]
9245                212   a196 ARRAY [%FFFF LOR dA BYTE]
             **** ERROR   65
9245                213   a197 ARRAY [%FFFF LOR dB BYTE]
             **** ERROR   65
9245                214   a198 ARRAY [%FFFF LOR dZ BYTE]
             **** ERROR   65
9245                215   a199 ARRAY [%FFFF LOR SIZEOF dB BYTE]
9244                216   a200 ARRAY [%8000 LOR 0 BYTE]
1244                217   a201 ARRAY [%8000 LOR 1 BYTE]
9245                218   a202 ARRAY [%8000 LOR 5 BYTE]
124A                219   a203 ARRAY [%8000 LOR -5 BYTE]
1245                220   a204 ARRAY [%8000 LOR %7F BYTE]
92C4                221   a205 ARRAY [%8000 LOR %FF BYTE]
13C3                222   a206 ARRAY [%8000 LOR %7FFF BYTE]
13C2                223   a207 ARRAY [%8000 LOR %FFFF BYTE]
13C1                224   a208 ARRAY [%8000 LOR %8000 BYTE]
93C1                225   a209 ARRAY [%8000 LOR %12345678 BYTE]
6A39                226   a210 ARRAY [%8000 LOR %FFFFFFFF BYTE]
6A38                227   a211 ARRAY [%8000 LOR 'A' BYTE]
EA79                228   a212 ARRAY [%8000 LOR 'AB' BYTE]
ABBB                229   a213 ARRAY [%8000 LOR K BYTE]
2BC2                230   a214 ARRAY [%8000 LOR KN BYTE]
2BBF                231   a215 ARRAY [%8000 LOR SIZEOF REC BYTE]
ABC7                232   a216 ARRAY [%8000 LOR xdat BYTE]
             **** ERROR   65
ABC7                233   a217 ARRAY [%8000 LOR other BYTE]
             **** ERROR   65
ABC7                234   a218 ARRAY [%8000 LOR 33 BYTE]
2BE8                235   a219 ARRAY [%8000 LOR 16 BYTE]
ABF8                236   a220 ARRAY [%8000 LOR 32 BYTE]
2C18                237   a221 ARRAY [%8000 LOR dA BYTE]
             **** ERROR   65
2C18                238   a222 ARRAY [%8000 LOR dB BYTE]
             **** ERROR   65
2C18                239   a223 ARRAY [%8000 LOR dZ BYTE]
             **** ERROR   65
2C18                240   a224 ARRAY [%8000 LOR SIZEOF dB BYTE]
AC1E                241   a225 ARRAY [%12345678 LOR 0 BYTE]
0296                242   a226 ARRAY [%12345678 LOR 1 BYTE]
590F                243   a227 ARRAY [%12345678 LOR 5 BYTE]
AF8C                244   a228 ARRAY [%12345678 LOR -5 BYTE]
AF87                245   a229 ARRAY [%12345678 LOR %7F BYTE]
0606                246   a230 ARRAY [%12345678 LOR %FF BYTE]
5D05                247   a231 ARRAY [%12345678 LOR %7FFF BYTE]
DD04                248   a232 ARRAY [%12345678 LOR %FFFF BYTE]
DD03                249   a233 ARRAY [%12345678 LOR %8000 BYTE]
B37B                250   a234 ARRAY [%12345678 LOR %12345678 BYTE]
09F3                251   a235 ARRAY [%12345678 LOR %FFFFFFFF BYTE]
09F2                252   a236 ARRAY [%12345678 LOR 'A' BYTE]
606B                253   a237 ARRAY [%12345678 LOR 'AB' BYTE]
B7E5                254   a238 ARRAY [%12345678 LOR K BYTE]
0E64                255   a239 ARRAY [%12345678 LOR KN BYTE]
0E61                256   a240 ARRAY [%12345678 LOR SIZEOF REC BYTE]
64D9                257   a241 ARRAY [%12345678 LOR xdat BYTE]
             **** ERROR   65
64D9                258   a242 ARRAY [%12345678 LOR other BYTE]
             **** ERROR   65
64D9                259   a243 ARRAY [%12345678 LOR 33 BYTE]
BB52                260   a244 ARRAY [%12345678 LOR 16 BYTE]
11CA                261   a245 ARRAY [%12345678 LOR 32 BYTE]
6842                262   a246 ARRAY [%12345678 LOR dA BYTE]
             **** ERROR   65
6842                263   a247 ARRAY [%12345678 LOR dB BYTE]
             **** ERROR   65
6842                264   a248 ARRAY [%12345678 LOR dZ BYTE]
             **** ERROR   65
6842                265   a249 ARRAY [%12345678 LOR SIZEOF dB BYTE]
BEC0                266   a250 ARRAY [%FFFFFFFF LOR 0 BYTE]
BEBF                267   a251 ARRAY [%FFFFFFFF LOR 1 BYTE]
BEBE                268   a252 ARRAY [%FFFFFFFF LOR 5 BYTE]
BEBD                269   a253 ARRAY [%FFFFFFFF LOR -5 BYTE]
BEBC                270   a254 ARRAY [%FFFFFFFF LOR %7F BYTE]
BEBB                271   a255 ARRAY [%FFFFFFFF LOR %FF BYTE]
BEBA                272   a256 ARRAY [%FFFFFFFF LOR %7FFF BYTE]
BEB9                273   a257 ARRAY [%FFFFFFFF LOR %FFFF BYTE]
BEB8                274   a258 ARRAY [%FFFFFFFF LOR %8000 BYTE]
BEB7                275   a259 ARRAY [%FFFFFFFF LOR %12345678 BYTE]
BEB6                276   a260 ARRAY [%FFFFFFFF LOR %FFFFFFFF BYTE]
BEB5                277   a261 ARRAY [%FFFFFFFF LOR 'A' BYTE]
BEB4                278   a262 ARRAY [%FFFFFFFF LOR 'AB' BYTE]
BEB3                279   a263 ARRAY [%FFFFFFFF LOR K BYTE]
BEB2                280   a264 ARRAY [%FFFFFFFF LOR KN BYTE]
BEB1                281   a265 ARRAY [%FFFFFFFF LOR SIZEOF REC BYTE]
BEB0                282   a266 ARRAY [%FFFFFFFF LOR xdat BYTE]
             **** ERROR   65
BEB0                283   a267 ARRAY [%FFFFFFFF LOR other BYTE]
             **** ERROR   65
BEB0                284   a268 ARRAY [%FFFFFFFF LOR 33 BYTE]
BEAF                285   a269 ARRAY [%FFFFFFFF LOR 16 BYTE]
BEAE                286   a270 ARRAY [%FFFFFFFF LOR 32 BYTE]
BEAD                287   a271 ARRAY [%FFFFFFFF LOR dA BYTE]
             **** ERROR   65
BEAD                288   a272 ARRAY [%FFFFFFFF LOR dB BYTE]
             **** ERROR   65
BEAD                289   a273 ARRAY [%FFFFFFFF LOR dZ BYTE]
             **** ERROR   65
BEAD                290   a274 ARRAY [%FFFFFFFF LOR SIZEOF dB BYTE]
BEAC                291   a275 ARRAY ['A' LOR 0 BYTE]
BEED                292   a276 ARRAY ['A' LOR 1 BYTE]
BF2E                293   a277 ARRAY ['A' LOR 5 BYTE]
BF73                294   a278 ARRAY ['A' LOR -5 BYTE]
BF6E                295   a279 ARRAY ['A' LOR %7F BYTE]
BFED                296   a280 ARRAY ['A' LOR %FF BYTE]
C0EC                297   a281 ARRAY ['A' LOR %7FFF BYTE]
40EB                298   a282 ARRAY ['A' LOR %FFFF BYTE]
40EA                299   a283 ARRAY ['A' LOR %8000 BYTE]
C12B                300   a284 ARRAY ['A' LOR %12345678 BYTE]
17A4                301   a285 ARRAY ['A' LOR %FFFFFFFF BYTE]
17A3                302   a286 ARRAY ['A' LOR 'A' BYTE]
17E4                303   a287 ARRAY ['A' LOR 'AB' BYTE]
5927                304   a288 ARRAY ['A' LOR K BYTE]
596E                305   a289 ARRAY ['A' LOR KN BYTE]
596B                306   a290 ARRAY ['A' LOR SIZEOF REC BYTE]
59B4                307   a291 ARRAY ['A' LOR xdat BYTE]
             **** ERROR   65
59B4                308   a292 ARRAY ['A' LOR other BYTE]
             **** ERROR   65
59B4                309   a293 ARRAY ['A' LOR 33 BYTE]
5A15                310   a294 ARRAY ['A' LOR 16 BYTE]
5A66                311   a295 ARRAY ['A' LOR 32 BYTE]
5AC7                312   a296 ARRAY ['A' LOR dA BYTE]
             **** ERROR   65
5AC7                313   a297 ARRAY ['A' LOR dB BYTE]
             **** ERROR   65
5AC7                314   a298 ARRAY ['A' LOR dZ BYTE]
             **** ERROR   65
5AC7                315   a299 ARRAY ['A' LOR SIZEOF dB BYTE]
5B0E                316   a300 ARRAY ['AB' LOR 0 BYTE]
9C50                317   a301 ARRAY ['AB' LOR 1 BYTE]
DD93                318   a302 ARRAY ['AB' LOR 5 BYTE]
1EDA                319   a303 ARRAY ['AB' LOR -5 BYTE]
1ED5                320   a304 ARRAY ['AB' LOR %7F BYTE]
6054                321   a305 ARRAY ['AB' LOR %FF BYTE]
A253                322   a306 ARRAY ['AB' LOR %7FFF BYTE]
2252                323   a307 ARRAY ['AB' LOR %FFFF BYTE]
2251                324   a308 ARRAY ['AB' LOR %8000 BYTE]
E393                325   a309 ARRAY ['AB' LOR %12345678 BYTE]
3B0D                326   a310 ARRAY ['AB' LOR %FFFFFFFF BYTE]
3B0C                327   a311 ARRAY ['AB' LOR 'A' BYTE]
7C4F                328   a312 ARRAY ['AB' LOR 'AB' BYTE]
BD91                329   a313 ARRAY ['AB' LOR K BYTE]
FED8                330   a314 ARRAY ['AB' LOR KN BYTE]
FED7                331   a315 ARRAY ['AB' LOR SIZEOF REC BYTE]
4021                332   a316 ARRAY ['AB' LOR xdat BYTE]
             **** ERROR   65
4021                333   a317 ARRAY ['AB' LOR other BYTE]
             **** ERROR   65
4021                334   a318 ARRAY ['AB' LOR 33 BYTE]
8184                335   a319 ARRAY ['AB' LOR 16 BYTE]
C2D6                336   a320 ARRAY ['AB' LOR 32 BYTE]
0438                337   a321 ARRAY ['AB' LOR dA BYTE]
             **** ERROR   65
0438                338   a322 ARRAY ['AB' LOR dB BYTE]
             **** ERROR   65
0438                339   a323 ARRAY ['AB' LOR dZ BYTE]
             **** ERROR   65
0438                340   a324 ARRAY ['AB' LOR SIZEOF dB BYTE]
457E                341   a325 ARRAY [K LOR 0 BYTE]
4585                342   a326 ARRAY [K LOR 1 BYTE]
458C                343   a327 ARRAY [K LOR 5 BYTE]
4593                344   a328 ARRAY [K LOR -5 BYTE]
4592                345   a329 ARRAY [K LOR %7F BYTE]
4611                346   a330 ARRAY [K LOR %FF BYTE]
4710                347   a331 ARRAY [K LOR %7FFF BYTE]
C70F                348   a332 ARRAY [K LOR %FFFF BYTE]
C70E                349   a333 ARRAY [K LOR %8000 BYTE]
4715                350   a334 ARRAY [K LOR %12345678 BYTE]
9D94                351   a335 ARRAY [K LOR %FFFFFFFF BYTE]
9D93                352   a336 ARRAY [K LOR 'A' BYTE]
9DDA                353   a337 ARRAY [K LOR 'AB' BYTE]
DF21                354   a338 ARRAY [K LOR K BYTE]
DF28                355   a339 ARRAY [K LOR KN BYTE]
DF27                356   a340 ARRAY [K LOR SIZEOF REC BYTE]
DF36                357   a341 ARRAY [K LOR xdat BYTE]
             **** ERROR   65
DF36                358   a342 ARRAY [K LOR other BYTE]
             **** ERROR   65
DF36                359   a343 ARRAY [K LOR 33 BYTE]
DF5D                360   a344 ARRAY [K LOR 16 BYTE]
DF74                361   a345 ARRAY [K LOR 32 BYTE]
DF9B                362   a346 ARRAY [K LOR dA BYTE]
             **** ERROR   65
DF9B                363   a347 ARRAY [K LOR dB BYTE]
             **** ERROR   65
DF9B                364   a348 ARRAY [K LOR dZ BYTE]
             **** ERROR   65
DF9B                365   a349 ARRAY [K LOR SIZEOF dB BYTE]
DFA2                366   a350 ARRAY [KN LOR 0 BYTE]
DF9F                367   a351 ARRAY [KN LOR 1 BYTE]
DF9C                368   a352 ARRAY [KN LOR 5 BYTE]
DF99                369   a353 ARRAY [KN LOR -5 BYTE]
DF98                370   a354 ARRAY [KN LOR %7F BYTE]
DF97                371   a355 ARRAY [KN LOR %FF BYTE]
DF96                372   a356 ARRAY [KN LOR %7FFF BYTE]
DF95                373   a357 ARRAY [KN LOR %FFFF BYTE]
DF94                374   a358 ARRAY [KN LOR %8000 BYTE]
DF91                375   a359 ARRAY [KN LOR %12345678 BYTE]
DF8E                376   a360 ARRAY [KN LOR %FFFFFFFF BYTE]
DF8D                377   a361 ARRAY [KN LOR 'A' BYTE]
DF8A                378   a362 ARRAY [KN LOR 'AB' BYTE]
DF89                379   a363 ARRAY [KN LOR K BYTE]
DF88                380   a364 ARRAY [KN LOR KN BYTE]
DF85                381   a365 ARRAY [KN LOR SIZEOF REC BYTE]
DF82                382   a366 ARRAY [KN LOR xdat BYTE]
             **** ERROR   65
DF82                383   a367 ARRAY [KN LOR other BYTE]
             **** ERROR   65
DF82                384   a368 ARRAY [KN LOR 33 BYTE]
DF7F                385   a369 ARRAY [KN LOR 16 BYTE]
DF7C                386   a370 ARRAY [KN LOR 32 BYTE]
DF79                387   a371 ARRAY [KN LOR dA BYTE]
             **** ERROR   65
DF79                388   a372 ARRAY [KN LOR dB BYTE]
             **** ERROR   65
DF79                389   a373 ARRAY [KN LOR dZ BYTE]
             **** ERROR   65
DF79                390   a374 ARRAY [KN LOR SIZEOF dB BYTE]
DF78                391   a375 ARRAY [SIZEOF REC LOR 0 BYTE]
DF80                392   a376 ARRAY [SIZEOF REC LOR 1 BYTE]
DF89                393   a377 ARRAY [SIZEOF REC LOR 5 BYTE]
DF96                394   a378 ARRAY [SIZEOF REC LOR -5 BYTE]
DF91                395   a379 ARRAY [SIZEOF REC LOR %7F BYTE]
E010                396   a380 ARRAY [SIZEOF REC LOR %FF BYTE]
E10F                397   a381 ARRAY [SIZEOF REC LOR %7FFF BYTE]
610E                398   a382 ARRAY [SIZEOF REC LOR %FFFF BYTE]
610D                399   a383 ARRAY [SIZEOF REC LOR %8000 BYTE]
E115                400   a384 ARRAY [SIZEOF REC LOR %12345678 BYTE]
378D                401   a385 ARRAY [SIZEOF REC LOR %FFFFFFFF BYTE]
378C                402   a386 ARRAY [SIZEOF REC LOR 'A' BYTE]
37D5                403   a387 ARRAY [SIZEOF REC LOR 'AB' BYTE]
791F                404   a388 ARRAY [SIZEOF REC LOR K BYTE]
792E                405   a389 ARRAY [SIZEOF REC LOR KN BYTE]
792B                406   a390 ARRAY [SIZEOF REC LOR SIZEOF REC BYTE]
7933                407   a391 ARRAY [SIZEOF REC LOR xdat BYTE]
             **** ERROR   65
7933                408   a392 ARRAY [SIZEOF REC LOR other BYTE]
             **** ERROR   65
7933                409   a393 ARRAY [SIZEOF REC LOR 33 BYTE]
795C                410   a394 ARRAY [SIZEOF REC LOR 16 BYTE]
7974                411   a395 ARRAY [SIZEOF REC LOR 32 BYTE]
799C                412   a396 ARRAY [SIZEOF REC LOR dA BYTE]
             **** ERROR   65
799C                413   a397 ARRAY [SIZEOF REC LOR dB BYTE]
             **** ERROR   65
799C                414   a398 ARRAY [SIZEOF REC LOR dZ BYTE]
             **** ERROR   65
799C                415   a399 ARRAY [SIZEOF REC LOR SIZEOF dB BYTE]
79AA                416   a400 ARRAY [xdat LOR 0 BYTE]
             **** ERROR   65
79AA                417   a401 ARRAY [xdat LOR 1 BYTE]
             **** ERROR   65
79AA                418   a402 ARRAY [xdat LOR 5 BYTE]
             **** ERROR   65
79AA                419   a403 ARRAY [xdat LOR -5 BYTE]
             **** ERROR   65
79AA                420   a404 ARRAY [xdat LOR %7F BYTE]
             **** ERROR   65
79AA                421   a405 ARRAY [xdat LOR %FF BYTE]
             **** ERROR   65
79AA                422   a406 ARRAY [xdat LOR %7FFF BYTE]
             **** ERROR   65
79AA                423   a407 ARRAY [xdat LOR %FFFF BYTE]
             **** ERROR   65
79AA                424   a408 ARRAY [xdat LOR %8000 BYTE]
             **** ERROR   65
79AA                425   a409 ARRAY [xdat LOR %12345678 BYTE]
             **** ERROR   65
79AA                426   a410 ARRAY [xdat LOR %FFFFFFFF BYTE]
             **** ERROR   65
79AA                427   a411 ARRAY [xdat LOR 'A' BYTE]
             **** ERROR   65
79AA                428   a412 ARRAY [xdat LOR 'AB' BYTE]
             **** ERROR   65
79AA                429   a413 ARRAY [xdat LOR K BYTE]
             **** ERROR   65
79AA                430   a414 ARRAY [xdat LOR KN BYTE]
             **** ERROR   65
79AA                431   a415 ARRAY [xdat LOR SIZEOF REC BYTE]
             **** ERROR   65
79AA                432   a416 ARRAY [xdat LOR xdat BYTE]
             **** ERROR   65
79AA                433   a417 ARRAY [xdat LOR other BYTE]
             **** ERROR   65
79AA                434   a418 ARRAY [xdat LOR 33 BYTE]
             **** ERROR   65
79AA                435   a419 ARRAY [xdat LOR 16 BYTE]
             **** ERROR   65
79AA                436   a420 ARRAY [xdat LOR 32 BYTE]
             **** ERROR   65
79AA                437   a421 ARRAY [xdat LOR dA BYTE]
             **** ERROR   65
79AA                438   a422 ARRAY [xdat LOR dB BYTE]
             **** ERROR   65
79AA                439   a423 ARRAY [xdat LOR dZ BYTE]
             **** ERROR   65
79AA                440   a424 ARRAY [xdat LOR SIZEOF dB BYTE]
             **** ERROR   65
79AA                441   a425 ARRAY [other LOR 0 BYTE]
             **** ERROR   65
79AA                442   a426 ARRAY [other LOR 1 BYTE]
             **** ERROR   65
79AA                443   a427 ARRAY [other LOR 5 BYTE]
             **** ERROR   65
79AA                444   a428 ARRAY [other LOR -5 BYTE]
             **** ERROR   65
79AA                445   a429 ARRAY [other LOR %7F BYTE]
             **** ERROR   65
79AA                446   a430 ARRAY [other LOR %FF BYTE]
             **** ERROR   65
79AA                447   a431 ARRAY [other LOR %7FFF BYTE]
             **** ERROR   65
79AA                448   a432 ARRAY [other LOR %FFFF BYTE]
             **** ERROR   65
79AA                449   a433 ARRAY [other LOR %8000 BYTE]
             **** ERROR   65
79AA                450   a434 ARRAY [other LOR %12345678 BYTE]
             **** ERROR   65
79AA                451   a435 ARRAY [other LOR %FFFFFFFF BYTE]
             **** ERROR   65
79AA                452   a436 ARRAY [other LOR 'A' BYTE]
             **** ERROR   65
79AA                453   a437 ARRAY [other LOR 'AB' BYTE]
             **** ERROR   65
79AA                454   a438 ARRAY [other LOR K BYTE]
             **** ERROR   65
79AA                455   a439 ARRAY [other LOR KN BYTE]
             **** ERROR   65
79AA                456   a440 ARRAY [other LOR SIZEOF REC BYTE]
             **** ERROR   65
79AA                457   a441 ARRAY [other LOR xdat BYTE]
             **** ERROR   65
79AA                458   a442 ARRAY [other LOR other BYTE]
             **** ERROR   65
79AA                459   a443 ARRAY [other LOR 33 BYTE]
             **** ERROR   65
79AA                460   a444 ARRAY [other LOR 16 BYTE]
             **** ERROR   65
79AA                461   a445 ARRAY [other LOR 32 BYTE]
             **** ERROR   65
79AA                462   a446 ARRAY [other LOR dA BYTE]
             **** ERROR   65
79AA                463   a447 ARRAY [other LOR dB BYTE]
             **** ERROR   65
79AA                464   a448 ARRAY [other LOR dZ BYTE]
             **** ERROR   65
79AA                465   a449 ARRAY [other LOR SIZEOF dB BYTE]
             **** ERROR   65
79AA                466   a450 ARRAY [33 LOR 0 BYTE]
79CB                467   a451 ARRAY [33 LOR 1 BYTE]
79EC                468   a452 ARRAY [33 LOR 5 BYTE]
7A11                469   a453 ARRAY [33 LOR -5 BYTE]
7A0C                470   a454 ARRAY [33 LOR %7F BYTE]
7A8B                471   a455 ARRAY [33 LOR %FF BYTE]
7B8A                472   a456 ARRAY [33 LOR %7FFF BYTE]
FB89                473   a457 ARRAY [33 LOR %FFFF BYTE]
FB88                474   a458 ARRAY [33 LOR %8000 BYTE]
7BA9                475   a459 ARRAY [33 LOR %12345678 BYTE]
D222                476   a460 ARRAY [33 LOR %FFFFFFFF BYTE]
D221                477   a461 ARRAY [33 LOR 'A' BYTE]
D282                478   a462 ARRAY [33 LOR 'AB' BYTE]
13E5                479   a463 ARRAY [33 LOR K BYTE]
140C                480   a464 ARRAY [33 LOR KN BYTE]
1409                481   a465 ARRAY [33 LOR SIZEOF REC BYTE]
1432                482   a466 ARRAY [33 LOR xdat BYTE]
             **** ERROR   65
1432                483   a467 ARRAY [33 LOR other BYTE]
             **** ERROR   65
1432                484   a468 ARRAY [33 LOR 33 BYTE]
1453                485   a469 ARRAY [33 LOR 16 BYTE]
1484                486   a470 ARRAY [33 LOR 32 BYTE]
14A5                487   a471 ARRAY [33 LOR dA BYTE]
             **** ERROR   65
14A5                488   a472 ARRAY [33 LOR dB BYTE]
             **** ERROR   65
14A5                489   a473 ARRAY [33 LOR dZ BYTE]
             **** ERROR   65
14A5                490   a474 ARRAY [33 LOR SIZEOF dB BYTE]
14CC                491   a475 ARRAY [16 LOR 0 BYTE]
14DC                492   a476 ARRAY [16 LOR 1 BYTE]
14ED                493   a477 ARRAY [16 LOR 5 BYTE]
1502                494   a478 ARRAY [16 LOR -5 BYTE]
14FD                495   a479 ARRAY [16 LOR %7F BYTE]
157C                496   a480 ARRAY [16 LOR %FF BYTE]
167B                497   a481 ARRAY [16 LOR %7FFF BYTE]
967A                498   a482 ARRAY [16 LOR %FFFF BYTE]
9679                499   a483 ARRAY [16 LOR %8000 BYTE]
1689                500   a484 ARRAY [16 LOR %12345678 BYTE]
6D01                501   a485 ARRAY [16 LOR %FFFFFFFF BYTE]
6D00                502   a486 ARRAY [16 LOR 'A' BYTE]
6D51                503   a487 ARRAY [16 LOR 'AB' BYTE]
AEA3                504   a488 ARRAY [16 LOR K BYTE]
AEBA                505   a489 ARRAY [16 LOR KN BYTE]
AEB7                506   a490 ARRAY [16 LOR SIZEOF REC BYTE]
AECF                507   a491 ARRAY [16 LOR xdat BYTE]
             **** ERROR   65
AECF                508   a492 ARRAY [16 LOR other BYTE]
             **** ERROR   65
AECF                509   a493 ARRAY [16 LOR 33 BYTE]
AF00                510   a494 ARRAY [16 LOR 16 BYTE]
AF10                511   a495 ARRAY [16 LOR 32 BYTE]
AF40                512   a496 ARRAY [16 LOR dA BYTE]
             **** ERROR   65
AF40                513   a497 ARRAY [16 LOR dB BYTE]
             **** ERROR   65
AF40                514   a498 ARRAY [16 LOR dZ BYTE]
             **** ERROR   65
AF40                515   a499 ARRAY [16 LOR SIZEOF dB BYTE]
AF56                516   a500 ARRAY [32 LOR 0 BYTE]
AF76                517   a501 ARRAY [32 LOR 1 BYTE]
AF97                518   a502 ARRAY [32 LOR 5 BYTE]
AFBC                519   a503 ARRAY [32 LOR -5 BYTE]
AFB7                520   a504 ARRAY [32 LOR %7F BYTE]
B036                521   a505 ARRAY [32 LOR %FF BYTE]
B135                522   a506 ARRAY [32 LOR %7FFF BYTE]
3134                523   a507 ARRAY [32 LOR %FFFF BYTE]
3133                524   a508 ARRAY [32 LOR %8000 BYTE]
B153                525   a509 ARRAY [32 LOR %12345678 BYTE]
07CB                526   a510 ARRAY [32 LOR %FFFFFFFF BYTE]
07CA                527   a511 ARRAY [32 LOR 'A' BYTE]
082B                528   a512 ARRAY [32 LOR 'AB' BYTE]
498D                529   a513 ARRAY [32 LOR K BYTE]
49B4                530   a514 ARRAY [32 LOR KN BYTE]
49B1                531   a515 ARRAY [32 LOR SIZEOF REC BYTE]
49D9                532   a516 ARRAY [32 LOR xdat BYTE]
             **** ERROR   65
49D9                533   a517 ARRAY [32 LOR other BYTE]
             **** ERROR   65
49D9                534   a518 ARRAY [32 LOR 33 BYTE]
49FA                535   a519 ARRAY [32 LOR 16 BYTE]
4A2A                536   a520 ARRAY [32 LOR 32 BYTE]
4A4A                537   a521 ARRAY [32 LOR dA BYTE]
             **** ERROR   65
4A4A                538   a522 ARRAY [32 LOR dB BYTE]
             **** ERROR   65
4A4A                539   a523 ARRAY [32 LOR dZ BYTE]
             **** ERROR   65
4A4A                540   a524 ARRAY [32 LOR SIZEOF dB BYTE]
4A70                541   a525 ARRAY [dA LOR 0 BYTE]
             **** ERROR   65
4A70                542   a526 ARRAY [dA LOR 1 BYTE]
             **** ERROR   65
4A70                543   a527 ARRAY [dA LOR 5 BYTE]
             **** ERROR   65
4A70                544   a528 ARRAY [dA LOR -5 BYTE]
             **** ERROR   65
4A70                545   a529 ARRAY [dA LOR %7F BYTE]
             **** ERROR   65
4A70                546   a530 ARRAY [dA LOR %FF BYTE]
             **** ERROR   65
4A70                547   a531 ARRAY [dA LOR %7FFF BYTE]
             **** ERROR   65
4A70                548   a532 ARRAY [dA LOR %FFFF BYTE]
             **** ERROR   65
4A70                549   a533 ARRAY [dA LOR %8000 BYTE]
             **** ERROR   65
4A70                550   a534 ARRAY [dA LOR %12345678 BYTE]
             **** ERROR   65
4A70                551   a535 ARRAY [dA LOR %FFFFFFFF BYTE]
             **** ERROR   65
4A70                552   a536 ARRAY [dA LOR 'A' BYTE]
             **** ERROR   65
4A70                553   a537 ARRAY [dA LOR 'AB' BYTE]
             **** ERROR   65
4A70                554   a538 ARRAY [dA LOR K BYTE]
             **** ERROR   65
4A70                555   a539 ARRAY [dA LOR KN BYTE]
             **** ERROR   65
4A70                556   a540 ARRAY [dA LOR SIZEOF REC BYTE]
             **** ERROR   65
4A70                557   a541 ARRAY [dA LOR xdat BYTE]
             **** ERROR   65
4A70                558   a542 ARRAY [dA LOR other BYTE]
             **** ERROR   65
4A70                559   a543 ARRAY [dA LOR 33 BYTE]
             **** ERROR   65
4A70                560   a544 ARRAY [dA LOR 16 BYTE]
             **** ERROR   65
4A70                561   a545 ARRAY [dA LOR 32 BYTE]
             **** ERROR   65
4A70                562   a546 ARRAY [dA LOR dA BYTE]
             **** ERROR   65
4A70                563   a547 ARRAY [dA LOR dB BYTE]
             **** ERROR   65
4A70                564   a548 ARRAY [dA LOR dZ BYTE]
             **** ERROR   65
4A70                565   a549 ARRAY [dA LOR SIZEOF dB BYTE]
             **** ERROR   65
4A70                566   a550 ARRAY [dB LOR 0 BYTE]
             **** ERROR   65
4A70                567   a551 ARRAY [dB LOR 1 BYTE]
             **** ERROR   65
4A70                568   a552 ARRAY [dB LOR 5 BYTE]
             **** ERROR   65
4A70                569   a553 ARRAY [dB LOR -5 BYTE]
             **** ERROR   65
4A70                570   a554 ARRAY [dB LOR %7F BYTE]
             **** ERROR   65
4A70                571   a555 ARRAY [dB LOR %FF BYTE]
             **** ERROR   65
4A70                572   a556 ARRAY [dB LOR %7FFF BYTE]
             **** ERROR   65
4A70                573   a557 ARRAY [dB LOR %FFFF BYTE]
             **** ERROR   65
4A70                574   a558 ARRAY [dB LOR %8000 BYTE]
             **** ERROR   65
4A70                575   a559 ARRAY [dB LOR %12345678 BYTE]
             **** ERROR   65
4A70                576   a560 ARRAY [dB LOR %FFFFFFFF BYTE]
             **** ERROR   65
4A70                577   a561 ARRAY [dB LOR 'A' BYTE]
             **** ERROR   65
4A70                578   a562 ARRAY [dB LOR 'AB' BYTE]
             **** ERROR   65
4A70                579   a563 ARRAY [dB LOR K BYTE]
             **** ERROR   65
4A70                580   a564 ARRAY [dB LOR KN BYTE]
             **** ERROR   65
4A70                581   a565 ARRAY [dB LOR SIZEOF REC BYTE]
             **** ERROR   65
4A70                582   a566 ARRAY [dB LOR xdat BYTE]
             **** ERROR   65
4A70                583   a567 ARRAY [dB LOR other BYTE]
             **** ERROR   65
4A70                584   a568 ARRAY [dB LOR 33 BYTE]
             **** ERROR   65
4A70                585   a569 ARRAY [dB LOR 16 BYTE]
             **** ERROR   65
4A70                586   a570 ARRAY [dB LOR 32 BYTE]
             **** ERROR   65
4A70                587   a571 ARRAY [dB LOR dA BYTE]
             **** ERROR   65
4A70                588   a572 ARRAY [dB LOR dB BYTE]
             **** ERROR   65
4A70                589   a573 ARRAY [dB LOR dZ BYTE]
             **** ERROR   65
4A70                590   a574 ARRAY [dB LOR SIZEOF dB BYTE]
             **** ERROR   65
4A70                591   a575 ARRAY [dZ LOR 0 BYTE]
             **** ERROR   65
4A70                592   a576 ARRAY [dZ LOR 1 BYTE]
             **** ERROR   65
4A70                593   a577 ARRAY [dZ LOR 5 BYTE]
             **** ERROR   65
4A70                594   a578 ARRAY [dZ LOR -5 BYTE]
             **** ERROR   65
4A70                595   a579 ARRAY [dZ LOR %7F BYTE]
             **** ERROR   65
4A70                596   a580 ARRAY [dZ LOR %FF BYTE]
             **** ERROR   65
4A70                597   a581 ARRAY [dZ LOR %7FFF BYTE]
             **** ERROR   65
4A70                598   a582 ARRAY [dZ LOR %FFFF BYTE]
             **** ERROR   65
4A70                599   a583 ARRAY [dZ LOR %8000 BYTE]
             **** ERROR   65
4A70                600   a584 ARRAY [dZ LOR %12345678 BYTE]
             **** ERROR   65
4A70                601   a585 ARRAY [dZ LOR %FFFFFFFF BYTE]
             **** ERROR   65
4A70                602   a586 ARRAY [dZ LOR 'A' BYTE]
             **** ERROR   65
4A70                603   a587 ARRAY [dZ LOR 'AB' BYTE]
             **** ERROR   65
4A70                604   a588 ARRAY [dZ LOR K BYTE]
             **** ERROR   65
4A70                605   a589 ARRAY [dZ LOR KN BYTE]
             **** ERROR   65
4A70                606   a590 ARRAY [dZ LOR SIZEOF REC BYTE]
             **** ERROR   65
4A70                607   a591 ARRAY [dZ LOR xdat BYTE]
             **** ERROR   65
4A70                608   a592 ARRAY [dZ LOR other BYTE]
             **** ERROR   65
4A70                609   a593 ARRAY [dZ LOR 33 BYTE]
             **** ERROR   65
4A70                610   a594 ARRAY [dZ LOR 16 BYTE]
             **** ERROR   65
4A70                611   a595 ARRAY [dZ LOR 32 BYTE]
             **** ERROR   65
4A70                612   a596 ARRAY [dZ LOR dA BYTE]
             **** ERROR   65
4A70                613   a597 ARRAY [dZ LOR dB BYTE]
             **** ERROR   65
4A70                614   a598 ARRAY [dZ LOR dZ BYTE]
             **** ERROR   65
4A70                615   a599 ARRAY [dZ LOR SIZEOF dB BYTE]
             **** ERROR   65
4A70                616   a600 ARRAY [SIZEOF dB LOR 0 BYTE]
4A76                617   a601 ARRAY [SIZEOF dB LOR 1 BYTE]
4A7D                618   a602 ARRAY [SIZEOF dB LOR 5 BYTE]
4A84                619   a603 ARRAY [SIZEOF dB LOR -5 BYTE]
4A83                620   a604 ARRAY [SIZEOF dB LOR %7F BYTE]
4B02                621   a605 ARRAY [SIZEOF dB LOR %FF BYTE]
4C01                622   a606 ARRAY [SIZEOF dB LOR %7FFF BYTE]
CC00                623   a607 ARRAY [SIZEOF dB LOR %FFFF BYTE]
CBFF                624   a608 ARRAY [SIZEOF dB LOR %8000 BYTE]
4C05                625   a609 ARRAY [SIZEOF dB LOR %12345678 BYTE]
A283                626   a610 ARRAY [SIZEOF dB LOR %FFFFFFFF BYTE]
A282                627   a611 ARRAY [SIZEOF dB LOR 'A' BYTE]
A2C9                628   a612 ARRAY [SIZEOF dB LOR 'AB' BYTE]
E40F                629   a613 ARRAY [SIZEOF dB LOR K BYTE]
E416                630   a614 ARRAY [SIZEOF dB LOR KN BYTE]
E415                631   a615 ARRAY [SIZEOF dB LOR SIZEOF REC BYTE]
E423                632   a616 ARRAY [SIZEOF dB LOR xdat BYTE]
             **** ERROR   65
E423                633   a617 ARRAY [SIZEOF dB LOR other BYTE]
             **** ERROR   65
E423                634   a618 ARRAY [SIZEOF dB LOR 33 BYTE]
E44A                635   a619 ARRAY [SIZEOF dB LOR 16 BYTE]
E460                636   a620 ARRAY [SIZEOF dB LOR 32 BYTE]
E486                637   a621 ARRAY [SIZEOF dB LOR dA BYTE]
             **** ERROR   65
E486                638   a622 ARRAY [SIZEOF dB LOR dB BYTE]
             **** ERROR   65
E486                639   a623 ARRAY [SIZEOF dB LOR dZ BYTE]
             **** ERROR   65
E486                640   a624 ARRAY [SIZEOF dB LOR SIZEOF dB BYTE]
0000                641 tproc PROCEDURE
                    642 ENTRY
                    643 back:
0000 2105  0000     644   ld r5,#SIZEOF a000
0004 2105  0001     645   ld r5,#SIZEOF a001
0008 2105  0005     646   ld r5,#SIZEOF a002
000C 2105  FFFB     647   ld r5,#SIZEOF a003
0010 2105  007F     648   ld r5,#SIZEOF a004
0014 2105  00FF     649   ld r5,#SIZEOF a005
0018 2105  7FFF     650   ld r5,#SIZEOF a006
001C 2105  FFFF     651   ld r5,#SIZEOF a007
0020 2105  8000     652   ld r5,#SIZEOF a008
0024 2105  5678     653   ld r5,#SIZEOF a009
0028 2105  FFFF     654   ld r5,#SIZEOF a010
002C 2105  0041     655   ld r5,#SIZEOF a011
0030 2105  4142     656   ld r5,#SIZEOF a012
0034 2105  0007     657   ld r5,#SIZEOF a013
0038 2105  FFFD     658   ld r5,#SIZEOF a014
003C 2105  0008     659   ld r5,#SIZEOF a015
0040 2105  0000     660   ld r5,#SIZEOF a016
0044 2105  0000     661   ld r5,#SIZEOF a017
0048 2105  0021     662   ld r5,#SIZEOF a018
004C 2105  0010     663   ld r5,#SIZEOF a019
0050 2105  0020     664   ld r5,#SIZEOF a020
0054 2105  0000     665   ld r5,#SIZEOF a021
0058 2105  0000     666   ld r5,#SIZEOF a022
005C 2105  0000     667   ld r5,#SIZEOF a023
0060 2105  0006     668   ld r5,#SIZEOF a024
0064 2105  0001     669   ld r5,#SIZEOF a025
0068 2105  0001     670   ld r5,#SIZEOF a026
006C 2105  0005     671   ld r5,#SIZEOF a027
0070 2105  FFFB     672   ld r5,#SIZEOF a028
0074 2105  007F     673   ld r5,#SIZEOF a029
0078 2105  00FF     674   ld r5,#SIZEOF a030
007C 2105  7FFF     675   ld r5,#SIZEOF a031
0080 2105  FFFF     676   ld r5,#SIZEOF a032
0084 2105  8001     677   ld r5,#SIZEOF a033
0088 2105  5679     678   ld r5,#SIZEOF a034
008C 2105  FFFF     679   ld r5,#SIZEOF a035
0090 2105  0041     680   ld r5,#SIZEOF a036
0094 2105  4143     681   ld r5,#SIZEOF a037
0098 2105  0007     682   ld r5,#SIZEOF a038
009C 2105  FFFD     683   ld r5,#SIZEOF a039
00A0 2105  0009     684   ld r5,#SIZEOF a040
00A4 2105  0000     685   ld r5,#SIZEOF a041
00A8 2105  0000     686   ld r5,#SIZEOF a042
00AC 2105  0021     687   ld r5,#SIZEOF a043
00B0 2105  0011     688   ld r5,#SIZEOF a044
00B4 2105  0021     689   ld r5,#SIZEOF a045
00B8 2105  0000     690   ld r5,#SIZEOF a046
00BC 2105  0000     691   ld r5,#SIZEOF a047
00C0 2105  0000     692   ld r5,#SIZEOF a048
00C4 2105  0007     693   ld r5,#SIZEOF a049
00C8 2105  0005     694   ld r5,#SIZEOF a050
00CC 2105  0005     695   ld r5,#SIZEOF a051
00D0 2105  0005     696   ld r5,#SIZEOF a052
00D4 2105  FFFF     697   ld r5,#SIZEOF a053
00D8 2105  007F     698   ld r5,#SIZEOF a054
00DC 2105  00FF     699   ld r5,#SIZEOF a055
00E0 2105  7FFF     700   ld r5,#SIZEOF a056
00E4 2105  FFFF     701   ld r5,#SIZEOF a057
00E8 2105  8005     702   ld r5,#SIZEOF a058
00EC 2105  567D     703   ld r5,#SIZEOF a059
00F0 2105  FFFF     704   ld r5,#SIZEOF a060
00F4 2105  0045     705   ld r5,#SIZEOF a061
00F8 2105  4147     706   ld r5,#SIZEOF a062
00FC 2105  0007     707   ld r5,#SIZEOF a063
0100 2105  FFFD     708   ld r5,#SIZEOF a064
0104 2105  000D     709   ld r5,#SIZEOF a065
0108 2105  0000     710   ld r5,#SIZEOF a066
010C 2105  0000     711   ld r5,#SIZEOF a067
0110 2105  0025     712   ld r5,#SIZEOF a068
0114 2105  0015     713   ld r5,#SIZEOF a069
0118 2105  0025     714   ld r5,#SIZEOF a070
011C 2105  0000     715   ld r5,#SIZEOF a071
0120 2105  0000     716   ld r5,#SIZEOF a072
0124 2105  0000     717   ld r5,#SIZEOF a073
0128 2105  0007     718   ld r5,#SIZEOF a074
012C 2105  FFFB     719   ld r5,#SIZEOF a075
0130 2105  FFFB     720   ld r5,#SIZEOF a076
0134 2105  FFFF     721   ld r5,#SIZEOF a077
0138 2105  FFFB     722   ld r5,#SIZEOF a078
013C 2105  FFFF     723   ld r5,#SIZEOF a079
0140 2105  FFFF     724   ld r5,#SIZEOF a080
0144 2105  FFFF     725   ld r5,#SIZEOF a081
0148 2105  FFFF     726   ld r5,#SIZEOF a082
014C 2105  FFFB     727   ld r5,#SIZEOF a083
0150 2105  FFFB     728   ld r5,#SIZEOF a084
0154 2105  FFFF     729   ld r5,#SIZEOF a085
0158 2105  FFFB     730   ld r5,#SIZEOF a086
015C 2105  FFFB     731   ld r5,#SIZEOF a087
0160 2105  FFFF     732   ld r5,#SIZEOF a088
0164 2105  FFFF     733   ld r5,#SIZEOF a089
0168 2105  FFFB     734   ld r5,#SIZEOF a090
016C 2105  0000     735   ld r5,#SIZEOF a091
0170 2105  0000     736   ld r5,#SIZEOF a092
0174 2105  FFFB     737   ld r5,#SIZEOF a093
0178 2105  FFFB     738   ld r5,#SIZEOF a094
017C 2105  FFFB     739   ld r5,#SIZEOF a095
0180 2105  0000     740   ld r5,#SIZEOF a096
0184 2105  0000     741   ld r5,#SIZEOF a097
0188 2105  0000     742   ld r5,#SIZEOF a098
018C 2105  FFFF     743   ld r5,#SIZEOF a099
0190 2105  007F     744   ld r5,#SIZEOF a100
0194 2105  007F     745   ld r5,#SIZEOF a101
0198 2105  007F     746   ld r5,#SIZEOF a102
019C 2105  FFFF     747   ld r5,#SIZEOF a103
01A0 2105  007F     748   ld r5,#SIZEOF a104
01A4 2105  00FF     749   ld r5,#SIZEOF a105
01A8 2105  7FFF     750   ld r5,#SIZEOF a106
01AC 2105  FFFF     751   ld r5,#SIZEOF a107
01B0 2105  807F     752   ld r5,#SIZEOF a108
01B4 2105  567F     753   ld r5,#SIZEOF a109
01B8 2105  FFFF     754   ld r5,#SIZEOF a110
01BC 2105  007F     755   ld r5,#SIZEOF a111
01C0 2105  417F     756   ld r5,#SIZEOF a112
01C4 2105  007F     757   ld r5,#SIZEOF a113
01C8 2105  FFFF     758   ld r5,#SIZEOF a114
01CC 2105  007F     759   ld r5,#SIZEOF a115
01D0 2105  0000     760   ld r5,#SIZEOF a116
01D4 2105  0000     761   ld r5,#SIZEOF a117
01D8 2105  007F     762   ld r5,#SIZEOF a118
01DC 2105  007F     763   ld r5,#SIZEOF a119
01E0 2105  007F     764   ld r5,#SIZEOF a120
01E4 2105  0000     765   ld r5,#SIZEOF a121
01E8 2105  0000     766   ld r5,#SIZEOF a122
01EC 2105  0000     767   ld r5,#SIZEOF a123
01F0 2105  007F     768   ld r5,#SIZEOF a124
01F4 2105  00FF     769   ld r5,#SIZEOF a125
01F8 2105  00FF     770   ld r5,#SIZEOF a126
01FC 2105  00FF     771   ld r5,#SIZEOF a127
0200 2105  FFFF     772   ld r5,#SIZEOF a128
0204 2105  00FF     773   ld r5,#SIZEOF a129
0208 2105  00FF     774   ld r5,#SIZEOF a130
020C 2105  7FFF     775   ld r5,#SIZEOF a131
0210 2105  FFFF     776   ld r5,#SIZEOF a132
0214 2105  80FF     777   ld r5,#SIZEOF a133
0218 2105  56FF     778   ld r5,#SIZEOF a134
021C 2105  FFFF     779   ld r5,#SIZEOF a135
0220 2105  00FF     780   ld r5,#SIZEOF a136
0224 2105  41FF     781   ld r5,#SIZEOF a137
0228 2105  00FF     782   ld r5,#SIZEOF a138
022C 2105  FFFF     783   ld r5,#SIZEOF a139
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
0258 2105  7FFF     794   ld r5,#SIZEOF a150
025C 2105  7FFF     795   ld r5,#SIZEOF a151
0260 2105  7FFF     796   ld r5,#SIZEOF a152
0264 2105  FFFF     797   ld r5,#SIZEOF a153
0268 2105  7FFF     798   ld r5,#SIZEOF a154
026C 2105  7FFF     799   ld r5,#SIZEOF a155
0270 2105  7FFF     800   ld r5,#SIZEOF a156
0274 2105  FFFF     801   ld r5,#SIZEOF a157
0278 2105  FFFF     802   ld r5,#SIZEOF a158
027C 2105  7FFF     803   ld r5,#SIZEOF a159
0280 2105  FFFF     804   ld r5,#SIZEOF a160
0284 2105  7FFF     805   ld r5,#SIZEOF a161
0288 2105  7FFF     806   ld r5,#SIZEOF a162
028C 2105  7FFF     807   ld r5,#SIZEOF a163
0290 2105  FFFF     808   ld r5,#SIZEOF a164
0294 2105  7FFF     809   ld r5,#SIZEOF a165
0298 2105  0000     810   ld r5,#SIZEOF a166
029C 2105  0000     811   ld r5,#SIZEOF a167
02A0 2105  7FFF     812   ld r5,#SIZEOF a168
02A4 2105  7FFF     813   ld r5,#SIZEOF a169
02A8 2105  7FFF     814   ld r5,#SIZEOF a170
02AC 2105  0000     815   ld r5,#SIZEOF a171
02B0 2105  0000     816   ld r5,#SIZEOF a172
02B4 2105  0000     817   ld r5,#SIZEOF a173
02B8 2105  7FFF     818   ld r5,#SIZEOF a174
02BC 2105  FFFF     819   ld r5,#SIZEOF a175
02C0 2105  FFFF     820   ld r5,#SIZEOF a176
02C4 2105  FFFF     821   ld r5,#SIZEOF a177
02C8 2105  FFFF     822   ld r5,#SIZEOF a178
02CC 2105  FFFF     823   ld r5,#SIZEOF a179
02D0 2105  FFFF     824   ld r5,#SIZEOF a180
02D4 2105  FFFF     825   ld r5,#SIZEOF a181
02D8 2105  FFFF     826   ld r5,#SIZEOF a182
02DC 2105  FFFF     827   ld r5,#SIZEOF a183
02E0 2105  FFFF     828   ld r5,#SIZEOF a184
02E4 2105  FFFF     829   ld r5,#SIZEOF a185
02E8 2105  FFFF     830   ld r5,#SIZEOF a186
02EC 2105  FFFF     831   ld r5,#SIZEOF a187
02F0 2105  FFFF     832   ld r5,#SIZEOF a188
02F4 2105  FFFF     833   ld r5,#SIZEOF a189
02F8 2105  FFFF     834   ld r5,#SIZEOF a190
02FC 2105  0000     835   ld r5,#SIZEOF a191
0300 2105  0000     836   ld r5,#SIZEOF a192
0304 2105  FFFF     837   ld r5,#SIZEOF a193
0308 2105  FFFF     838   ld r5,#SIZEOF a194
030C 2105  FFFF     839   ld r5,#SIZEOF a195
0310 2105  0000     840   ld r5,#SIZEOF a196
0314 2105  0000     841   ld r5,#SIZEOF a197
0318 2105  0000     842   ld r5,#SIZEOF a198
031C 2105  FFFF     843   ld r5,#SIZEOF a199
0320 2105  8000     844   ld r5,#SIZEOF a200
0324 2105  8001     845   ld r5,#SIZEOF a201
0328 2105  8005     846   ld r5,#SIZEOF a202
032C 2105  FFFB     847   ld r5,#SIZEOF a203
0330 2105  807F     848   ld r5,#SIZEOF a204
0334 2105  80FF     849   ld r5,#SIZEOF a205
0338 2105  FFFF     850   ld r5,#SIZEOF a206
033C 2105  FFFF     851   ld r5,#SIZEOF a207
0340 2105  8000     852   ld r5,#SIZEOF a208
0344 2105  D678     853   ld r5,#SIZEOF a209
0348 2105  FFFF     854   ld r5,#SIZEOF a210
034C 2105  8041     855   ld r5,#SIZEOF a211
0350 2105  C142     856   ld r5,#SIZEOF a212
0354 2105  8007     857   ld r5,#SIZEOF a213
0358 2105  FFFD     858   ld r5,#SIZEOF a214
035C 2105  8008     859   ld r5,#SIZEOF a215
0360 2105  0000     860   ld r5,#SIZEOF a216
0364 2105  0000     861   ld r5,#SIZEOF a217
0368 2105  8021     862   ld r5,#SIZEOF a218
036C 2105  8010     863   ld r5,#SIZEOF a219
0370 2105  8020     864   ld r5,#SIZEOF a220
0374 2105  0000     865   ld r5,#SIZEOF a221
0378 2105  0000     866   ld r5,#SIZEOF a222
037C 2105  0000     867   ld r5,#SIZEOF a223
0380 2105  8006     868   ld r5,#SIZEOF a224
0384 2105  5678     869   ld r5,#SIZEOF a225
0388 2105  5679     870   ld r5,#SIZEOF a226
038C 2105  567D     871   ld r5,#SIZEOF a227
0390 2105  FFFB     872   ld r5,#SIZEOF a228
0394 2105  567F     873   ld r5,#SIZEOF a229
0398 2105  56FF     874   ld r5,#SIZEOF a230
039C 2105  7FFF     875   ld r5,#SIZEOF a231
03A0 2105  FFFF     876   ld r5,#SIZEOF a232
03A4 2105  D678     877   ld r5,#SIZEOF a233
03A8 2105  5678     878   ld r5,#SIZEOF a234
03AC 2105  FFFF     879   ld r5,#SIZEOF a235
03B0 2105  5679     880   ld r5,#SIZEOF a236
03B4 2105  577A     881   ld r5,#SIZEOF a237
03B8 2105  567F     882   ld r5,#SIZEOF a238
03BC 2105  FFFD     883   ld r5,#SIZEOF a239
03C0 2105  5678     884   ld r5,#SIZEOF a240
03C4 2105  0000     885   ld r5,#SIZEOF a241
03C8 2105  0000     886   ld r5,#SIZEOF a242
03CC 2105  5679     887   ld r5,#SIZEOF a243
03D0 2105  5678     888   ld r5,#SIZEOF a244
03D4 2105  5678     889   ld r5,#SIZEOF a245
03D8 2105  0000     890   ld r5,#SIZEOF a246
03DC 2105  0000     891   ld r5,#SIZEOF a247
03E0 2105  0000     892   ld r5,#SIZEOF a248
03E4 2105  567E     893   ld r5,#SIZEOF a249
03E8 2105  FFFF     894   ld r5,#SIZEOF a250
03EC 2105  FFFF     895   ld r5,#SIZEOF a251
03F0 2105  FFFF     896   ld r5,#SIZEOF a252
03F4 2105  FFFF     897   ld r5,#SIZEOF a253
03F8 2105  FFFF     898   ld r5,#SIZEOF a254
03FC 2105  FFFF     899   ld r5,#SIZEOF a255
0400 2105  FFFF     900   ld r5,#SIZEOF a256
0404 2105  FFFF     901   ld r5,#SIZEOF a257
0408 2105  FFFF     902   ld r5,#SIZEOF a258
040C 2105  FFFF     903   ld r5,#SIZEOF a259
0410 2105  FFFF     904   ld r5,#SIZEOF a260
0414 2105  FFFF     905   ld r5,#SIZEOF a261
0418 2105  FFFF     906   ld r5,#SIZEOF a262
041C 2105  FFFF     907   ld r5,#SIZEOF a263
0420 2105  FFFF     908   ld r5,#SIZEOF a264
0424 2105  FFFF     909   ld r5,#SIZEOF a265
0428 2105  0000     910   ld r5,#SIZEOF a266
042C 2105  0000     911   ld r5,#SIZEOF a267
0430 2105  FFFF     912   ld r5,#SIZEOF a268
0434 2105  FFFF     913   ld r5,#SIZEOF a269
0438 2105  FFFF     914   ld r5,#SIZEOF a270
043C 2105  0000     915   ld r5,#SIZEOF a271
0440 2105  0000     916   ld r5,#SIZEOF a272
0444 2105  0000     917   ld r5,#SIZEOF a273
0448 2105  FFFF     918   ld r5,#SIZEOF a274
044C 2105  0041     919   ld r5,#SIZEOF a275
0450 2105  0041     920   ld r5,#SIZEOF a276
0454 2105  0045     921   ld r5,#SIZEOF a277
0458 2105  FFFB     922   ld r5,#SIZEOF a278
045C 2105  007F     923   ld r5,#SIZEOF a279
0460 2105  00FF     924   ld r5,#SIZEOF a280
0464 2105  7FFF     925   ld r5,#SIZEOF a281
0468 2105  FFFF     926   ld r5,#SIZEOF a282
046C 2105  8041     927   ld r5,#SIZEOF a283
0470 2105  5679     928   ld r5,#SIZEOF a284
0474 2105  FFFF     929   ld r5,#SIZEOF a285
0478 2105  0041     930   ld r5,#SIZEOF a286
047C 2105  4143     931   ld r5,#SIZEOF a287
0480 2105  0047     932   ld r5,#SIZEOF a288
0484 2105  FFFD     933   ld r5,#SIZEOF a289
0488 2105  0049     934   ld r5,#SIZEOF a290
048C 2105  0000     935   ld r5,#SIZEOF a291
0490 2105  0000     936   ld r5,#SIZEOF a292
0494 2105  0061     937   ld r5,#SIZEOF a293
0498 2105  0051     938   ld r5,#SIZEOF a294
049C 2105  0061     939   ld r5,#SIZEOF a295
04A0 2105  0000     940   ld r5,#SIZEOF a296
04A4 2105  0000     941   ld r5,#SIZEOF a297
04A8 2105  0000     942   ld r5,#SIZEOF a298
04AC 2105  0047     943   ld r5,#SIZEOF a299
04B0 2105  4142     944   ld r5,#SIZEOF a300
04B4 2105  4143     945   ld r5,#SIZEOF a301
04B8 2105  4147     946   ld r5,#SIZEOF a302
04BC 2105  FFFB     947   ld r5,#SIZEOF a303
04C0 2105  417F     948   ld r5,#SIZEOF a304
04C4 2105  41FF     949   ld r5,#SIZEOF a305
04C8 2105  7FFF     950   ld r5,#SIZEOF a306
04CC 2105  FFFF     951   ld r5,#SIZEOF a307
04D0 2105  C142     952   ld r5,#SIZEOF a308
04D4 2105  577A     953   ld r5,#SIZEOF a309
04D8 2105  FFFF     954   ld r5,#SIZEOF a310
04DC 2105  4143     955   ld r5,#SIZEOF a311
04E0 2105  4142     956   ld r5,#SIZEOF a312
04E4 2105  4147     957   ld r5,#SIZEOF a313
04E8 2105  FFFF     958   ld r5,#SIZEOF a314
04EC 2105  414A     959   ld r5,#SIZEOF a315
04F0 2105  0000     960   ld r5,#SIZEOF a316
04F4 2105  0000     961   ld r5,#SIZEOF a317
04F8 2105  4163     962   ld r5,#SIZEOF a318
04FC 2105  4152     963   ld r5,#SIZEOF a319
0500 2105  4162     964   ld r5,#SIZEOF a320
0504 2105  0000     965   ld r5,#SIZEOF a321
0508 2105  0000     966   ld r5,#SIZEOF a322
050C 2105  0000     967   ld r5,#SIZEOF a323
0510 2105  4146     968   ld r5,#SIZEOF a324
0514 2105  0007     969   ld r5,#SIZEOF a325
0518 2105  0007     970   ld r5,#SIZEOF a326
051C 2105  0007     971   ld r5,#SIZEOF a327
0520 2105  FFFF     972   ld r5,#SIZEOF a328
0524 2105  007F     973   ld r5,#SIZEOF a329
0528 2105  00FF     974   ld r5,#SIZEOF a330
052C 2105  7FFF     975   ld r5,#SIZEOF a331
0530 2105  FFFF     976   ld r5,#SIZEOF a332
0534 2105  8007     977   ld r5,#SIZEOF a333
0538 2105  567F     978   ld r5,#SIZEOF a334
053C 2105  FFFF     979   ld r5,#SIZEOF a335
0540 2105  0047     980   ld r5,#SIZEOF a336
0544 2105  4147     981   ld r5,#SIZEOF a337
0548 2105  0007     982   ld r5,#SIZEOF a338
054C 2105  FFFF     983   ld r5,#SIZEOF a339
0550 2105  000F     984   ld r5,#SIZEOF a340
0554 2105  0000     985   ld r5,#SIZEOF a341
0558 2105  0000     986   ld r5,#SIZEOF a342
055C 2105  0027     987   ld r5,#SIZEOF a343
0560 2105  0017     988   ld r5,#SIZEOF a344
0564 2105  0027     989   ld r5,#SIZEOF a345
0568 2105  0000     990   ld r5,#SIZEOF a346
056C 2105  0000     991   ld r5,#SIZEOF a347
0570 2105  0000     992   ld r5,#SIZEOF a348
0574 2105  0007     993   ld r5,#SIZEOF a349
0578 2105  FFFD     994   ld r5,#SIZEOF a350
057C 2105  FFFD     995   ld r5,#SIZEOF a351
0580 2105  FFFD     996   ld r5,#SIZEOF a352
0584 2105  FFFF     997   ld r5,#SIZEOF a353
0588 2105  FFFF     998   ld r5,#SIZEOF a354
058C 2105  FFFF     999   ld r5,#SIZEOF a355
0590 2105  FFFF    1000   ld r5,#SIZEOF a356
0594 2105  FFFF    1001   ld r5,#SIZEOF a357
0598 2105  FFFD    1002   ld r5,#SIZEOF a358
059C 2105  FFFD    1003   ld r5,#SIZEOF a359
05A0 2105  FFFF    1004   ld r5,#SIZEOF a360
05A4 2105  FFFD    1005   ld r5,#SIZEOF a361
05A8 2105  FFFF    1006   ld r5,#SIZEOF a362
05AC 2105  FFFF    1007   ld r5,#SIZEOF a363
05B0 2105  FFFD    1008   ld r5,#SIZEOF a364
05B4 2105  FFFD    1009   ld r5,#SIZEOF a365
05B8 2105  0000    1010   ld r5,#SIZEOF a366
05BC 2105  0000    1011   ld r5,#SIZEOF a367
05C0 2105  FFFD    1012   ld r5,#SIZEOF a368
05C4 2105  FFFD    1013   ld r5,#SIZEOF a369
05C8 2105  FFFD    1014   ld r5,#SIZEOF a370
05CC 2105  0000    1015   ld r5,#SIZEOF a371
05D0 2105  0000    1016   ld r5,#SIZEOF a372
05D4 2105  0000    1017   ld r5,#SIZEOF a373
05D8 2105  FFFF    1018   ld r5,#SIZEOF a374
05DC 2105  0008    1019   ld r5,#SIZEOF a375
05E0 2105  0009    1020   ld r5,#SIZEOF a376
05E4 2105  000D    1021   ld r5,#SIZEOF a377
05E8 2105  FFFB    1022   ld r5,#SIZEOF a378
05EC 2105  007F    1023   ld r5,#SIZEOF a379
05F0 2105  00FF    1024   ld r5,#SIZEOF a380
05F4 2105  7FFF    1025   ld r5,#SIZEOF a381
05F8 2105  FFFF    1026   ld r5,#SIZEOF a382
05FC 2105  8008    1027   ld r5,#SIZEOF a383
0600 2105  5678    1028   ld r5,#SIZEOF a384
0604 2105  FFFF    1029   ld r5,#SIZEOF a385
0608 2105  0049    1030   ld r5,#SIZEOF a386
060C 2105  414A    1031   ld r5,#SIZEOF a387
0610 2105  000F    1032   ld r5,#SIZEOF a388
0614 2105  FFFD    1033   ld r5,#SIZEOF a389
0618 2105  0008    1034   ld r5,#SIZEOF a390
061C 2105  0000    1035   ld r5,#SIZEOF a391
0620 2105  0000    1036   ld r5,#SIZEOF a392
0624 2105  0029    1037   ld r5,#SIZEOF a393
0628 2105  0018    1038   ld r5,#SIZEOF a394
062C 2105  0028    1039   ld r5,#SIZEOF a395
0630 2105  0000    1040   ld r5,#SIZEOF a396
0634 2105  0000    1041   ld r5,#SIZEOF a397
0638 2105  0000    1042   ld r5,#SIZEOF a398
063C 2105  000E    1043   ld r5,#SIZEOF a399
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
0708 2105  0021    1094   ld r5,#SIZEOF a450
070C 2105  0021    1095   ld r5,#SIZEOF a451
0710 2105  0025    1096   ld r5,#SIZEOF a452
0714 2105  FFFB    1097   ld r5,#SIZEOF a453
0718 2105  007F    1098   ld r5,#SIZEOF a454
071C 2105  00FF    1099   ld r5,#SIZEOF a455
0720 2105  7FFF    1100   ld r5,#SIZEOF a456
0724 2105  FFFF    1101   ld r5,#SIZEOF a457
0728 2105  8021    1102   ld r5,#SIZEOF a458
072C 2105  5679    1103   ld r5,#SIZEOF a459
0730 2105  FFFF    1104   ld r5,#SIZEOF a460
0734 2105  0061    1105   ld r5,#SIZEOF a461
0738 2105  4163    1106   ld r5,#SIZEOF a462
073C 2105  0027    1107   ld r5,#SIZEOF a463
0740 2105  FFFD    1108   ld r5,#SIZEOF a464
0744 2105  0029    1109   ld r5,#SIZEOF a465
0748 2105  0000    1110   ld r5,#SIZEOF a466
074C 2105  0000    1111   ld r5,#SIZEOF a467
0750 2105  0021    1112   ld r5,#SIZEOF a468
0754 2105  0031    1113   ld r5,#SIZEOF a469
0758 2105  0021    1114   ld r5,#SIZEOF a470
075C 2105  0000    1115   ld r5,#SIZEOF a471
0760 2105  0000    1116   ld r5,#SIZEOF a472
0764 2105  0000    1117   ld r5,#SIZEOF a473
0768 2105  0027    1118   ld r5,#SIZEOF a474
076C 2105  0010    1119   ld r5,#SIZEOF a475
0770 2105  0011    1120   ld r5,#SIZEOF a476
0774 2105  0015    1121   ld r5,#SIZEOF a477
0778 2105  FFFB    1122   ld r5,#SIZEOF a478
077C 2105  007F    1123   ld r5,#SIZEOF a479
0780 2105  00FF    1124   ld r5,#SIZEOF a480
0784 2105  7FFF    1125   ld r5,#SIZEOF a481
0788 2105  FFFF    1126   ld r5,#SIZEOF a482
078C 2105  8010    1127   ld r5,#SIZEOF a483
0790 2105  5678    1128   ld r5,#SIZEOF a484
0794 2105  FFFF    1129   ld r5,#SIZEOF a485
0798 2105  0051    1130   ld r5,#SIZEOF a486
079C 2105  4152    1131   ld r5,#SIZEOF a487
07A0 2105  0017    1132   ld r5,#SIZEOF a488
07A4 2105  FFFD    1133   ld r5,#SIZEOF a489
07A8 2105  0018    1134   ld r5,#SIZEOF a490
07AC 2105  0000    1135   ld r5,#SIZEOF a491
07B0 2105  0000    1136   ld r5,#SIZEOF a492
07B4 2105  0031    1137   ld r5,#SIZEOF a493
07B8 2105  0010    1138   ld r5,#SIZEOF a494
07BC 2105  0030    1139   ld r5,#SIZEOF a495
07C0 2105  0000    1140   ld r5,#SIZEOF a496
07C4 2105  0000    1141   ld r5,#SIZEOF a497
07C8 2105  0000    1142   ld r5,#SIZEOF a498
07CC 2105  0016    1143   ld r5,#SIZEOF a499
07D0 2105  0020    1144   ld r5,#SIZEOF a500
07D4 2105  0021    1145   ld r5,#SIZEOF a501
07D8 2105  0025    1146   ld r5,#SIZEOF a502
07DC 2105  FFFB    1147   ld r5,#SIZEOF a503
07E0 2105  007F    1148   ld r5,#SIZEOF a504
07E4 2105  00FF    1149   ld r5,#SIZEOF a505
07E8 2105  7FFF    1150   ld r5,#SIZEOF a506
07EC 2105  FFFF    1151   ld r5,#SIZEOF a507
07F0 2105  8020    1152   ld r5,#SIZEOF a508
07F4 2105  5678    1153   ld r5,#SIZEOF a509
07F8 2105  FFFF    1154   ld r5,#SIZEOF a510
07FC 2105  0061    1155   ld r5,#SIZEOF a511
0800 2105  4162    1156   ld r5,#SIZEOF a512
0804 2105  0027    1157   ld r5,#SIZEOF a513
0808 2105  FFFD    1158   ld r5,#SIZEOF a514
080C 2105  0028    1159   ld r5,#SIZEOF a515
0810 2105  0000    1160   ld r5,#SIZEOF a516
0814 2105  0000    1161   ld r5,#SIZEOF a517
0818 2105  0021    1162   ld r5,#SIZEOF a518
081C 2105  0030    1163   ld r5,#SIZEOF a519
0820 2105  0020    1164   ld r5,#SIZEOF a520
0824 2105  0000    1165   ld r5,#SIZEOF a521
0828 2105  0000    1166   ld r5,#SIZEOF a522
082C 2105  0000    1167   ld r5,#SIZEOF a523
0830 2105  0026    1168   ld r5,#SIZEOF a524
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
0960 2105  0006    1244   ld r5,#SIZEOF a600
0964 2105  0007    1245   ld r5,#SIZEOF a601
0968 2105  0007    1246   ld r5,#SIZEOF a602
096C 2105  FFFF    1247   ld r5,#SIZEOF a603
0970 2105  007F    1248   ld r5,#SIZEOF a604
0974 2105  00FF    1249   ld r5,#SIZEOF a605
0978 2105  7FFF    1250   ld r5,#SIZEOF a606
097C 2105  FFFF    1251   ld r5,#SIZEOF a607
0980 2105  8006    1252   ld r5,#SIZEOF a608
0984 2105  567E    1253   ld r5,#SIZEOF a609
0988 2105  FFFF    1254   ld r5,#SIZEOF a610
098C 2105  0047    1255   ld r5,#SIZEOF a611
0990 2105  4146    1256   ld r5,#SIZEOF a612
0994 2105  0007    1257   ld r5,#SIZEOF a613
0998 2105  FFFF    1258   ld r5,#SIZEOF a614
099C 2105  000E    1259   ld r5,#SIZEOF a615
09A0 2105  0000    1260   ld r5,#SIZEOF a616
09A4 2105  0000    1261   ld r5,#SIZEOF a617
09A8 2105  0027    1262   ld r5,#SIZEOF a618
09AC 2105  0016    1263   ld r5,#SIZEOF a619
09B0 2105  0026    1264   ld r5,#SIZEOF a620
09B4 2105  0000    1265   ld r5,#SIZEOF a621
09B8 2105  0000    1266   ld r5,#SIZEOF a622
09BC 2105  0000    1267   ld r5,#SIZEOF a623
09C0 2105  0006    1268   ld r5,#SIZEOF a624
                   1269 fwd:
09C4 9E08          1270   ret
09C6               1271 END tproc
                   1272 GLOBAL
E48C               1273   dZ WORD
                   1274 END t

 225 errors
Assembly complete
