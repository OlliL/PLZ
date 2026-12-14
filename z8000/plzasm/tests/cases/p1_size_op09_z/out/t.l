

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
000A                 16   a000 ARRAY [0 LXOR 0 BYTE]
000A                 17   a001 ARRAY [0 LXOR 1 BYTE]
000B                 18   a002 ARRAY [0 LXOR 5 BYTE]
0010                 19   a003 ARRAY [0 LXOR -5 BYTE]
000B                 20   a004 ARRAY [0 LXOR %7F BYTE]
008A                 21   a005 ARRAY [0 LXOR %FF BYTE]
0189                 22   a006 ARRAY [0 LXOR %7FFF BYTE]
8188                 23   a007 ARRAY [0 LXOR %FFFF BYTE]
8187                 24   a008 ARRAY [0 LXOR %8000 BYTE]
0187                 25   a009 ARRAY [0 LXOR %12345678 BYTE]
57FF                 26   a010 ARRAY [0 LXOR %FFFFFFFF BYTE]
57FE                 27   a011 ARRAY [0 LXOR 'A' BYTE]
583F                 28   a012 ARRAY [0 LXOR 'AB' BYTE]
9981                 29   a013 ARRAY [0 LXOR K BYTE]
9988                 30   a014 ARRAY [0 LXOR KN BYTE]
9985                 31   a015 ARRAY [0 LXOR SIZEOF REC BYTE]
998D                 32   a016 ARRAY [0 LXOR xdat BYTE]
             **** ERROR   65
998D                 33   a017 ARRAY [0 LXOR other BYTE]
             **** ERROR   65
998D                 34   a018 ARRAY [0 LXOR 33 BYTE]
99AE                 35   a019 ARRAY [0 LXOR 16 BYTE]
99BE                 36   a020 ARRAY [0 LXOR 32 BYTE]
99DE                 37   a021 ARRAY [0 LXOR dA BYTE]
             **** ERROR   65
99DE                 38   a022 ARRAY [0 LXOR dB BYTE]
             **** ERROR   65
99DE                 39   a023 ARRAY [0 LXOR dZ BYTE]
             **** ERROR   65
99DE                 40   a024 ARRAY [0 LXOR SIZEOF dB BYTE]
99E4                 41   a025 ARRAY [1 LXOR 0 BYTE]
99E5                 42   a026 ARRAY [1 LXOR 1 BYTE]
99E5                 43   a027 ARRAY [1 LXOR 5 BYTE]
99E9                 44   a028 ARRAY [1 LXOR -5 BYTE]
99E3                 45   a029 ARRAY [1 LXOR %7F BYTE]
9A61                 46   a030 ARRAY [1 LXOR %FF BYTE]
9B5F                 47   a031 ARRAY [1 LXOR %7FFF BYTE]
1B5D                 48   a032 ARRAY [1 LXOR %FFFF BYTE]
1B5B                 49   a033 ARRAY [1 LXOR %8000 BYTE]
9B5C                 50   a034 ARRAY [1 LXOR %12345678 BYTE]
F1D5                 51   a035 ARRAY [1 LXOR %FFFFFFFF BYTE]
F1D3                 52   a036 ARRAY [1 LXOR 'A' BYTE]
F213                 53   a037 ARRAY [1 LXOR 'AB' BYTE]
3356                 54   a038 ARRAY [1 LXOR K BYTE]
335C                 55   a039 ARRAY [1 LXOR KN BYTE]
3358                 56   a040 ARRAY [1 LXOR SIZEOF REC BYTE]
3361                 57   a041 ARRAY [1 LXOR xdat BYTE]
             **** ERROR   65
3361                 58   a042 ARRAY [1 LXOR other BYTE]
             **** ERROR   65
3361                 59   a043 ARRAY [1 LXOR 33 BYTE]
3381                 60   a044 ARRAY [1 LXOR 16 BYTE]
3392                 61   a045 ARRAY [1 LXOR 32 BYTE]
33B3                 62   a046 ARRAY [1 LXOR dA BYTE]
             **** ERROR   65
33B3                 63   a047 ARRAY [1 LXOR dB BYTE]
             **** ERROR   65
33B3                 64   a048 ARRAY [1 LXOR dZ BYTE]
             **** ERROR   65
33B3                 65   a049 ARRAY [1 LXOR SIZEOF dB BYTE]
33BA                 66   a050 ARRAY [5 LXOR 0 BYTE]
33BF                 67   a051 ARRAY [5 LXOR 1 BYTE]
33C3                 68   a052 ARRAY [5 LXOR 5 BYTE]
33C3                 69   a053 ARRAY [5 LXOR -5 BYTE]
33C1                 70   a054 ARRAY [5 LXOR %7F BYTE]
343B                 71   a055 ARRAY [5 LXOR %FF BYTE]
3535                 72   a056 ARRAY [5 LXOR %7FFF BYTE]
B52F                 73   a057 ARRAY [5 LXOR %FFFF BYTE]
B529                 74   a058 ARRAY [5 LXOR %8000 BYTE]
352E                 75   a059 ARRAY [5 LXOR %12345678 BYTE]
8BAB                 76   a060 ARRAY [5 LXOR %FFFFFFFF BYTE]
8BA5                 77   a061 ARRAY [5 LXOR 'A' BYTE]
8BE9                 78   a062 ARRAY [5 LXOR 'AB' BYTE]
CD30                 79   a063 ARRAY [5 LXOR K BYTE]
CD32                 80   a064 ARRAY [5 LXOR KN BYTE]
CD2A                 81   a065 ARRAY [5 LXOR SIZEOF REC BYTE]
CD37                 82   a066 ARRAY [5 LXOR xdat BYTE]
             **** ERROR   65
CD37                 83   a067 ARRAY [5 LXOR other BYTE]
             **** ERROR   65
CD37                 84   a068 ARRAY [5 LXOR 33 BYTE]
CD5B                 85   a069 ARRAY [5 LXOR 16 BYTE]
CD70                 86   a070 ARRAY [5 LXOR 32 BYTE]
CD95                 87   a071 ARRAY [5 LXOR dA BYTE]
             **** ERROR   65
CD95                 88   a072 ARRAY [5 LXOR dB BYTE]
             **** ERROR   65
CD95                 89   a073 ARRAY [5 LXOR dZ BYTE]
             **** ERROR   65
CD95                 90   a074 ARRAY [5 LXOR SIZEOF dB BYTE]
CD98                 91   a075 ARRAY [-5 LXOR 0 BYTE]
CD93                 92   a076 ARRAY [-5 LXOR 1 BYTE]
CD8D                 93   a077 ARRAY [-5 LXOR 5 BYTE]
CD8B                 94   a078 ARRAY [-5 LXOR -5 BYTE]
CD8B                 95   a079 ARRAY [-5 LXOR %7F BYTE]
CD0F                 96   a080 ARRAY [-5 LXOR %FF BYTE]
CC13                 97   a081 ARRAY [-5 LXOR %7FFF BYTE]
4C17                 98   a082 ARRAY [-5 LXOR %FFFF BYTE]
4C1B                 99   a083 ARRAY [-5 LXOR %8000 BYTE]
CC16                100   a084 ARRAY [-5 LXOR %12345678 BYTE]
7599                101   a085 ARRAY [-5 LXOR %FFFFFFFF BYTE]
759D                102   a086 ARRAY [-5 LXOR 'A' BYTE]
7557                103   a087 ARRAY [-5 LXOR 'AB' BYTE]
3410                104   a088 ARRAY [-5 LXOR K BYTE]
340C                105   a089 ARRAY [-5 LXOR KN BYTE]
3412                106   a090 ARRAY [-5 LXOR SIZEOF REC BYTE]
3405                107   a091 ARRAY [-5 LXOR xdat BYTE]
             **** ERROR   65
3405                108   a092 ARRAY [-5 LXOR other BYTE]
             **** ERROR   65
3405                109   a093 ARRAY [-5 LXOR 33 BYTE]
33DF                110   a094 ARRAY [-5 LXOR 16 BYTE]
33CA                111   a095 ARRAY [-5 LXOR 32 BYTE]
33A5                112   a096 ARRAY [-5 LXOR dA BYTE]
             **** ERROR   65
33A5                113   a097 ARRAY [-5 LXOR dB BYTE]
             **** ERROR   65
33A5                114   a098 ARRAY [-5 LXOR dZ BYTE]
             **** ERROR   65
33A5                115   a099 ARRAY [-5 LXOR SIZEOF dB BYTE]
33A2                116   a100 ARRAY [%7F LXOR 0 BYTE]
3421                117   a101 ARRAY [%7F LXOR 1 BYTE]
349F                118   a102 ARRAY [%7F LXOR 5 BYTE]
3519                119   a103 ARRAY [%7F LXOR -5 BYTE]
349D                120   a104 ARRAY [%7F LXOR %7F BYTE]
349D                121   a105 ARRAY [%7F LXOR %FF BYTE]
351D                122   a106 ARRAY [%7F LXOR %7FFF BYTE]
B49D                123   a107 ARRAY [%7F LXOR %FFFF BYTE]
B41D                124   a108 ARRAY [%7F LXOR %8000 BYTE]
349C                125   a109 ARRAY [%7F LXOR %12345678 BYTE]
8AA3                126   a110 ARRAY [%7F LXOR %FFFFFFFF BYTE]
8A23                127   a111 ARRAY [%7F LXOR 'A' BYTE]
8A61                128   a112 ARRAY [%7F LXOR 'AB' BYTE]
CB9E                129   a113 ARRAY [%7F LXOR K BYTE]
CC16                130   a114 ARRAY [%7F LXOR KN BYTE]
CB98                131   a115 ARRAY [%7F LXOR SIZEOF REC BYTE]
CC0F                132   a116 ARRAY [%7F LXOR xdat BYTE]
             **** ERROR   65
CC0F                133   a117 ARRAY [%7F LXOR other BYTE]
             **** ERROR   65
CC0F                134   a118 ARRAY [%7F LXOR 33 BYTE]
CC6D                135   a119 ARRAY [%7F LXOR 16 BYTE]
CCDC                136   a120 ARRAY [%7F LXOR 32 BYTE]
CD3B                137   a121 ARRAY [%7F LXOR dA BYTE]
             **** ERROR   65
CD3B                138   a122 ARRAY [%7F LXOR dB BYTE]
             **** ERROR   65
CD3B                139   a123 ARRAY [%7F LXOR dZ BYTE]
             **** ERROR   65
