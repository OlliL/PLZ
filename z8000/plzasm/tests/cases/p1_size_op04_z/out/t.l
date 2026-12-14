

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
000A                 16   a000 ARRAY [0 MOD 0 BYTE]
000A                 17   a001 ARRAY [0 MOD 1 BYTE]
000A                 18   a002 ARRAY [0 MOD 5 BYTE]
000A                 19   a003 ARRAY [0 MOD -5 BYTE]
000A                 20   a004 ARRAY [0 MOD %7F BYTE]
000A                 21   a005 ARRAY [0 MOD %FF BYTE]
000A                 22   a006 ARRAY [0 MOD %7FFF BYTE]
000A                 23   a007 ARRAY [0 MOD %FFFF BYTE]
000A                 24   a008 ARRAY [0 MOD %8000 BYTE]
000A                 25   a009 ARRAY [0 MOD %12345678 BYTE]
000A                 26   a010 ARRAY [0 MOD %FFFFFFFF BYTE]
000A                 27   a011 ARRAY [0 MOD 'A' BYTE]
000A                 28   a012 ARRAY [0 MOD 'AB' BYTE]
000A                 29   a013 ARRAY [0 MOD K BYTE]
000A                 30   a014 ARRAY [0 MOD KN BYTE]
000A                 31   a015 ARRAY [0 MOD SIZEOF REC BYTE]
000A                 32   a016 ARRAY [0 MOD xdat BYTE]
             **** ERROR   65
000A                 33   a017 ARRAY [0 MOD other BYTE]
             **** ERROR   65
000A                 34   a018 ARRAY [0 MOD 33 BYTE]
000A                 35   a019 ARRAY [0 MOD 16 BYTE]
000A                 36   a020 ARRAY [0 MOD 32 BYTE]
000A                 37   a021 ARRAY [0 MOD dA BYTE]
             **** ERROR   65
000A                 38   a022 ARRAY [0 MOD dB BYTE]
             **** ERROR   65
000A                 39   a023 ARRAY [0 MOD dZ BYTE]
             **** ERROR   65
000A                 40   a024 ARRAY [0 MOD SIZEOF dB BYTE]
000A                 41   a025 ARRAY [1 MOD 0 BYTE]
000A                 42   a026 ARRAY [1 MOD 1 BYTE]
000A                 43   a027 ARRAY [1 MOD 5 BYTE]
000B                 44   a028 ARRAY [1 MOD -5 BYTE]
000C                 45   a029 ARRAY [1 MOD %7F BYTE]
000D                 46   a030 ARRAY [1 MOD %FF BYTE]
000E                 47   a031 ARRAY [1 MOD %7FFF BYTE]
000F                 48   a032 ARRAY [1 MOD %FFFF BYTE]
0010                 49   a033 ARRAY [1 MOD %8000 BYTE]
0011                 50   a034 ARRAY [1 MOD %12345678 BYTE]
0012                 51   a035 ARRAY [1 MOD %FFFFFFFF BYTE]
0013                 52   a036 ARRAY [1 MOD 'A' BYTE]
0014                 53   a037 ARRAY [1 MOD 'AB' BYTE]
0015                 54   a038 ARRAY [1 MOD K BYTE]
0016                 55   a039 ARRAY [1 MOD KN BYTE]
0017                 56   a040 ARRAY [1 MOD SIZEOF REC BYTE]
0018                 57   a041 ARRAY [1 MOD xdat BYTE]
             **** ERROR   65
0018                 58   a042 ARRAY [1 MOD other BYTE]
             **** ERROR   65
0018                 59   a043 ARRAY [1 MOD 33 BYTE]
0019                 60   a044 ARRAY [1 MOD 16 BYTE]
001A                 61   a045 ARRAY [1 MOD 32 BYTE]
001B                 62   a046 ARRAY [1 MOD dA BYTE]
             **** ERROR   65
001B                 63   a047 ARRAY [1 MOD dB BYTE]
             **** ERROR   65
001B                 64   a048 ARRAY [1 MOD dZ BYTE]
             **** ERROR   65
001B                 65   a049 ARRAY [1 MOD SIZEOF dB BYTE]
001C                 66   a050 ARRAY [5 MOD 0 BYTE]
001C                 67   a051 ARRAY [5 MOD 1 BYTE]
001C                 68   a052 ARRAY [5 MOD 5 BYTE]
001C                 69   a053 ARRAY [5 MOD -5 BYTE]
0021                 70   a054 ARRAY [5 MOD %7F BYTE]
0026                 71   a055 ARRAY [5 MOD %FF BYTE]
002B                 72   a056 ARRAY [5 MOD %7FFF BYTE]
0030                 73   a057 ARRAY [5 MOD %FFFF BYTE]
0035                 74   a058 ARRAY [5 MOD %8000 BYTE]
003A                 75   a059 ARRAY [5 MOD %12345678 BYTE]
003F                 76   a060 ARRAY [5 MOD %FFFFFFFF BYTE]
0044                 77   a061 ARRAY [5 MOD 'A' BYTE]
0049                 78   a062 ARRAY [5 MOD 'AB' BYTE]
004E                 79   a063 ARRAY [5 MOD K BYTE]
0053                 80   a064 ARRAY [5 MOD KN BYTE]
0058                 81   a065 ARRAY [5 MOD SIZEOF REC BYTE]
005D                 82   a066 ARRAY [5 MOD xdat BYTE]
             **** ERROR   65
005D                 83   a067 ARRAY [5 MOD other BYTE]
             **** ERROR   65
005D                 84   a068 ARRAY [5 MOD 33 BYTE]
0062                 85   a069 ARRAY [5 MOD 16 BYTE]
0067                 86   a070 ARRAY [5 MOD 32 BYTE]
006C                 87   a071 ARRAY [5 MOD dA BYTE]
             **** ERROR   65
006C                 88   a072 ARRAY [5 MOD dB BYTE]
             **** ERROR   65
006C                 89   a073 ARRAY [5 MOD dZ BYTE]
             **** ERROR   65
006C                 90   a074 ARRAY [5 MOD SIZEOF dB BYTE]
0071                 91   a075 ARRAY [-5 MOD 0 BYTE]
0071                 92   a076 ARRAY [-5 MOD 1 BYTE]
0071                 93   a077 ARRAY [-5 MOD 5 BYTE]
0072                 94   a078 ARRAY [-5 MOD -5 BYTE]
0072                 95   a079 ARRAY [-5 MOD %7F BYTE]
007D                 96   a080 ARRAY [-5 MOD %FF BYTE]
0178                 97   a081 ARRAY [-5 MOD %7FFF BYTE]
8176                 98   a082 ARRAY [-5 MOD %FFFF BYTE]
8171                 99   a083 ARRAY [-5 MOD %8000 BYTE]
016C                100   a084 ARRAY [-5 MOD %12345678 BYTE]
46D7                101   a085 ARRAY [-5 MOD %FFFFFFFF BYTE]
46D2                102   a086 ARRAY [-5 MOD 'A' BYTE]
470A                103   a087 ARRAY [-5 MOD 'AB' BYTE]
5ABF                104   a088 ARRAY [-5 MOD K BYTE]
5AC5                105   a089 ARRAY [-5 MOD KN BYTE]
5AC0                106   a090 ARRAY [-5 MOD SIZEOF REC BYTE]
5AC3                107   a091 ARRAY [-5 MOD xdat BYTE]
             **** ERROR   65
5AC3                108   a092 ARRAY [-5 MOD other BYTE]
             **** ERROR   65
5AC3                109   a093 ARRAY [-5 MOD 33 BYTE]
5AE3                110   a094 ARRAY [-5 MOD 16 BYTE]
5AEE                111   a095 ARRAY [-5 MOD 32 BYTE]
5B09                112   a096 ARRAY [-5 MOD dA BYTE]
             **** ERROR   65
5B09                113   a097 ARRAY [-5 MOD dB BYTE]
             **** ERROR   65
5B09                114   a098 ARRAY [-5 MOD dZ BYTE]
             **** ERROR   65
5B09                115   a099 ARRAY [-5 MOD SIZEOF dB BYTE]
5B0E                116   a100 ARRAY [%7F MOD 0 BYTE]
5B0E                117   a101 ARRAY [%7F MOD 1 BYTE]
5B0E                118   a102 ARRAY [%7F MOD 5 BYTE]
5B10                119   a103 ARRAY [%7F MOD -5 BYTE]
5B8F                120   a104 ARRAY [%7F MOD %7F BYTE]
5B8F                121   a105 ARRAY [%7F MOD %FF BYTE]
5C0E                122   a106 ARRAY [%7F MOD %7FFF BYTE]
5C8D                123   a107 ARRAY [%7F MOD %FFFF BYTE]
5D0C                124   a108 ARRAY [%7F MOD %8000 BYTE]
5D8B                125   a109 ARRAY [%7F MOD %12345678 BYTE]
5E0A                126   a110 ARRAY [%7F MOD %FFFFFFFF BYTE]
5E89                127   a111 ARRAY [%7F MOD 'A' BYTE]
5EC7                128   a112 ARRAY [%7F MOD 'AB' BYTE]
5F46                129   a113 ARRAY [%7F MOD K BYTE]
5F47                130   a114 ARRAY [%7F MOD KN BYTE]
5FC6                131   a115 ARRAY [%7F MOD SIZEOF REC BYTE]
5FCD                132   a116 ARRAY [%7F MOD xdat BYTE]
             **** ERROR   65
5FCD                133   a117 ARRAY [%7F MOD other BYTE]
             **** ERROR   65
5FCD                134   a118 ARRAY [%7F MOD 33 BYTE]
5FE9                135   a119 ARRAY [%7F MOD 16 BYTE]
5FF8                136   a120 ARRAY [%7F MOD 32 BYTE]
6017                137   a121 ARRAY [%7F MOD dA BYTE]
             **** ERROR   65
6017                138   a122 ARRAY [%7F MOD dB BYTE]
             **** ERROR   65
6017                139   a123 ARRAY [%7F MOD dZ BYTE]
             **** ERROR   65
