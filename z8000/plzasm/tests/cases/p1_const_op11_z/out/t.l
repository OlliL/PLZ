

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
                     12   c000 := 0 <> 0
                     13   c001 := 0 <> 1
                     14   c002 := 0 <> 5
                     15   c003 := 0 <> -5
                     16   c004 := 0 <> %7F
                     17   c005 := 0 <> %FF
                     18   c006 := 0 <> %7FFF
                     19   c007 := 0 <> %FFFF
                     20   c008 := 0 <> %8000
                     21   c009 := 0 <> %12345678
                     22   c010 := 0 <> %FFFFFFFF
                     23   c011 := 0 <> 'A'
                     24   c012 := 0 <> 'AB'
                     25   c013 := 0 <> K
                     26   c014 := 0 <> KN
                     27   c015 := 0 <> SIZEOF REC
                     28   c016 := 0 <> xdat
             **** ERROR  112
                     29   c017 := 0 <> other
             **** ERROR  112
                     30   c018 := 0 <> 33
                     31   c019 := 0 <> 16
                     32   c020 := 0 <> 32
                     33   c021 := 0 <> dA
             **** ERROR  112
                     34   c022 := 0 <> dB
             **** ERROR  112
                     35   c023 := 0 <> dZ
             **** ERROR  112
                     36   c024 := 0 <> SIZEOF dB
             **** ERROR  101
                     37   c025 := 1 <> 0
                     38   c026 := 1 <> 1
                     39   c027 := 1 <> 5
                     40   c028 := 1 <> -5
                     41   c029 := 1 <> %7F
                     42   c030 := 1 <> %FF
                     43   c031 := 1 <> %7FFF
                     44   c032 := 1 <> %FFFF
                     45   c033 := 1 <> %8000
                     46   c034 := 1 <> %12345678
                     47   c035 := 1 <> %FFFFFFFF
                     48   c036 := 1 <> 'A'
                     49   c037 := 1 <> 'AB'
                     50   c038 := 1 <> K
                     51   c039 := 1 <> KN
                     52   c040 := 1 <> SIZEOF REC
                     53   c041 := 1 <> xdat
             **** ERROR  112
                     54   c042 := 1 <> other
             **** ERROR  112
                     55   c043 := 1 <> 33
                     56   c044 := 1 <> 16
                     57   c045 := 1 <> 32
                     58   c046 := 1 <> dA
             **** ERROR  112
                     59   c047 := 1 <> dB
             **** ERROR  112
                     60   c048 := 1 <> dZ
             **** ERROR  112
                     61   c049 := 1 <> SIZEOF dB
             **** ERROR  101
                     62   c050 := 5 <> 0
                     63   c051 := 5 <> 1
                     64   c052 := 5 <> 5
                     65   c053 := 5 <> -5
                     66   c054 := 5 <> %7F
                     67   c055 := 5 <> %FF
                     68   c056 := 5 <> %7FFF
                     69   c057 := 5 <> %FFFF
                     70   c058 := 5 <> %8000
                     71   c059 := 5 <> %12345678
                     72   c060 := 5 <> %FFFFFFFF
                     73   c061 := 5 <> 'A'
                     74   c062 := 5 <> 'AB'
                     75   c063 := 5 <> K
                     76   c064 := 5 <> KN
                     77   c065 := 5 <> SIZEOF REC
                     78   c066 := 5 <> xdat
             **** ERROR  112
                     79   c067 := 5 <> other
             **** ERROR  112
                     80   c068 := 5 <> 33
                     81   c069 := 5 <> 16
                     82   c070 := 5 <> 32
                     83   c071 := 5 <> dA
             **** ERROR  112
                     84   c072 := 5 <> dB
             **** ERROR  112
                     85   c073 := 5 <> dZ
             **** ERROR  112
                     86   c074 := 5 <> SIZEOF dB
             **** ERROR  101
                     87   c075 := -5 <> 0
                     88   c076 := -5 <> 1
                     89   c077 := -5 <> 5
                     90   c078 := -5 <> -5
                     91   c079 := -5 <> %7F
                     92   c080 := -5 <> %FF
                     93   c081 := -5 <> %7FFF
                     94   c082 := -5 <> %FFFF
                     95   c083 := -5 <> %8000
                     96   c084 := -5 <> %12345678
                     97   c085 := -5 <> %FFFFFFFF
                     98   c086 := -5 <> 'A'
                     99   c087 := -5 <> 'AB'
                    100   c088 := -5 <> K
                    101   c089 := -5 <> KN
                    102   c090 := -5 <> SIZEOF REC
                    103   c091 := -5 <> xdat
             **** ERROR  112
                    104   c092 := -5 <> other
             **** ERROR  112
                    105   c093 := -5 <> 33
                    106   c094 := -5 <> 16
                    107   c095 := -5 <> 32
                    108   c096 := -5 <> dA
             **** ERROR  112
                    109   c097 := -5 <> dB
             **** ERROR  112
                    110   c098 := -5 <> dZ
             **** ERROR  112
                    111   c099 := -5 <> SIZEOF dB
             **** ERROR  101
                    112   c100 := %7F <> 0
                    113   c101 := %7F <> 1
                    114   c102 := %7F <> 5
                    115   c103 := %7F <> -5
                    116   c104 := %7F <> %7F
                    117   c105 := %7F <> %FF
                    118   c106 := %7F <> %7FFF
                    119   c107 := %7F <> %FFFF
                    120   c108 := %7F <> %8000
                    121   c109 := %7F <> %12345678
                    122   c110 := %7F <> %FFFFFFFF
                    123   c111 := %7F <> 'A'
                    124   c112 := %7F <> 'AB'
                    125   c113 := %7F <> K
                    126   c114 := %7F <> KN
                    127   c115 := %7F <> SIZEOF REC
                    128   c116 := %7F <> xdat
             **** ERROR  112
                    129   c117 := %7F <> other
             **** ERROR  112
                    130   c118 := %7F <> 33
                    131   c119 := %7F <> 16
                    132   c120 := %7F <> 32
                    133   c121 := %7F <> dA
             **** ERROR  112
                    134   c122 := %7F <> dB
             **** ERROR  112
                    135   c123 := %7F <> dZ
             **** ERROR  112
                    136   c124 := %7F <> SIZEOF dB
             **** ERROR  101
                    137   c125 := %FF <> 0
                    138   c126 := %FF <> 1
                    139   c127 := %FF <> 5
                    140   c128 := %FF <> -5
                    141   c129 := %FF <> %7F
                    142   c130 := %FF <> %FF
                    143   c131 := %FF <> %7FFF
                    144   c132 := %FF <> %FFFF
                    145   c133 := %FF <> %8000
                    146   c134 := %FF <> %12345678
                    147   c135 := %FF <> %FFFFFFFF
                    148   c136 := %FF <> 'A'
                    149   c137 := %FF <> 'AB'
                    150   c138 := %FF <> K
                    151   c139 := %FF <> KN
                    152   c140 := %FF <> SIZEOF REC
                    153   c141 := %FF <> xdat
             **** ERROR  112
                    154   c142 := %FF <> other
             **** ERROR  112
                    155   c143 := %FF <> 33
                    156   c144 := %FF <> 16
                    157   c145 := %FF <> 32
                    158   c146 := %FF <> dA
             **** ERROR  112
                    159   c147 := %FF <> dB
             **** ERROR  112
                    160   c148 := %FF <> dZ
             **** ERROR  112
                    161   c149 := %FF <> SIZEOF dB
             **** ERROR  101
                    162   c150 := %7FFF <> 0
                    163   c151 := %7FFF <> 1
                    164   c152 := %7FFF <> 5
                    165   c153 := %7FFF <> -5
                    166   c154 := %7FFF <> %7F
                    167   c155 := %7FFF <> %FF
                    168   c156 := %7FFF <> %7FFF
                    169   c157 := %7FFF <> %FFFF
                    170   c158 := %7FFF <> %8000
                    171   c159 := %7FFF <> %12345678
                    172   c160 := %7FFF <> %FFFFFFFF
                    173   c161 := %7FFF <> 'A'
                    174   c162 := %7FFF <> 'AB'
                    175   c163 := %7FFF <> K
                    176   c164 := %7FFF <> KN
                    177   c165 := %7FFF <> SIZEOF REC
                    178   c166 := %7FFF <> xdat
             **** ERROR  112
                    179   c167 := %7FFF <> other
             **** ERROR  112
                    180   c168 := %7FFF <> 33
                    181   c169 := %7FFF <> 16
                    182   c170 := %7FFF <> 32
                    183   c171 := %7FFF <> dA
             **** ERROR  112
                    184   c172 := %7FFF <> dB
             **** ERROR  112
                    185   c173 := %7FFF <> dZ
             **** ERROR  112
                    186   c174 := %7FFF <> SIZEOF dB
             **** ERROR  101
                    187   c175 := %FFFF <> 0
                    188   c176 := %FFFF <> 1
                    189   c177 := %FFFF <> 5
                    190   c178 := %FFFF <> -5
                    191   c179 := %FFFF <> %7F
                    192   c180 := %FFFF <> %FF
                    193   c181 := %FFFF <> %7FFF
                    194   c182 := %FFFF <> %FFFF
                    195   c183 := %FFFF <> %8000
                    196   c184 := %FFFF <> %12345678
                    197   c185 := %FFFF <> %FFFFFFFF
                    198   c186 := %FFFF <> 'A'
                    199   c187 := %FFFF <> 'AB'
                    200   c188 := %FFFF <> K
                    201   c189 := %FFFF <> KN
                    202   c190 := %FFFF <> SIZEOF REC
                    203   c191 := %FFFF <> xdat
             **** ERROR  112
                    204   c192 := %FFFF <> other
             **** ERROR  112
                    205   c193 := %FFFF <> 33
                    206   c194 := %FFFF <> 16
                    207   c195 := %FFFF <> 32
                    208   c196 := %FFFF <> dA
             **** ERROR  112
                    209   c197 := %FFFF <> dB
             **** ERROR  112
                    210   c198 := %FFFF <> dZ
             **** ERROR  112
                    211   c199 := %FFFF <> SIZEOF dB
             **** ERROR  101
                    212   c200 := %8000 <> 0
                    213   c201 := %8000 <> 1
                    214   c202 := %8000 <> 5
                    215   c203 := %8000 <> -5
                    216   c204 := %8000 <> %7F
                    217   c205 := %8000 <> %FF
                    218   c206 := %8000 <> %7FFF
                    219   c207 := %8000 <> %FFFF
                    220   c208 := %8000 <> %8000
                    221   c209 := %8000 <> %12345678
                    222   c210 := %8000 <> %FFFFFFFF
                    223   c211 := %8000 <> 'A'
                    224   c212 := %8000 <> 'AB'
                    225   c213 := %8000 <> K
                    226   c214 := %8000 <> KN
                    227   c215 := %8000 <> SIZEOF REC
                    228   c216 := %8000 <> xdat
             **** ERROR  112
                    229   c217 := %8000 <> other
             **** ERROR  112
                    230   c218 := %8000 <> 33
                    231   c219 := %8000 <> 16
                    232   c220 := %8000 <> 32
                    233   c221 := %8000 <> dA
             **** ERROR  112
                    234   c222 := %8000 <> dB
             **** ERROR  112
                    235   c223 := %8000 <> dZ
             **** ERROR  112
                    236   c224 := %8000 <> SIZEOF dB
             **** ERROR  101
                    237   c225 := %12345678 <> 0
                    238   c226 := %12345678 <> 1
                    239   c227 := %12345678 <> 5
                    240   c228 := %12345678 <> -5
                    241   c229 := %12345678 <> %7F
                    242   c230 := %12345678 <> %FF
                    243   c231 := %12345678 <> %7FFF
                    244   c232 := %12345678 <> %FFFF
                    245   c233 := %12345678 <> %8000
                    246   c234 := %12345678 <> %12345678
                    247   c235 := %12345678 <> %FFFFFFFF
                    248   c236 := %12345678 <> 'A'
                    249   c237 := %12345678 <> 'AB'
                    250   c238 := %12345678 <> K
                    251   c239 := %12345678 <> KN
                    252   c240 := %12345678 <> SIZEOF REC
                    253   c241 := %12345678 <> xdat
             **** ERROR  112
                    254   c242 := %12345678 <> other
             **** ERROR  112
                    255   c243 := %12345678 <> 33
                    256   c244 := %12345678 <> 16
                    257   c245 := %12345678 <> 32
                    258   c246 := %12345678 <> dA
             **** ERROR  112
                    259   c247 := %12345678 <> dB
             **** ERROR  112
                    260   c248 := %12345678 <> dZ
             **** ERROR  112
                    261   c249 := %12345678 <> SIZEOF dB
             **** ERROR  101
                    262   c250 := %FFFFFFFF <> 0
                    263   c251 := %FFFFFFFF <> 1
                    264   c252 := %FFFFFFFF <> 5
                    265   c253 := %FFFFFFFF <> -5
                    266   c254 := %FFFFFFFF <> %7F
                    267   c255 := %FFFFFFFF <> %FF
                    268   c256 := %FFFFFFFF <> %7FFF
                    269   c257 := %FFFFFFFF <> %FFFF
                    270   c258 := %FFFFFFFF <> %8000
                    271   c259 := %FFFFFFFF <> %12345678
                    272   c260 := %FFFFFFFF <> %FFFFFFFF
                    273   c261 := %FFFFFFFF <> 'A'
                    274   c262 := %FFFFFFFF <> 'AB'
                    275   c263 := %FFFFFFFF <> K
                    276   c264 := %FFFFFFFF <> KN
                    277   c265 := %FFFFFFFF <> SIZEOF REC
                    278   c266 := %FFFFFFFF <> xdat
             **** ERROR  112
                    279   c267 := %FFFFFFFF <> other
             **** ERROR  112
                    280   c268 := %FFFFFFFF <> 33
                    281   c269 := %FFFFFFFF <> 16
                    282   c270 := %FFFFFFFF <> 32
                    283   c271 := %FFFFFFFF <> dA
             **** ERROR  112
                    284   c272 := %FFFFFFFF <> dB
             **** ERROR  112
                    285   c273 := %FFFFFFFF <> dZ
             **** ERROR  112
                    286   c274 := %FFFFFFFF <> SIZEOF dB
             **** ERROR  101
                    287   c275 := 'A' <> 0
                    288   c276 := 'A' <> 1
                    289   c277 := 'A' <> 5
                    290   c278 := 'A' <> -5
                    291   c279 := 'A' <> %7F
                    292   c280 := 'A' <> %FF
                    293   c281 := 'A' <> %7FFF
                    294   c282 := 'A' <> %FFFF
                    295   c283 := 'A' <> %8000
                    296   c284 := 'A' <> %12345678
                    297   c285 := 'A' <> %FFFFFFFF
                    298   c286 := 'A' <> 'A'
                    299   c287 := 'A' <> 'AB'
                    300   c288 := 'A' <> K
                    301   c289 := 'A' <> KN
                    302   c290 := 'A' <> SIZEOF REC
                    303   c291 := 'A' <> xdat
             **** ERROR  112
                    304   c292 := 'A' <> other
             **** ERROR  112
                    305   c293 := 'A' <> 33
                    306   c294 := 'A' <> 16
                    307   c295 := 'A' <> 32
                    308   c296 := 'A' <> dA
             **** ERROR  112
                    309   c297 := 'A' <> dB
             **** ERROR  112
                    310   c298 := 'A' <> dZ
             **** ERROR  112
                    311   c299 := 'A' <> SIZEOF dB
             **** ERROR  101
                    312   c300 := 'AB' <> 0
                    313   c301 := 'AB' <> 1
                    314   c302 := 'AB' <> 5
                    315   c303 := 'AB' <> -5
                    316   c304 := 'AB' <> %7F
                    317   c305 := 'AB' <> %FF
                    318   c306 := 'AB' <> %7FFF
                    319   c307 := 'AB' <> %FFFF
                    320   c308 := 'AB' <> %8000
                    321   c309 := 'AB' <> %12345678
                    322   c310 := 'AB' <> %FFFFFFFF
                    323   c311 := 'AB' <> 'A'
                    324   c312 := 'AB' <> 'AB'
                    325   c313 := 'AB' <> K
                    326   c314 := 'AB' <> KN
                    327   c315 := 'AB' <> SIZEOF REC
                    328   c316 := 'AB' <> xdat
             **** ERROR  112
                    329   c317 := 'AB' <> other
             **** ERROR  112
                    330   c318 := 'AB' <> 33
                    331   c319 := 'AB' <> 16
                    332   c320 := 'AB' <> 32
                    333   c321 := 'AB' <> dA
             **** ERROR  112
                    334   c322 := 'AB' <> dB
             **** ERROR  112
                    335   c323 := 'AB' <> dZ
             **** ERROR  112
                    336   c324 := 'AB' <> SIZEOF dB
             **** ERROR  101
                    337   c325 := K <> 0
                    338   c326 := K <> 1
                    339   c327 := K <> 5
                    340   c328 := K <> -5
                    341   c329 := K <> %7F
                    342   c330 := K <> %FF
                    343   c331 := K <> %7FFF
                    344   c332 := K <> %FFFF
                    345   c333 := K <> %8000
                    346   c334 := K <> %12345678
                    347   c335 := K <> %FFFFFFFF
                    348   c336 := K <> 'A'
                    349   c337 := K <> 'AB'
                    350   c338 := K <> K
                    351   c339 := K <> KN
                    352   c340 := K <> SIZEOF REC
                    353   c341 := K <> xdat
             **** ERROR  112
                    354   c342 := K <> other
             **** ERROR  112
                    355   c343 := K <> 33
                    356   c344 := K <> 16
                    357   c345 := K <> 32
                    358   c346 := K <> dA
             **** ERROR  112
                    359   c347 := K <> dB
             **** ERROR  112
                    360   c348 := K <> dZ
             **** ERROR  112
                    361   c349 := K <> SIZEOF dB
             **** ERROR  101
                    362   c350 := KN <> 0
                    363   c351 := KN <> 1
                    364   c352 := KN <> 5
                    365   c353 := KN <> -5
                    366   c354 := KN <> %7F
                    367   c355 := KN <> %FF
                    368   c356 := KN <> %7FFF
                    369   c357 := KN <> %FFFF
                    370   c358 := KN <> %8000
                    371   c359 := KN <> %12345678
                    372   c360 := KN <> %FFFFFFFF
                    373   c361 := KN <> 'A'
                    374   c362 := KN <> 'AB'
                    375   c363 := KN <> K
                    376   c364 := KN <> KN
                    377   c365 := KN <> SIZEOF REC
                    378   c366 := KN <> xdat
             **** ERROR  112
                    379   c367 := KN <> other
             **** ERROR  112
                    380   c368 := KN <> 33
                    381   c369 := KN <> 16
                    382   c370 := KN <> 32
                    383   c371 := KN <> dA
             **** ERROR  112
                    384   c372 := KN <> dB
             **** ERROR  112
                    385   c373 := KN <> dZ
             **** ERROR  112
                    386   c374 := KN <> SIZEOF dB
             **** ERROR  101
                    387   c375 := SIZEOF REC <> 0
                    388   c376 := SIZEOF REC <> 1
                    389   c377 := SIZEOF REC <> 5
                    390   c378 := SIZEOF REC <> -5
                    391   c379 := SIZEOF REC <> %7F
                    392   c380 := SIZEOF REC <> %FF
                    393   c381 := SIZEOF REC <> %7FFF
                    394   c382 := SIZEOF REC <> %FFFF
                    395   c383 := SIZEOF REC <> %8000
                    396   c384 := SIZEOF REC <> %12345678
                    397   c385 := SIZEOF REC <> %FFFFFFFF
                    398   c386 := SIZEOF REC <> 'A'
                    399   c387 := SIZEOF REC <> 'AB'
                    400   c388 := SIZEOF REC <> K
                    401   c389 := SIZEOF REC <> KN
                    402   c390 := SIZEOF REC <> SIZEOF REC
                    403   c391 := SIZEOF REC <> xdat
             **** ERROR  112
                    404   c392 := SIZEOF REC <> other
             **** ERROR  112
                    405   c393 := SIZEOF REC <> 33
                    406   c394 := SIZEOF REC <> 16
                    407   c395 := SIZEOF REC <> 32
                    408   c396 := SIZEOF REC <> dA
             **** ERROR  112
                    409   c397 := SIZEOF REC <> dB
             **** ERROR  112
                    410   c398 := SIZEOF REC <> dZ
             **** ERROR  112
                    411   c399 := SIZEOF REC <> SIZEOF dB
             **** ERROR  101
                    412   c400 := xdat <> 0
             **** ERROR  112
                    413   c401 := xdat <> 1
             **** ERROR  112
                    414   c402 := xdat <> 5
             **** ERROR  112
                    415   c403 := xdat <> -5
             **** ERROR  112
                    416   c404 := xdat <> %7F
             **** ERROR  112
                    417   c405 := xdat <> %FF
             **** ERROR  112
                    418   c406 := xdat <> %7FFF
             **** ERROR  112
                    419   c407 := xdat <> %FFFF
             **** ERROR  112
                    420   c408 := xdat <> %8000
             **** ERROR  112
                    421   c409 := xdat <> %12345678
             **** ERROR  112
                    422   c410 := xdat <> %FFFFFFFF
             **** ERROR  112
                    423   c411 := xdat <> 'A'
             **** ERROR  112
                    424   c412 := xdat <> 'AB'
             **** ERROR  112
                    425   c413 := xdat <> K
             **** ERROR  112
                    426   c414 := xdat <> KN
             **** ERROR  112
                    427   c415 := xdat <> SIZEOF REC
             **** ERROR  112
                    428   c416 := xdat <> xdat
                    429   c417 := xdat <> other
             **** ERROR  112
                    430   c418 := xdat <> 33
             **** ERROR  112
                    431   c419 := xdat <> 16
             **** ERROR  112
                    432   c420 := xdat <> 32
             **** ERROR  112
                    433   c421 := xdat <> dA
             **** ERROR  112
                    434   c422 := xdat <> dB
             **** ERROR  112
                    435   c423 := xdat <> dZ
             **** ERROR  112
                    436   c424 := xdat <> SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    437   c425 := other <> 0
             **** ERROR  112
                    438   c426 := other <> 1
             **** ERROR  112
                    439   c427 := other <> 5
             **** ERROR  112
                    440   c428 := other <> -5
             **** ERROR  112
                    441   c429 := other <> %7F
             **** ERROR  112
                    442   c430 := other <> %FF
             **** ERROR  112
                    443   c431 := other <> %7FFF
             **** ERROR  112
                    444   c432 := other <> %FFFF
             **** ERROR  112
                    445   c433 := other <> %8000
             **** ERROR  112
                    446   c434 := other <> %12345678
             **** ERROR  112
                    447   c435 := other <> %FFFFFFFF
             **** ERROR  112
                    448   c436 := other <> 'A'
             **** ERROR  112
                    449   c437 := other <> 'AB'
             **** ERROR  112
                    450   c438 := other <> K
             **** ERROR  112
                    451   c439 := other <> KN
             **** ERROR  112
                    452   c440 := other <> SIZEOF REC
             **** ERROR  112
                    453   c441 := other <> xdat
             **** ERROR  112
                    454   c442 := other <> other
                    455   c443 := other <> 33
             **** ERROR  112
                    456   c444 := other <> 16
             **** ERROR  112
                    457   c445 := other <> 32
             **** ERROR  112
                    458   c446 := other <> dA
             **** ERROR  112
                    459   c447 := other <> dB
             **** ERROR  112
                    460   c448 := other <> dZ
             **** ERROR  112
                    461   c449 := other <> SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    462   c450 := 33 <> 0
                    463   c451 := 33 <> 1
                    464   c452 := 33 <> 5
                    465   c453 := 33 <> -5
                    466   c454 := 33 <> %7F
                    467   c455 := 33 <> %FF
                    468   c456 := 33 <> %7FFF
                    469   c457 := 33 <> %FFFF
                    470   c458 := 33 <> %8000
                    471   c459 := 33 <> %12345678
                    472   c460 := 33 <> %FFFFFFFF
                    473   c461 := 33 <> 'A'
                    474   c462 := 33 <> 'AB'
                    475   c463 := 33 <> K
                    476   c464 := 33 <> KN
                    477   c465 := 33 <> SIZEOF REC
                    478   c466 := 33 <> xdat
             **** ERROR  112
                    479   c467 := 33 <> other
             **** ERROR  112
                    480   c468 := 33 <> 33
                    481   c469 := 33 <> 16
                    482   c470 := 33 <> 32
                    483   c471 := 33 <> dA
             **** ERROR  112
                    484   c472 := 33 <> dB
             **** ERROR  112
                    485   c473 := 33 <> dZ
             **** ERROR  112
                    486   c474 := 33 <> SIZEOF dB
             **** ERROR  101
                    487   c475 := 16 <> 0
                    488   c476 := 16 <> 1
                    489   c477 := 16 <> 5
                    490   c478 := 16 <> -5
                    491   c479 := 16 <> %7F
                    492   c480 := 16 <> %FF
                    493   c481 := 16 <> %7FFF
                    494   c482 := 16 <> %FFFF
                    495   c483 := 16 <> %8000
                    496   c484 := 16 <> %12345678
                    497   c485 := 16 <> %FFFFFFFF
                    498   c486 := 16 <> 'A'
                    499   c487 := 16 <> 'AB'
                    500   c488 := 16 <> K
                    501   c489 := 16 <> KN
                    502   c490 := 16 <> SIZEOF REC
                    503   c491 := 16 <> xdat
             **** ERROR  112
                    504   c492 := 16 <> other
             **** ERROR  112
                    505   c493 := 16 <> 33
                    506   c494 := 16 <> 16
                    507   c495 := 16 <> 32
                    508   c496 := 16 <> dA
             **** ERROR  112
                    509   c497 := 16 <> dB
             **** ERROR  112
                    510   c498 := 16 <> dZ
             **** ERROR  112
                    511   c499 := 16 <> SIZEOF dB
             **** ERROR  101
                    512   c500 := 32 <> 0
                    513   c501 := 32 <> 1
                    514   c502 := 32 <> 5
                    515   c503 := 32 <> -5
                    516   c504 := 32 <> %7F
                    517   c505 := 32 <> %FF
                    518   c506 := 32 <> %7FFF
                    519   c507 := 32 <> %FFFF
                    520   c508 := 32 <> %8000
                    521   c509 := 32 <> %12345678
                    522   c510 := 32 <> %FFFFFFFF
                    523   c511 := 32 <> 'A'
                    524   c512 := 32 <> 'AB'
                    525   c513 := 32 <> K
                    526   c514 := 32 <> KN
                    527   c515 := 32 <> SIZEOF REC
                    528   c516 := 32 <> xdat
             **** ERROR  112
                    529   c517 := 32 <> other
             **** ERROR  112
                    530   c518 := 32 <> 33
                    531   c519 := 32 <> 16
                    532   c520 := 32 <> 32
                    533   c521 := 32 <> dA
             **** ERROR  112
                    534   c522 := 32 <> dB
             **** ERROR  112
                    535   c523 := 32 <> dZ
             **** ERROR  112
                    536   c524 := 32 <> SIZEOF dB
             **** ERROR  101
                    537   c525 := dA <> 0
             **** ERROR  112
                    538   c526 := dA <> 1
             **** ERROR  112
                    539   c527 := dA <> 5
             **** ERROR  112
                    540   c528 := dA <> -5
             **** ERROR  112
                    541   c529 := dA <> %7F
             **** ERROR  112
                    542   c530 := dA <> %FF
             **** ERROR  112
                    543   c531 := dA <> %7FFF
             **** ERROR  112
                    544   c532 := dA <> %FFFF
             **** ERROR  112
                    545   c533 := dA <> %8000
             **** ERROR  112
                    546   c534 := dA <> %12345678
             **** ERROR  112
                    547   c535 := dA <> %FFFFFFFF
             **** ERROR  112
                    548   c536 := dA <> 'A'
             **** ERROR  112
                    549   c537 := dA <> 'AB'
             **** ERROR  112
                    550   c538 := dA <> K
             **** ERROR  112
                    551   c539 := dA <> KN
             **** ERROR  112
                    552   c540 := dA <> SIZEOF REC
             **** ERROR  112
                    553   c541 := dA <> xdat
             **** ERROR  112
                    554   c542 := dA <> other
             **** ERROR  112
                    555   c543 := dA <> 33
             **** ERROR  112
                    556   c544 := dA <> 16
             **** ERROR  112
                    557   c545 := dA <> 32
             **** ERROR  112
                    558   c546 := dA <> dA
             **** ERROR  112
                    559   c547 := dA <> dB
             **** ERROR  112
                    560   c548 := dA <> dZ
             **** ERROR  112
                    561   c549 := dA <> SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    562   c550 := dB <> 0
             **** ERROR  112
                    563   c551 := dB <> 1
             **** ERROR  112
                    564   c552 := dB <> 5
             **** ERROR  112
                    565   c553 := dB <> -5
             **** ERROR  112
                    566   c554 := dB <> %7F
             **** ERROR  112
                    567   c555 := dB <> %FF
             **** ERROR  112
                    568   c556 := dB <> %7FFF
             **** ERROR  112
                    569   c557 := dB <> %FFFF
             **** ERROR  112
                    570   c558 := dB <> %8000
             **** ERROR  112
                    571   c559 := dB <> %12345678
             **** ERROR  112
                    572   c560 := dB <> %FFFFFFFF
             **** ERROR  112
                    573   c561 := dB <> 'A'
             **** ERROR  112
                    574   c562 := dB <> 'AB'
             **** ERROR  112
                    575   c563 := dB <> K
             **** ERROR  112
                    576   c564 := dB <> KN
             **** ERROR  112
                    577   c565 := dB <> SIZEOF REC
             **** ERROR  112
                    578   c566 := dB <> xdat
             **** ERROR  112
                    579   c567 := dB <> other
             **** ERROR  112
                    580   c568 := dB <> 33
             **** ERROR  112
                    581   c569 := dB <> 16
             **** ERROR  112
                    582   c570 := dB <> 32
             **** ERROR  112
                    583   c571 := dB <> dA
             **** ERROR  112
                    584   c572 := dB <> dB
             **** ERROR  112
                    585   c573 := dB <> dZ
             **** ERROR  112
                    586   c574 := dB <> SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    587   c575 := dZ <> 0
             **** ERROR  112
                    588   c576 := dZ <> 1
             **** ERROR  112
                    589   c577 := dZ <> 5
             **** ERROR  112
                    590   c578 := dZ <> -5
             **** ERROR  112
                    591   c579 := dZ <> %7F
             **** ERROR  112
                    592   c580 := dZ <> %FF
             **** ERROR  112
                    593   c581 := dZ <> %7FFF
             **** ERROR  112
                    594   c582 := dZ <> %FFFF
             **** ERROR  112
                    595   c583 := dZ <> %8000
             **** ERROR  112
                    596   c584 := dZ <> %12345678
             **** ERROR  112
                    597   c585 := dZ <> %FFFFFFFF
             **** ERROR  112
                    598   c586 := dZ <> 'A'
             **** ERROR  112
                    599   c587 := dZ <> 'AB'
             **** ERROR  112
                    600   c588 := dZ <> K
             **** ERROR  112
                    601   c589 := dZ <> KN
             **** ERROR  112
                    602   c590 := dZ <> SIZEOF REC
             **** ERROR  112
                    603   c591 := dZ <> xdat
             **** ERROR  112
                    604   c592 := dZ <> other
             **** ERROR  112
                    605   c593 := dZ <> 33
             **** ERROR  112
                    606   c594 := dZ <> 16
             **** ERROR  112
                    607   c595 := dZ <> 32
             **** ERROR  112
                    608   c596 := dZ <> dA
             **** ERROR  112
                    609   c597 := dZ <> dB
             **** ERROR  112
                    610   c598 := dZ <> dZ
             **** ERROR  112
                    611   c599 := dZ <> SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    612   c600 := SIZEOF dB <> 0
             **** ERROR  101
                    613   c601 := SIZEOF dB <> 1
             **** ERROR  101
                    614   c602 := SIZEOF dB <> 5
             **** ERROR  101
                    615   c603 := SIZEOF dB <> -5
             **** ERROR  101
                    616   c604 := SIZEOF dB <> %7F
             **** ERROR  101
                    617   c605 := SIZEOF dB <> %FF
             **** ERROR  101
                    618   c606 := SIZEOF dB <> %7FFF
             **** ERROR  101
                    619   c607 := SIZEOF dB <> %FFFF
             **** ERROR  101
                    620   c608 := SIZEOF dB <> %8000
             **** ERROR  101
                    621   c609 := SIZEOF dB <> %12345678
             **** ERROR  101
                    622   c610 := SIZEOF dB <> %FFFFFFFF
             **** ERROR  101
                    623   c611 := SIZEOF dB <> 'A'
             **** ERROR  101
                    624   c612 := SIZEOF dB <> 'AB'
             **** ERROR  101
                    625   c613 := SIZEOF dB <> K
             **** ERROR  101
                    626   c614 := SIZEOF dB <> KN
             **** ERROR  101
                    627   c615 := SIZEOF dB <> SIZEOF REC
             **** ERROR  101
                    628   c616 := SIZEOF dB <> xdat
             **** ERROR  101
             **** ERROR  112
                    629   c617 := SIZEOF dB <> other
             **** ERROR  101
             **** ERROR  112
                    630   c618 := SIZEOF dB <> 33
             **** ERROR  101
                    631   c619 := SIZEOF dB <> 16
             **** ERROR  101
                    632   c620 := SIZEOF dB <> 32
             **** ERROR  101
                    633   c621 := SIZEOF dB <> dA
             **** ERROR  101
             **** ERROR  112
                    634   c622 := SIZEOF dB <> dB
             **** ERROR  101
             **** ERROR  112
                    635   c623 := SIZEOF dB <> dZ
             **** ERROR  101
             **** ERROR  112
                    636   c624 := SIZEOF dB <> SIZEOF dB
             **** ERROR  101
                    637 GLOBAL