CD3B                140   a124 ARRAY [%7F LXOR SIZEOF dB BYTE]
CDB4                141   a125 ARRAY [%FF LXOR 0 BYTE]
CEB3                142   a126 ARRAY [%FF LXOR 1 BYTE]
CFB1                143   a127 ARRAY [%FF LXOR 5 BYTE]
D0AB                144   a128 ARRAY [%FF LXOR -5 BYTE]
CFAF                145   a129 ARRAY [%FF LXOR %7F BYTE]
D02F                146   a130 ARRAY [%FF LXOR %FF BYTE]
D02F                147   a131 ARRAY [%FF LXOR %7FFF BYTE]
4F2F                148   a132 ARRAY [%FF LXOR %FFFF BYTE]
4E2F                149   a133 ARRAY [%FF LXOR %8000 BYTE]
CF2E                150   a134 ARRAY [%FF LXOR %12345678 BYTE]
25B5                151   a135 ARRAY [%FF LXOR %FFFFFFFF BYTE]
24B5                152   a136 ARRAY [%FF LXOR 'A' BYTE]
2573                153   a137 ARRAY [%FF LXOR 'AB' BYTE]
6730                154   a138 ARRAY [%FF LXOR K BYTE]
6828                155   a139 ARRAY [%FF LXOR KN BYTE]
672A                156   a140 ARRAY [%FF LXOR SIZEOF REC BYTE]
6821                157   a141 ARRAY [%FF LXOR xdat BYTE]
             **** ERROR   65
6821                158   a142 ARRAY [%FF LXOR other BYTE]
             **** ERROR   65
6821                159   a143 ARRAY [%FF LXOR 33 BYTE]
68FF                160   a144 ARRAY [%FF LXOR 16 BYTE]
69EE                161   a145 ARRAY [%FF LXOR 32 BYTE]
6ACD                162   a146 ARRAY [%FF LXOR dA BYTE]
             **** ERROR   65
6ACD                163   a147 ARRAY [%FF LXOR dB BYTE]
             **** ERROR   65
6ACD                164   a148 ARRAY [%FF LXOR dZ BYTE]
             **** ERROR   65
6ACD                165   a149 ARRAY [%FF LXOR SIZEOF dB BYTE]
6BC6                166   a150 ARRAY [%7FFF LXOR 0 BYTE]
EBC5                167   a151 ARRAY [%7FFF LXOR 1 BYTE]
6BC3                168   a152 ARRAY [%7FFF LXOR 5 BYTE]
EBBD                169   a153 ARRAY [%7FFF LXOR -5 BYTE]
6BC1                170   a154 ARRAY [%7FFF LXOR %7F BYTE]
EB41                171   a155 ARRAY [%7FFF LXOR %FF BYTE]
6A41                172   a156 ARRAY [%7FFF LXOR %7FFF BYTE]
6A41                173   a157 ARRAY [%7FFF LXOR %FFFF BYTE]
EA41                174   a158 ARRAY [%7FFF LXOR %8000 BYTE]
EA40                175   a159 ARRAY [%7FFF LXOR %12345678 BYTE]
13C7                176   a160 ARRAY [%7FFF LXOR %FFFFFFFF BYTE]
93C7                177   a161 ARRAY [%7FFF LXOR 'A' BYTE]
1385                178   a162 ARRAY [%7FFF LXOR 'AB' BYTE]
5242                179   a163 ARRAY [%7FFF LXOR K BYTE]
D23A                180   a164 ARRAY [%7FFF LXOR KN BYTE]
523C                181   a165 ARRAY [%7FFF LXOR SIZEOF REC BYTE]
D233                182   a166 ARRAY [%7FFF LXOR xdat BYTE]
             **** ERROR   65
D233                183   a167 ARRAY [%7FFF LXOR other BYTE]
             **** ERROR   65
D233                184   a168 ARRAY [%7FFF LXOR 33 BYTE]
5211                185   a169 ARRAY [%7FFF LXOR 16 BYTE]
D200                186   a170 ARRAY [%7FFF LXOR 32 BYTE]
51DF                187   a171 ARRAY [%7FFF LXOR dA BYTE]
             **** ERROR   65
51DF                188   a172 ARRAY [%7FFF LXOR dB BYTE]
             **** ERROR   65
51DF                189   a173 ARRAY [%7FFF LXOR dZ BYTE]
             **** ERROR   65
51DF                190   a174 ARRAY [%7FFF LXOR SIZEOF dB BYTE]
D1D8                191   a175 ARRAY [%FFFF LXOR 0 BYTE]
D1D7                192   a176 ARRAY [%FFFF LXOR 1 BYTE]
D1D5                193   a177 ARRAY [%FFFF LXOR 5 BYTE]
D1CF                194   a178 ARRAY [%FFFF LXOR -5 BYTE]
D1D3                195   a179 ARRAY [%FFFF LXOR %7F BYTE]
D153                196   a180 ARRAY [%FFFF LXOR %FF BYTE]
D053                197   a181 ARRAY [%FFFF LXOR %7FFF BYTE]
5053                198   a182 ARRAY [%FFFF LXOR %FFFF BYTE]
5053                199   a183 ARRAY [%FFFF LXOR %8000 BYTE]
D052                200   a184 ARRAY [%FFFF LXOR %12345678 BYTE]
79D9                201   a185 ARRAY [%FFFF LXOR %FFFFFFFF BYTE]
79D9                202   a186 ARRAY [%FFFF LXOR 'A' BYTE]
7997                203   a187 ARRAY [%FFFF LXOR 'AB' BYTE]
3854                204   a188 ARRAY [%FFFF LXOR K BYTE]
384C                205   a189 ARRAY [%FFFF LXOR KN BYTE]
384E                206   a190 ARRAY [%FFFF LXOR SIZEOF REC BYTE]
3845                207   a191 ARRAY [%FFFF LXOR xdat BYTE]
             **** ERROR   65
3845                208   a192 ARRAY [%FFFF LXOR other BYTE]
             **** ERROR   65
3845                209   a193 ARRAY [%FFFF LXOR 33 BYTE]
3823                210   a194 ARRAY [%FFFF LXOR 16 BYTE]
3812                211   a195 ARRAY [%FFFF LXOR 32 BYTE]
37F1                212   a196 ARRAY [%FFFF LXOR dA BYTE]
             **** ERROR   65
37F1                213   a197 ARRAY [%FFFF LXOR dB BYTE]
             **** ERROR   65
37F1                214   a198 ARRAY [%FFFF LXOR dZ BYTE]
             **** ERROR   65
37F1                215   a199 ARRAY [%FFFF LXOR SIZEOF dB BYTE]
37EA                216   a200 ARRAY [%8000 LXOR 0 BYTE]
B7EA                217   a201 ARRAY [%8000 LXOR 1 BYTE]
37EB                218   a202 ARRAY [%8000 LXOR 5 BYTE]
B7F0                219   a203 ARRAY [%8000 LXOR -5 BYTE]
37EB                220   a204 ARRAY [%8000 LXOR %7F BYTE]
B86A                221   a205 ARRAY [%8000 LXOR %FF BYTE]
3969                222   a206 ARRAY [%8000 LXOR %7FFF BYTE]
3968                223   a207 ARRAY [%8000 LXOR %FFFF BYTE]
B967                224   a208 ARRAY [%8000 LXOR %8000 BYTE]
B967                225   a209 ARRAY [%8000 LXOR %12345678 BYTE]
8FDF                226   a210 ARRAY [%8000 LXOR %FFFFFFFF BYTE]
0FDE                227   a211 ARRAY [%8000 LXOR 'A' BYTE]
901F                228   a212 ARRAY [%8000 LXOR 'AB' BYTE]
5161                229   a213 ARRAY [%8000 LXOR K BYTE]
D168                230   a214 ARRAY [%8000 LXOR KN BYTE]
5165                231   a215 ARRAY [%8000 LXOR SIZEOF REC BYTE]
D16D                232   a216 ARRAY [%8000 LXOR xdat BYTE]
             **** ERROR   65
D16D                233   a217 ARRAY [%8000 LXOR other BYTE]
             **** ERROR   65
D16D                234   a218 ARRAY [%8000 LXOR 33 BYTE]
518E                235   a219 ARRAY [%8000 LXOR 16 BYTE]
D19E                236   a220 ARRAY [%8000 LXOR 32 BYTE]
51BE                237   a221 ARRAY [%8000 LXOR dA BYTE]
             **** ERROR   65
51BE                238   a222 ARRAY [%8000 LXOR dB BYTE]
             **** ERROR   65
51BE                239   a223 ARRAY [%8000 LXOR dZ BYTE]
             **** ERROR   65
51BE                240   a224 ARRAY [%8000 LXOR SIZEOF dB BYTE]
D1C4                241   a225 ARRAY [%12345678 LXOR 0 BYTE]
283C                242   a226 ARRAY [%12345678 LXOR 1 BYTE]
7EB5                243   a227 ARRAY [%12345678 LXOR 5 BYTE]
D532                244   a228 ARRAY [%12345678 LXOR -5 BYTE]
7EB5                245   a229 ARRAY [%12345678 LXOR %7F BYTE]
D4BC                246   a230 ARRAY [%12345678 LXOR %FF BYTE]
2B43                247   a231 ARRAY [%12345678 LXOR %7FFF BYTE]
54CA                248   a232 ARRAY [%12345678 LXOR %FFFF BYTE]
FE51                249   a233 ARRAY [%12345678 LXOR %8000 BYTE]
D4C9                250   a234 ARRAY [%12345678 LXOR %12345678 BYTE]
D4C9                251   a235 ARRAY [%12345678 LXOR %FFFFFFFF BYTE]
7E50                252   a236 ARRAY [%12345678 LXOR 'A' BYTE]
D489                253   a237 ARRAY [%12345678 LXOR 'AB' BYTE]
EBC3                254   a238 ARRAY [%12345678 LXOR K BYTE]
4242                255   a239 ARRAY [%12345678 LXOR KN BYTE]
EBC7                256   a240 ARRAY [%12345678 LXOR SIZEOF REC BYTE]
4237                257   a241 ARRAY [%12345678 LXOR xdat BYTE]
             **** ERROR   65
4237                258   a242 ARRAY [%12345678 LXOR other BYTE]
             **** ERROR   65
4237                259   a243 ARRAY [%12345678 LXOR 33 BYTE]
9890                260   a244 ARRAY [%12345678 LXOR 16 BYTE]
EEF8                261   a245 ARRAY [%12345678 LXOR 32 BYTE]
4550                262   a246 ARRAY [%12345678 LXOR dA BYTE]
             **** ERROR   65
4550                263   a247 ARRAY [%12345678 LXOR dB BYTE]
             **** ERROR   65
4550                264   a248 ARRAY [%12345678 LXOR dZ BYTE]
             **** ERROR   65