6017                140   a124 ARRAY [%7F MOD SIZEOF dB BYTE]
6018                141   a125 ARRAY [%FF MOD 0 BYTE]
6018                142   a126 ARRAY [%FF MOD 1 BYTE]
6018                143   a127 ARRAY [%FF MOD 5 BYTE]
6018                144   a128 ARRAY [%FF MOD -5 BYTE]
6117                145   a129 ARRAY [%FF MOD %7F BYTE]
6118                146   a130 ARRAY [%FF MOD %FF BYTE]
6118                147   a131 ARRAY [%FF MOD %7FFF BYTE]
6217                148   a132 ARRAY [%FF MOD %FFFF BYTE]
6316                149   a133 ARRAY [%FF MOD %8000 BYTE]
6415                150   a134 ARRAY [%FF MOD %12345678 BYTE]
6514                151   a135 ARRAY [%FF MOD %FFFFFFFF BYTE]
6613                152   a136 ARRAY [%FF MOD 'A' BYTE]
664F                153   a137 ARRAY [%FF MOD 'AB' BYTE]
674E                154   a138 ARRAY [%FF MOD K BYTE]
6751                155   a139 ARRAY [%FF MOD KN BYTE]
6850                156   a140 ARRAY [%FF MOD SIZEOF REC BYTE]
6857                157   a141 ARRAY [%FF MOD xdat BYTE]
             **** ERROR   65
6857                158   a142 ARRAY [%FF MOD other BYTE]
             **** ERROR   65
6857                159   a143 ARRAY [%FF MOD 33 BYTE]
686F                160   a144 ARRAY [%FF MOD 16 BYTE]
687E                161   a145 ARRAY [%FF MOD 32 BYTE]
689D                162   a146 ARRAY [%FF MOD dA BYTE]
             **** ERROR   65
689D                163   a147 ARRAY [%FF MOD dB BYTE]
             **** ERROR   65
689D                164   a148 ARRAY [%FF MOD dZ BYTE]
             **** ERROR   65
689D                165   a149 ARRAY [%FF MOD SIZEOF dB BYTE]
68A0                166   a150 ARRAY [%7FFF MOD 0 BYTE]
68A0                167   a151 ARRAY [%7FFF MOD 1 BYTE]
68A0                168   a152 ARRAY [%7FFF MOD 5 BYTE]
68A2                169   a153 ARRAY [%7FFF MOD -5 BYTE]
E8A1                170   a154 ARRAY [%7FFF MOD %7F BYTE]
E8A2                171   a155 ARRAY [%7FFF MOD %FF BYTE]
E921                172   a156 ARRAY [%7FFF MOD %7FFF BYTE]
E921                173   a157 ARRAY [%7FFF MOD %FFFF BYTE]
6920                174   a158 ARRAY [%7FFF MOD %8000 BYTE]
E91F                175   a159 ARRAY [%7FFF MOD %12345678 BYTE]
691E                176   a160 ARRAY [%7FFF MOD %FFFFFFFF BYTE]
E91D                177   a161 ARRAY [%7FFF MOD 'A' BYTE]
E924                178   a162 ARRAY [%7FFF MOD 'AB' BYTE]
27E1                179   a163 ARRAY [%7FFF MOD K BYTE]
27E1                180   a164 ARRAY [%7FFF MOD KN BYTE]
A7E0                181   a165 ARRAY [%7FFF MOD SIZEOF REC BYTE]
A7E7                182   a166 ARRAY [%7FFF MOD xdat BYTE]
             **** ERROR   65
A7E7                183   a167 ARRAY [%7FFF MOD other BYTE]
             **** ERROR   65
A7E7                184   a168 ARRAY [%7FFF MOD 33 BYTE]
A806                185   a169 ARRAY [%7FFF MOD 16 BYTE]
A815                186   a170 ARRAY [%7FFF MOD 32 BYTE]
A834                187   a171 ARRAY [%7FFF MOD dA BYTE]
             **** ERROR   65
A834                188   a172 ARRAY [%7FFF MOD dB BYTE]
             **** ERROR   65
A834                189   a173 ARRAY [%7FFF MOD dZ BYTE]
             **** ERROR   65
A834                190   a174 ARRAY [%7FFF MOD SIZEOF dB BYTE]
A835                191   a175 ARRAY [%FFFF MOD 0 BYTE]
A835                192   a176 ARRAY [%FFFF MOD 1 BYTE]
A835                193   a177 ARRAY [%FFFF MOD 5 BYTE]
A835                194   a178 ARRAY [%FFFF MOD -5 BYTE]
A834                195   a179 ARRAY [%FFFF MOD %7F BYTE]
A837                196   a180 ARRAY [%FFFF MOD %FF BYTE]
A837                197   a181 ARRAY [%FFFF MOD %7FFF BYTE]
A838                198   a182 ARRAY [%FFFF MOD %FFFF BYTE]
A838                199   a183 ARRAY [%FFFF MOD %8000 BYTE]
2837                200   a184 ARRAY [%FFFF MOD %12345678 BYTE]
2836                201   a185 ARRAY [%FFFF MOD %FFFFFFFF BYTE]
2835                202   a186 ARRAY [%FFFF MOD 'A' BYTE]
2844                203   a187 ARRAY [%FFFF MOD 'AB' BYTE]
647D                204   a188 ARRAY [%FFFF MOD K BYTE]
647E                205   a189 ARRAY [%FFFF MOD KN BYTE]
647D                206   a190 ARRAY [%FFFF MOD SIZEOF REC BYTE]
6484                207   a191 ARRAY [%FFFF MOD xdat BYTE]
             **** ERROR   65
6484                208   a192 ARRAY [%FFFF MOD other BYTE]
             **** ERROR   65
6484                209   a193 ARRAY [%FFFF MOD 33 BYTE]
64A2                210   a194 ARRAY [%FFFF MOD 16 BYTE]
64B1                211   a195 ARRAY [%FFFF MOD 32 BYTE]
64D0                212   a196 ARRAY [%FFFF MOD dA BYTE]
             **** ERROR   65
64D0                213   a197 ARRAY [%FFFF MOD dB BYTE]
             **** ERROR   65
64D0                214   a198 ARRAY [%FFFF MOD dZ BYTE]
             **** ERROR   65
64D0                215   a199 ARRAY [%FFFF MOD SIZEOF dB BYTE]
64D3                216   a200 ARRAY [%8000 MOD 0 BYTE]
64D3                217   a201 ARRAY [%8000 MOD 1 BYTE]
64D3                218   a202 ARRAY [%8000 MOD 5 BYTE]
64D6                219   a203 ARRAY [%8000 MOD -5 BYTE]
E4D6                220   a204 ARRAY [%8000 MOD %7F BYTE]
E4D8                221   a205 ARRAY [%8000 MOD %FF BYTE]
E558                222   a206 ARRAY [%8000 MOD %7FFF BYTE]
E559                223   a207 ARRAY [%8000 MOD %FFFF BYTE]
6559                224   a208 ARRAY [%8000 MOD %8000 BYTE]
6559                225   a209 ARRAY [%8000 MOD %12345678 BYTE]
E559                226   a210 ARRAY [%8000 MOD %FFFFFFFF BYTE]
6559                227   a211 ARRAY [%8000 MOD 'A' BYTE]
6561                228   a212 ARRAY [%8000 MOD 'AB' BYTE]
A41F                229   a213 ARRAY [%8000 MOD K BYTE]
A420                230   a214 ARRAY [%8000 MOD KN BYTE]
2420                231   a215 ARRAY [%8000 MOD SIZEOF REC BYTE]
2420                232   a216 ARRAY [%8000 MOD xdat BYTE]
             **** ERROR   65
2420                233   a217 ARRAY [%8000 MOD other BYTE]
             **** ERROR   65
2420                234   a218 ARRAY [%8000 MOD 33 BYTE]
2440                235   a219 ARRAY [%8000 MOD 16 BYTE]
2440                236   a220 ARRAY [%8000 MOD 32 BYTE]
2440                237   a221 ARRAY [%8000 MOD dA BYTE]
             **** ERROR   65
2440                238   a222 ARRAY [%8000 MOD dB BYTE]
             **** ERROR   65
2440                239   a223 ARRAY [%8000 MOD dZ BYTE]
             **** ERROR   65
2440                240   a224 ARRAY [%8000 MOD SIZEOF dB BYTE]
2442                241   a225 ARRAY [%12345678 MOD 0 BYTE]
2442                242   a226 ARRAY [%12345678 MOD 1 BYTE]
2442                243   a227 ARRAY [%12345678 MOD 5 BYTE]
2443                244   a228 ARRAY [%12345678 MOD -5 BYTE]
7ABB                245   a229 ARRAY [%12345678 MOD %7F BYTE]
7AC4                246   a230 ARRAY [%12345678 MOD %FF BYTE]
7AD9                247   a231 ARRAY [%12345678 MOD %7FFF BYTE]
F5B9                248   a232 ARRAY [%12345678 MOD %FFFF BYTE]
5E65                249   a233 ARRAY [%12345678 MOD %8000 BYTE]
B4DD                250   a234 ARRAY [%12345678 MOD %12345678 BYTE]
B4DD                251   a235 ARRAY [%12345678 MOD %FFFFFFFF BYTE]
0B55                252   a236 ARRAY [%12345678 MOD 'A' BYTE]
0B7E                253   a237 ARRAY [%12345678 MOD 'AB' BYTE]
0EA2                254   a238 ARRAY [%12345678 MOD K BYTE]
0EA7                255   a239 ARRAY [%12345678 MOD KN BYTE]
651F                256   a240 ARRAY [%12345678 MOD SIZEOF REC BYTE]
651F                257   a241 ARRAY [%12345678 MOD xdat BYTE]
             **** ERROR   65
651F                258   a242 ARRAY [%12345678 MOD other BYTE]
             **** ERROR   65
651F                259   a243 ARRAY [%12345678 MOD 33 BYTE]
652B                260   a244 ARRAY [%12345678 MOD 16 BYTE]
6533                261   a245 ARRAY [%12345678 MOD 32 BYTE]
654B                262   a246 ARRAY [%12345678 MOD dA BYTE]
             **** ERROR   65
654B                263   a247 ARRAY [%12345678 MOD dB BYTE]
             **** ERROR   65
654B                264   a248 ARRAY [%12345678 MOD dZ BYTE]
             **** ERROR   65
654B                265   a249 ARRAY [%12345678 MOD SIZEOF dB BYTE]
654B                266   a250 ARRAY [%FFFFFFFF MOD 0 BYTE]
654B                267   a251 ARRAY [%FFFFFFFF MOD 1 BYTE]
654B                268   a252 ARRAY [%FFFFFFFF MOD 5 BYTE]
654B                269   a253 ARRAY [%FFFFFFFF MOD -5 BYTE]
654F                270   a254 ARRAY [%FFFFFFFF MOD %7F BYTE]
655E                271   a255 ARRAY [%FFFFFFFF MOD %FF BYTE]
655E                272   a256 ARRAY [%FFFFFFFF MOD %7FFF BYTE]
6561                273   a257 ARRAY [%FFFFFFFF MOD %FFFF BYTE]
6561                274   a258 ARRAY [%FFFFFFFF MOD %8000 BYTE]
E560                275   a259 ARRAY [%FFFFFFFF MOD %12345678 BYTE]
2ACF                276   a260 ARRAY [%FFFFFFFF MOD %FFFFFFFF BYTE]
2ACF                277   a261 ARRAY [%FFFFFFFF MOD 'A' BYTE]
2B0B                278   a262 ARRAY [%FFFFFFFF MOD 'AB' BYTE]
3EC4                279   a263 ARRAY [%FFFFFFFF MOD K BYTE]
3EC7                280   a264 ARRAY [%FFFFFFFF MOD KN BYTE]
3EC9                281   a265 ARRAY [%FFFFFFFF MOD SIZEOF REC BYTE]
3ED0                282   a266 ARRAY [%FFFFFFFF MOD xdat BYTE]
             **** ERROR   65