0002                638   dA WORD
0004                639   dB ARRAY [3 WORD]
                    640 GLOBAL
0000                641 tproc PROCEDURE
                    642 ENTRY
                    643 back:
0000 1404  0000     644   ldl rr4,#c000
0004 0000  
0006 1404  00FF     645   ldl rr4,#c001
000A 00FF  
000C 1404  00FF     646   ldl rr4,#c002
0010 00FF  
0012 1404  00FF     647   ldl rr4,#c003
0016 00FF  
0018 1404  00FF     648   ldl rr4,#c004
001C 00FF  
001E 1404  00FF     649   ldl rr4,#c005
0022 00FF  
0024 1404  00FF     650   ldl rr4,#c006
0028 00FF  
002A 1404  00FF     651   ldl rr4,#c007
002E 00FF  
0030 1404  00FF     652   ldl rr4,#c008
0034 00FF  
0036 1404  00FF     653   ldl rr4,#c009
003A 00FF  
003C 1404  00FF     654   ldl rr4,#c010
0040 00FF  
0042 1404  00FF     655   ldl rr4,#c011
0046 00FF  
0048 1404  00FF     656   ldl rr4,#c012
004C 00FF  
004E 1404  00FF     657   ldl rr4,#c013
0052 00FF  
0054 1404  00FF     658   ldl rr4,#c014
0058 00FF  
005A 1404  00FF     659   ldl rr4,#c015
005E 00FF  
0060 1404  0000     660   ldl rr4,#c016
0064 0000  
0066 1404  0000     661   ldl rr4,#c017
006A 0000  
006C 1404  00FF     662   ldl rr4,#c018
0070 00FF  
0072 1404  00FF     663   ldl rr4,#c019
0076 00FF  
0078 1404  00FF     664   ldl rr4,#c020
007C 00FF  
007E 1404  0000     665   ldl rr4,#c021
0082 0000  
0084 1404  0000     666   ldl rr4,#c022
0088 0000  
008A 1404  0000     667   ldl rr4,#c023
008E 0000  
0090 1404  0000     668   ldl rr4,#c024
0094 0000  
0096 1404  00FF     669   ldl rr4,#c025
009A 00FF  
009C 1404  0000     670   ldl rr4,#c026
00A0 0000  
00A2 1404  00FF     671   ldl rr4,#c027
00A6 00FF  
00A8 1404  00FF     672   ldl rr4,#c028
00AC 00FF  
00AE 1404  00FF     673   ldl rr4,#c029
00B2 00FF  
00B4 1404  00FF     674   ldl rr4,#c030
00B8 00FF  
00BA 1404  00FF     675   ldl rr4,#c031
00BE 00FF  
00C0 1404  00FF     676   ldl rr4,#c032
00C4 00FF  
00C6 1404  00FF     677   ldl rr4,#c033
00CA 00FF  
00CC 1404  00FF     678   ldl rr4,#c034
00D0 00FF  
00D2 1404  00FF     679   ldl rr4,#c035
00D6 00FF  
00D8 1404  00FF     680   ldl rr4,#c036
00DC 00FF  
00DE 1404  00FF     681   ldl rr4,#c037
00E2 00FF  
00E4 1404  00FF     682   ldl rr4,#c038
00E8 00FF  
00EA 1404  00FF     683   ldl rr4,#c039
00EE 00FF  
00F0 1404  00FF     684   ldl rr4,#c040
00F4 00FF  
00F6 1404  0000     685   ldl rr4,#c041
00FA 0000  
00FC 1404  0000     686   ldl rr4,#c042
0100 0000  
0102 1404  00FF     687   ldl rr4,#c043
0106 00FF  
0108 1404  00FF     688   ldl rr4,#c044
010C 00FF  
010E 1404  00FF     689   ldl rr4,#c045
0112 00FF  
0114 1404  0000     690   ldl rr4,#c046
0118 0000  
011A 1404  0000     691   ldl rr4,#c047
011E 0000  
0120 1404  0000     692   ldl rr4,#c048
0124 0000  
0126 1404  00FF     693   ldl rr4,#c049
012A 00FF  
012C 1404  00FF     694   ldl rr4,#c050
0130 00FF  
0132 1404  00FF     695   ldl rr4,#c051
0136 00FF  
0138 1404  0000     696   ldl rr4,#c052
013C 0000  
013E 1404  00FF     697   ldl rr4,#c053
0142 00FF  
0144 1404  00FF     698   ldl rr4,#c054
0148 00FF  
014A 1404  00FF     699   ldl rr4,#c055
014E 00FF  
0150 1404  00FF     700   ldl rr4,#c056
0154 00FF  
0156 1404  00FF     701   ldl rr4,#c057
015A 00FF  
015C 1404  00FF     702   ldl rr4,#c058
0160 00FF  
0162 1404  00FF     703   ldl rr4,#c059
0166 00FF  
0168 1404  00FF     704   ldl rr4,#c060
016C 00FF  
016E 1404  00FF     705   ldl rr4,#c061
0172 00FF  
0174 1404  00FF     706   ldl rr4,#c062
0178 00FF  
017A 1404  00FF     707   ldl rr4,#c063
017E 00FF  
0180 1404  00FF     708   ldl rr4,#c064
0184 00FF  
0186 1404  00FF     709   ldl rr4,#c065
018A 00FF  
018C 1404  0000     710   ldl rr4,#c066
0190 0000  
0192 1404  0000     711   ldl rr4,#c067
0196 0000  
0198 1404  00FF     712   ldl rr4,#c068
019C 00FF  
019E 1404  00FF     713   ldl rr4,#c069
01A2 00FF  
01A4 1404  00FF     714   ldl rr4,#c070
01A8 00FF  
01AA 1404  0000     715   ldl rr4,#c071
01AE 0000  
01B0 1404  0000     716   ldl rr4,#c072
01B4 0000  
01B6 1404  0000     717   ldl rr4,#c073
01BA 0000  
01BC 1404  00FF     718   ldl rr4,#c074
01C0 00FF  
01C2 1404  00FF     719   ldl rr4,#c075
01C6 00FF  
01C8 1404  00FF     720   ldl rr4,#c076
01CC 00FF  
01CE 1404  00FF     721   ldl rr4,#c077
01D2 00FF  
01D4 1404  0000     722   ldl rr4,#c078
01D8 0000  
01DA 1404  00FF     723   ldl rr4,#c079
01DE 00FF  
01E0 1404  00FF     724   ldl rr4,#c080
01E4 00FF  
01E6 1404  00FF     725   ldl rr4,#c081
01EA 00FF  
01EC 1404  00FF     726   ldl rr4,#c082
01F0 00FF  
01F2 1404  00FF     727   ldl rr4,#c083
01F6 00FF  
01F8 1404  00FF     728   ldl rr4,#c084
01FC 00FF  
01FE 1404  00FF     729   ldl rr4,#c085
0202 00FF  
0204 1404  00FF     730   ldl rr4,#c086
0208 00FF  
020A 1404  00FF     731   ldl rr4,#c087
020E 00FF  
0210 1404  00FF     732   ldl rr4,#c088
0214 00FF  
0216 1404  00FF     733   ldl rr4,#c089
021A 00FF  
021C 1404  00FF     734   ldl rr4,#c090
0220 00FF  
0222 1404  0000     735   ldl rr4,#c091
0226 0000  
0228 1404  0000     736   ldl rr4,#c092
022C 0000  
022E 1404  00FF     737   ldl rr4,#c093
0232 00FF  
0234 1404  00FF     738   ldl rr4,#c094
0238 00FF  
023A 1404  00FF     739   ldl rr4,#c095
023E 00FF  
0240 1404  0000     740   ldl rr4,#c096
0244 0000  
0246 1404  0000     741   ldl rr4,#c097
024A 0000  
024C 1404  0000     742   ldl rr4,#c098
0250 0000  
0252 1404  00FF     743   ldl rr4,#c099
0256 00FF  
0258 1404  00FF     744   ldl rr4,#c100
025C 00FF  
025E 1404  00FF     745   ldl rr4,#c101
0262 00FF  
0264 1404  00FF     746   ldl rr4,#c102
0268 00FF  
026A 1404  00FF     747   ldl rr4,#c103
026E 00FF  
0270 1404  0000     748   ldl rr4,#c104
0274 0000  
0276 1404  00FF     749   ldl rr4,#c105
027A 00FF  
027C 1404  00FF     750   ldl rr4,#c106
0280 00FF  
0282 1404  00FF     751   ldl rr4,#c107
0286 00FF  
0288 1404  00FF     752   ldl rr4,#c108
028C 00FF  
028E 1404  00FF     753   ldl rr4,#c109
0292 00FF  
0294 1404  00FF     754   ldl rr4,#c110
0298 00FF  
029A 1404  00FF     755   ldl rr4,#c111
029E 00FF  
02A0 1404  00FF     756   ldl rr4,#c112
02A4 00FF  
02A6 1404  00FF     757   ldl rr4,#c113
02AA 00FF  
02AC 1404  00FF     758   ldl rr4,#c114
02B0 00FF  
02B2 1404  00FF     759   ldl rr4,#c115
02B6 00FF  
02B8 1404  0000     760   ldl rr4,#c116
02BC 0000  
02BE 1404  0000     761   ldl rr4,#c117
02C2 0000  
02C4 1404  00FF     762   ldl rr4,#c118
02C8 00FF  
02CA 1404  00FF     763   ldl rr4,#c119
02CE 00FF  
02D0 1404  00FF     764   ldl rr4,#c120
02D4 00FF  
02D6 1404  0000     765   ldl rr4,#c121
02DA 0000  
02DC 1404  0000     766   ldl rr4,#c122
02E0 0000  
02E2 1404  0000     767   ldl rr4,#c123
02E6 0000  
02E8 1404  00FF     768   ldl rr4,#c124
02EC 00FF  
02EE 1404  00FF     769   ldl rr4,#c125
02F2 00FF  
02F4 1404  00FF     770   ldl rr4,#c126
02F8 00FF  
02FA 1404  00FF     771   ldl rr4,#c127
02FE 00FF  
0300 1404  00FF     772   ldl rr4,#c128
0304 00FF  
0306 1404  00FF     773   ldl rr4,#c129
030A 00FF  
030C 1404  0000     774   ldl rr4,#c130
0310 0000  
0312 1404  00FF     775   ldl rr4,#c131
0316 00FF  
0318 1404  00FF     776   ldl rr4,#c132
031C 00FF  
031E 1404  00FF     777   ldl rr4,#c133
0322 00FF  
0324 1404  00FF     778   ldl rr4,#c134
0328 00FF  
032A 1404  00FF     779   ldl rr4,#c135
032E 00FF  
0330 1404  00FF     780   ldl rr4,#c136
0334 00FF  
0336 1404  00FF     781   ldl rr4,#c137
033A 00FF  
033C 1404  00FF     782   ldl rr4,#c138
0340 00FF  
0342 1404  00FF     783   ldl rr4,#c139
0346 00FF  
0348 1404  00FF     784   ldl rr4,#c140
034C 00FF  
034E 1404  0000     785   ldl rr4,#c141
0352 0000  
0354 1404  0000     786   ldl rr4,#c142
0358 0000  
035A 1404  00FF     787   ldl rr4,#c143
035E 00FF  
0360 1404  00FF     788   ldl rr4,#c144
0364 00FF  
0366 1404  00FF     789   ldl rr4,#c145
036A 00FF  
036C 1404  0000     790   ldl rr4,#c146
0370 0000  
0372 1404  0000     791   ldl rr4,#c147
0376 0000  
0378 1404  0000     792   ldl rr4,#c148
037C 0000  
037E 1404  00FF     793   ldl rr4,#c149
0382 00FF  
0384 1404  00FF     794   ldl rr4,#c150
0388 00FF  
038A 1404  00FF     795   ldl rr4,#c151
038E 00FF  
0390 1404  00FF     796   ldl rr4,#c152
0394 00FF  
0396 1404  00FF     797   ldl rr4,#c153
039A 00FF  
039C 1404  00FF     798   ldl rr4,#c154
03A0 00FF  
03A2 1404  00FF     799   ldl rr4,#c155
03A6 00FF  
03A8 1404  0000     800   ldl rr4,#c156
03AC 0000  
03AE 1404  00FF     801   ldl rr4,#c157
03B2 00FF  
03B4 1404  00FF     802   ldl rr4,#c158
03B8 00FF  
03BA 1404  00FF     803   ldl rr4,#c159
03BE 00FF  
03C0 1404  00FF     804   ldl rr4,#c160
03C4 00FF  
03C6 1404  00FF     805   ldl rr4,#c161
03CA 00FF  
03CC 1404  00FF     806   ldl rr4,#c162
03D0 00FF  
03D2 1404  00FF     807   ldl rr4,#c163
03D6 00FF  
03D8 1404  00FF     808   ldl rr4,#c164
03DC 00FF  
03DE 1404  00FF     809   ldl rr4,#c165
03E2 00FF  
03E4 1404  0000     810   ldl rr4,#c166
03E8 0000  
03EA 1404  0000     811   ldl rr4,#c167
03EE 0000  
03F0 1404  00FF     812   ldl rr4,#c168
03F4 00FF  
03F6 1404  00FF     813   ldl rr4,#c169
03FA 00FF  
03FC 1404  00FF     814   ldl rr4,#c170
0400 00FF  
0402 1404  0000     815   ldl rr4,#c171
0406 0000  
0408 1404  0000     816   ldl rr4,#c172
040C 0000  
040E 1404  0000     817   ldl rr4,#c173
0412 0000  
0414 1404  00FF     818   ldl rr4,#c174
0418 00FF  
041A 1404  00FF     819   ldl rr4,#c175
041E 00FF  
0420 1404  00FF     820   ldl rr4,#c176
0424 00FF  
0426 1404  00FF     821   ldl rr4,#c177
042A 00FF  
042C 1404  00FF     822   ldl rr4,#c178
0430 00FF  
0432 1404  00FF     823   ldl rr4,#c179
0436 00FF  
0438 1404  00FF     824   ldl rr4,#c180
043C 00FF  
043E 1404  00FF     825   ldl rr4,#c181
0442 00FF  
0444 1404  0000     826   ldl rr4,#c182
0448 0000  
044A 1404  00FF     827   ldl rr4,#c183
044E 00FF  
0450 1404  00FF     828   ldl rr4,#c184
0454 00FF  
0456 1404  00FF     829   ldl rr4,#c185
045A 00FF  
045C 1404  00FF     830   ldl rr4,#c186
0460 00FF  
0462 1404  00FF     831   ldl rr4,#c187
0466 00FF  
0468 1404  00FF     832   ldl rr4,#c188
046C 00FF  
046E 1404  00FF     833   ldl rr4,#c189
0472 00FF  
0474 1404  00FF     834   ldl rr4,#c190
0478 00FF  
047A 1404  0000     835   ldl rr4,#c191
047E 0000  
0480 1404  0000     836   ldl rr4,#c192
0484 0000  
0486 1404  00FF     837   ldl rr4,#c193
048A 00FF  
048C 1404  00FF     838   ldl rr4,#c194
0490 00FF  
0492 1404  00FF     839   ldl rr4,#c195
0496 00FF  
0498 1404  0000     840   ldl rr4,#c196
049C 0000  
049E 1404  0000     841   ldl rr4,#c197
04A2 0000  
04A4 1404  0000     842   ldl rr4,#c198
04A8 0000  
04AA 1404  00FF     843   ldl rr4,#c199
04AE 00FF  
04B0 1404  00FF     844   ldl rr4,#c200
04B4 00FF  
04B6 1404  00FF     845   ldl rr4,#c201
04BA 00FF  
04BC 1404  00FF     846   ldl rr4,#c202
04C0 00FF  
04C2 1404  00FF     847   ldl rr4,#c203
04C6 00FF  
04C8 1404  00FF     848   ldl rr4,#c204
04CC 00FF  
04CE 1404  00FF     849   ldl rr4,#c205
04D2 00FF  
04D4 1404  00FF     850   ldl rr4,#c206
04D8 00FF  
04DA 1404  00FF     851   ldl rr4,#c207
04DE 00FF  
04E0 1404  0000     852   ldl rr4,#c208
04E4 0000  
04E6 1404  00FF     853   ldl rr4,#c209
04EA 00FF  
04EC 1404  00FF     854   ldl rr4,#c210
04F0 00FF  
04F2 1404  00FF     855   ldl rr4,#c211
04F6 00FF  
04F8 1404  00FF     856   ldl rr4,#c212
04FC 00FF  
04FE 1404  00FF     857   ldl rr4,#c213
0502 00FF  
0504 1404  00FF     858   ldl rr4,#c214
0508 00FF  
050A 1404  00FF     859   ldl rr4,#c215
050E 00FF  
0510 1404  0000     860   ldl rr4,#c216
0514 0000  
0516 1404  0000     861   ldl rr4,#c217
051A 0000  
051C 1404  00FF     862   ldl rr4,#c218
0520 00FF  
0522 1404  00FF     863   ldl rr4,#c219
0526 00FF  
0528 1404  00FF     864   ldl rr4,#c220
052C 00FF  
052E 1404  0000     865   ldl rr4,#c221
0532 0000  
0534 1404  0000     866   ldl rr4,#c222
0538 0000  
053A 1404  0000     867   ldl rr4,#c223
053E 0000  
0540 1404  00FF     868   ldl rr4,#c224
0544 00FF  
0546 1404  00FF     869   ldl rr4,#c225
054A 00FF  
054C 1404  00FF     870   ldl rr4,#c226
0550 00FF  
0552 1404  00FF     871   ldl rr4,#c227
0556 00FF  
0558 1404  00FF     872   ldl rr4,#c228
055C 00FF  
055E 1404  00FF     873   ldl rr4,#c229
0562 00FF  
0564 1404  00FF     874   ldl rr4,#c230
0568 00FF  
056A 1404  00FF     875   ldl rr4,#c231
056E 00FF  
0570 1404  00FF     876   ldl rr4,#c232
0574 00FF  
0576 1404  00FF     877   ldl rr4,#c233
057A 00FF  
057C 1404  0000     878   ldl rr4,#c234
0580 0000  
0582 1404  00FF     879   ldl rr4,#c235
0586 00FF  
0588 1404  00FF     880   ldl rr4,#c236
058C 00FF  
058E 1404  00FF     881   ldl rr4,#c237
0592 00FF  
0594 1404  00FF     882   ldl rr4,#c238
0598 00FF  
059A 1404  00FF     883   ldl rr4,#c239
059E 00FF  
05A0 1404  00FF     884   ldl rr4,#c240
05A4 00FF  
05A6 1404  0000     885   ldl rr4,#c241
05AA 0000  
05AC 1404  0000     886   ldl rr4,#c242
05B0 0000  
05B2 1404  00FF     887   ldl rr4,#c243
05B6 00FF  
05B8 1404  00FF     888   ldl rr4,#c244
05BC 00FF  
05BE 1404  00FF     889   ldl rr4,#c245
05C2 00FF  
05C4 1404  0000     890   ldl rr4,#c246
05C8 0000  
05CA 1404  0000     891   ldl rr4,#c247
05CE 0000  
05D0 1404  0000     892   ldl rr4,#c248
05D4 0000  
05D6 1404  00FF     893   ldl rr4,#c249
05DA 00FF  
05DC 1404  00FF     894   ldl rr4,#c250
05E0 00FF  
05E2 1404  00FF     895   ldl rr4,#c251
05E6 00FF  
05E8 1404  00FF     896   ldl rr4,#c252
05EC 00FF  
05EE 1404  00FF     897   ldl rr4,#c253
05F2 00FF  
05F4 1404  00FF     898   ldl rr4,#c254
05F8 00FF  
05FA 1404  00FF     899   ldl rr4,#c255
05FE 00FF  
0600 1404  00FF     900   ldl rr4,#c256
0604 00FF  
0606 1404  00FF     901   ldl rr4,#c257
060A 00FF  
060C 1404  00FF     902   ldl rr4,#c258
0610 00FF  
0612 1404  00FF     903   ldl rr4,#c259
0616 00FF  
0618 1404  0000     904   ldl rr4,#c260
061C 0000  
061E 1404  00FF     905   ldl rr4,#c261
0622 00FF  
0624 1404  00FF     906   ldl rr4,#c262
0628 00FF  
062A 1404  00FF     907   ldl rr4,#c263
062E 00FF  
0630 1404  00FF     908   ldl rr4,#c264
0634 00FF  
0636 1404  00FF     909   ldl rr4,#c265
063A 00FF  
063C 1404  0000     910   ldl rr4,#c266
0640 0000  
0642 1404  0000     911   ldl rr4,#c267
0646 0000  
0648 1404  00FF     912   ldl rr4,#c268
064C 00FF  
064E 1404  00FF     913   ldl rr4,#c269
0652 00FF  
0654 1404  00FF     914   ldl rr4,#c270
0658 00FF  
065A 1404  0000     915   ldl rr4,#c271
065E 0000  
0660 1404  0000     916   ldl rr4,#c272
0664 0000  
0666 1404  0000     917   ldl rr4,#c273
066A 0000  
066C 1404  00FF     918   ldl rr4,#c274
0670 00FF  
0672 1404  00FF     919   ldl rr4,#c275
0676 00FF  
0678 1404  00FF     920   ldl rr4,#c276
067C 00FF  
067E 1404  00FF     921   ldl rr4,#c277
0682 00FF  
0684 1404  00FF     922   ldl rr4,#c278
0688 00FF  
068A 1404  00FF     923   ldl rr4,#c279
068E 00FF  
0690 1404  00FF     924   ldl rr4,#c280
0694 00FF  
0696 1404  00FF     925   ldl rr4,#c281
069A 00FF  
069C 1404  00FF     926   ldl rr4,#c282
06A0 00FF  
06A2 1404  00FF     927   ldl rr4,#c283
06A6 00FF  
06A8 1404  00FF     928   ldl rr4,#c284
06AC 00FF  
06AE 1404  00FF     929   ldl rr4,#c285
06B2 00FF  
06B4 1404  0000     930   ldl rr4,#c286
06B8 0000  
06BA 1404  00FF     931   ldl rr4,#c287
06BE 00FF  
06C0 1404  00FF     932   ldl rr4,#c288
06C4 00FF  
06C6 1404  00FF     933   ldl rr4,#c289
06CA 00FF  
06CC 1404  00FF     934   ldl rr4,#c290
06D0 00FF  
06D2 1404  0000     935   ldl rr4,#c291
06D6 0000  
06D8 1404  0000     936   ldl rr4,#c292
06DC 0000  
06DE 1404  00FF     937   ldl rr4,#c293
06E2 00FF  
06E4 1404  00FF     938   ldl rr4,#c294
06E8 00FF  
06EA 1404  00FF     939   ldl rr4,#c295
06EE 00FF  
06F0 1404  0000     940   ldl rr4,#c296
06F4 0000  
06F6 1404  0000     941   ldl rr4,#c297
06FA 0000  
06FC 1404  0000     942   ldl rr4,#c298
0700 0000  
0702 1404  00FF     943   ldl rr4,#c299
0706 00FF  
0708 1404  00FF     944   ldl rr4,#c300
070C 00FF  
070E 1404  00FF     945   ldl rr4,#c301
0712 00FF  
0714 1404  00FF     946   ldl rr4,#c302
0718 00FF  
071A 1404  00FF     947   ldl rr4,#c303
071E 00FF  
0720 1404  00FF     948   ldl rr4,#c304
0724 00FF  
0726 1404  00FF     949   ldl rr4,#c305
072A 00FF  
072C 1404  00FF     950   ldl rr4,#c306
0730 00FF  
0732 1404  00FF     951   ldl rr4,#c307
0736 00FF  
0738 1404  00FF     952   ldl rr4,#c308
073C 00FF  
073E 1404  00FF     953   ldl rr4,#c309
0742 00FF  
0744 1404  00FF     954   ldl rr4,#c310
0748 00FF  
074A 1404  00FF     955   ldl rr4,#c311
074E 00FF  
0750 1404  0000     956   ldl rr4,#c312
0754 0000  
0756 1404  00FF     957   ldl rr4,#c313
075A 00FF  
075C 1404  00FF     958   ldl rr4,#c314
0760 00FF  
0762 1404  00FF     959   ldl rr4,#c315
0766 00FF  
0768 1404  0000     960   ldl rr4,#c316
076C 0000  
076E 1404  0000     961   ldl rr4,#c317
0772 0000  
0774 1404  00FF     962   ldl rr4,#c318
0778 00FF  
077A 1404  00FF     963   ldl rr4,#c319
077E 00FF  
0780 1404  00FF     964   ldl rr4,#c320
0784 00FF  
0786 1404  0000     965   ldl rr4,#c321
078A 0000  
078C 1404  0000     966   ldl rr4,#c322
0790 0000  
0792 1404  0000     967   ldl rr4,#c323
0796 0000  
0798 1404  00FF     968   ldl rr4,#c324
079C 00FF  
079E 1404  00FF     969   ldl rr4,#c325
07A2 00FF  
07A4 1404  00FF     970   ldl rr4,#c326
07A8 00FF  
07AA 1404  00FF     971   ldl rr4,#c327
07AE 00FF  
07B0 1404  00FF     972   ldl rr4,#c328
07B4 00FF  
07B6 1404  00FF     973   ldl rr4,#c329
07BA 00FF  
07BC 1404  00FF     974   ldl rr4,#c330
07C0 00FF  
07C2 1404  00FF     975   ldl rr4,#c331
07C6 00FF  
07C8 1404  00FF     976   ldl rr4,#c332
07CC 00FF  
07CE 1404  00FF     977   ldl rr4,#c333
07D2 00FF  
07D4 1404  00FF     978   ldl rr4,#c334
07D8 00FF  
07DA 1404  00FF     979   ldl rr4,#c335
07DE 00FF  
07E0 1404  00FF     980   ldl rr4,#c336
07E4 00FF  
07E6 1404  00FF     981   ldl rr4,#c337
07EA 00FF  
07EC 1404  0000     982   ldl rr4,#c338
07F0 0000  
07F2 1404  00FF     983   ldl rr4,#c339
07F6 00FF  
07F8 1404  00FF     984   ldl rr4,#c340
07FC 00FF  
07FE 1404  0000     985   ldl rr4,#c341
0802 0000  
0804 1404  0000     986   ldl rr4,#c342
0808 0000  
080A 1404  00FF     987   ldl rr4,#c343
080E 00FF  
0810 1404  00FF     988   ldl rr4,#c344
0814 00FF  
0816 1404  00FF     989   ldl rr4,#c345
081A 00FF  
081C 1404  0000     990   ldl rr4,#c346
0820 0000  
0822 1404  0000     991   ldl rr4,#c347
0826 0000  
0828 1404  0000     992   ldl rr4,#c348
082C 0000  
082E 1404  00FF     993   ldl rr4,#c349
0832 00FF  
0834 1404  00FF     994   ldl rr4,#c350
0838 00FF  
083A 1404  00FF     995   ldl rr4,#c351
083E 00FF  
0840 1404  00FF     996   ldl rr4,#c352
0844 00FF  
0846 1404  00FF     997   ldl rr4,#c353
084A 00FF  
084C 1404  00FF     998   ldl rr4,#c354
0850 00FF  
0852 1404  00FF     999   ldl rr4,#c355
0856 00FF  
0858 1404  00FF    1000   ldl rr4,#c356
085C 00FF  
085E 1404  00FF    1001   ldl rr4,#c357
0862 00FF  
0864 1404  00FF    1002   ldl rr4,#c358
0868 00FF  
086A 1404  00FF    1003   ldl rr4,#c359
086E 00FF  
0870 1404  00FF    1004   ldl rr4,#c360
0874 00FF  
0876 1404  00FF    1005   ldl rr4,#c361
087A 00FF  
087C 1404  00FF    1006   ldl rr4,#c362
0880 00FF  
0882 1404  00FF    1007   ldl rr4,#c363
0886 00FF  
0888 1404  0000    1008   ldl rr4,#c364
088C 0000  
088E 1404  00FF    1009   ldl rr4,#c365
0892 00FF  
0894 1404  0000    1010   ldl rr4,#c366
0898 0000  
089A 1404  0000    1011   ldl rr4,#c367
089E 0000  
08A0 1404  00FF    1012   ldl rr4,#c368
08A4 00FF  
08A6 1404  00FF    1013   ldl rr4,#c369
08AA 00FF  
08AC 1404  00FF    1014   ldl rr4,#c370
08B0 00FF  
08B2 1404  0000    1015   ldl rr4,#c371
08B6 0000  
08B8 1404  0000    1016   ldl rr4,#c372
08BC 0000  
08BE 1404  0000    1017   ldl rr4,#c373
08C2 0000  
08C4 1404  00FF    1018   ldl rr4,#c374
08C8 00FF  
08CA 1404  00FF    1019   ldl rr4,#c375
08CE 00FF  
08D0 1404  00FF    1020   ldl rr4,#c376
08D4 00FF  
08D6 1404  00FF    1021   ldl rr4,#c377
08DA 00FF  
08DC 1404  00FF    1022   ldl rr4,#c378
08E0 00FF  
08E2 1404  00FF    1023   ldl rr4,#c379
08E6 00FF  
08E8 1404  00FF    1024   ldl rr4,#c380
08EC 00FF  
08EE 1404  00FF    1025   ldl rr4,#c381
08F2 00FF  
08F4 1404  00FF    1026   ldl rr4,#c382
08F8 00FF  
08FA 1404  00FF    1027   ldl rr4,#c383
08FE 00FF  
0900 1404  00FF    1028   ldl rr4,#c384
0904 00FF  
0906 1404  00FF    1029   ldl rr4,#c385
090A 00FF  
090C 1404  00FF    1030   ldl rr4,#c386
0910 00FF  
0912 1404  00FF    1031   ldl rr4,#c387
0916 00FF  
0918 1404  00FF    1032   ldl rr4,#c388
091C 00FF  
091E 1404  00FF    1033   ldl rr4,#c389
0922 00FF  
0924 1404  0000    1034   ldl rr4,#c390
0928 0000  
092A 1404  0000    1035   ldl rr4,#c391
092E 0000  
0930 1404  0000    1036   ldl rr4,#c392
0934 0000  
0936 1404  00FF    1037   ldl rr4,#c393
093A 00FF  
093C 1404  00FF    1038   ldl rr4,#c394
0940 00FF  
0942 1404  00FF    1039   ldl rr4,#c395
0946 00FF  
0948 1404  0000    1040   ldl rr4,#c396
094C 0000  
094E 1404  0000    1041   ldl rr4,#c397
0952 0000  
0954 1404  0000    1042   ldl rr4,#c398
0958 0000  
095A 1404  00FF    1043   ldl rr4,#c399
095E 00FF  
0960 1404  0000    1044   ldl rr4,#c400
0964 0000  
0966 1404  0000    1045   ldl rr4,#c401
096A 0000  
096C 1404  0000    1046   ldl rr4,#c402
0970 0000  
0972 1404  0000    1047   ldl rr4,#c403
0976 0000  
0978 1404  0000    1048   ldl rr4,#c404
097C 0000  
097E 1404  0000    1049   ldl rr4,#c405
0982 0000  
0984 1404  0000    1050   ldl rr4,#c406
0988 0000  
098A 1404  0000    1051   ldl rr4,#c407
098E 0000  
0990 1404  0000    1052   ldl rr4,#c408
0994 0000  
0996 1404  0000    1053   ldl rr4,#c409
099A 0000  
099C 1404  0000    1054   ldl rr4,#c410
09A0 0000  
09A2 1404  0000    1055   ldl rr4,#c411
09A6 0000  
09A8 1404  0000    1056   ldl rr4,#c412
09AC 0000  
09AE 1404  0000    1057   ldl rr4,#c413
09B2 0000  
09B4 1404  0000    1058   ldl rr4,#c414
09B8 0000  
09BA 1404  0000    1059   ldl rr4,#c415
09BE 0000  
09C0 1404  0000    1060   ldl rr4,#c416
09C4 0000  
09C6 1404  0000    1061   ldl rr4,#c417
09CA 0000  
09CC 1404  0000    1062   ldl rr4,#c418
09D0 0000  
09D2 1404  0000    1063   ldl rr4,#c419
09D6 0000  
09D8 1404  0000    1064   ldl rr4,#c420
09DC 0000  
09DE 1404  0000    1065   ldl rr4,#c421
09E2 0000  
09E4 1404  0000    1066   ldl rr4,#c422
09E8 0000  
09EA 1404  0000    1067   ldl rr4,#c423
09EE 0000  
09F0 1404  0000    1068   ldl rr4,#c424
09F4 0000  
09F6 1404  0000    1069   ldl rr4,#c425
09FA 0000  
09FC 1404  0000    1070   ldl rr4,#c426
0A00 0000  
0A02 1404  0000    1071   ldl rr4,#c427
0A06 0000  
0A08 1404  0000    1072   ldl rr4,#c428
0A0C 0000  
0A0E 1404  0000    1073   ldl rr4,#c429
0A12 0000  
0A14 1404  0000    1074   ldl rr4,#c430
0A18 0000  
0A1A 1404  0000    1075   ldl rr4,#c431
0A1E 0000  
0A20 1404  0000    1076   ldl rr4,#c432
0A24 0000  
0A26 1404  0000    1077   ldl rr4,#c433
0A2A 0000  
0A2C 1404  0000    1078   ldl rr4,#c434
0A30 0000  
0A32 1404  0000    1079   ldl rr4,#c435
0A36 0000  
0A38 1404  0000    1080   ldl rr4,#c436
0A3C 0000  
0A3E 1404  0000    1081   ldl rr4,#c437
0A42 0000  
0A44 1404  0000    1082   ldl rr4,#c438
0A48 0000  
0A4A 1404  0000    1083   ldl rr4,#c439
0A4E 0000  
0A50 1404  0000    1084   ldl rr4,#c440
0A54 0000  
0A56 1404  0000    1085   ldl rr4,#c441
0A5A 0000  
0A5C 1404  0000    1086   ldl rr4,#c442
0A60 0000  
0A62 1404  0000    1087   ldl rr4,#c443
0A66 0000  
0A68 1404  0000    1088   ldl rr4,#c444
0A6C 0000  
0A6E 1404  0000    1089   ldl rr4,#c445
0A72 0000  
0A74 1404  0000    1090   ldl rr4,#c446
0A78 0000  
0A7A 1404  0000    1091   ldl rr4,#c447
0A7E 0000  
0A80 1404  0000    1092   ldl rr4,#c448
0A84 0000  
0A86 1404  0000    1093   ldl rr4,#c449
0A8A 0000  
0A8C 1404  00FF    1094   ldl rr4,#c450
0A90 00FF  
0A92 1404  00FF    1095   ldl rr4,#c451
0A96 00FF  
0A98 1404  00FF    1096   ldl rr4,#c452
0A9C 00FF  
0A9E 1404  00FF    1097   ldl rr4,#c453
0AA2 00FF  
0AA4 1404  00FF    1098   ldl rr4,#c454
0AA8 00FF  
0AAA 1404  00FF    1099   ldl rr4,#c455
0AAE 00FF  
0AB0 1404  00FF    1100   ldl rr4,#c456
0AB4 00FF  
0AB6 1404  00FF    1101   ldl rr4,#c457
0ABA 00FF  
0ABC 1404  00FF    1102   ldl rr4,#c458
0AC0 00FF  
0AC2 1404  00FF    1103   ldl rr4,#c459
0AC6 00FF  
0AC8 1404  00FF    1104   ldl rr4,#c460
0ACC 00FF  
0ACE 1404  00FF    1105   ldl rr4,#c461
0AD2 00FF  
0AD4 1404  00FF    1106   ldl rr4,#c462
0AD8 00FF  
0ADA 1404  00FF    1107   ldl rr4,#c463
0ADE 00FF  
0AE0 1404  00FF    1108   ldl rr4,#c464
0AE4 00FF  
0AE6 1404  00FF    1109   ldl rr4,#c465
0AEA 00FF  
0AEC 1404  0000    1110   ldl rr4,#c466
0AF0 0000  
0AF2 1404  0000    1111   ldl rr4,#c467
0AF6 0000  
0AF8 1404  0000    1112   ldl rr4,#c468
0AFC 0000  
0AFE 1404  00FF    1113   ldl rr4,#c469
0B02 00FF  
0B04 1404  00FF    1114   ldl rr4,#c470
0B08 00FF  
0B0A 1404  0000    1115   ldl rr4,#c471
0B0E 0000  
0B10 1404  0000    1116   ldl rr4,#c472
0B14 0000  
0B16 1404  0000    1117   ldl rr4,#c473
0B1A 0000  
0B1C 1404  00FF    1118   ldl rr4,#c474
0B20 00FF  
0B22 1404  00FF    1119   ldl rr4,#c475
0B26 00FF  
0B28 1404  00FF    1120   ldl rr4,#c476
0B2C 00FF  
0B2E 1404  00FF    1121   ldl rr4,#c477
0B32 00FF  
0B34 1404  00FF    1122   ldl rr4,#c478
0B38 00FF  
0B3A 1404  00FF    1123   ldl rr4,#c479
0B3E 00FF  
0B40 1404  00FF    1124   ldl rr4,#c480
0B44 00FF  
0B46 1404  00FF    1125   ldl rr4,#c481
0B4A 00FF  
0B4C 1404  00FF    1126   ldl rr4,#c482
0B50 00FF  
0B52 1404  00FF    1127   ldl rr4,#c483
0B56 00FF  
0B58 1404  00FF    1128   ldl rr4,#c484
0B5C 00FF  
0B5E 1404  00FF    1129   ldl rr4,#c485
0B62 00FF  
0B64 1404  00FF    1130   ldl rr4,#c486
0B68 00FF  
0B6A 1404  00FF    1131   ldl rr4,#c487
0B6E 00FF  
0B70 1404  00FF    1132   ldl rr4,#c488
0B74 00FF  
0B76 1404  00FF    1133   ldl rr4,#c489
0B7A 00FF  
0B7C 1404  00FF    1134   ldl rr4,#c490
0B80 00FF  
0B82 1404  0000    1135   ldl rr4,#c491
0B86 0000  
0B88 1404  0000    1136   ldl rr4,#c492
0B8C 0000  
0B8E 1404  00FF    1137   ldl rr4,#c493
0B92 00FF  
0B94 1404  0000    1138   ldl rr4,#c494
0B98 0000  
0B9A 1404  00FF    1139   ldl rr4,#c495
0B9E 00FF  
0BA0 1404  0000    1140   ldl rr4,#c496
0BA4 0000  
0BA6 1404  0000    1141   ldl rr4,#c497
0BAA 0000  
0BAC 1404  0000    1142   ldl rr4,#c498
0BB0 0000  
0BB2 1404  00FF    1143   ldl rr4,#c499
0BB6 00FF  
0BB8 1404  00FF    1144   ldl rr4,#c500
0BBC 00FF  
0BBE 1404  00FF    1145   ldl rr4,#c501
0BC2 00FF  
0BC4 1404  00FF    1146   ldl rr4,#c502
0BC8 00FF  
0BCA 1404  00FF    1147   ldl rr4,#c503
0BCE 00FF  
0BD0 1404  00FF    1148   ldl rr4,#c504
0BD4 00FF  
0BD6 1404  00FF    1149   ldl rr4,#c505
0BDA 00FF  
0BDC 1404  00FF    1150   ldl rr4,#c506
0BE0 00FF  
0BE2 1404  00FF    1151   ldl rr4,#c507
0BE6 00FF  
0BE8 1404  00FF    1152   ldl rr4,#c508
0BEC 00FF  
0BEE 1404  00FF    1153   ldl rr4,#c509
0BF2 00FF  
0BF4 1404  00FF    1154   ldl rr4,#c510
0BF8 00FF  
0BFA 1404  00FF    1155   ldl rr4,#c511
0BFE 00FF  
0C00 1404  00FF    1156   ldl rr4,#c512
0C04 00FF  
0C06 1404  00FF    1157   ldl rr4,#c513
0C0A 00FF  
0C0C 1404  00FF    1158   ldl rr4,#c514
0C10 00FF  
0C12 1404  00FF    1159   ldl rr4,#c515
0C16 00FF  
0C18 1404  0000    1160   ldl rr4,#c516
0C1C 0000  
0C1E 1404  0000    1161   ldl rr4,#c517
0C22 0000  
0C24 1404  00FF    1162   ldl rr4,#c518
0C28 00FF  
0C2A 1404  00FF    1163   ldl rr4,#c519
0C2E 00FF  
0C30 1404  0000    1164   ldl rr4,#c520
0C34 0000  
0C36 1404  0000    1165   ldl rr4,#c521
0C3A 0000  
0C3C 1404  0000    1166   ldl rr4,#c522
0C40 0000  
0C42 1404  0000    1167   ldl rr4,#c523
0C46 0000  
0C48 1404  00FF    1168   ldl rr4,#c524
0C4C 00FF  
0C4E 1404  0000    1169   ldl rr4,#c525
0C52 0000  
0C54 1404  0000    1170   ldl rr4,#c526
0C58 0000  
0C5A 1404  0000    1171   ldl rr4,#c527
0C5E 0000  
0C60 1404  0000    1172   ldl rr4,#c528
0C64 0000  
0C66 1404  0000    1173   ldl rr4,#c529
0C6A 0000  
0C6C 1404  0000    1174   ldl rr4,#c530
0C70 0000  
0C72 1404  0000    1175   ldl rr4,#c531
0C76 0000  
0C78 1404  0000    1176   ldl rr4,#c532
0C7C 0000  
0C7E 1404  0000    1177   ldl rr4,#c533
0C82 0000  
0C84 1404  0000    1178   ldl rr4,#c534
0C88 0000  
0C8A 1404  0000    1179   ldl rr4,#c535
0C8E 0000  
0C90 1404  0000    1180   ldl rr4,#c536
0C94 0000  
0C96 1404  0000    1181   ldl rr4,#c537
0C9A 0000  
0C9C 1404  0000    1182   ldl rr4,#c538
0CA0 0000  
0CA2 1404  0000    1183   ldl rr4,#c539
0CA6 0000  
0CA8 1404  0000    1184   ldl rr4,#c540
0CAC 0000  
0CAE 1404  0000    1185   ldl rr4,#c541
0CB2 0000  
0CB4 1404  0000    1186   ldl rr4,#c542
0CB8 0000  
0CBA 1404  0000    1187   ldl rr4,#c543
0CBE 0000  
0CC0 1404  0000    1188   ldl rr4,#c544
0CC4 0000  
0CC6 1404  0000    1189   ldl rr4,#c545
0CCA 0000  
0CCC 1404  0000    1190   ldl rr4,#c546
0CD0 0000  
0CD2 1404  0000    1191   ldl rr4,#c547
0CD6 0000  
0CD8 1404  0000    1192   ldl rr4,#c548
0CDC 0000  
0CDE 1404  0000    1193   ldl rr4,#c549
0CE2 0000  
0CE4 1404  0000    1194   ldl rr4,#c550
0CE8 0000  
0CEA 1404  0000    1195   ldl rr4,#c551
0CEE 0000  
0CF0 1404  0000    1196   ldl rr4,#c552
0CF4 0000  
0CF6 1404  0000    1197   ldl rr4,#c553
0CFA 0000  
0CFC 1404  0000    1198   ldl rr4,#c554
0D00 0000  
0D02 1404  0000    1199   ldl rr4,#c555
0D06 0000  
0D08 1404  0000    1200   ldl rr4,#c556
0D0C 0000  
0D0E 1404  0000    1201   ldl rr4,#c557
0D12 0000  
0D14 1404  0000    1202   ldl rr4,#c558
0D18 0000  
0D1A 1404  0000    1203   ldl rr4,#c559
0D1E 0000  
0D20 1404  0000    1204   ldl rr4,#c560
0D24 0000  
0D26 1404  0000    1205   ldl rr4,#c561
0D2A 0000  
0D2C 1404  0000    1206   ldl rr4,#c562
0D30 0000  
0D32 1404  0000    1207   ldl rr4,#c563
0D36 0000  
0D38 1404  0000    1208   ldl rr4,#c564
0D3C 0000  
0D3E 1404  0000    1209   ldl rr4,#c565
0D42 0000  
0D44 1404  0000    1210   ldl rr4,#c566
0D48 0000  
0D4A 1404  0000    1211   ldl rr4,#c567
0D4E 0000  
0D50 1404  0000    1212   ldl rr4,#c568
0D54 0000  
0D56 1404  0000    1213   ldl rr4,#c569
0D5A 0000  
0D5C 1404  0000    1214   ldl rr4,#c570
0D60 0000  
0D62 1404  0000    1215   ldl rr4,#c571
0D66 0000  
0D68 1404  0000    1216   ldl rr4,#c572
0D6C 0000  
0D6E 1404  0000    1217   ldl rr4,#c573
0D72 0000  
0D74 1404  0000    1218   ldl rr4,#c574
0D78 0000  
0D7A 1404  0000    1219   ldl rr4,#c575
0D7E 0000  
0D80 1404  0000    1220   ldl rr4,#c576
0D84 0000  
0D86 1404  0000    1221   ldl rr4,#c577
0D8A 0000  
0D8C 1404  0000    1222   ldl rr4,#c578
0D90 0000  
0D92 1404  0000    1223   ldl rr4,#c579
0D96 0000  
0D98 1404  0000    1224   ldl rr4,#c580
0D9C 0000  
0D9E 1404  0000    1225   ldl rr4,#c581
0DA2 0000  
0DA4 1404  0000    1226   ldl rr4,#c582
0DA8 0000  
0DAA 1404  0000    1227   ldl rr4,#c583
0DAE 0000  
0DB0 1404  0000    1228   ldl rr4,#c584
0DB4 0000  
0DB6 1404  0000    1229   ldl rr4,#c585
0DBA 0000  
0DBC 1404  0000    1230   ldl rr4,#c586
0DC0 0000  
0DC2 1404  0000    1231   ldl rr4,#c587
0DC6 0000  
0DC8 1404  0000    1232   ldl rr4,#c588
0DCC 0000  
0DCE 1404  0000    1233   ldl rr4,#c589
0DD2 0000  
0DD4 1404  0000    1234   ldl rr4,#c590
0DD8 0000  
0DDA 1404  0000    1235   ldl rr4,#c591
0DDE 0000  
0DE0 1404  0000    1236   ldl rr4,#c592
0DE4 0000  
0DE6 1404  0000    1237   ldl rr4,#c593
0DEA 0000  
0DEC 1404  0000    1238   ldl rr4,#c594
0DF0 0000  
0DF2 1404  0000    1239   ldl rr4,#c595
0DF6 0000  
0DF8 1404  0000    1240   ldl rr4,#c596
0DFC 0000  
0DFE 1404  0000    1241   ldl rr4,#c597
0E02 0000  
0E04 1404  0000    1242   ldl rr4,#c598
0E08 0000  
0E0A 1404  0000    1243   ldl rr4,#c599
0E0E 0000  
0E10 1404  0000    1244   ldl rr4,#c600
0E14 0000  
0E16 1404  00FF    1245   ldl rr4,#c601
0E1A 00FF  
0E1C 1404  00FF    1246   ldl rr4,#c602
0E20 00FF  
0E22 1404  00FF    1247   ldl rr4,#c603
0E26 00FF  
0E28 1404  00FF    1248   ldl rr4,#c604
0E2C 00FF  
0E2E 1404  00FF    1249   ldl rr4,#c605
0E32 00FF  
0E34 1404  00FF    1250   ldl rr4,#c606
0E38 00FF  
0E3A 1404  00FF    1251   ldl rr4,#c607
0E3E 00FF  
0E40 1404  00FF    1252   ldl rr4,#c608
0E44 00FF  
0E46 1404  00FF    1253   ldl rr4,#c609
0E4A 00FF  
0E4C 1404  00FF    1254   ldl rr4,#c610
0E50 00FF  
0E52 1404  00FF    1255   ldl rr4,#c611
0E56 00FF  
0E58 1404  00FF    1256   ldl rr4,#c612
0E5C 00FF  
0E5E 1404  00FF    1257   ldl rr4,#c613
0E62 00FF  
0E64 1404  00FF    1258   ldl rr4,#c614
0E68 00FF  
0E6A 1404  00FF    1259   ldl rr4,#c615
0E6E 00FF  
0E70 1404  0000    1260   ldl rr4,#c616
0E74 0000  
0E76 1404  0000    1261   ldl rr4,#c617
0E7A 0000  
0E7C 1404  00FF    1262   ldl rr4,#c618
0E80 00FF  
0E82 1404  00FF    1263   ldl rr4,#c619
0E86 00FF  
0E88 1404  00FF    1264   ldl rr4,#c620
0E8C 00FF  
0E8E 1404  0000    1265   ldl rr4,#c621
0E92 0000  
0E94 1404  0000    1266   ldl rr4,#c622
0E98 0000  
0E9A 1404  0000    1267   ldl rr4,#c623
0E9E 0000  
0EA0 1404  0000    1268   ldl rr4,#c624
0EA4 0000  
                   1269 fwd:
0EA6 9E08          1270   ret
0EA8               1271 END tproc
                   1272 GLOBAL
000A               1273   dZ WORD
                   1274 END t

 272 errors
Assembly complete