4550                265   a249 ARRAY [%12345678 LXOR SIZEOF dB BYTE]
9BCE                266   a250 ARRAY [%FFFFFFFF LXOR 0 BYTE]
9BCD                267   a251 ARRAY [%FFFFFFFF LXOR 1 BYTE]
9BCB                268   a252 ARRAY [%FFFFFFFF LXOR 5 BYTE]
9BC5                269   a253 ARRAY [%FFFFFFFF LXOR -5 BYTE]
9BC9                270   a254 ARRAY [%FFFFFFFF LXOR %7F BYTE]
9B49                271   a255 ARRAY [%FFFFFFFF LXOR %FF BYTE]
9A49                272   a256 ARRAY [%FFFFFFFF LXOR %7FFF BYTE]
1A49                273   a257 ARRAY [%FFFFFFFF LXOR %FFFF BYTE]
1A49                274   a258 ARRAY [%FFFFFFFF LXOR %8000 BYTE]
9A48                275   a259 ARRAY [%FFFFFFFF LXOR %12345678 BYTE]
43CF                276   a260 ARRAY [%FFFFFFFF LXOR %FFFFFFFF BYTE]
43CF                277   a261 ARRAY [%FFFFFFFF LXOR 'A' BYTE]
438D                278   a262 ARRAY [%FFFFFFFF LXOR 'AB' BYTE]
024A                279   a263 ARRAY [%FFFFFFFF LXOR K BYTE]
0242                280   a264 ARRAY [%FFFFFFFF LXOR KN BYTE]
0244                281   a265 ARRAY [%FFFFFFFF LXOR SIZEOF REC BYTE]
023B                282   a266 ARRAY [%FFFFFFFF LXOR xdat BYTE]
             **** ERROR   65
023B                283   a267 ARRAY [%FFFFFFFF LXOR other BYTE]
             **** ERROR   65
023B                284   a268 ARRAY [%FFFFFFFF LXOR 33 BYTE]
0219                285   a269 ARRAY [%FFFFFFFF LXOR 16 BYTE]
0208                286   a270 ARRAY [%FFFFFFFF LXOR 32 BYTE]
01E7                287   a271 ARRAY [%FFFFFFFF LXOR dA BYTE]
             **** ERROR   65
01E7                288   a272 ARRAY [%FFFFFFFF LXOR dB BYTE]
             **** ERROR   65
01E7                289   a273 ARRAY [%FFFFFFFF LXOR dZ BYTE]
             **** ERROR   65
01E7                290   a274 ARRAY [%FFFFFFFF LXOR SIZEOF dB BYTE]
01E0                291   a275 ARRAY ['A' LXOR 0 BYTE]
0221                292   a276 ARRAY ['A' LXOR 1 BYTE]
0261                293   a277 ARRAY ['A' LXOR 5 BYTE]
02A5                294   a278 ARRAY ['A' LXOR -5 BYTE]
025F                295   a279 ARRAY ['A' LXOR %7F BYTE]
029D                296   a280 ARRAY ['A' LXOR %FF BYTE]
035B                297   a281 ARRAY ['A' LXOR %7FFF BYTE]
8319                298   a282 ARRAY ['A' LXOR %FFFF BYTE]
82D7                299   a283 ARRAY ['A' LXOR %8000 BYTE]
0318                300   a284 ARRAY ['A' LXOR %12345678 BYTE]
5951                301   a285 ARRAY ['A' LXOR %FFFFFFFF BYTE]
590F                302   a286 ARRAY ['A' LXOR 'A' BYTE]
590F                303   a287 ARRAY ['A' LXOR 'AB' BYTE]
9A12                304   a288 ARRAY ['A' LXOR K BYTE]
9A58                305   a289 ARRAY ['A' LXOR KN BYTE]
9A14                306   a290 ARRAY ['A' LXOR SIZEOF REC BYTE]
9A5D                307   a291 ARRAY ['A' LXOR xdat BYTE]
             **** ERROR   65
9A5D                308   a292 ARRAY ['A' LXOR other BYTE]
             **** ERROR   65
9A5D                309   a293 ARRAY ['A' LXOR 33 BYTE]
9ABD                310   a294 ARRAY ['A' LXOR 16 BYTE]
9B0E                311   a295 ARRAY ['A' LXOR 32 BYTE]
9B6F                312   a296 ARRAY ['A' LXOR dA BYTE]
             **** ERROR   65
9B6F                313   a297 ARRAY ['A' LXOR dB BYTE]
             **** ERROR   65
9B6F                314   a298 ARRAY ['A' LXOR dZ BYTE]
             **** ERROR   65
9B6F                315   a299 ARRAY ['A' LXOR SIZEOF dB BYTE]
9BB6                316   a300 ARRAY ['AB' LXOR 0 BYTE]
DCF8                317   a301 ARRAY ['AB' LXOR 1 BYTE]
1E3B                318   a302 ARRAY ['AB' LXOR 5 BYTE]
5F82                319   a303 ARRAY ['AB' LXOR -5 BYTE]
1E3B                320   a304 ARRAY ['AB' LXOR %7F BYTE]
5F78                321   a305 ARRAY ['AB' LXOR %FF BYTE]
A135                322   a306 ARRAY ['AB' LXOR %7FFF BYTE]
DFF2                323   a307 ARRAY ['AB' LXOR %FFFF BYTE]
9EAF                324   a308 ARRAY ['AB' LXOR %8000 BYTE]
5FF1                325   a309 ARRAY ['AB' LXOR %12345678 BYTE]
772B                326   a310 ARRAY ['AB' LXOR %FFFFFFFF BYTE]
35E8                327   a311 ARRAY ['AB' LXOR 'A' BYTE]
76EB                328   a312 ARRAY ['AB' LXOR 'AB' BYTE]
76EB                329   a313 ARRAY ['AB' LXOR K BYTE]
B830                330   a314 ARRAY ['AB' LXOR KN BYTE]
76EF                331   a315 ARRAY ['AB' LXOR SIZEOF REC BYTE]
B839                332   a316 ARRAY ['AB' LXOR xdat BYTE]
             **** ERROR   65
B839                333   a317 ARRAY ['AB' LXOR other BYTE]
             **** ERROR   65
B839                334   a318 ARRAY ['AB' LXOR 33 BYTE]
F99C                335   a319 ARRAY ['AB' LXOR 16 BYTE]
3AEE                336   a320 ARRAY ['AB' LXOR 32 BYTE]
7C50                337   a321 ARRAY ['AB' LXOR dA BYTE]
             **** ERROR   65
7C50                338   a322 ARRAY ['AB' LXOR dB BYTE]
             **** ERROR   65
7C50                339   a323 ARRAY ['AB' LXOR dZ BYTE]
             **** ERROR   65
7C50                340   a324 ARRAY ['AB' LXOR SIZEOF dB BYTE]
BD94                341   a325 ARRAY [K LXOR 0 BYTE]
BD9B                342   a326 ARRAY [K LXOR 1 BYTE]
BDA1                343   a327 ARRAY [K LXOR 5 BYTE]
BDA3                344   a328 ARRAY [K LXOR -5 BYTE]
BD9F                345   a329 ARRAY [K LXOR %7F BYTE]
BE17                346   a330 ARRAY [K LXOR %FF BYTE]
BF0F                347   a331 ARRAY [K LXOR %7FFF BYTE]
3F07                348   a332 ARRAY [K LXOR %FFFF BYTE]
3EFF                349   a333 ARRAY [K LXOR %8000 BYTE]
BF06                350   a334 ARRAY [K LXOR %12345678 BYTE]
1585                351   a335 ARRAY [K LXOR %FFFFFFFF BYTE]
157D                352   a336 ARRAY [K LXOR 'A' BYTE]
15C3                353   a337 ARRAY [K LXOR 'AB' BYTE]
5708                354   a338 ARRAY [K LXOR K BYTE]
5708                355   a339 ARRAY [K LXOR KN BYTE]
5702                356   a340 ARRAY [K LXOR SIZEOF REC BYTE]
5711                357   a341 ARRAY [K LXOR xdat BYTE]
             **** ERROR   65
5711                358   a342 ARRAY [K LXOR other BYTE]
             **** ERROR   65
5711                359   a343 ARRAY [K LXOR 33 BYTE]
5737                360   a344 ARRAY [K LXOR 16 BYTE]
574E                361   a345 ARRAY [K LXOR 32 BYTE]
5775                362   a346 ARRAY [K LXOR dA BYTE]
             **** ERROR   65
5775                363   a347 ARRAY [K LXOR dB BYTE]
             **** ERROR   65
5775                364   a348 ARRAY [K LXOR dZ BYTE]
             **** ERROR   65
5775                365   a349 ARRAY [K LXOR SIZEOF dB BYTE]
5776                366   a350 ARRAY [KN LXOR 0 BYTE]
5773                367   a351 ARRAY [KN LXOR 1 BYTE]
576F                368   a352 ARRAY [KN LXOR 5 BYTE]
5767                369   a353 ARRAY [KN LXOR -5 BYTE]
576D                370   a354 ARRAY [KN LXOR %7F BYTE]
56EF                371   a355 ARRAY [KN LXOR %FF BYTE]
55F1                372   a356 ARRAY [KN LXOR %7FFF BYTE]
D5F3                373   a357 ARRAY [KN LXOR %FFFF BYTE]
D5F5                374   a358 ARRAY [KN LXOR %8000 BYTE]
55F2                375   a359 ARRAY [KN LXOR %12345678 BYTE]
FF77                376   a360 ARRAY [KN LXOR %FFFFFFFF BYTE]
FF79                377   a361 ARRAY [KN LXOR 'A' BYTE]
FF35                378   a362 ARRAY [KN LXOR 'AB' BYTE]
BDF4                379   a363 ARRAY [KN LXOR K BYTE]
BDEE                380   a364 ARRAY [KN LXOR KN BYTE]
BDEE                381   a365 ARRAY [KN LXOR SIZEOF REC BYTE]
BDE3                382   a366 ARRAY [KN LXOR xdat BYTE]
             **** ERROR   65
BDE3                383   a367 ARRAY [KN LXOR other BYTE]
             **** ERROR   65
BDE3                384   a368 ARRAY [KN LXOR 33 BYTE]
BDBF                385   a369 ARRAY [KN LXOR 16 BYTE]
BDAC                386   a370 ARRAY [KN LXOR 32 BYTE]
BD89                387   a371 ARRAY [KN LXOR dA BYTE]
             **** ERROR   65
BD89                388   a372 ARRAY [KN LXOR dB BYTE]
             **** ERROR   65
BD89                389   a373 ARRAY [KN LXOR dZ BYTE]
             **** ERROR   65