3ED0                283   a267 ARRAY [%FFFFFFFF MOD other BYTE]
             **** ERROR   65
3ED0                284   a268 ARRAY [%FFFFFFFF MOD 33 BYTE]
3ED3                285   a269 ARRAY [%FFFFFFFF MOD 16 BYTE]
3EE2                286   a270 ARRAY [%FFFFFFFF MOD 32 BYTE]
3F01                287   a271 ARRAY [%FFFFFFFF MOD dA BYTE]
             **** ERROR   65
3F01                288   a272 ARRAY [%FFFFFFFF MOD dB BYTE]
             **** ERROR   65
3F01                289   a273 ARRAY [%FFFFFFFF MOD dZ BYTE]
             **** ERROR   65
3F01                290   a274 ARRAY [%FFFFFFFF MOD SIZEOF dB BYTE]
3F04                291   a275 ARRAY ['A' MOD 0 BYTE]
3F04                292   a276 ARRAY ['A' MOD 1 BYTE]
3F04                293   a277 ARRAY ['A' MOD 5 BYTE]
3F04                294   a278 ARRAY ['A' MOD -5 BYTE]
3F45                295   a279 ARRAY ['A' MOD %7F BYTE]
3F86                296   a280 ARRAY ['A' MOD %FF BYTE]
3FC7                297   a281 ARRAY ['A' MOD %7FFF BYTE]
4008                298   a282 ARRAY ['A' MOD %FFFF BYTE]
4049                299   a283 ARRAY ['A' MOD %8000 BYTE]
408A                300   a284 ARRAY ['A' MOD %12345678 BYTE]
40CB                301   a285 ARRAY ['A' MOD %FFFFFFFF BYTE]
410C                302   a286 ARRAY ['A' MOD 'A' BYTE]
410C                303   a287 ARRAY ['A' MOD 'AB' BYTE]
414D                304   a288 ARRAY ['A' MOD K BYTE]
414F                305   a289 ARRAY ['A' MOD KN BYTE]
4190                306   a290 ARRAY ['A' MOD SIZEOF REC BYTE]
4191                307   a291 ARRAY ['A' MOD xdat BYTE]
             **** ERROR   65
4191                308   a292 ARRAY ['A' MOD other BYTE]
             **** ERROR   65
4191                309   a293 ARRAY ['A' MOD 33 BYTE]
41B1                310   a294 ARRAY ['A' MOD 16 BYTE]
41B2                311   a295 ARRAY ['A' MOD 32 BYTE]
41B3                312   a296 ARRAY ['A' MOD dA BYTE]
             **** ERROR   65
41B3                313   a297 ARRAY ['A' MOD dB BYTE]
             **** ERROR   65
41B3                314   a298 ARRAY ['A' MOD dZ BYTE]
             **** ERROR   65
41B3                315   a299 ARRAY ['A' MOD SIZEOF dB BYTE]
41B8                316   a300 ARRAY ['AB' MOD 0 BYTE]
41B8                317   a301 ARRAY ['AB' MOD 1 BYTE]
41B8                318   a302 ARRAY ['AB' MOD 5 BYTE]
41B9                319   a303 ARRAY ['AB' MOD -5 BYTE]
82FB                320   a304 ARRAY ['AB' MOD %7F BYTE]
8340                321   a305 ARRAY ['AB' MOD %FF BYTE]
83C3                322   a306 ARRAY ['AB' MOD %7FFF BYTE]
C505                323   a307 ARRAY ['AB' MOD %FFFF BYTE]
0647                324   a308 ARRAY ['AB' MOD %8000 BYTE]
4789                325   a309 ARRAY ['AB' MOD %12345678 BYTE]
88CB                326   a310 ARRAY ['AB' MOD %FFFFFFFF BYTE]
CA0D                327   a311 ARRAY ['AB' MOD 'A' BYTE]
CA0E                328   a312 ARRAY ['AB' MOD 'AB' BYTE]
CA0E                329   a313 ARRAY ['AB' MOD K BYTE]
CA12                330   a314 ARRAY ['AB' MOD KN BYTE]
0B54                331   a315 ARRAY ['AB' MOD SIZEOF REC BYTE]
0B56                332   a316 ARRAY ['AB' MOD xdat BYTE]
             **** ERROR   65
0B56                333   a317 ARRAY ['AB' MOD other BYTE]
             **** ERROR   65
0B56                334   a318 ARRAY ['AB' MOD 33 BYTE]
0B5E                335   a319 ARRAY ['AB' MOD 16 BYTE]
0B60                336   a320 ARRAY ['AB' MOD 32 BYTE]
0B62                337   a321 ARRAY ['AB' MOD dA BYTE]
             **** ERROR   65
0B62                338   a322 ARRAY ['AB' MOD dB BYTE]
             **** ERROR   65
0B62                339   a323 ARRAY ['AB' MOD dZ BYTE]
             **** ERROR   65
0B62                340   a324 ARRAY ['AB' MOD SIZEOF dB BYTE]
0B64                341   a325 ARRAY [K MOD 0 BYTE]
0B64                342   a326 ARRAY [K MOD 1 BYTE]
0B64                343   a327 ARRAY [K MOD 5 BYTE]
0B66                344   a328 ARRAY [K MOD -5 BYTE]
0B6D                345   a329 ARRAY [K MOD %7F BYTE]
0B74                346   a330 ARRAY [K MOD %FF BYTE]
0B7B                347   a331 ARRAY [K MOD %7FFF BYTE]
0B82                348   a332 ARRAY [K MOD %FFFF BYTE]
0B89                349   a333 ARRAY [K MOD %8000 BYTE]
0B90                350   a334 ARRAY [K MOD %12345678 BYTE]
0B97                351   a335 ARRAY [K MOD %FFFFFFFF BYTE]
0B9E                352   a336 ARRAY [K MOD 'A' BYTE]
0BA5                353   a337 ARRAY [K MOD 'AB' BYTE]
0BAC                354   a338 ARRAY [K MOD K BYTE]
0BAC                355   a339 ARRAY [K MOD KN BYTE]
0BB3                356   a340 ARRAY [K MOD SIZEOF REC BYTE]
0BBA                357   a341 ARRAY [K MOD xdat BYTE]
             **** ERROR   65
0BBA                358   a342 ARRAY [K MOD other BYTE]
             **** ERROR   65
0BBA                359   a343 ARRAY [K MOD 33 BYTE]
0BC1                360   a344 ARRAY [K MOD 16 BYTE]
0BC8                361   a345 ARRAY [K MOD 32 BYTE]
0BCF                362   a346 ARRAY [K MOD dA BYTE]
             **** ERROR   65
0BCF                363   a347 ARRAY [K MOD dB BYTE]
             **** ERROR   65
0BCF                364   a348 ARRAY [K MOD dZ BYTE]
             **** ERROR   65
0BCF                365   a349 ARRAY [K MOD SIZEOF dB BYTE]
0BD0                366   a350 ARRAY [KN MOD 0 BYTE]
0BD0                367   a351 ARRAY [KN MOD 1 BYTE]
0BD0                368   a352 ARRAY [KN MOD 5 BYTE]
0BD3                369   a353 ARRAY [KN MOD -5 BYTE]
0BD5                370   a354 ARRAY [KN MOD %7F BYTE]
0BE2                371   a355 ARRAY [KN MOD %FF BYTE]
0CDF                372   a356 ARRAY [KN MOD %7FFF BYTE]
0CE0                373   a357 ARRAY [KN MOD %FFFF BYTE]
0CDD                374   a358 ARRAY [KN MOD %8000 BYTE]
8CDA                375   a359 ARRAY [KN MOD %12345678 BYTE]
D247                376   a360 ARRAY [KN MOD %FFFFFFFF BYTE]
D244                377   a361 ARRAY [KN MOD 'A' BYTE]
D27E                378   a362 ARRAY [KN MOD 'AB' BYTE]
E635                379   a363 ARRAY [KN MOD K BYTE]
E636                380   a364 ARRAY [KN MOD KN BYTE]
E636                381   a365 ARRAY [KN MOD SIZEOF REC BYTE]
E63B                382   a366 ARRAY [KN MOD xdat BYTE]
             **** ERROR   65
E63B                383   a367 ARRAY [KN MOD other BYTE]
             **** ERROR   65
E63B                384   a368 ARRAY [KN MOD 33 BYTE]
E63C                385   a369 ARRAY [KN MOD 16 BYTE]
E649                386   a370 ARRAY [KN MOD 32 BYTE]
E666                387   a371 ARRAY [KN MOD dA BYTE]
             **** ERROR   65
E666                388   a372 ARRAY [KN MOD dB BYTE]
             **** ERROR   65
E666                389   a373 ARRAY [KN MOD dZ BYTE]
             **** ERROR   65
E666                390   a374 ARRAY [KN MOD SIZEOF dB BYTE]
E667                391   a375 ARRAY [SIZEOF REC MOD 0 BYTE]
E667                392   a376 ARRAY [SIZEOF REC MOD 1 BYTE]
E667                393   a377 ARRAY [SIZEOF REC MOD 5 BYTE]
E66A                394   a378 ARRAY [SIZEOF REC MOD -5 BYTE]
E672                395   a379 ARRAY [SIZEOF REC MOD %7F BYTE]
E67A                396   a380 ARRAY [SIZEOF REC MOD %FF BYTE]
E682                397   a381 ARRAY [SIZEOF REC MOD %7FFF BYTE]
E68A                398   a382 ARRAY [SIZEOF REC MOD %FFFF BYTE]
E692                399   a383 ARRAY [SIZEOF REC MOD %8000 BYTE]
E69A                400   a384 ARRAY [SIZEOF REC MOD %12345678 BYTE]
E6A2                401   a385 ARRAY [SIZEOF REC MOD %FFFFFFFF BYTE]
E6AA                402   a386 ARRAY [SIZEOF REC MOD 'A' BYTE]
E6B2                403   a387 ARRAY [SIZEOF REC MOD 'AB' BYTE]
E6BA                404   a388 ARRAY [SIZEOF REC MOD K BYTE]
E6BB                405   a389 ARRAY [SIZEOF REC MOD KN BYTE]
E6C3                406   a390 ARRAY [SIZEOF REC MOD SIZEOF REC BYTE]
E6C3                407   a391 ARRAY [SIZEOF REC MOD xdat BYTE]
             **** ERROR   65