BD89                390   a374 ARRAY [KN LXOR SIZEOF dB BYTE]
BD84                391   a375 ARRAY [SIZEOF REC LXOR 0 BYTE]
BD8C                392   a376 ARRAY [SIZEOF REC LXOR 1 BYTE]
BD95                393   a377 ARRAY [SIZEOF REC LXOR 5 BYTE]
BDA2                394   a378 ARRAY [SIZEOF REC LXOR -5 BYTE]
BD95                395   a379 ARRAY [SIZEOF REC LXOR %7F BYTE]
BE0C                396   a380 ARRAY [SIZEOF REC LXOR %FF BYTE]
BF03                397   a381 ARRAY [SIZEOF REC LXOR %7FFF BYTE]
3EFA                398   a382 ARRAY [SIZEOF REC LXOR %FFFF BYTE]
3EF1                399   a383 ARRAY [SIZEOF REC LXOR %8000 BYTE]
BEF9                400   a384 ARRAY [SIZEOF REC LXOR %12345678 BYTE]
1569                401   a385 ARRAY [SIZEOF REC LXOR %FFFFFFFF BYTE]
1560                402   a386 ARRAY [SIZEOF REC LXOR 'A' BYTE]
15A9                403   a387 ARRAY [SIZEOF REC LXOR 'AB' BYTE]
56F3                404   a388 ARRAY [SIZEOF REC LXOR K BYTE]
5702                405   a389 ARRAY [SIZEOF REC LXOR KN BYTE]
56F7                406   a390 ARRAY [SIZEOF REC LXOR SIZEOF REC BYTE]
56F7                407   a391 ARRAY [SIZEOF REC LXOR xdat BYTE]
             **** ERROR   65
56F7                408   a392 ARRAY [SIZEOF REC LXOR other BYTE]
             **** ERROR   65
56F7                409   a393 ARRAY [SIZEOF REC LXOR 33 BYTE]
5720                410   a394 ARRAY [SIZEOF REC LXOR 16 BYTE]
5738                411   a395 ARRAY [SIZEOF REC LXOR 32 BYTE]
5760                412   a396 ARRAY [SIZEOF REC LXOR dA BYTE]
             **** ERROR   65
5760                413   a397 ARRAY [SIZEOF REC LXOR dB BYTE]
             **** ERROR   65
5760                414   a398 ARRAY [SIZEOF REC LXOR dZ BYTE]
             **** ERROR   65
5760                415   a399 ARRAY [SIZEOF REC LXOR SIZEOF dB BYTE]
576E                416   a400 ARRAY [xdat LXOR 0 BYTE]
             **** ERROR   65
576E                417   a401 ARRAY [xdat LXOR 1 BYTE]
             **** ERROR   65
576E                418   a402 ARRAY [xdat LXOR 5 BYTE]
             **** ERROR   65
576E                419   a403 ARRAY [xdat LXOR -5 BYTE]
             **** ERROR   65
576E                420   a404 ARRAY [xdat LXOR %7F BYTE]
             **** ERROR   65
576E                421   a405 ARRAY [xdat LXOR %FF BYTE]
             **** ERROR   65
576E                422   a406 ARRAY [xdat LXOR %7FFF BYTE]
             **** ERROR   65
576E                423   a407 ARRAY [xdat LXOR %FFFF BYTE]
             **** ERROR   65
576E                424   a408 ARRAY [xdat LXOR %8000 BYTE]
             **** ERROR   65
576E                425   a409 ARRAY [xdat LXOR %12345678 BYTE]
             **** ERROR   65
576E                426   a410 ARRAY [xdat LXOR %FFFFFFFF BYTE]
             **** ERROR   65
576E                427   a411 ARRAY [xdat LXOR 'A' BYTE]
             **** ERROR   65
576E                428   a412 ARRAY [xdat LXOR 'AB' BYTE]
             **** ERROR   65
576E                429   a413 ARRAY [xdat LXOR K BYTE]
             **** ERROR   65
576E                430   a414 ARRAY [xdat LXOR KN BYTE]
             **** ERROR   65
576E                431   a415 ARRAY [xdat LXOR SIZEOF REC BYTE]
             **** ERROR   65
576E                432   a416 ARRAY [xdat LXOR xdat BYTE]
             **** ERROR   65
576E                433   a417 ARRAY [xdat LXOR other BYTE]
             **** ERROR   65
576E                434   a418 ARRAY [xdat LXOR 33 BYTE]
             **** ERROR   65
576E                435   a419 ARRAY [xdat LXOR 16 BYTE]
             **** ERROR   65
576E                436   a420 ARRAY [xdat LXOR 32 BYTE]
             **** ERROR   65
576E                437   a421 ARRAY [xdat LXOR dA BYTE]
             **** ERROR   65
576E                438   a422 ARRAY [xdat LXOR dB BYTE]
             **** ERROR   65
576E                439   a423 ARRAY [xdat LXOR dZ BYTE]
             **** ERROR   65
576E                440   a424 ARRAY [xdat LXOR SIZEOF dB BYTE]
             **** ERROR   65
576E                441   a425 ARRAY [other LXOR 0 BYTE]
             **** ERROR   65
576E                442   a426 ARRAY [other LXOR 1 BYTE]
             **** ERROR   65
576E                443   a427 ARRAY [other LXOR 5 BYTE]
             **** ERROR   65
576E                444   a428 ARRAY [other LXOR -5 BYTE]
             **** ERROR   65
576E                445   a429 ARRAY [other LXOR %7F BYTE]
             **** ERROR   65
576E                446   a430 ARRAY [other LXOR %FF BYTE]
             **** ERROR   65
576E                447   a431 ARRAY [other LXOR %7FFF BYTE]
             **** ERROR   65
576E                448   a432 ARRAY [other LXOR %FFFF BYTE]
             **** ERROR   65
576E                449   a433 ARRAY [other LXOR %8000 BYTE]
             **** ERROR   65
576E                450   a434 ARRAY [other LXOR %12345678 BYTE]
             **** ERROR   65
576E                451   a435 ARRAY [other LXOR %FFFFFFFF BYTE]
             **** ERROR   65
576E                452   a436 ARRAY [other LXOR 'A' BYTE]
             **** ERROR   65
576E                453   a437 ARRAY [other LXOR 'AB' BYTE]
             **** ERROR   65
576E                454   a438 ARRAY [other LXOR K BYTE]
             **** ERROR   65
576E                455   a439 ARRAY [other LXOR KN BYTE]
             **** ERROR   65
576E                456   a440 ARRAY [other LXOR SIZEOF REC BYTE]
             **** ERROR   65
576E                457   a441 ARRAY [other LXOR xdat BYTE]
             **** ERROR   65
576E                458   a442 ARRAY [other LXOR other BYTE]
             **** ERROR   65
576E                459   a443 ARRAY [other LXOR 33 BYTE]
             **** ERROR   65
576E                460   a444 ARRAY [other LXOR 16 BYTE]
             **** ERROR   65
576E                461   a445 ARRAY [other LXOR 32 BYTE]
             **** ERROR   65
576E                462   a446 ARRAY [other LXOR dA BYTE]
             **** ERROR   65
576E                463   a447 ARRAY [other LXOR dB BYTE]
             **** ERROR   65
576E                464   a448 ARRAY [other LXOR dZ BYTE]
             **** ERROR   65
576E                465   a449 ARRAY [other LXOR SIZEOF dB BYTE]
             **** ERROR   65
576E                466   a450 ARRAY [33 LXOR 0 BYTE]
578F                467   a451 ARRAY [33 LXOR 1 BYTE]
57AF                468   a452 ARRAY [33 LXOR 5 BYTE]
57D3                469   a453 ARRAY [33 LXOR -5 BYTE]
57AD                470   a454 ARRAY [33 LXOR %7F BYTE]
580B                471   a455 ARRAY [33 LXOR %FF BYTE]
58E9                472   a456 ARRAY [33 LXOR %7FFF BYTE]
D8C7                473   a457 ARRAY [33 LXOR %FFFF BYTE]
D8A5                474   a458 ARRAY [33 LXOR %8000 BYTE]
58C6                475   a459 ARRAY [33 LXOR %12345678 BYTE]
AF1F                476   a460 ARRAY [33 LXOR %FFFFFFFF BYTE]
AEFD                477   a461 ARRAY [33 LXOR 'A' BYTE]
AF5D                478   a462 ARRAY [33 LXOR 'AB' BYTE]
F0C0                479   a463 ARRAY [33 LXOR K BYTE]
F0E6                480   a464 ARRAY [33 LXOR KN BYTE]
F0C2                481   a465 ARRAY [33 LXOR SIZEOF REC BYTE]
F0EB                482   a466 ARRAY [33 LXOR xdat BYTE]
             **** ERROR   65
F0EB                483   a467 ARRAY [33 LXOR other BYTE]
             **** ERROR   65
F0EB                484   a468 ARRAY [33 LXOR 33 BYTE]
F0EB                485   a469 ARRAY [33 LXOR 16 BYTE]
F11C                486   a470 ARRAY [33 LXOR 32 BYTE]
F11D                487   a471 ARRAY [33 LXOR dA BYTE]
             **** ERROR   65
F11D                488   a472 ARRAY [33 LXOR dB BYTE]
             **** ERROR   65
F11D                489   a473 ARRAY [33 LXOR dZ BYTE]
             **** ERROR   65
F11D                490   a474 ARRAY [33 LXOR SIZEOF dB BYTE]
F144                491   a475 ARRAY [16 LXOR 0 BYTE]
F154                492   a476 ARRAY [16 LXOR 1 BYTE]
F165                493   a477 ARRAY [16 LXOR 5 BYTE]
F17A                494   a478 ARRAY [16 LXOR -5 BYTE]
F165                495   a479 ARRAY [16 LXOR %7F BYTE]
F1D4                496   a480 ARRAY [16 LXOR %FF BYTE]
F2C3                497   a481 ARRAY [16 LXOR %7FFF BYTE]
72B2                498   a482 ARRAY [16 LXOR %FFFF BYTE]
72A1                499   a483 ARRAY [16 LXOR %8000 BYTE]
F2B1                500   a484 ARRAY [16 LXOR %12345678 BYTE]
4919                501   a485 ARRAY [16 LXOR %FFFFFFFF BYTE]
4908                502   a486 ARRAY [16 LXOR 'A' BYTE]
4959                503   a487 ARRAY [16 LXOR 'AB' BYTE]
8AAB                504   a488 ARRAY [16 LXOR K BYTE]
8AC2                505   a489 ARRAY [16 LXOR KN BYTE]
8AAF                506   a490 ARRAY [16 LXOR SIZEOF REC BYTE]
8AC7                507   a491 ARRAY [16 LXOR xdat BYTE]
             **** ERROR   65
8AC7                508   a492 ARRAY [16 LXOR other BYTE]
             **** ERROR   65
8AC7                509   a493 ARRAY [16 LXOR 33 BYTE]
8AF8                510   a494 ARRAY [16 LXOR 16 BYTE]
8AF8                511   a495 ARRAY [16 LXOR 32 BYTE]
8B28                512   a496 ARRAY [16 LXOR dA BYTE]
             **** ERROR   65
8B28                513   a497 ARRAY [16 LXOR dB BYTE]
             **** ERROR   65
8B28                514   a498 ARRAY [16 LXOR dZ BYTE]
             **** ERROR   65
8B28                515   a499 ARRAY [16 LXOR SIZEOF dB BYTE]
8B3E                516   a500 ARRAY [32 LXOR 0 BYTE]
8B5E                517   a501 ARRAY [32 LXOR 1 BYTE]
8B7F                518   a502 ARRAY [32 LXOR 5 BYTE]
8BA4                519   a503 ARRAY [32 LXOR -5 BYTE]
8B7F                520   a504 ARRAY [32 LXOR %7F BYTE]
8BDE                521   a505 ARRAY [32 LXOR %FF BYTE]
8CBD                522   a506 ARRAY [32 LXOR %7FFF BYTE]
0C9C                523   a507 ARRAY [32 LXOR %FFFF BYTE]
0C7B                524   a508 ARRAY [32 LXOR %8000 BYTE]
8C9B                525   a509 ARRAY [32 LXOR %12345678 BYTE]
E2F3                526   a510 ARRAY [32 LXOR %FFFFFFFF BYTE]
E2D2                527   a511 ARRAY [32 LXOR 'A' BYTE]
E333                528   a512 ARRAY [32 LXOR 'AB' BYTE]
2495                529   a513 ARRAY [32 LXOR K BYTE]
24BC                530   a514 ARRAY [32 LXOR KN BYTE]
2499                531   a515 ARRAY [32 LXOR SIZEOF REC BYTE]
24C1                532   a516 ARRAY [32 LXOR xdat BYTE]
             **** ERROR   65
24C1                533   a517 ARRAY [32 LXOR other BYTE]
             **** ERROR   65
24C1                534   a518 ARRAY [32 LXOR 33 BYTE]
24C2                535   a519 ARRAY [32 LXOR 16 BYTE]
24F2                536   a520 ARRAY [32 LXOR 32 BYTE]
24F2                537   a521 ARRAY [32 LXOR dA BYTE]
             **** ERROR   65
24F2                538   a522 ARRAY [32 LXOR dB BYTE]
             **** ERROR   65
24F2                539   a523 ARRAY [32 LXOR dZ BYTE]
             **** ERROR   65
24F2                540   a524 ARRAY [32 LXOR SIZEOF dB BYTE]
2518                541   a525 ARRAY [dA LXOR 0 BYTE]
             **** ERROR   65
2518                542   a526 ARRAY [dA LXOR 1 BYTE]
             **** ERROR   65
2518                543   a527 ARRAY [dA LXOR 5 BYTE]
             **** ERROR   65
2518                544   a528 ARRAY [dA LXOR -5 BYTE]
             **** ERROR   65
2518                545   a529 ARRAY [dA LXOR %7F BYTE]
             **** ERROR   65
2518                546   a530 ARRAY [dA LXOR %FF BYTE]
             **** ERROR   65
2518                547   a531 ARRAY [dA LXOR %7FFF BYTE]
             **** ERROR   65
2518                548   a532 ARRAY [dA LXOR %FFFF BYTE]
             **** ERROR   65
2518                549   a533 ARRAY [dA LXOR %8000 BYTE]
             **** ERROR   65
2518                550   a534 ARRAY [dA LXOR %12345678 BYTE]
             **** ERROR   65
2518                551   a535 ARRAY [dA LXOR %FFFFFFFF BYTE]
             **** ERROR   65
2518                552   a536 ARRAY [dA LXOR 'A' BYTE]
             **** ERROR   65
2518                553   a537 ARRAY [dA LXOR 'AB' BYTE]
             **** ERROR   65
2518                554   a538 ARRAY [dA LXOR K BYTE]
             **** ERROR   65
2518                555   a539 ARRAY [dA LXOR KN BYTE]
             **** ERROR   65
2518                556   a540 ARRAY [dA LXOR SIZEOF REC BYTE]
             **** ERROR   65
2518                557   a541 ARRAY [dA LXOR xdat BYTE]
             **** ERROR   65
2518                558   a542 ARRAY [dA LXOR other BYTE]
             **** ERROR   65
2518                559   a543 ARRAY [dA LXOR 33 BYTE]
             **** ERROR   65
2518                560   a544 ARRAY [dA LXOR 16 BYTE]
             **** ERROR   65
2518                561   a545 ARRAY [dA LXOR 32 BYTE]
             **** ERROR   65
2518                562   a546 ARRAY [dA LXOR dA BYTE]
             **** ERROR   65
2518                563   a547 ARRAY [dA LXOR dB BYTE]
             **** ERROR   65
2518                564   a548 ARRAY [dA LXOR dZ BYTE]
             **** ERROR   65
2518                565   a549 ARRAY [dA LXOR SIZEOF dB BYTE]
             **** ERROR   65
2518                566   a550 ARRAY [dB LXOR 0 BYTE]
             **** ERROR   65
2518                567   a551 ARRAY [dB LXOR 1 BYTE]
             **** ERROR   65
2518                568   a552 ARRAY [dB LXOR 5 BYTE]
             **** ERROR   65
2518                569   a553 ARRAY [dB LXOR -5 BYTE]
             **** ERROR   65
2518                570   a554 ARRAY [dB LXOR %7F BYTE]
             **** ERROR   65
2518                571   a555 ARRAY [dB LXOR %FF BYTE]
             **** ERROR   65
2518                572   a556 ARRAY [dB LXOR %7FFF BYTE]
             **** ERROR   65
2518                573   a557 ARRAY [dB LXOR %FFFF BYTE]
             **** ERROR   65
2518                574   a558 ARRAY [dB LXOR %8000 BYTE]
             **** ERROR   65
2518                575   a559 ARRAY [dB LXOR %12345678 BYTE]
             **** ERROR   65
2518                576   a560 ARRAY [dB LXOR %FFFFFFFF BYTE]
             **** ERROR   65
2518                577   a561 ARRAY [dB LXOR 'A' BYTE]
             **** ERROR   65
2518                578   a562 ARRAY [dB LXOR 'AB' BYTE]
             **** ERROR   65
2518                579   a563 ARRAY [dB LXOR K BYTE]
             **** ERROR   65
2518                580   a564 ARRAY [dB LXOR KN BYTE]
             **** ERROR   65
2518                581   a565 ARRAY [dB LXOR SIZEOF REC BYTE]
             **** ERROR   65
2518                582   a566 ARRAY [dB LXOR xdat BYTE]
             **** ERROR   65
2518                583   a567 ARRAY [dB LXOR other BYTE]
             **** ERROR   65
2518                584   a568 ARRAY [dB LXOR 33 BYTE]
             **** ERROR   65
2518                585   a569 ARRAY [dB LXOR 16 BYTE]
             **** ERROR   65
2518                586   a570 ARRAY [dB LXOR 32 BYTE]
             **** ERROR   65
2518                587   a571 ARRAY [dB LXOR dA BYTE]
             **** ERROR   65
2518                588   a572 ARRAY [dB LXOR dB BYTE]
             **** ERROR   65
2518                589   a573 ARRAY [dB LXOR dZ BYTE]
             **** ERROR   65
2518                590   a574 ARRAY [dB LXOR SIZEOF dB BYTE]
             **** ERROR   65
2518                591   a575 ARRAY [dZ LXOR 0 BYTE]
             **** ERROR   65
2518                592   a576 ARRAY [dZ LXOR 1 BYTE]
             **** ERROR   65
2518                593   a577 ARRAY [dZ LXOR 5 BYTE]
             **** ERROR   65
2518                594   a578 ARRAY [dZ LXOR -5 BYTE]
             **** ERROR   65
2518                595   a579 ARRAY [dZ LXOR %7F BYTE]
             **** ERROR   65
2518                596   a580 ARRAY [dZ LXOR %FF BYTE]
             **** ERROR   65
2518                597   a581 ARRAY [dZ LXOR %7FFF BYTE]
             **** ERROR   65
2518                598   a582 ARRAY [dZ LXOR %FFFF BYTE]
             **** ERROR   65
2518                599   a583 ARRAY [dZ LXOR %8000 BYTE]
             **** ERROR   65
2518                600   a584 ARRAY [dZ LXOR %12345678 BYTE]
             **** ERROR   65
2518                601   a585 ARRAY [dZ LXOR %FFFFFFFF BYTE]
             **** ERROR   65
2518                602   a586 ARRAY [dZ LXOR 'A' BYTE]
             **** ERROR   65
2518                603   a587 ARRAY [dZ LXOR 'AB' BYTE]
             **** ERROR   65
2518                604   a588 ARRAY [dZ LXOR K BYTE]
             **** ERROR   65
2518                605   a589 ARRAY [dZ LXOR KN BYTE]
             **** ERROR   65
2518                606   a590 ARRAY [dZ LXOR SIZEOF REC BYTE]
             **** ERROR   65
2518                607   a591 ARRAY [dZ LXOR xdat BYTE]
             **** ERROR   65
2518                608   a592 ARRAY [dZ LXOR other BYTE]
             **** ERROR   65
2518                609   a593 ARRAY [dZ LXOR 33 BYTE]
             **** ERROR   65
2518                610   a594 ARRAY [dZ LXOR 16 BYTE]
             **** ERROR   65
2518                611   a595 ARRAY [dZ LXOR 32 BYTE]
             **** ERROR   65
2518                612   a596 ARRAY [dZ LXOR dA BYTE]
             **** ERROR   65
2518                613   a597 ARRAY [dZ LXOR dB BYTE]
             **** ERROR   65
2518                614   a598 ARRAY [dZ LXOR dZ BYTE]
             **** ERROR   65
2518                615   a599 ARRAY [dZ LXOR SIZEOF dB BYTE]
             **** ERROR   65