E6C3                408   a392 ARRAY [SIZEOF REC MOD other BYTE]
             **** ERROR   65
E6C3                409   a393 ARRAY [SIZEOF REC MOD 33 BYTE]
E6CB                410   a394 ARRAY [SIZEOF REC MOD 16 BYTE]
E6D3                411   a395 ARRAY [SIZEOF REC MOD 32 BYTE]
E6DB                412   a396 ARRAY [SIZEOF REC MOD dA BYTE]
             **** ERROR   65
E6DB                413   a397 ARRAY [SIZEOF REC MOD dB BYTE]
             **** ERROR   65
E6DB                414   a398 ARRAY [SIZEOF REC MOD dZ BYTE]
             **** ERROR   65
E6DB                415   a399 ARRAY [SIZEOF REC MOD SIZEOF dB BYTE]
E6DD                416   a400 ARRAY [xdat MOD 0 BYTE]
             **** ERROR   65
E6DD                417   a401 ARRAY [xdat MOD 1 BYTE]
             **** ERROR   65
E6DD                418   a402 ARRAY [xdat MOD 5 BYTE]
             **** ERROR   65
E6DD                419   a403 ARRAY [xdat MOD -5 BYTE]
             **** ERROR   65
E6DD                420   a404 ARRAY [xdat MOD %7F BYTE]
             **** ERROR   65
E6DD                421   a405 ARRAY [xdat MOD %FF BYTE]
             **** ERROR   65
E6DD                422   a406 ARRAY [xdat MOD %7FFF BYTE]
             **** ERROR   65
E6DD                423   a407 ARRAY [xdat MOD %FFFF BYTE]
             **** ERROR   65
E6DD                424   a408 ARRAY [xdat MOD %8000 BYTE]
             **** ERROR   65
E6DD                425   a409 ARRAY [xdat MOD %12345678 BYTE]
             **** ERROR   65
E6DD                426   a410 ARRAY [xdat MOD %FFFFFFFF BYTE]
             **** ERROR   65
E6DD                427   a411 ARRAY [xdat MOD 'A' BYTE]
             **** ERROR   65
E6DD                428   a412 ARRAY [xdat MOD 'AB' BYTE]
             **** ERROR   65
E6DD                429   a413 ARRAY [xdat MOD K BYTE]
             **** ERROR   65
E6DD                430   a414 ARRAY [xdat MOD KN BYTE]
             **** ERROR   65
E6DD                431   a415 ARRAY [xdat MOD SIZEOF REC BYTE]
             **** ERROR   65
E6DD                432   a416 ARRAY [xdat MOD xdat BYTE]
             **** ERROR   65
E6DD                433   a417 ARRAY [xdat MOD other BYTE]
             **** ERROR   65
E6DD                434   a418 ARRAY [xdat MOD 33 BYTE]
             **** ERROR   65
E6DD                435   a419 ARRAY [xdat MOD 16 BYTE]
             **** ERROR   65
E6DD                436   a420 ARRAY [xdat MOD 32 BYTE]
             **** ERROR   65
E6DD                437   a421 ARRAY [xdat MOD dA BYTE]
             **** ERROR   65
E6DD                438   a422 ARRAY [xdat MOD dB BYTE]
             **** ERROR   65
E6DD                439   a423 ARRAY [xdat MOD dZ BYTE]
             **** ERROR   65
E6DD                440   a424 ARRAY [xdat MOD SIZEOF dB BYTE]
             **** ERROR   65
E6DD                441   a425 ARRAY [other MOD 0 BYTE]
             **** ERROR   65
E6DD                442   a426 ARRAY [other MOD 1 BYTE]
             **** ERROR   65
E6DD                443   a427 ARRAY [other MOD 5 BYTE]
             **** ERROR   65
E6DD                444   a428 ARRAY [other MOD -5 BYTE]
             **** ERROR   65
E6DD                445   a429 ARRAY [other MOD %7F BYTE]
             **** ERROR   65
E6DD                446   a430 ARRAY [other MOD %FF BYTE]
             **** ERROR   65
E6DD                447   a431 ARRAY [other MOD %7FFF BYTE]
             **** ERROR   65
E6DD                448   a432 ARRAY [other MOD %FFFF BYTE]
             **** ERROR   65
E6DD                449   a433 ARRAY [other MOD %8000 BYTE]
             **** ERROR   65
E6DD                450   a434 ARRAY [other MOD %12345678 BYTE]
             **** ERROR   65
E6DD                451   a435 ARRAY [other MOD %FFFFFFFF BYTE]
             **** ERROR   65
E6DD                452   a436 ARRAY [other MOD 'A' BYTE]
             **** ERROR   65
E6DD                453   a437 ARRAY [other MOD 'AB' BYTE]
             **** ERROR   65
E6DD                454   a438 ARRAY [other MOD K BYTE]
             **** ERROR   65
E6DD                455   a439 ARRAY [other MOD KN BYTE]
             **** ERROR   65
E6DD                456   a440 ARRAY [other MOD SIZEOF REC BYTE]
             **** ERROR   65
E6DD                457   a441 ARRAY [other MOD xdat BYTE]
             **** ERROR   65
E6DD                458   a442 ARRAY [other MOD other BYTE]
             **** ERROR   65
E6DD                459   a443 ARRAY [other MOD 33 BYTE]
             **** ERROR   65
E6DD                460   a444 ARRAY [other MOD 16 BYTE]
             **** ERROR   65
E6DD                461   a445 ARRAY [other MOD 32 BYTE]
             **** ERROR   65
E6DD                462   a446 ARRAY [other MOD dA BYTE]
             **** ERROR   65
E6DD                463   a447 ARRAY [other MOD dB BYTE]
             **** ERROR   65
E6DD                464   a448 ARRAY [other MOD dZ BYTE]
             **** ERROR   65
E6DD                465   a449 ARRAY [other MOD SIZEOF dB BYTE]
             **** ERROR   65
E6DD                466   a450 ARRAY [33 MOD 0 BYTE]
E6DD                467   a451 ARRAY [33 MOD 1 BYTE]
E6DD                468   a452 ARRAY [33 MOD 5 BYTE]
E6E0                469   a453 ARRAY [33 MOD -5 BYTE]
E701                470   a454 ARRAY [33 MOD %7F BYTE]
E722                471   a455 ARRAY [33 MOD %FF BYTE]
E743                472   a456 ARRAY [33 MOD %7FFF BYTE]
E764                473   a457 ARRAY [33 MOD %FFFF BYTE]
E785                474   a458 ARRAY [33 MOD %8000 BYTE]
E7A6                475   a459 ARRAY [33 MOD %12345678 BYTE]
E7C7                476   a460 ARRAY [33 MOD %FFFFFFFF BYTE]
E7E8                477   a461 ARRAY [33 MOD 'A' BYTE]
E809                478   a462 ARRAY [33 MOD 'AB' BYTE]
E82A                479   a463 ARRAY [33 MOD K BYTE]
E82F                480   a464 ARRAY [33 MOD KN BYTE]
E850                481   a465 ARRAY [33 MOD SIZEOF REC BYTE]
E851                482   a466 ARRAY [33 MOD xdat BYTE]
             **** ERROR   65
E851                483   a467 ARRAY [33 MOD other BYTE]
             **** ERROR   65
E851                484   a468 ARRAY [33 MOD 33 BYTE]
E851                485   a469 ARRAY [33 MOD 16 BYTE]
E852                486   a470 ARRAY [33 MOD 32 BYTE]
E853                487   a471 ARRAY [33 MOD dA BYTE]
             **** ERROR   65
E853                488   a472 ARRAY [33 MOD dB BYTE]
             **** ERROR   65
E853                489   a473 ARRAY [33 MOD dZ BYTE]
             **** ERROR   65
E853                490   a474 ARRAY [33 MOD SIZEOF dB BYTE]
E856                491   a475 ARRAY [16 MOD 0 BYTE]
E856                492   a476 ARRAY [16 MOD 1 BYTE]
E856                493   a477 ARRAY [16 MOD 5 BYTE]
E857                494   a478 ARRAY [16 MOD -5 BYTE]
E867                495   a479 ARRAY [16 MOD %7F BYTE]
E877                496   a480 ARRAY [16 MOD %FF BYTE]
E887                497   a481 ARRAY [16 MOD %7FFF BYTE]
E897                498   a482 ARRAY [16 MOD %FFFF BYTE]
E8A7                499   a483 ARRAY [16 MOD %8000 BYTE]
E8B7                500   a484 ARRAY [16 MOD %12345678 BYTE]
E8C7                501   a485 ARRAY [16 MOD %FFFFFFFF BYTE]
E8D7                502   a486 ARRAY [16 MOD 'A' BYTE]
E8E7                503   a487 ARRAY [16 MOD 'AB' BYTE]
E8F7                504   a488 ARRAY [16 MOD K BYTE]
E8F9                505   a489 ARRAY [16 MOD KN BYTE]
E909                506   a490 ARRAY [16 MOD SIZEOF REC BYTE]
E909                507   a491 ARRAY [16 MOD xdat BYTE]
             **** ERROR   65
E909                508   a492 ARRAY [16 MOD other BYTE]
             **** ERROR   65
E909                509   a493 ARRAY [16 MOD 33 BYTE]
E919                510   a494 ARRAY [16 MOD 16 BYTE]
E919                511   a495 ARRAY [16 MOD 32 BYTE]
E929                512   a496 ARRAY [16 MOD dA BYTE]
             **** ERROR   65
E929                513   a497 ARRAY [16 MOD dB BYTE]
             **** ERROR   65
E929                514   a498 ARRAY [16 MOD dZ BYTE]
             **** ERROR   65
E929                515   a499 ARRAY [16 MOD SIZEOF dB BYTE]
E92D                516   a500 ARRAY [32 MOD 0 BYTE]
E92D                517   a501 ARRAY [32 MOD 1 BYTE]
E92D                518   a502 ARRAY [32 MOD 5 BYTE]
E92F                519   a503 ARRAY [32 MOD -5 BYTE]
E94F                520   a504 ARRAY [32 MOD %7F BYTE]
E96F                521   a505 ARRAY [32 MOD %FF BYTE]
E98F                522   a506 ARRAY [32 MOD %7FFF BYTE]
E9AF                523   a507 ARRAY [32 MOD %FFFF BYTE]
E9CF                524   a508 ARRAY [32 MOD %8000 BYTE]
E9EF                525   a509 ARRAY [32 MOD %12345678 BYTE]
EA0F                526   a510 ARRAY [32 MOD %FFFFFFFF BYTE]
EA2F                527   a511 ARRAY [32 MOD 'A' BYTE]
EA4F                528   a512 ARRAY [32 MOD 'AB' BYTE]
EA6F                529   a513 ARRAY [32 MOD K BYTE]
EA73                530   a514 ARRAY [32 MOD KN BYTE]
EA93                531   a515 ARRAY [32 MOD SIZEOF REC BYTE]
EA93                532   a516 ARRAY [32 MOD xdat BYTE]
             **** ERROR   65