2518                616   a600 ARRAY [SIZEOF dB LXOR 0 BYTE]
251E                617   a601 ARRAY [SIZEOF dB LXOR 1 BYTE]
2525                618   a602 ARRAY [SIZEOF dB LXOR 5 BYTE]
2528                619   a603 ARRAY [SIZEOF dB LXOR -5 BYTE]
2525                620   a604 ARRAY [SIZEOF dB LXOR %7F BYTE]
259E                621   a605 ARRAY [SIZEOF dB LXOR %FF BYTE]
2697                622   a606 ARRAY [SIZEOF dB LXOR %7FFF BYTE]
A690                623   a607 ARRAY [SIZEOF dB LXOR %FFFF BYTE]
A689                624   a608 ARRAY [SIZEOF dB LXOR %8000 BYTE]
268F                625   a609 ARRAY [SIZEOF dB LXOR %12345678 BYTE]
7D0D                626   a610 ARRAY [SIZEOF dB LXOR %FFFFFFFF BYTE]
7D06                627   a611 ARRAY [SIZEOF dB LXOR 'A' BYTE]
7D4D                628   a612 ARRAY [SIZEOF dB LXOR 'AB' BYTE]
BE91                629   a613 ARRAY [SIZEOF dB LXOR K BYTE]
BE92                630   a614 ARRAY [SIZEOF dB LXOR KN BYTE]
BE8D                631   a615 ARRAY [SIZEOF dB LXOR SIZEOF REC BYTE]
BE9B                632   a616 ARRAY [SIZEOF dB LXOR xdat BYTE]
             **** ERROR   65
BE9B                633   a617 ARRAY [SIZEOF dB LXOR other BYTE]
             **** ERROR   65
BE9B                634   a618 ARRAY [SIZEOF dB LXOR 33 BYTE]
BEC2                635   a619 ARRAY [SIZEOF dB LXOR 16 BYTE]
BED8                636   a620 ARRAY [SIZEOF dB LXOR 32 BYTE]
BEFE                637   a621 ARRAY [SIZEOF dB LXOR dA BYTE]
             **** ERROR   65
BEFE                638   a622 ARRAY [SIZEOF dB LXOR dB BYTE]
             **** ERROR   65
BEFE                639   a623 ARRAY [SIZEOF dB LXOR dZ BYTE]
             **** ERROR   65