EA93                533   a517 ARRAY [32 MOD other BYTE]
             **** ERROR   65
EA93                534   a518 ARRAY [32 MOD 33 BYTE]
EAB3                535   a519 ARRAY [32 MOD 16 BYTE]
EAB3                536   a520 ARRAY [32 MOD 32 BYTE]
EAB3                537   a521 ARRAY [32 MOD dA BYTE]
             **** ERROR   65
EAB3                538   a522 ARRAY [32 MOD dB BYTE]
             **** ERROR   65
EAB3                539   a523 ARRAY [32 MOD dZ BYTE]
             **** ERROR   65
EAB3                540   a524 ARRAY [32 MOD SIZEOF dB BYTE]
EAB5                541   a525 ARRAY [dA MOD 0 BYTE]
             **** ERROR   65
EAB5                542   a526 ARRAY [dA MOD 1 BYTE]
             **** ERROR   65
EAB5                543   a527 ARRAY [dA MOD 5 BYTE]
             **** ERROR   65
EAB5                544   a528 ARRAY [dA MOD -5 BYTE]
             **** ERROR   65
EAB5                545   a529 ARRAY [dA MOD %7F BYTE]
             **** ERROR   65
EAB5                546   a530 ARRAY [dA MOD %FF BYTE]
             **** ERROR   65
EAB5                547   a531 ARRAY [dA MOD %7FFF BYTE]
             **** ERROR   65
EAB5                548   a532 ARRAY [dA MOD %FFFF BYTE]
             **** ERROR   65
EAB5                549   a533 ARRAY [dA MOD %8000 BYTE]
             **** ERROR   65
EAB5                550   a534 ARRAY [dA MOD %12345678 BYTE]
             **** ERROR   65
EAB5                551   a535 ARRAY [dA MOD %FFFFFFFF BYTE]
             **** ERROR   65
EAB5                552   a536 ARRAY [dA MOD 'A' BYTE]
             **** ERROR   65
EAB5                553   a537 ARRAY [dA MOD 'AB' BYTE]
             **** ERROR   65
EAB5                554   a538 ARRAY [dA MOD K BYTE]
             **** ERROR   65
EAB5                555   a539 ARRAY [dA MOD KN BYTE]
             **** ERROR   65
EAB5                556   a540 ARRAY [dA MOD SIZEOF REC BYTE]
             **** ERROR   65
EAB5                557   a541 ARRAY [dA MOD xdat BYTE]
             **** ERROR   65
EAB5                558   a542 ARRAY [dA MOD other BYTE]
             **** ERROR   65
EAB5                559   a543 ARRAY [dA MOD 33 BYTE]
             **** ERROR   65
EAB5                560   a544 ARRAY [dA MOD 16 BYTE]
             **** ERROR   65
EAB5                561   a545 ARRAY [dA MOD 32 BYTE]
             **** ERROR   65
EAB5                562   a546 ARRAY [dA MOD dA BYTE]
             **** ERROR   65
EAB5                563   a547 ARRAY [dA MOD dB BYTE]
             **** ERROR   65
EAB5                564   a548 ARRAY [dA MOD dZ BYTE]
             **** ERROR   65
EAB5                565   a549 ARRAY [dA MOD SIZEOF dB BYTE]
             **** ERROR   65
EAB5                566   a550 ARRAY [dB MOD 0 BYTE]
             **** ERROR   65
EAB5                567   a551 ARRAY [dB MOD 1 BYTE]
             **** ERROR   65
EAB5                568   a552 ARRAY [dB MOD 5 BYTE]
             **** ERROR   65
EAB5                569   a553 ARRAY [dB MOD -5 BYTE]
             **** ERROR   65
EAB5                570   a554 ARRAY [dB MOD %7F BYTE]
             **** ERROR   65
EAB5                571   a555 ARRAY [dB MOD %FF BYTE]
             **** ERROR   65
EAB5                572   a556 ARRAY [dB MOD %7FFF BYTE]
             **** ERROR   65
EAB5                573   a557 ARRAY [dB MOD %FFFF BYTE]
             **** ERROR   65
EAB5                574   a558 ARRAY [dB MOD %8000 BYTE]
             **** ERROR   65
EAB5                575   a559 ARRAY [dB MOD %12345678 BYTE]
             **** ERROR   65
EAB5                576   a560 ARRAY [dB MOD %FFFFFFFF BYTE]
             **** ERROR   65
EAB5                577   a561 ARRAY [dB MOD 'A' BYTE]
             **** ERROR   65
EAB5                578   a562 ARRAY [dB MOD 'AB' BYTE]
             **** ERROR   65
EAB5                579   a563 ARRAY [dB MOD K BYTE]
             **** ERROR   65
EAB5                580   a564 ARRAY [dB MOD KN BYTE]
             **** ERROR   65
EAB5                581   a565 ARRAY [dB MOD SIZEOF REC BYTE]
             **** ERROR   65
EAB5                582   a566 ARRAY [dB MOD xdat BYTE]
             **** ERROR   65
EAB5                583   a567 ARRAY [dB MOD other BYTE]
             **** ERROR   65
EAB5                584   a568 ARRAY [dB MOD 33 BYTE]
             **** ERROR   65
EAB5                585   a569 ARRAY [dB MOD 16 BYTE]
             **** ERROR   65
EAB5                586   a570 ARRAY [dB MOD 32 BYTE]
             **** ERROR   65
EAB5                587   a571 ARRAY [dB MOD dA BYTE]
             **** ERROR   65
EAB5                588   a572 ARRAY [dB MOD dB BYTE]
             **** ERROR   65
EAB5                589   a573 ARRAY [dB MOD dZ BYTE]
             **** ERROR   65
EAB5                590   a574 ARRAY [dB MOD SIZEOF dB BYTE]
             **** ERROR   65
EAB5                591   a575 ARRAY [dZ MOD 0 BYTE]
             **** ERROR   65
EAB5                592   a576 ARRAY [dZ MOD 1 BYTE]
             **** ERROR   65
EAB5                593   a577 ARRAY [dZ MOD 5 BYTE]
             **** ERROR   65
EAB5                594   a578 ARRAY [dZ MOD -5 BYTE]
             **** ERROR   65
EAB5                595   a579 ARRAY [dZ MOD %7F BYTE]
             **** ERROR   65
EAB5                596   a580 ARRAY [dZ MOD %FF BYTE]
             **** ERROR   65
EAB5                597   a581 ARRAY [dZ MOD %7FFF BYTE]
             **** ERROR   65
EAB5                598   a582 ARRAY [dZ MOD %FFFF BYTE]
             **** ERROR   65
EAB5                599   a583 ARRAY [dZ MOD %8000 BYTE]
             **** ERROR   65
EAB5                600   a584 ARRAY [dZ MOD %12345678 BYTE]
             **** ERROR   65
EAB5                601   a585 ARRAY [dZ MOD %FFFFFFFF BYTE]
             **** ERROR   65
EAB5                602   a586 ARRAY [dZ MOD 'A' BYTE]
             **** ERROR   65
EAB5                603   a587 ARRAY [dZ MOD 'AB' BYTE]
             **** ERROR   65
EAB5                604   a588 ARRAY [dZ MOD K BYTE]
             **** ERROR   65
EAB5                605   a589 ARRAY [dZ MOD KN BYTE]
             **** ERROR   65
EAB5                606   a590 ARRAY [dZ MOD SIZEOF REC BYTE]
             **** ERROR   65
EAB5                607   a591 ARRAY [dZ MOD xdat BYTE]
             **** ERROR   65
EAB5                608   a592 ARRAY [dZ MOD other BYTE]
             **** ERROR   65
EAB5                609   a593 ARRAY [dZ MOD 33 BYTE]
             **** ERROR   65
EAB5                610   a594 ARRAY [dZ MOD 16 BYTE]
             **** ERROR   65
EAB5                611   a595 ARRAY [dZ MOD 32 BYTE]
             **** ERROR   65
EAB5                612   a596 ARRAY [dZ MOD dA BYTE]
             **** ERROR   65
EAB5                613   a597 ARRAY [dZ MOD dB BYTE]
             **** ERROR   65
EAB5                614   a598 ARRAY [dZ MOD dZ BYTE]
             **** ERROR   65
EAB5                615   a599 ARRAY [dZ MOD SIZEOF dB BYTE]
             **** ERROR   65
EAB5                616   a600 ARRAY [SIZEOF dB MOD 0 BYTE]
EAB5                617   a601 ARRAY [SIZEOF dB MOD 1 BYTE]
EAB5                618   a602 ARRAY [SIZEOF dB MOD 5 BYTE]
EAB6                619   a603 ARRAY [SIZEOF dB MOD -5 BYTE]
EABC                620   a604 ARRAY [SIZEOF dB MOD %7F BYTE]
EAC2                621   a605 ARRAY [SIZEOF dB MOD %FF BYTE]
EAC8                622   a606 ARRAY [SIZEOF dB MOD %7FFF BYTE]
EACE                623   a607 ARRAY [SIZEOF dB MOD %FFFF BYTE]
EAD4                624   a608 ARRAY [SIZEOF dB MOD %8000 BYTE]
EADA                625   a609 ARRAY [SIZEOF dB MOD %12345678 BYTE]
EAE0                626   a610 ARRAY [SIZEOF dB MOD %FFFFFFFF BYTE]
EAE6                627   a611 ARRAY [SIZEOF dB MOD 'A' BYTE]
EAEC                628   a612 ARRAY [SIZEOF dB MOD 'AB' BYTE]
EAF2                629   a613 ARRAY [SIZEOF dB MOD K BYTE]
EAF8                630   a614 ARRAY [SIZEOF dB MOD KN BYTE]
EAFE                631   a615 ARRAY [SIZEOF dB MOD SIZEOF REC BYTE]
EB04                632   a616 ARRAY [SIZEOF dB MOD xdat BYTE]
             **** ERROR   65
EB04                633   a617 ARRAY [SIZEOF dB MOD other BYTE]
             **** ERROR   65
EB04                634   a618 ARRAY [SIZEOF dB MOD 33 BYTE]
EB0A                635   a619 ARRAY [SIZEOF dB MOD 16 BYTE]
EB10                636   a620 ARRAY [SIZEOF dB MOD 32 BYTE]
EB16                637   a621 ARRAY [SIZEOF dB MOD dA BYTE]
             **** ERROR   65
EB16                638   a622 ARRAY [SIZEOF dB MOD dB BYTE]
             **** ERROR   65
EB16                639   a623 ARRAY [SIZEOF dB MOD dZ BYTE]
             **** ERROR   65
EB16                640   a624 ARRAY [SIZEOF dB MOD SIZEOF dB BYTE]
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
0068 2105  0000     670   ld r5,#SIZEOF a026
006C 2105  0001     671   ld r5,#SIZEOF a027
0070 2105  0001     672   ld r5,#SIZEOF a028
0074 2105  0001     673   ld r5,#SIZEOF a029
0078 2105  0001     674   ld r5,#SIZEOF a030
007C 2105  0001     675   ld r5,#SIZEOF a031
0080 2105  0001     676   ld r5,#SIZEOF a032
0084 2105  0001     677   ld r5,#SIZEOF a033
0088 2105  0001     678   ld r5,#SIZEOF a034
008C 2105  0001     679   ld r5,#SIZEOF a035
0090 2105  0001     680   ld r5,#SIZEOF a036
0094 2105  0001     681   ld r5,#SIZEOF a037
0098 2105  0001     682   ld r5,#SIZEOF a038
009C 2105  0001     683   ld r5,#SIZEOF a039
00A0 2105  0001     684   ld r5,#SIZEOF a040
00A4 2105  0000     685   ld r5,#SIZEOF a041
00A8 2105  0000     686   ld r5,#SIZEOF a042
00AC 2105  0001     687   ld r5,#SIZEOF a043
00B0 2105  0001     688   ld r5,#SIZEOF a044
00B4 2105  0001     689   ld r5,#SIZEOF a045
00B8 2105  0000     690   ld r5,#SIZEOF a046
00BC 2105  0000     691   ld r5,#SIZEOF a047
00C0 2105  0000     692   ld r5,#SIZEOF a048
00C4 2105  0001     693   ld r5,#SIZEOF a049
00C8 2105  0000     694   ld r5,#SIZEOF a050
00CC 2105  0000     695   ld r5,#SIZEOF a051
00D0 2105  0000     696   ld r5,#SIZEOF a052
00D4 2105  0005     697   ld r5,#SIZEOF a053
00D8 2105  0005     698   ld r5,#SIZEOF a054
00DC 2105  0005     699   ld r5,#SIZEOF a055
00E0 2105  0005     700   ld r5,#SIZEOF a056
00E4 2105  0005     701   ld r5,#SIZEOF a057
00E8 2105  0005     702   ld r5,#SIZEOF a058
00EC 2105  0005     703   ld r5,#SIZEOF a059
00F0 2105  0005     704   ld r5,#SIZEOF a060
00F4 2105  0005     705   ld r5,#SIZEOF a061
00F8 2105  0005     706   ld r5,#SIZEOF a062
00FC 2105  0005     707   ld r5,#SIZEOF a063
0100 2105  0005     708   ld r5,#SIZEOF a064
0104 2105  0005     709   ld r5,#SIZEOF a065
0108 2105  0000     710   ld r5,#SIZEOF a066
010C 2105  0000     711   ld r5,#SIZEOF a067
0110 2105  0005     712   ld r5,#SIZEOF a068
0114 2105  0005     713   ld r5,#SIZEOF a069
0118 2105  0005     714   ld r5,#SIZEOF a070
011C 2105  0000     715   ld r5,#SIZEOF a071
0120 2105  0000     716   ld r5,#SIZEOF a072
0124 2105  0000     717   ld r5,#SIZEOF a073
0128 2105  0005     718   ld r5,#SIZEOF a074
012C 2105  0000     719   ld r5,#SIZEOF a075
0130 2105  0000     720   ld r5,#SIZEOF a076
0134 2105  0001     721   ld r5,#SIZEOF a077
0138 2105  0000     722   ld r5,#SIZEOF a078
013C 2105  000B     723   ld r5,#SIZEOF a079
0140 2105  00FB     724   ld r5,#SIZEOF a080
0144 2105  7FFE     725   ld r5,#SIZEOF a081
0148 2105  FFFB     726   ld r5,#SIZEOF a082
014C 2105  7FFB     727   ld r5,#SIZEOF a083
0150 2105  456B     728   ld r5,#SIZEOF a084
0154 2105  FFFB     729   ld r5,#SIZEOF a085
0158 2105  0038     730   ld r5,#SIZEOF a086
015C 2105  13B5     731   ld r5,#SIZEOF a087
0160 2105  0006     732   ld r5,#SIZEOF a088
0164 2105  FFFB     733   ld r5,#SIZEOF a089
0168 2105  0003     734   ld r5,#SIZEOF a090
016C 2105  0000     735   ld r5,#SIZEOF a091
0170 2105  0000     736   ld r5,#SIZEOF a092
0174 2105  0020     737   ld r5,#SIZEOF a093
0178 2105  000B     738   ld r5,#SIZEOF a094
017C 2105  001B     739   ld r5,#SIZEOF a095
0180 2105  0000     740   ld r5,#SIZEOF a096
0184 2105  0000     741   ld r5,#SIZEOF a097
0188 2105  0000     742   ld r5,#SIZEOF a098
018C 2105  0005     743   ld r5,#SIZEOF a099
0190 2105  0000     744   ld r5,#SIZEOF a100
0194 2105  0000     745   ld r5,#SIZEOF a101
0198 2105  0002     746   ld r5,#SIZEOF a102
019C 2105  007F     747   ld r5,#SIZEOF a103
01A0 2105  0000     748   ld r5,#SIZEOF a104
01A4 2105  007F     749   ld r5,#SIZEOF a105
01A8 2105  007F     750   ld r5,#SIZEOF a106
01AC 2105  007F     751   ld r5,#SIZEOF a107
01B0 2105  007F     752   ld r5,#SIZEOF a108
01B4 2105  007F     753   ld r5,#SIZEOF a109
01B8 2105  007F     754   ld r5,#SIZEOF a110
01BC 2105  003E     755   ld r5,#SIZEOF a111
01C0 2105  007F     756   ld r5,#SIZEOF a112
01C4 2105  0001     757   ld r5,#SIZEOF a113
01C8 2105  007F     758   ld r5,#SIZEOF a114
01CC 2105  0007     759   ld r5,#SIZEOF a115
01D0 2105  0000     760   ld r5,#SIZEOF a116
01D4 2105  0000     761   ld r5,#SIZEOF a117
01D8 2105  001C     762   ld r5,#SIZEOF a118
01DC 2105  000F     763   ld r5,#SIZEOF a119
01E0 2105  001F     764   ld r5,#SIZEOF a120
01E4 2105  0000     765   ld r5,#SIZEOF a121
01E8 2105  0000     766   ld r5,#SIZEOF a122
01EC 2105  0000     767   ld r5,#SIZEOF a123
01F0 2105  0001     768   ld r5,#SIZEOF a124
01F4 2105  0000     769   ld r5,#SIZEOF a125
01F8 2105  0000     770   ld r5,#SIZEOF a126
01FC 2105  0000     771   ld r5,#SIZEOF a127
0200 2105  00FF     772   ld r5,#SIZEOF a128
0204 2105  0001     773   ld r5,#SIZEOF a129
0208 2105  0000     774   ld r5,#SIZEOF a130
020C 2105  00FF     775   ld r5,#SIZEOF a131
0210 2105  00FF     776   ld r5,#SIZEOF a132
0214 2105  00FF     777   ld r5,#SIZEOF a133
0218 2105  00FF     778   ld r5,#SIZEOF a134
021C 2105  00FF     779   ld r5,#SIZEOF a135
0220 2105  003C     780   ld r5,#SIZEOF a136
0224 2105  00FF     781   ld r5,#SIZEOF a137
0228 2105  0003     782   ld r5,#SIZEOF a138
022C 2105  00FF     783   ld r5,#SIZEOF a139
0230 2105  0007     784   ld r5,#SIZEOF a140
0234 2105  0000     785   ld r5,#SIZEOF a141
0238 2105  0000     786   ld r5,#SIZEOF a142
023C 2105  0018     787   ld r5,#SIZEOF a143
0240 2105  000F     788   ld r5,#SIZEOF a144
0244 2105  001F     789   ld r5,#SIZEOF a145
0248 2105  0000     790   ld r5,#SIZEOF a146
024C 2105  0000     791   ld r5,#SIZEOF a147
0250 2105  0000     792   ld r5,#SIZEOF a148
0254 2105  0003     793   ld r5,#SIZEOF a149
0258 2105  0000     794   ld r5,#SIZEOF a150
025C 2105  0000     795   ld r5,#SIZEOF a151
0260 2105  0002     796   ld r5,#SIZEOF a152
0264 2105  7FFF     797   ld r5,#SIZEOF a153
0268 2105  0001     798   ld r5,#SIZEOF a154
026C 2105  007F     799   ld r5,#SIZEOF a155
0270 2105  0000     800   ld r5,#SIZEOF a156
0274 2105  7FFF     801   ld r5,#SIZEOF a157
0278 2105  7FFF     802   ld r5,#SIZEOF a158
027C 2105  7FFF     803   ld r5,#SIZEOF a159
0280 2105  7FFF     804   ld r5,#SIZEOF a160
0284 2105  0007     805   ld r5,#SIZEOF a161
0288 2105  3EBD     806   ld r5,#SIZEOF a162
028C 2105  0000     807   ld r5,#SIZEOF a163
0290 2105  7FFF     808   ld r5,#SIZEOF a164
0294 2105  0007     809   ld r5,#SIZEOF a165
0298 2105  0000     810   ld r5,#SIZEOF a166
029C 2105  0000     811   ld r5,#SIZEOF a167
02A0 2105  001F     812   ld r5,#SIZEOF a168
02A4 2105  000F     813   ld r5,#SIZEOF a169
02A8 2105  001F     814   ld r5,#SIZEOF a170
02AC 2105  0000     815   ld r5,#SIZEOF a171
02B0 2105  0000     816   ld r5,#SIZEOF a172
02B4 2105  0000     817   ld r5,#SIZEOF a173
02B8 2105  0001     818   ld r5,#SIZEOF a174
02BC 2105  0000     819   ld r5,#SIZEOF a175
02C0 2105  0000     820   ld r5,#SIZEOF a176
02C4 2105  0000     821   ld r5,#SIZEOF a177
02C8 2105  FFFF     822   ld r5,#SIZEOF a178
02CC 2105  0003     823   ld r5,#SIZEOF a179
02D0 2105  0000     824   ld r5,#SIZEOF a180
02D4 2105  0001     825   ld r5,#SIZEOF a181
02D8 2105  0000     826   ld r5,#SIZEOF a182
02DC 2105  7FFF     827   ld r5,#SIZEOF a183
02E0 2105  FFFF     828   ld r5,#SIZEOF a184
02E4 2105  FFFF     829   ld r5,#SIZEOF a185
02E8 2105  000F     830   ld r5,#SIZEOF a186
02EC 2105  3C39     831   ld r5,#SIZEOF a187
02F0 2105  0001     832   ld r5,#SIZEOF a188
02F4 2105  FFFF     833   ld r5,#SIZEOF a189
02F8 2105  0007     834   ld r5,#SIZEOF a190
02FC 2105  0000     835   ld r5,#SIZEOF a191
0300 2105  0000     836   ld r5,#SIZEOF a192
0304 2105  001E     837   ld r5,#SIZEOF a193
0308 2105  000F     838   ld r5,#SIZEOF a194
030C 2105  001F     839   ld r5,#SIZEOF a195
0310 2105  0000     840   ld r5,#SIZEOF a196
0314 2105  0000     841   ld r5,#SIZEOF a197
0318 2105  0000     842   ld r5,#SIZEOF a198
031C 2105  0003     843   ld r5,#SIZEOF a199
0320 2105  0000     844   ld r5,#SIZEOF a200
0324 2105  0000     845   ld r5,#SIZEOF a201
0328 2105  0003     846   ld r5,#SIZEOF a202
032C 2105  8000     847   ld r5,#SIZEOF a203
0330 2105  0002     848   ld r5,#SIZEOF a204
0334 2105  0080     849   ld r5,#SIZEOF a205
0338 2105  0001     850   ld r5,#SIZEOF a206
033C 2105  8000     851   ld r5,#SIZEOF a207
0340 2105  0000     852   ld r5,#SIZEOF a208
0344 2105  8000     853   ld r5,#SIZEOF a209
0348 2105  8000     854   ld r5,#SIZEOF a210
034C 2105  0008     855   ld r5,#SIZEOF a211
0350 2105  3EBE     856   ld r5,#SIZEOF a212
0354 2105  0001     857   ld r5,#SIZEOF a213
0358 2105  8000     858   ld r5,#SIZEOF a214
035C 2105  0000     859   ld r5,#SIZEOF a215
0360 2105  0000     860   ld r5,#SIZEOF a216
0364 2105  0000     861   ld r5,#SIZEOF a217
0368 2105  0020     862   ld r5,#SIZEOF a218
036C 2105  0000     863   ld r5,#SIZEOF a219
0370 2105  0000     864   ld r5,#SIZEOF a220
0374 2105  0000     865   ld r5,#SIZEOF a221
0378 2105  0000     866   ld r5,#SIZEOF a222
037C 2105  0000     867   ld r5,#SIZEOF a223
0380 2105  0002     868   ld r5,#SIZEOF a224
0384 2105  0000     869   ld r5,#SIZEOF a225
0388 2105  0000     870   ld r5,#SIZEOF a226
038C 2105  0001     871   ld r5,#SIZEOF a227
0390 2105  5678     872   ld r5,#SIZEOF a228
0394 2105  0009     873   ld r5,#SIZEOF a229
0398 2105  0015     874   ld r5,#SIZEOF a230
039C 2105  7AE0     875   ld r5,#SIZEOF a231
03A0 2105  68AC     876   ld r5,#SIZEOF a232
03A4 2105  5678     877   ld r5,#SIZEOF a233
03A8 2105  0000     878   ld r5,#SIZEOF a234
03AC 2105  5678     879   ld r5,#SIZEOF a235
03B0 2105  0029     880   ld r5,#SIZEOF a236
03B4 2105  0324     881   ld r5,#SIZEOF a237
03B8 2105  0005     882   ld r5,#SIZEOF a238
03BC 2105  5678     883   ld r5,#SIZEOF a239
03C0 2105  0000     884   ld r5,#SIZEOF a240
03C4 2105  0000     885   ld r5,#SIZEOF a241
03C8 2105  0000     886   ld r5,#SIZEOF a242
03CC 2105  000C     887   ld r5,#SIZEOF a243
03D0 2105  0008     888   ld r5,#SIZEOF a244
03D4 2105  0018     889   ld r5,#SIZEOF a245
03D8 2105  0000     890   ld r5,#SIZEOF a246
03DC 2105  0000     891   ld r5,#SIZEOF a247
03E0 2105  0000     892   ld r5,#SIZEOF a248
03E4 2105  0000     893   ld r5,#SIZEOF a249
03E8 2105  0000     894   ld r5,#SIZEOF a250
03EC 2105  0000     895   ld r5,#SIZEOF a251
03F0 2105  0000     896   ld r5,#SIZEOF a252
03F4 2105  0004     897   ld r5,#SIZEOF a253
03F8 2105  000F     898   ld r5,#SIZEOF a254
03FC 2105  0000     899   ld r5,#SIZEOF a255
0400 2105  0003     900   ld r5,#SIZEOF a256
0404 2105  0000     901   ld r5,#SIZEOF a257
0408 2105  7FFF     902   ld r5,#SIZEOF a258
040C 2105  456F     903   ld r5,#SIZEOF a259
0410 2105  0000     904   ld r5,#SIZEOF a260
0414 2105  003C     905   ld r5,#SIZEOF a261
0418 2105  13B9     906   ld r5,#SIZEOF a262
041C 2105  0003     907   ld r5,#SIZEOF a263
0420 2105  0002     908   ld r5,#SIZEOF a264
0424 2105  0007     909   ld r5,#SIZEOF a265
0428 2105  0000     910   ld r5,#SIZEOF a266
042C 2105  0000     911   ld r5,#SIZEOF a267
0430 2105  0003     912   ld r5,#SIZEOF a268
0434 2105  000F     913   ld r5,#SIZEOF a269
0438 2105  001F     914   ld r5,#SIZEOF a270
043C 2105  0000     915   ld r5,#SIZEOF a271
0440 2105  0000     916   ld r5,#SIZEOF a272
0444 2105  0000     917   ld r5,#SIZEOF a273
0448 2105  0003     918   ld r5,#SIZEOF a274
044C 2105  0000     919   ld r5,#SIZEOF a275
0450 2105  0000     920   ld r5,#SIZEOF a276
0454 2105  0000     921   ld r5,#SIZEOF a277
0458 2105  0041     922   ld r5,#SIZEOF a278
045C 2105  0041     923   ld r5,#SIZEOF a279
0460 2105  0041     924   ld r5,#SIZEOF a280
0464 2105  0041     925   ld r5,#SIZEOF a281
0468 2105  0041     926   ld r5,#SIZEOF a282
046C 2105  0041     927   ld r5,#SIZEOF a283
0470 2105  0041     928   ld r5,#SIZEOF a284
0474 2105  0041     929   ld r5,#SIZEOF a285
0478 2105  0000     930   ld r5,#SIZEOF a286
047C 2105  0041     931   ld r5,#SIZEOF a287
0480 2105  0002     932   ld r5,#SIZEOF a288
0484 2105  0041     933   ld r5,#SIZEOF a289
0488 2105  0001     934   ld r5,#SIZEOF a290
048C 2105  0000     935   ld r5,#SIZEOF a291
0490 2105  0000     936   ld r5,#SIZEOF a292
0494 2105  0020     937   ld r5,#SIZEOF a293
0498 2105  0001     938   ld r5,#SIZEOF a294
049C 2105  0001     939   ld r5,#SIZEOF a295
04A0 2105  0000     940   ld r5,#SIZEOF a296
04A4 2105  0000     941   ld r5,#SIZEOF a297
04A8 2105  0000     942   ld r5,#SIZEOF a298
04AC 2105  0005     943   ld r5,#SIZEOF a299
04B0 2105  0000     944   ld r5,#SIZEOF a300
04B4 2105  0000     945   ld r5,#SIZEOF a301
04B8 2105  0001     946   ld r5,#SIZEOF a302
04BC 2105  4142     947   ld r5,#SIZEOF a303
04C0 2105  0045     948   ld r5,#SIZEOF a304
04C4 2105  0083     949   ld r5,#SIZEOF a305
04C8 2105  4142     950   ld r5,#SIZEOF a306
04CC 2105  4142     951   ld r5,#SIZEOF a307
04D0 2105  4142     952   ld r5,#SIZEOF a308
04D4 2105  4142     953   ld r5,#SIZEOF a309
04D8 2105  4142     954   ld r5,#SIZEOF a310
04DC 2105  0001     955   ld r5,#SIZEOF a311
04E0 2105  0000     956   ld r5,#SIZEOF a312
04E4 2105  0004     957   ld r5,#SIZEOF a313
04E8 2105  4142     958   ld r5,#SIZEOF a314
04EC 2105  0002     959   ld r5,#SIZEOF a315
04F0 2105  0000     960   ld r5,#SIZEOF a316
04F4 2105  0000     961   ld r5,#SIZEOF a317
04F8 2105  0008     962   ld r5,#SIZEOF a318
04FC 2105  0002     963   ld r5,#SIZEOF a319
0500 2105  0002     964   ld r5,#SIZEOF a320
0504 2105  0000     965   ld r5,#SIZEOF a321
0508 2105  0000     966   ld r5,#SIZEOF a322
050C 2105  0000     967   ld r5,#SIZEOF a323
0510 2105  0002     968   ld r5,#SIZEOF a324
0514 2105  0000     969   ld r5,#SIZEOF a325
0518 2105  0000     970   ld r5,#SIZEOF a326
051C 2105  0002     971   ld r5,#SIZEOF a327
0520 2105  0007     972   ld r5,#SIZEOF a328
0524 2105  0007     973   ld r5,#SIZEOF a329
0528 2105  0007     974   ld r5,#SIZEOF a330
052C 2105  0007     975   ld r5,#SIZEOF a331
0530 2105  0007     976   ld r5,#SIZEOF a332
0534 2105  0007     977   ld r5,#SIZEOF a333
0538 2105  0007     978   ld r5,#SIZEOF a334
053C 2105  0007     979   ld r5,#SIZEOF a335
0540 2105  0007     980   ld r5,#SIZEOF a336
0544 2105  0007     981   ld r5,#SIZEOF a337
0548 2105  0000     982   ld r5,#SIZEOF a338
054C 2105  0007     983   ld r5,#SIZEOF a339
0550 2105  0007     984   ld r5,#SIZEOF a340
0554 2105  0000     985   ld r5,#SIZEOF a341
0558 2105  0000     986   ld r5,#SIZEOF a342
055C 2105  0007     987   ld r5,#SIZEOF a343
0560 2105  0007     988   ld r5,#SIZEOF a344
0564 2105  0007     989   ld r5,#SIZEOF a345
0568 2105  0000     990   ld r5,#SIZEOF a346
056C 2105  0000     991   ld r5,#SIZEOF a347
0570 2105  0000     992   ld r5,#SIZEOF a348
0574 2105  0001     993   ld r5,#SIZEOF a349
0578 2105  0000     994   ld r5,#SIZEOF a350
057C 2105  0000     995   ld r5,#SIZEOF a351
0580 2105  0003     996   ld r5,#SIZEOF a352
0584 2105  0002     997   ld r5,#SIZEOF a353
0588 2105  000D     998   ld r5,#SIZEOF a354
058C 2105  00FD     999   ld r5,#SIZEOF a355
0590 2105  0001    1000   ld r5,#SIZEOF a356
0594 2105  FFFD    1001   ld r5,#SIZEOF a357
0598 2105  7FFD    1002   ld r5,#SIZEOF a358
059C 2105  456D    1003   ld r5,#SIZEOF a359
05A0 2105  FFFD    1004   ld r5,#SIZEOF a360
05A4 2105  003A    1005   ld r5,#SIZEOF a361
05A8 2105  13B7    1006   ld r5,#SIZEOF a362
05AC 2105  0001    1007   ld r5,#SIZEOF a363
05B0 2105  0000    1008   ld r5,#SIZEOF a364
05B4 2105  0005    1009   ld r5,#SIZEOF a365
05B8 2105  0000    1010   ld r5,#SIZEOF a366
05BC 2105  0000    1011   ld r5,#SIZEOF a367
05C0 2105  0001    1012   ld r5,#SIZEOF a368
05C4 2105  000D    1013   ld r5,#SIZEOF a369
05C8 2105  001D    1014   ld r5,#SIZEOF a370
05CC 2105  0000    1015   ld r5,#SIZEOF a371
05D0 2105  0000    1016   ld r5,#SIZEOF a372
05D4 2105  0000    1017   ld r5,#SIZEOF a373
05D8 2105  0001    1018   ld r5,#SIZEOF a374
05DC 2105  0000    1019   ld r5,#SIZEOF a375
05E0 2105  0000    1020   ld r5,#SIZEOF a376
05E4 2105  0003    1021   ld r5,#SIZEOF a377
05E8 2105  0008    1022   ld r5,#SIZEOF a378
05EC 2105  0008    1023   ld r5,#SIZEOF a379
05F0 2105  0008    1024   ld r5,#SIZEOF a380
05F4 2105  0008    1025   ld r5,#SIZEOF a381
05F8 2105  0008    1026   ld r5,#SIZEOF a382
05FC 2105  0008    1027   ld r5,#SIZEOF a383
0600 2105  0008    1028   ld r5,#SIZEOF a384
0604 2105  0008    1029   ld r5,#SIZEOF a385
0608 2105  0008    1030   ld r5,#SIZEOF a386
060C 2105  0008    1031   ld r5,#SIZEOF a387
0610 2105  0001    1032   ld r5,#SIZEOF a388
0614 2105  0008    1033   ld r5,#SIZEOF a389
0618 2105  0000    1034   ld r5,#SIZEOF a390
061C 2105  0000    1035   ld r5,#SIZEOF a391
0620 2105  0000    1036   ld r5,#SIZEOF a392
0624 2105  0008    1037   ld r5,#SIZEOF a393
0628 2105  0008    1038   ld r5,#SIZEOF a394
062C 2105  0008    1039   ld r5,#SIZEOF a395
0630 2105  0000    1040   ld r5,#SIZEOF a396
0634 2105  0000    1041   ld r5,#SIZEOF a397
0638 2105  0000    1042   ld r5,#SIZEOF a398
063C 2105  0002    1043   ld r5,#SIZEOF a399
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
070C 2105  0000    1095   ld r5,#SIZEOF a451
0710 2105  0003    1096   ld r5,#SIZEOF a452
0714 2105  0021    1097   ld r5,#SIZEOF a453
0718 2105  0021    1098   ld r5,#SIZEOF a454
071C 2105  0021    1099   ld r5,#SIZEOF a455
0720 2105  0021    1100   ld r5,#SIZEOF a456
0724 2105  0021    1101   ld r5,#SIZEOF a457
0728 2105  0021    1102   ld r5,#SIZEOF a458
072C 2105  0021    1103   ld r5,#SIZEOF a459
0730 2105  0021    1104   ld r5,#SIZEOF a460
0734 2105  0021    1105   ld r5,#SIZEOF a461
0738 2105  0021    1106   ld r5,#SIZEOF a462
073C 2105  0005    1107   ld r5,#SIZEOF a463
0740 2105  0021    1108   ld r5,#SIZEOF a464
0744 2105  0001    1109   ld r5,#SIZEOF a465
0748 2105  0000    1110   ld r5,#SIZEOF a466
074C 2105  0000    1111   ld r5,#SIZEOF a467
0750 2105  0000    1112   ld r5,#SIZEOF a468
0754 2105  0001    1113   ld r5,#SIZEOF a469
0758 2105  0001    1114   ld r5,#SIZEOF a470
075C 2105  0000    1115   ld r5,#SIZEOF a471
0760 2105  0000    1116   ld r5,#SIZEOF a472
0764 2105  0000    1117   ld r5,#SIZEOF a473
0768 2105  0003    1118   ld r5,#SIZEOF a474
076C 2105  0000    1119   ld r5,#SIZEOF a475
0770 2105  0000    1120   ld r5,#SIZEOF a476
0774 2105  0001    1121   ld r5,#SIZEOF a477
0778 2105  0010    1122   ld r5,#SIZEOF a478
077C 2105  0010    1123   ld r5,#SIZEOF a479
0780 2105  0010    1124   ld r5,#SIZEOF a480
0784 2105  0010    1125   ld r5,#SIZEOF a481
0788 2105  0010    1126   ld r5,#SIZEOF a482
078C 2105  0010    1127   ld r5,#SIZEOF a483
0790 2105  0010    1128   ld r5,#SIZEOF a484
0794 2105  0010    1129   ld r5,#SIZEOF a485
0798 2105  0010    1130   ld r5,#SIZEOF a486
079C 2105  0010    1131   ld r5,#SIZEOF a487
07A0 2105  0002    1132   ld r5,#SIZEOF a488
07A4 2105  0010    1133   ld r5,#SIZEOF a489
07A8 2105  0000    1134   ld r5,#SIZEOF a490
07AC 2105  0000    1135   ld r5,#SIZEOF a491
07B0 2105  0000    1136   ld r5,#SIZEOF a492
07B4 2105  0010    1137   ld r5,#SIZEOF a493
07B8 2105  0000    1138   ld r5,#SIZEOF a494
07BC 2105  0010    1139   ld r5,#SIZEOF a495
07C0 2105  0000    1140   ld r5,#SIZEOF a496
07C4 2105  0000    1141   ld r5,#SIZEOF a497
07C8 2105  0000    1142   ld r5,#SIZEOF a498
07CC 2105  0004    1143   ld r5,#SIZEOF a499
07D0 2105  0000    1144   ld r5,#SIZEOF a500
07D4 2105  0000    1145   ld r5,#SIZEOF a501
07D8 2105  0002    1146   ld r5,#SIZEOF a502
07DC 2105  0020    1147   ld r5,#SIZEOF a503
07E0 2105  0020    1148   ld r5,#SIZEOF a504
07E4 2105  0020    1149   ld r5,#SIZEOF a505
07E8 2105  0020    1150   ld r5,#SIZEOF a506
07EC 2105  0020    1151   ld r5,#SIZEOF a507
07F0 2105  0020    1152   ld r5,#SIZEOF a508
07F4 2105  0020    1153   ld r5,#SIZEOF a509
07F8 2105  0020    1154   ld r5,#SIZEOF a510
07FC 2105  0020    1155   ld r5,#SIZEOF a511
0800 2105  0020    1156   ld r5,#SIZEOF a512
0804 2105  0004    1157   ld r5,#SIZEOF a513
0808 2105  0020    1158   ld r5,#SIZEOF a514
080C 2105  0000    1159   ld r5,#SIZEOF a515
0810 2105  0000    1160   ld r5,#SIZEOF a516
0814 2105  0000    1161   ld r5,#SIZEOF a517
0818 2105  0020    1162   ld r5,#SIZEOF a518
081C 2105  0000    1163   ld r5,#SIZEOF a519
0820 2105  0000    1164   ld r5,#SIZEOF a520
0824 2105  0000    1165   ld r5,#SIZEOF a521
0828 2105  0000    1166   ld r5,#SIZEOF a522
082C 2105  0000    1167   ld r5,#SIZEOF a523
0830 2105  0002    1168   ld r5,#SIZEOF a524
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
0968 2105  0001    1246   ld r5,#SIZEOF a602
096C 2105  0006    1247   ld r5,#SIZEOF a603
0970 2105  0006    1248   ld r5,#SIZEOF a604
0974 2105  0006    1249   ld r5,#SIZEOF a605
0978 2105  0006    1250   ld r5,#SIZEOF a606
097C 2105  0006    1251   ld r5,#SIZEOF a607
0980 2105  0006    1252   ld r5,#SIZEOF a608
0984 2105  0006    1253   ld r5,#SIZEOF a609
0988 2105  0006    1254   ld r5,#SIZEOF a610
098C 2105  0006    1255   ld r5,#SIZEOF a611
0990 2105  0006    1256   ld r5,#SIZEOF a612
0994 2105  0006    1257   ld r5,#SIZEOF a613
0998 2105  0006    1258   ld r5,#SIZEOF a614
099C 2105  0006    1259   ld r5,#SIZEOF a615
09A0 2105  0000    1260   ld r5,#SIZEOF a616
09A4 2105  0000    1261   ld r5,#SIZEOF a617
09A8 2105  0006    1262   ld r5,#SIZEOF a618
09AC 2105  0006    1263   ld r5,#SIZEOF a619
09B0 2105  0006    1264   ld r5,#SIZEOF a620
09B4 2105  0000    1265   ld r5,#SIZEOF a621
09B8 2105  0000    1266   ld r5,#SIZEOF a622
09BC 2105  0000    1267   ld r5,#SIZEOF a623
09C0 2105  0000    1268   ld r5,#SIZEOF a624
                   1269 fwd:
09C4 9E08          1270   ret
09C6               1271 END tproc
                   1272 GLOBAL
EB16               1273   dZ WORD
                   1274 END t

 225 errors
Assembly complete