BEFE                640   a624 ARRAY [SIZEOF dB LXOR SIZEOF dB BYTE]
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
0068 2105  0000     670   ld r5,#SIZEOF a026
006C 2105  0004     671   ld r5,#SIZEOF a027
0070 2105  FFFA     672   ld r5,#SIZEOF a028
0074 2105  007E     673   ld r5,#SIZEOF a029
0078 2105  00FE     674   ld r5,#SIZEOF a030
007C 2105  7FFE     675   ld r5,#SIZEOF a031
0080 2105  FFFE     676   ld r5,#SIZEOF a032
0084 2105  8001     677   ld r5,#SIZEOF a033
0088 2105  5679     678   ld r5,#SIZEOF a034
008C 2105  FFFE     679   ld r5,#SIZEOF a035
0090 2105  0040     680   ld r5,#SIZEOF a036
0094 2105  4143     681   ld r5,#SIZEOF a037
0098 2105  0006     682   ld r5,#SIZEOF a038
009C 2105  FFFC     683   ld r5,#SIZEOF a039
00A0 2105  0009     684   ld r5,#SIZEOF a040
00A4 2105  0000     685   ld r5,#SIZEOF a041
00A8 2105  0000     686   ld r5,#SIZEOF a042
00AC 2105  0020     687   ld r5,#SIZEOF a043
00B0 2105  0011     688   ld r5,#SIZEOF a044
00B4 2105  0021     689   ld r5,#SIZEOF a045
00B8 2105  0000     690   ld r5,#SIZEOF a046
00BC 2105  0000     691   ld r5,#SIZEOF a047
00C0 2105  0000     692   ld r5,#SIZEOF a048
00C4 2105  0007     693   ld r5,#SIZEOF a049
00C8 2105  0005     694   ld r5,#SIZEOF a050
00CC 2105  0004     695   ld r5,#SIZEOF a051
00D0 2105  0000     696   ld r5,#SIZEOF a052
00D4 2105  FFFE     697   ld r5,#SIZEOF a053
00D8 2105  007A     698   ld r5,#SIZEOF a054
00DC 2105  00FA     699   ld r5,#SIZEOF a055
00E0 2105  7FFA     700   ld r5,#SIZEOF a056
00E4 2105  FFFA     701   ld r5,#SIZEOF a057
00E8 2105  8005     702   ld r5,#SIZEOF a058
00EC 2105  567D     703   ld r5,#SIZEOF a059
00F0 2105  FFFA     704   ld r5,#SIZEOF a060
00F4 2105  0044     705   ld r5,#SIZEOF a061
00F8 2105  4147     706   ld r5,#SIZEOF a062
00FC 2105  0002     707   ld r5,#SIZEOF a063
0100 2105  FFF8     708   ld r5,#SIZEOF a064
0104 2105  000D     709   ld r5,#SIZEOF a065
0108 2105  0000     710   ld r5,#SIZEOF a066
010C 2105  0000     711   ld r5,#SIZEOF a067
0110 2105  0024     712   ld r5,#SIZEOF a068
0114 2105  0015     713   ld r5,#SIZEOF a069
0118 2105  0025     714   ld r5,#SIZEOF a070
011C 2105  0000     715   ld r5,#SIZEOF a071
0120 2105  0000     716   ld r5,#SIZEOF a072
0124 2105  0000     717   ld r5,#SIZEOF a073
0128 2105  0003     718   ld r5,#SIZEOF a074
012C 2105  FFFB     719   ld r5,#SIZEOF a075
0130 2105  FFFA     720   ld r5,#SIZEOF a076
0134 2105  FFFE     721   ld r5,#SIZEOF a077
0138 2105  0000     722   ld r5,#SIZEOF a078
013C 2105  FF84     723   ld r5,#SIZEOF a079
0140 2105  FF04     724   ld r5,#SIZEOF a080
0144 2105  8004     725   ld r5,#SIZEOF a081
0148 2105  0004     726   ld r5,#SIZEOF a082
014C 2105  7FFB     727   ld r5,#SIZEOF a083
0150 2105  A983     728   ld r5,#SIZEOF a084
0154 2105  0004     729   ld r5,#SIZEOF a085
0158 2105  FFBA     730   ld r5,#SIZEOF a086
015C 2105  BEB9     731   ld r5,#SIZEOF a087
0160 2105  FFFC     732   ld r5,#SIZEOF a088
0164 2105  0006     733   ld r5,#SIZEOF a089
0168 2105  FFF3     734   ld r5,#SIZEOF a090
016C 2105  0000     735   ld r5,#SIZEOF a091
0170 2105  0000     736   ld r5,#SIZEOF a092
0174 2105  FFDA     737   ld r5,#SIZEOF a093
0178 2105  FFEB     738   ld r5,#SIZEOF a094
017C 2105  FFDB     739   ld r5,#SIZEOF a095
0180 2105  0000     740   ld r5,#SIZEOF a096
0184 2105  0000     741   ld r5,#SIZEOF a097
0188 2105  0000     742   ld r5,#SIZEOF a098
018C 2105  FFFD     743   ld r5,#SIZEOF a099
0190 2105  007F     744   ld r5,#SIZEOF a100
0194 2105  007E     745   ld r5,#SIZEOF a101
0198 2105  007A     746   ld r5,#SIZEOF a102
019C 2105  FF84     747   ld r5,#SIZEOF a103
01A0 2105  0000     748   ld r5,#SIZEOF a104
01A4 2105  0080     749   ld r5,#SIZEOF a105
01A8 2105  7F80     750   ld r5,#SIZEOF a106
01AC 2105  FF80     751   ld r5,#SIZEOF a107
01B0 2105  807F     752   ld r5,#SIZEOF a108
01B4 2105  5607     753   ld r5,#SIZEOF a109
01B8 2105  FF80     754   ld r5,#SIZEOF a110
01BC 2105  003E     755   ld r5,#SIZEOF a111
01C0 2105  413D     756   ld r5,#SIZEOF a112
01C4 2105  0078     757   ld r5,#SIZEOF a113
01C8 2105  FF82     758   ld r5,#SIZEOF a114
01CC 2105  0077     759   ld r5,#SIZEOF a115
01D0 2105  0000     760   ld r5,#SIZEOF a116
01D4 2105  0000     761   ld r5,#SIZEOF a117
01D8 2105  005E     762   ld r5,#SIZEOF a118
01DC 2105  006F     763   ld r5,#SIZEOF a119
01E0 2105  005F     764   ld r5,#SIZEOF a120
01E4 2105  0000     765   ld r5,#SIZEOF a121
01E8 2105  0000     766   ld r5,#SIZEOF a122
01EC 2105  0000     767   ld r5,#SIZEOF a123
01F0 2105  0079     768   ld r5,#SIZEOF a124
01F4 2105  00FF     769   ld r5,#SIZEOF a125
01F8 2105  00FE     770   ld r5,#SIZEOF a126
01FC 2105  00FA     771   ld r5,#SIZEOF a127
0200 2105  FF04     772   ld r5,#SIZEOF a128
0204 2105  0080     773   ld r5,#SIZEOF a129
0208 2105  0000     774   ld r5,#SIZEOF a130
020C 2105  7F00     775   ld r5,#SIZEOF a131
0210 2105  FF00     776   ld r5,#SIZEOF a132
0214 2105  80FF     777   ld r5,#SIZEOF a133
0218 2105  5687     778   ld r5,#SIZEOF a134
021C 2105  FF00     779   ld r5,#SIZEOF a135
0220 2105  00BE     780   ld r5,#SIZEOF a136
0224 2105  41BD     781   ld r5,#SIZEOF a137
0228 2105  00F8     782   ld r5,#SIZEOF a138
022C 2105  FF02     783   ld r5,#SIZEOF a139
0230 2105  00F7     784   ld r5,#SIZEOF a140
0234 2105  0000     785   ld r5,#SIZEOF a141
0238 2105  0000     786   ld r5,#SIZEOF a142
023C 2105  00DE     787   ld r5,#SIZEOF a143
0240 2105  00EF     788   ld r5,#SIZEOF a144
0244 2105  00DF     789   ld r5,#SIZEOF a145
0248 2105  0000     790   ld r5,#SIZEOF a146
024C 2105  0000     791   ld r5,#SIZEOF a147
0250 2105  0000     792   ld r5,#SIZEOF a148
0254 2105  00F9     793   ld r5,#SIZEOF a149
0258 2105  7FFF     794   ld r5,#SIZEOF a150
025C 2105  7FFE     795   ld r5,#SIZEOF a151
0260 2105  7FFA     796   ld r5,#SIZEOF a152
0264 2105  8004     797   ld r5,#SIZEOF a153
0268 2105  7F80     798   ld r5,#SIZEOF a154
026C 2105  7F00     799   ld r5,#SIZEOF a155
0270 2105  0000     800   ld r5,#SIZEOF a156
0274 2105  8000     801   ld r5,#SIZEOF a157
0278 2105  FFFF     802   ld r5,#SIZEOF a158
027C 2105  2987     803   ld r5,#SIZEOF a159
0280 2105  8000     804   ld r5,#SIZEOF a160
0284 2105  7FBE     805   ld r5,#SIZEOF a161
0288 2105  3EBD     806   ld r5,#SIZEOF a162
028C 2105  7FF8     807   ld r5,#SIZEOF a163
0290 2105  8002     808   ld r5,#SIZEOF a164
0294 2105  7FF7     809   ld r5,#SIZEOF a165
0298 2105  0000     810   ld r5,#SIZEOF a166
029C 2105  0000     811   ld r5,#SIZEOF a167
02A0 2105  7FDE     812   ld r5,#SIZEOF a168
02A4 2105  7FEF     813   ld r5,#SIZEOF a169
02A8 2105  7FDF     814   ld r5,#SIZEOF a170
02AC 2105  0000     815   ld r5,#SIZEOF a171
02B0 2105  0000     816   ld r5,#SIZEOF a172
02B4 2105  0000     817   ld r5,#SIZEOF a173
02B8 2105  7FF9     818   ld r5,#SIZEOF a174
02BC 2105  FFFF     819   ld r5,#SIZEOF a175
02C0 2105  FFFE     820   ld r5,#SIZEOF a176
02C4 2105  FFFA     821   ld r5,#SIZEOF a177
02C8 2105  0004     822   ld r5,#SIZEOF a178
02CC 2105  FF80     823   ld r5,#SIZEOF a179
02D0 2105  FF00     824   ld r5,#SIZEOF a180
02D4 2105  8000     825   ld r5,#SIZEOF a181
02D8 2105  0000     826   ld r5,#SIZEOF a182
02DC 2105  7FFF     827   ld r5,#SIZEOF a183
02E0 2105  A987     828   ld r5,#SIZEOF a184
02E4 2105  0000     829   ld r5,#SIZEOF a185
02E8 2105  FFBE     830   ld r5,#SIZEOF a186
02EC 2105  BEBD     831   ld r5,#SIZEOF a187
02F0 2105  FFF8     832   ld r5,#SIZEOF a188
02F4 2105  0002     833   ld r5,#SIZEOF a189
02F8 2105  FFF7     834   ld r5,#SIZEOF a190
02FC 2105  0000     835   ld r5,#SIZEOF a191
0300 2105  0000     836   ld r5,#SIZEOF a192
0304 2105  FFDE     837   ld r5,#SIZEOF a193
0308 2105  FFEF     838   ld r5,#SIZEOF a194
030C 2105  FFDF     839   ld r5,#SIZEOF a195
0310 2105  0000     840   ld r5,#SIZEOF a196
0314 2105  0000     841   ld r5,#SIZEOF a197
0318 2105  0000     842   ld r5,#SIZEOF a198
031C 2105  FFF9     843   ld r5,#SIZEOF a199
0320 2105  8000     844   ld r5,#SIZEOF a200
0324 2105  8001     845   ld r5,#SIZEOF a201
0328 2105  8005     846   ld r5,#SIZEOF a202
032C 2105  7FFB     847   ld r5,#SIZEOF a203
0330 2105  807F     848   ld r5,#SIZEOF a204
0334 2105  80FF     849   ld r5,#SIZEOF a205
0338 2105  FFFF     850   ld r5,#SIZEOF a206
033C 2105  7FFF     851   ld r5,#SIZEOF a207
0340 2105  0000     852   ld r5,#SIZEOF a208
0344 2105  D678     853   ld r5,#SIZEOF a209
0348 2105  7FFF     854   ld r5,#SIZEOF a210
034C 2105  8041     855   ld r5,#SIZEOF a211
0350 2105  C142     856   ld r5,#SIZEOF a212
0354 2105  8007     857   ld r5,#SIZEOF a213
0358 2105  7FFD     858   ld r5,#SIZEOF a214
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
0390 2105  A983     872   ld r5,#SIZEOF a228
0394 2105  5607     873   ld r5,#SIZEOF a229
0398 2105  5687     874   ld r5,#SIZEOF a230
039C 2105  2987     875   ld r5,#SIZEOF a231
03A0 2105  A987     876   ld r5,#SIZEOF a232
03A4 2105  D678     877   ld r5,#SIZEOF a233
03A8 2105  0000     878   ld r5,#SIZEOF a234
03AC 2105  A987     879   ld r5,#SIZEOF a235
03B0 2105  5639     880   ld r5,#SIZEOF a236
03B4 2105  173A     881   ld r5,#SIZEOF a237
03B8 2105  567F     882   ld r5,#SIZEOF a238
03BC 2105  A985     883   ld r5,#SIZEOF a239
03C0 2105  5670     884   ld r5,#SIZEOF a240
03C4 2105  0000     885   ld r5,#SIZEOF a241
03C8 2105  0000     886   ld r5,#SIZEOF a242
03CC 2105  5659     887   ld r5,#SIZEOF a243
03D0 2105  5668     888   ld r5,#SIZEOF a244
03D4 2105  5658     889   ld r5,#SIZEOF a245
03D8 2105  0000     890   ld r5,#SIZEOF a246
03DC 2105  0000     891   ld r5,#SIZEOF a247
03E0 2105  0000     892   ld r5,#SIZEOF a248
03E4 2105  567E     893   ld r5,#SIZEOF a249
03E8 2105  FFFF     894   ld r5,#SIZEOF a250
03EC 2105  FFFE     895   ld r5,#SIZEOF a251
03F0 2105  FFFA     896   ld r5,#SIZEOF a252
03F4 2105  0004     897   ld r5,#SIZEOF a253
03F8 2105  FF80     898   ld r5,#SIZEOF a254
03FC 2105  FF00     899   ld r5,#SIZEOF a255
0400 2105  8000     900   ld r5,#SIZEOF a256
0404 2105  0000     901   ld r5,#SIZEOF a257
0408 2105  7FFF     902   ld r5,#SIZEOF a258
040C 2105  A987     903   ld r5,#SIZEOF a259
0410 2105  0000     904   ld r5,#SIZEOF a260
0414 2105  FFBE     905   ld r5,#SIZEOF a261
0418 2105  BEBD     906   ld r5,#SIZEOF a262
041C 2105  FFF8     907   ld r5,#SIZEOF a263
0420 2105  0002     908   ld r5,#SIZEOF a264
0424 2105  FFF7     909   ld r5,#SIZEOF a265
0428 2105  0000     910   ld r5,#SIZEOF a266
042C 2105  0000     911   ld r5,#SIZEOF a267
0430 2105  FFDE     912   ld r5,#SIZEOF a268
0434 2105  FFEF     913   ld r5,#SIZEOF a269
0438 2105  FFDF     914   ld r5,#SIZEOF a270
043C 2105  0000     915   ld r5,#SIZEOF a271
0440 2105  0000     916   ld r5,#SIZEOF a272
0444 2105  0000     917   ld r5,#SIZEOF a273
0448 2105  FFF9     918   ld r5,#SIZEOF a274
044C 2105  0041     919   ld r5,#SIZEOF a275
0450 2105  0040     920   ld r5,#SIZEOF a276
0454 2105  0044     921   ld r5,#SIZEOF a277
0458 2105  FFBA     922   ld r5,#SIZEOF a278
045C 2105  003E     923   ld r5,#SIZEOF a279
0460 2105  00BE     924   ld r5,#SIZEOF a280
0464 2105  7FBE     925   ld r5,#SIZEOF a281
0468 2105  FFBE     926   ld r5,#SIZEOF a282
046C 2105  8041     927   ld r5,#SIZEOF a283
0470 2105  5639     928   ld r5,#SIZEOF a284
0474 2105  FFBE     929   ld r5,#SIZEOF a285
0478 2105  0000     930   ld r5,#SIZEOF a286
047C 2105  4103     931   ld r5,#SIZEOF a287
0480 2105  0046     932   ld r5,#SIZEOF a288
0484 2105  FFBC     933   ld r5,#SIZEOF a289
0488 2105  0049     934   ld r5,#SIZEOF a290
048C 2105  0000     935   ld r5,#SIZEOF a291
0490 2105  0000     936   ld r5,#SIZEOF a292
0494 2105  0060     937   ld r5,#SIZEOF a293
0498 2105  0051     938   ld r5,#SIZEOF a294
049C 2105  0061     939   ld r5,#SIZEOF a295
04A0 2105  0000     940   ld r5,#SIZEOF a296
04A4 2105  0000     941   ld r5,#SIZEOF a297
04A8 2105  0000     942   ld r5,#SIZEOF a298
04AC 2105  0047     943   ld r5,#SIZEOF a299
04B0 2105  4142     944   ld r5,#SIZEOF a300
04B4 2105  4143     945   ld r5,#SIZEOF a301
04B8 2105  4147     946   ld r5,#SIZEOF a302
04BC 2105  BEB9     947   ld r5,#SIZEOF a303
04C0 2105  413D     948   ld r5,#SIZEOF a304
04C4 2105  41BD     949   ld r5,#SIZEOF a305
04C8 2105  3EBD     950   ld r5,#SIZEOF a306
04CC 2105  BEBD     951   ld r5,#SIZEOF a307
04D0 2105  C142     952   ld r5,#SIZEOF a308
04D4 2105  173A     953   ld r5,#SIZEOF a309
04D8 2105  BEBD     954   ld r5,#SIZEOF a310
04DC 2105  4103     955   ld r5,#SIZEOF a311
04E0 2105  0000     956   ld r5,#SIZEOF a312
04E4 2105  4145     957   ld r5,#SIZEOF a313
04E8 2105  BEBF     958   ld r5,#SIZEOF a314
04EC 2105  414A     959   ld r5,#SIZEOF a315
04F0 2105  0000     960   ld r5,#SIZEOF a316
04F4 2105  0000     961   ld r5,#SIZEOF a317
04F8 2105  4163     962   ld r5,#SIZEOF a318
04FC 2105  4152     963   ld r5,#SIZEOF a319
0500 2105  4162     964   ld r5,#SIZEOF a320
0504 2105  0000     965   ld r5,#SIZEOF a321
0508 2105  0000     966   ld r5,#SIZEOF a322
050C 2105  0000     967   ld r5,#SIZEOF a323
0510 2105  4144     968   ld r5,#SIZEOF a324
0514 2105  0007     969   ld r5,#SIZEOF a325
0518 2105  0006     970   ld r5,#SIZEOF a326
051C 2105  0002     971   ld r5,#SIZEOF a327
0520 2105  FFFC     972   ld r5,#SIZEOF a328
0524 2105  0078     973   ld r5,#SIZEOF a329
0528 2105  00F8     974   ld r5,#SIZEOF a330
052C 2105  7FF8     975   ld r5,#SIZEOF a331
0530 2105  FFF8     976   ld r5,#SIZEOF a332
0534 2105  8007     977   ld r5,#SIZEOF a333
0538 2105  567F     978   ld r5,#SIZEOF a334
053C 2105  FFF8     979   ld r5,#SIZEOF a335
0540 2105  0046     980   ld r5,#SIZEOF a336
0544 2105  4145     981   ld r5,#SIZEOF a337
0548 2105  0000     982   ld r5,#SIZEOF a338
054C 2105  FFFA     983   ld r5,#SIZEOF a339
0550 2105  000F     984   ld r5,#SIZEOF a340
0554 2105  0000     985   ld r5,#SIZEOF a341
0558 2105  0000     986   ld r5,#SIZEOF a342
055C 2105  0026     987   ld r5,#SIZEOF a343
0560 2105  0017     988   ld r5,#SIZEOF a344
0564 2105  0027     989   ld r5,#SIZEOF a345
0568 2105  0000     990   ld r5,#SIZEOF a346
056C 2105  0000     991   ld r5,#SIZEOF a347
0570 2105  0000     992   ld r5,#SIZEOF a348
0574 2105  0001     993   ld r5,#SIZEOF a349
0578 2105  FFFD     994   ld r5,#SIZEOF a350
057C 2105  FFFC     995   ld r5,#SIZEOF a351
0580 2105  FFF8     996   ld r5,#SIZEOF a352
0584 2105  0006     997   ld r5,#SIZEOF a353
0588 2105  FF82     998   ld r5,#SIZEOF a354
058C 2105  FF02     999   ld r5,#SIZEOF a355
0590 2105  8002    1000   ld r5,#SIZEOF a356
0594 2105  0002    1001   ld r5,#SIZEOF a357
0598 2105  7FFD    1002   ld r5,#SIZEOF a358
059C 2105  A985    1003   ld r5,#SIZEOF a359
05A0 2105  0002    1004   ld r5,#SIZEOF a360
05A4 2105  FFBC    1005   ld r5,#SIZEOF a361
05A8 2105  BEBF    1006   ld r5,#SIZEOF a362
05AC 2105  FFFA    1007   ld r5,#SIZEOF a363
05B0 2105  0000    1008   ld r5,#SIZEOF a364
05B4 2105  FFF5    1009   ld r5,#SIZEOF a365
05B8 2105  0000    1010   ld r5,#SIZEOF a366
05BC 2105  0000    1011   ld r5,#SIZEOF a367
05C0 2105  FFDC    1012   ld r5,#SIZEOF a368
05C4 2105  FFED    1013   ld r5,#SIZEOF a369
05C8 2105  FFDD    1014   ld r5,#SIZEOF a370
05CC 2105  0000    1015   ld r5,#SIZEOF a371
05D0 2105  0000    1016   ld r5,#SIZEOF a372
05D4 2105  0000    1017   ld r5,#SIZEOF a373
05D8 2105  FFFB    1018   ld r5,#SIZEOF a374
05DC 2105  0008    1019   ld r5,#SIZEOF a375
05E0 2105  0009    1020   ld r5,#SIZEOF a376
05E4 2105  000D    1021   ld r5,#SIZEOF a377
05E8 2105  FFF3    1022   ld r5,#SIZEOF a378
05EC 2105  0077    1023   ld r5,#SIZEOF a379
05F0 2105  00F7    1024   ld r5,#SIZEOF a380
05F4 2105  7FF7    1025   ld r5,#SIZEOF a381
05F8 2105  FFF7    1026   ld r5,#SIZEOF a382
05FC 2105  8008    1027   ld r5,#SIZEOF a383
0600 2105  5670    1028   ld r5,#SIZEOF a384
0604 2105  FFF7    1029   ld r5,#SIZEOF a385
0608 2105  0049    1030   ld r5,#SIZEOF a386
060C 2105  414A    1031   ld r5,#SIZEOF a387
0610 2105  000F    1032   ld r5,#SIZEOF a388
0614 2105  FFF5    1033   ld r5,#SIZEOF a389
0618 2105  0000    1034   ld r5,#SIZEOF a390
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
070C 2105  0020    1095   ld r5,#SIZEOF a451
0710 2105  0024    1096   ld r5,#SIZEOF a452
0714 2105  FFDA    1097   ld r5,#SIZEOF a453
0718 2105  005E    1098   ld r5,#SIZEOF a454
071C 2105  00DE    1099   ld r5,#SIZEOF a455
0720 2105  7FDE    1100   ld r5,#SIZEOF a456
0724 2105  FFDE    1101   ld r5,#SIZEOF a457
0728 2105  8021    1102   ld r5,#SIZEOF a458
072C 2105  5659    1103   ld r5,#SIZEOF a459
0730 2105  FFDE    1104   ld r5,#SIZEOF a460
0734 2105  0060    1105   ld r5,#SIZEOF a461
0738 2105  4163    1106   ld r5,#SIZEOF a462
073C 2105  0026    1107   ld r5,#SIZEOF a463
0740 2105  FFDC    1108   ld r5,#SIZEOF a464
0744 2105  0029    1109   ld r5,#SIZEOF a465
0748 2105  0000    1110   ld r5,#SIZEOF a466
074C 2105  0000    1111   ld r5,#SIZEOF a467
0750 2105  0000    1112   ld r5,#SIZEOF a468
0754 2105  0031    1113   ld r5,#SIZEOF a469
0758 2105  0001    1114   ld r5,#SIZEOF a470
075C 2105  0000    1115   ld r5,#SIZEOF a471
0760 2105  0000    1116   ld r5,#SIZEOF a472
0764 2105  0000    1117   ld r5,#SIZEOF a473
0768 2105  0027    1118   ld r5,#SIZEOF a474
076C 2105  0010    1119   ld r5,#SIZEOF a475
0770 2105  0011    1120   ld r5,#SIZEOF a476
0774 2105  0015    1121   ld r5,#SIZEOF a477
0778 2105  FFEB    1122   ld r5,#SIZEOF a478
077C 2105  006F    1123   ld r5,#SIZEOF a479
0780 2105  00EF    1124   ld r5,#SIZEOF a480
0784 2105  7FEF    1125   ld r5,#SIZEOF a481
0788 2105  FFEF    1126   ld r5,#SIZEOF a482
078C 2105  8010    1127   ld r5,#SIZEOF a483
0790 2105  5668    1128   ld r5,#SIZEOF a484
0794 2105  FFEF    1129   ld r5,#SIZEOF a485
0798 2105  0051    1130   ld r5,#SIZEOF a486
079C 2105  4152    1131   ld r5,#SIZEOF a487
07A0 2105  0017    1132   ld r5,#SIZEOF a488
07A4 2105  FFED    1133   ld r5,#SIZEOF a489
07A8 2105  0018    1134   ld r5,#SIZEOF a490
07AC 2105  0000    1135   ld r5,#SIZEOF a491
07B0 2105  0000    1136   ld r5,#SIZEOF a492
07B4 2105  0031    1137   ld r5,#SIZEOF a493
07B8 2105  0000    1138   ld r5,#SIZEOF a494
07BC 2105  0030    1139   ld r5,#SIZEOF a495
07C0 2105  0000    1140   ld r5,#SIZEOF a496
07C4 2105  0000    1141   ld r5,#SIZEOF a497
07C8 2105  0000    1142   ld r5,#SIZEOF a498
07CC 2105  0016    1143   ld r5,#SIZEOF a499
07D0 2105  0020    1144   ld r5,#SIZEOF a500
07D4 2105  0021    1145   ld r5,#SIZEOF a501
07D8 2105  0025    1146   ld r5,#SIZEOF a502
07DC 2105  FFDB    1147   ld r5,#SIZEOF a503
07E0 2105  005F    1148   ld r5,#SIZEOF a504
07E4 2105  00DF    1149   ld r5,#SIZEOF a505
07E8 2105  7FDF    1150   ld r5,#SIZEOF a506
07EC 2105  FFDF    1151   ld r5,#SIZEOF a507
07F0 2105  8020    1152   ld r5,#SIZEOF a508
07F4 2105  5658    1153   ld r5,#SIZEOF a509
07F8 2105  FFDF    1154   ld r5,#SIZEOF a510
07FC 2105  0061    1155   ld r5,#SIZEOF a511
0800 2105  4162    1156   ld r5,#SIZEOF a512
0804 2105  0027    1157   ld r5,#SIZEOF a513
0808 2105  FFDD    1158   ld r5,#SIZEOF a514
080C 2105  0028    1159   ld r5,#SIZEOF a515
0810 2105  0000    1160   ld r5,#SIZEOF a516
0814 2105  0000    1161   ld r5,#SIZEOF a517
0818 2105  0001    1162   ld r5,#SIZEOF a518
081C 2105  0030    1163   ld r5,#SIZEOF a519
0820 2105  0000    1164   ld r5,#SIZEOF a520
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
0968 2105  0003    1246   ld r5,#SIZEOF a602
096C 2105  FFFD    1247   ld r5,#SIZEOF a603
0970 2105  0079    1248   ld r5,#SIZEOF a604
0974 2105  00F9    1249   ld r5,#SIZEOF a605
0978 2105  7FF9    1250   ld r5,#SIZEOF a606
097C 2105  FFF9    1251   ld r5,#SIZEOF a607
0980 2105  8006    1252   ld r5,#SIZEOF a608
0984 2105  567E    1253   ld r5,#SIZEOF a609
0988 2105  FFF9    1254   ld r5,#SIZEOF a610
098C 2105  0047    1255   ld r5,#SIZEOF a611
0990 2105  4144    1256   ld r5,#SIZEOF a612
0994 2105  0001    1257   ld r5,#SIZEOF a613
0998 2105  FFFB    1258   ld r5,#SIZEOF a614
099C 2105  000E    1259   ld r5,#SIZEOF a615
09A0 2105  0000    1260   ld r5,#SIZEOF a616
09A4 2105  0000    1261   ld r5,#SIZEOF a617
09A8 2105  0027    1262   ld r5,#SIZEOF a618
09AC 2105  0016    1263   ld r5,#SIZEOF a619
09B0 2105  0026    1264   ld r5,#SIZEOF a620
09B4 2105  0000    1265   ld r5,#SIZEOF a621
09B8 2105  0000    1266   ld r5,#SIZEOF a622
09BC 2105  0000    1267   ld r5,#SIZEOF a623
09C0 2105  0000    1268   ld r5,#SIZEOF a624
                   1269 fwd:
09C4 9E08          1270   ret
09C6               1271 END tproc
                   1272 GLOBAL
BEFE               1273   dZ WORD
                   1274 END t

 225 errors
Assembly complete
