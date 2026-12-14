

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
                     12   c000 := 0 / 0
                     13   c001 := 0 / 1
                     14   c002 := 0 / 5
                     15   c003 := 0 / %7F
                     16   c004 := 0 / %FF
                     17   c005 := 0 / %7FFF
                     18   c006 := 0 / %FFFF
                     19   c007 := 0 / %8000
                     20   c008 := 0 / %12345678
                     21   c009 := 0 / 'A'
                     22   c010 := 0 / 'AB'
                     23   c011 := 0 / K
                     24   c012 := 0 / SIZEOF REC
                     25   c013 := 0 / xdat
             **** ERROR  112
                     26   c014 := 0 / other
             **** ERROR  112
                     27   c015 := 0 / 33
                     28   c016 := 0 / 16
                     29   c017 := 0 / 32
                     30   c018 := 0 / dA
             **** ERROR  112
                     31   c019 := 0 / dB
             **** ERROR  112
                     32   c020 := 0 / dZ
             **** ERROR  112
                     33   c021 := 0 / SIZEOF dB
             **** ERROR  101
                     34   c022 := 1 / 0
                     35   c023 := 1 / 1
                     36   c024 := 1 / 5
                     37   c025 := 1 / %7F
                     38   c026 := 1 / %FF
                     39   c027 := 1 / %7FFF
                     40   c028 := 1 / %FFFF
                     41   c029 := 1 / %8000
                     42   c030 := 1 / %12345678
                     43   c031 := 1 / 'A'
                     44   c032 := 1 / 'AB'
                     45   c033 := 1 / K
                     46   c034 := 1 / SIZEOF REC
                     47   c035 := 1 / xdat
             **** ERROR  112
                     48   c036 := 1 / other
             **** ERROR  112
                     49   c037 := 1 / 33
                     50   c038 := 1 / 16
                     51   c039 := 1 / 32
                     52   c040 := 1 / dA
             **** ERROR  112
                     53   c041 := 1 / dB
             **** ERROR  112
                     54   c042 := 1 / dZ
             **** ERROR  112
                     55   c043 := 1 / SIZEOF dB
             **** ERROR  101
                     56   c044 := 5 / 0
                     57   c045 := 5 / 1
                     58   c046 := 5 / 5
                     59   c047 := 5 / %7F
                     60   c048 := 5 / %FF
                     61   c049 := 5 / %7FFF
                     62   c050 := 5 / %FFFF
                     63   c051 := 5 / %8000
                     64   c052 := 5 / %12345678
                     65   c053 := 5 / 'A'
                     66   c054 := 5 / 'AB'
                     67   c055 := 5 / K
                     68   c056 := 5 / SIZEOF REC
                     69   c057 := 5 / xdat
             **** ERROR  112
                     70   c058 := 5 / other
             **** ERROR  112
                     71   c059 := 5 / 33
                     72   c060 := 5 / 16
                     73   c061 := 5 / 32
                     74   c062 := 5 / dA
             **** ERROR  112
                     75   c063 := 5 / dB
             **** ERROR  112
                     76   c064 := 5 / dZ
             **** ERROR  112
                     77   c065 := 5 / SIZEOF dB
             **** ERROR  101
                     78   c066 := -5 / 0
                     79   c067 := -5 / 1
                     80   c068 := -5 / 5
                     81   c069 := -5 / %7F
                     82   c070 := -5 / %FF
                     83   c071 := -5 / %7FFF
                     84   c072 := -5 / %FFFF
                     85   c073 := -5 / %8000
                     86   c074 := -5 / %12345678
                     87   c075 := -5 / 'A'
                     88   c076 := -5 / 'AB'
                     89   c077 := -5 / K
                     90   c078 := -5 / SIZEOF REC
                     91   c079 := -5 / xdat
             **** ERROR  112
                     92   c080 := -5 / other
             **** ERROR  112
                     93   c081 := -5 / 33
                     94   c082 := -5 / 16
                     95   c083 := -5 / 32
                     96   c084 := -5 / dA
             **** ERROR  112
                     97   c085 := -5 / dB
             **** ERROR  112
                     98   c086 := -5 / dZ
             **** ERROR  112
                     99   c087 := -5 / SIZEOF dB
             **** ERROR  101
                    100   c088 := %7F / 0
                    101   c089 := %7F / 1
                    102   c090 := %7F / 5
                    103   c091 := %7F / %7F
                    104   c092 := %7F / %FF
                    105   c093 := %7F / %7FFF
                    106   c094 := %7F / %FFFF
                    107   c095 := %7F / %8000
                    108   c096 := %7F / %12345678
                    109   c097 := %7F / 'A'
                    110   c098 := %7F / 'AB'
                    111   c099 := %7F / K
                    112   c100 := %7F / SIZEOF REC
                    113   c101 := %7F / xdat
             **** ERROR  112
                    114   c102 := %7F / other
             **** ERROR  112
                    115   c103 := %7F / 33
                    116   c104 := %7F / 16
                    117   c105 := %7F / 32
                    118   c106 := %7F / dA
             **** ERROR  112
                    119   c107 := %7F / dB
             **** ERROR  112
                    120   c108 := %7F / dZ
             **** ERROR  112
                    121   c109 := %7F / SIZEOF dB
             **** ERROR  101
                    122   c110 := %FF / 0
                    123   c111 := %FF / 1
                    124   c112 := %FF / 5
                    125   c113 := %FF / %7F
                    126   c114 := %FF / %FF
                    127   c115 := %FF / %7FFF
                    128   c116 := %FF / %FFFF
                    129   c117 := %FF / %8000
                    130   c118 := %FF / %12345678
                    131   c119 := %FF / 'A'
                    132   c120 := %FF / 'AB'
                    133   c121 := %FF / K
                    134   c122 := %FF / SIZEOF REC
                    135   c123 := %FF / xdat
             **** ERROR  112
                    136   c124 := %FF / other
             **** ERROR  112
                    137   c125 := %FF / 33
                    138   c126 := %FF / 16
                    139   c127 := %FF / 32
                    140   c128 := %FF / dA
             **** ERROR  112
                    141   c129 := %FF / dB
             **** ERROR  112
                    142   c130 := %FF / dZ
             **** ERROR  112
                    143   c131 := %FF / SIZEOF dB
             **** ERROR  101
                    144   c132 := %7FFF / 0
                    145   c133 := %7FFF / 1
                    146   c134 := %7FFF / 5
                    147   c135 := %7FFF / %7F
                    148   c136 := %7FFF / %FF
                    149   c137 := %7FFF / %7FFF
                    150   c138 := %7FFF / %FFFF
                    151   c139 := %7FFF / %8000
                    152   c140 := %7FFF / %12345678
                    153   c141 := %7FFF / 'A'
                    154   c142 := %7FFF / 'AB'
                    155   c143 := %7FFF / K
                    156   c144 := %7FFF / SIZEOF REC
                    157   c145 := %7FFF / xdat
             **** ERROR  112
                    158   c146 := %7FFF / other
             **** ERROR  112
                    159   c147 := %7FFF / 33
                    160   c148 := %7FFF / 16
                    161   c149 := %7FFF / 32
                    162   c150 := %7FFF / dA
             **** ERROR  112
                    163   c151 := %7FFF / dB
             **** ERROR  112
                    164   c152 := %7FFF / dZ
             **** ERROR  112
                    165   c153 := %7FFF / SIZEOF dB
             **** ERROR  101
                    166   c154 := %FFFF / 0
                    167   c155 := %FFFF / 1
                    168   c156 := %FFFF / 5
                    169   c157 := %FFFF / %7F
                    170   c158 := %FFFF / %FF
                    171   c159 := %FFFF / %7FFF
                    172   c160 := %FFFF / %FFFF
                    173   c161 := %FFFF / %8000
                    174   c162 := %FFFF / %12345678
                    175   c163 := %FFFF / 'A'
                    176   c164 := %FFFF / 'AB'
                    177   c165 := %FFFF / K
                    178   c166 := %FFFF / SIZEOF REC
                    179   c167 := %FFFF / xdat
             **** ERROR  112
                    180   c168 := %FFFF / other
             **** ERROR  112
                    181   c169 := %FFFF / 33
                    182   c170 := %FFFF / 16
                    183   c171 := %FFFF / 32
                    184   c172 := %FFFF / dA
             **** ERROR  112
                    185   c173 := %FFFF / dB
             **** ERROR  112
                    186   c174 := %FFFF / dZ
             **** ERROR  112
                    187   c175 := %FFFF / SIZEOF dB
             **** ERROR  101
                    188   c176 := %8000 / 0
                    189   c177 := %8000 / 1
                    190   c178 := %8000 / 5
                    191   c179 := %8000 / %7F
                    192   c180 := %8000 / %FF
                    193   c181 := %8000 / %7FFF
                    194   c182 := %8000 / %FFFF
                    195   c183 := %8000 / %8000
                    196   c184 := %8000 / %12345678
                    197   c185 := %8000 / 'A'
                    198   c186 := %8000 / 'AB'
                    199   c187 := %8000 / K
                    200   c188 := %8000 / SIZEOF REC
                    201   c189 := %8000 / xdat
             **** ERROR  112
                    202   c190 := %8000 / other
             **** ERROR  112
                    203   c191 := %8000 / 33
                    204   c192 := %8000 / 16
                    205   c193 := %8000 / 32
                    206   c194 := %8000 / dA
             **** ERROR  112
                    207   c195 := %8000 / dB
             **** ERROR  112
                    208   c196 := %8000 / dZ
             **** ERROR  112
                    209   c197 := %8000 / SIZEOF dB
             **** ERROR  101
                    210   c198 := %12345678 / 0
                    211   c199 := %12345678 / 1
                    212   c200 := %12345678 / 5
                    213   c201 := %12345678 / %7F
                    214   c202 := %12345678 / %FF
                    215   c203 := %12345678 / %7FFF
                    216   c204 := %12345678 / %FFFF
                    217   c205 := %12345678 / %8000
                    218   c206 := %12345678 / %12345678
                    219   c207 := %12345678 / 'A'
                    220   c208 := %12345678 / 'AB'
                    221   c209 := %12345678 / K
                    222   c210 := %12345678 / SIZEOF REC
                    223   c211 := %12345678 / xdat
             **** ERROR  112
                    224   c212 := %12345678 / other
             **** ERROR  112
                    225   c213 := %12345678 / 33
                    226   c214 := %12345678 / 16
                    227   c215 := %12345678 / 32
                    228   c216 := %12345678 / dA
             **** ERROR  112
                    229   c217 := %12345678 / dB
             **** ERROR  112
                    230   c218 := %12345678 / dZ
             **** ERROR  112
                    231   c219 := %12345678 / SIZEOF dB
             **** ERROR  101
                    232   c220 := %FFFFFFFF / 0
                    233   c221 := %FFFFFFFF / 1
                    234   c222 := %FFFFFFFF / 5
                    235   c223 := %FFFFFFFF / %7F
                    236   c224 := %FFFFFFFF / %FF
                    237   c225 := %FFFFFFFF / %7FFF
                    238   c226 := %FFFFFFFF / %FFFF
                    239   c227 := %FFFFFFFF / %8000
                    240   c228 := %FFFFFFFF / %12345678
                    241   c229 := %FFFFFFFF / 'A'
                    242   c230 := %FFFFFFFF / 'AB'
                    243   c231 := %FFFFFFFF / K
                    244   c232 := %FFFFFFFF / SIZEOF REC
                    245   c233 := %FFFFFFFF / xdat
             **** ERROR  112
                    246   c234 := %FFFFFFFF / other
             **** ERROR  112
                    247   c235 := %FFFFFFFF / 33
                    248   c236 := %FFFFFFFF / 16
                    249   c237 := %FFFFFFFF / 32
                    250   c238 := %FFFFFFFF / dA
             **** ERROR  112
                    251   c239 := %FFFFFFFF / dB
             **** ERROR  112
                    252   c240 := %FFFFFFFF / dZ
             **** ERROR  112
                    253   c241 := %FFFFFFFF / SIZEOF dB
             **** ERROR  101
                    254   c242 := 'A' / 0
                    255   c243 := 'A' / 1
                    256   c244 := 'A' / 5
                    257   c245 := 'A' / %7F
                    258   c246 := 'A' / %FF
                    259   c247 := 'A' / %7FFF
                    260   c248 := 'A' / %FFFF
                    261   c249 := 'A' / %8000
                    262   c250 := 'A' / %12345678
                    263   c251 := 'A' / 'A'
                    264   c252 := 'A' / 'AB'
                    265   c253 := 'A' / K
                    266   c254 := 'A' / SIZEOF REC
                    267   c255 := 'A' / xdat
             **** ERROR  112
                    268   c256 := 'A' / other
             **** ERROR  112
                    269   c257 := 'A' / 33
                    270   c258 := 'A' / 16
                    271   c259 := 'A' / 32
                    272   c260 := 'A' / dA
             **** ERROR  112
                    273   c261 := 'A' / dB
             **** ERROR  112
                    274   c262 := 'A' / dZ
             **** ERROR  112
                    275   c263 := 'A' / SIZEOF dB
             **** ERROR  101
                    276   c264 := 'AB' / 0
                    277   c265 := 'AB' / 1
                    278   c266 := 'AB' / 5
                    279   c267 := 'AB' / %7F
                    280   c268 := 'AB' / %FF
                    281   c269 := 'AB' / %7FFF
                    282   c270 := 'AB' / %FFFF
                    283   c271 := 'AB' / %8000
                    284   c272 := 'AB' / %12345678
                    285   c273 := 'AB' / 'A'
                    286   c274 := 'AB' / 'AB'
                    287   c275 := 'AB' / K
                    288   c276 := 'AB' / SIZEOF REC
                    289   c277 := 'AB' / xdat
             **** ERROR  112
                    290   c278 := 'AB' / other
             **** ERROR  112
                    291   c279 := 'AB' / 33
                    292   c280 := 'AB' / 16
                    293   c281 := 'AB' / 32
                    294   c282 := 'AB' / dA
             **** ERROR  112
                    295   c283 := 'AB' / dB
             **** ERROR  112
                    296   c284 := 'AB' / dZ
             **** ERROR  112
                    297   c285 := 'AB' / SIZEOF dB
             **** ERROR  101
                    298   c286 := K / 0
                    299   c287 := K / 1
                    300   c288 := K / 5
                    301   c289 := K / %7F
                    302   c290 := K / %FF
                    303   c291 := K / %7FFF
                    304   c292 := K / %FFFF
                    305   c293 := K / %8000
                    306   c294 := K / %12345678
                    307   c295 := K / 'A'
                    308   c296 := K / 'AB'
                    309   c297 := K / K
                    310   c298 := K / SIZEOF REC
                    311   c299 := K / xdat
             **** ERROR  112
                    312   c300 := K / other
             **** ERROR  112
                    313   c301 := K / 33
                    314   c302 := K / 16
                    315   c303 := K / 32
                    316   c304 := K / dA
             **** ERROR  112
                    317   c305 := K / dB
             **** ERROR  112
                    318   c306 := K / dZ
             **** ERROR  112
                    319   c307 := K / SIZEOF dB
             **** ERROR  101
                    320   c308 := KN / 0
                    321   c309 := KN / 1
                    322   c310 := KN / 5
                    323   c311 := KN / %7F
                    324   c312 := KN / %FF
                    325   c313 := KN / %7FFF
                    326   c314 := KN / %FFFF
                    327   c315 := KN / %8000
                    328   c316 := KN / %12345678
                    329   c317 := KN / 'A'
                    330   c318 := KN / 'AB'
                    331   c319 := KN / K
                    332   c320 := KN / SIZEOF REC
                    333   c321 := KN / xdat
             **** ERROR  112
                    334   c322 := KN / other
             **** ERROR  112
                    335   c323 := KN / 33
                    336   c324 := KN / 16
                    337   c325 := KN / 32
                    338   c326 := KN / dA
             **** ERROR  112
                    339   c327 := KN / dB
             **** ERROR  112
                    340   c328 := KN / dZ
             **** ERROR  112
                    341   c329 := KN / SIZEOF dB
             **** ERROR  101
                    342   c330 := SIZEOF REC / 0
                    343   c331 := SIZEOF REC / 1
                    344   c332 := SIZEOF REC / 5
                    345   c333 := SIZEOF REC / %7F
                    346   c334 := SIZEOF REC / %FF
                    347   c335 := SIZEOF REC / %7FFF
                    348   c336 := SIZEOF REC / %FFFF
                    349   c337 := SIZEOF REC / %8000
                    350   c338 := SIZEOF REC / %12345678
                    351   c339 := SIZEOF REC / 'A'
                    352   c340 := SIZEOF REC / 'AB'
                    353   c341 := SIZEOF REC / K
                    354   c342 := SIZEOF REC / SIZEOF REC
                    355   c343 := SIZEOF REC / xdat
             **** ERROR  112
                    356   c344 := SIZEOF REC / other
             **** ERROR  112
                    357   c345 := SIZEOF REC / 33
                    358   c346 := SIZEOF REC / 16
                    359   c347 := SIZEOF REC / 32
                    360   c348 := SIZEOF REC / dA
             **** ERROR  112
                    361   c349 := SIZEOF REC / dB
             **** ERROR  112
                    362   c350 := SIZEOF REC / dZ
             **** ERROR  112
                    363   c351 := SIZEOF REC / SIZEOF dB
             **** ERROR  101
                    364   c352 := xdat / 0
             **** ERROR  112
                    365   c353 := xdat / 1
             **** ERROR  112
                    366   c354 := xdat / 5
             **** ERROR  112
                    367   c355 := xdat / %7F
             **** ERROR  112
                    368   c356 := xdat / %FF
             **** ERROR  112
                    369   c357 := xdat / %7FFF
             **** ERROR  112
                    370   c358 := xdat / %FFFF
             **** ERROR  112
                    371   c359 := xdat / %8000
             **** ERROR  112
                    372   c360 := xdat / %12345678
             **** ERROR  112
                    373   c361 := xdat / 'A'
             **** ERROR  112
                    374   c362 := xdat / 'AB'
             **** ERROR  112
                    375   c363 := xdat / K
             **** ERROR  112
                    376   c364 := xdat / SIZEOF REC
             **** ERROR  112
                    377   c365 := xdat / xdat
             **** ERROR  112
                    378   c366 := xdat / other
             **** ERROR  112
                    379   c367 := xdat / 33
             **** ERROR  112
                    380   c368 := xdat / 16
             **** ERROR  112
                    381   c369 := xdat / 32
             **** ERROR  112
                    382   c370 := xdat / dA
             **** ERROR  112
                    383   c371 := xdat / dB
             **** ERROR  112
                    384   c372 := xdat / dZ
             **** ERROR  112
                    385   c373 := xdat / SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    386   c374 := other / 0
             **** ERROR  112
                    387   c375 := other / 1
             **** ERROR  112
                    388   c376 := other / 5
             **** ERROR  112
                    389   c377 := other / %7F
             **** ERROR  112
                    390   c378 := other / %FF
             **** ERROR  112
                    391   c379 := other / %7FFF
             **** ERROR  112
                    392   c380 := other / %FFFF
             **** ERROR  112
                    393   c381 := other / %8000
             **** ERROR  112
                    394   c382 := other / %12345678
             **** ERROR  112
                    395   c383 := other / 'A'
             **** ERROR  112
                    396   c384 := other / 'AB'
             **** ERROR  112
                    397   c385 := other / K
             **** ERROR  112
                    398   c386 := other / SIZEOF REC
             **** ERROR  112
                    399   c387 := other / xdat
             **** ERROR  112
                    400   c388 := other / other
             **** ERROR  112
                    401   c389 := other / 33
             **** ERROR  112
                    402   c390 := other / 16
             **** ERROR  112
                    403   c391 := other / 32
             **** ERROR  112
                    404   c392 := other / dA
             **** ERROR  112
                    405   c393 := other / dB
             **** ERROR  112
                    406   c394 := other / dZ
             **** ERROR  112
                    407   c395 := other / SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    408   c396 := 33 / 0
                    409   c397 := 33 / 1
                    410   c398 := 33 / 5
                    411   c399 := 33 / %7F
                    412   c400 := 33 / %FF
                    413   c401 := 33 / %7FFF
                    414   c402 := 33 / %FFFF
                    415   c403 := 33 / %8000
                    416   c404 := 33 / %12345678
                    417   c405 := 33 / 'A'
                    418   c406 := 33 / 'AB'
                    419   c407 := 33 / K
                    420   c408 := 33 / SIZEOF REC
                    421   c409 := 33 / xdat
             **** ERROR  112
                    422   c410 := 33 / other
             **** ERROR  112
                    423   c411 := 33 / 33
                    424   c412 := 33 / 16
                    425   c413 := 33 / 32
                    426   c414 := 33 / dA
             **** ERROR  112
                    427   c415 := 33 / dB
             **** ERROR  112
                    428   c416 := 33 / dZ
             **** ERROR  112
                    429   c417 := 33 / SIZEOF dB
             **** ERROR  101
                    430   c418 := 16 / 0
                    431   c419 := 16 / 1
                    432   c420 := 16 / 5
                    433   c421 := 16 / %7F
                    434   c422 := 16 / %FF
                    435   c423 := 16 / %7FFF
                    436   c424 := 16 / %FFFF
                    437   c425 := 16 / %8000
                    438   c426 := 16 / %12345678
                    439   c427 := 16 / 'A'
                    440   c428 := 16 / 'AB'
                    441   c429 := 16 / K
                    442   c430 := 16 / SIZEOF REC
                    443   c431 := 16 / xdat
             **** ERROR  112
                    444   c432 := 16 / other
             **** ERROR  112
                    445   c433 := 16 / 33
                    446   c434 := 16 / 16
                    447   c435 := 16 / 32
                    448   c436 := 16 / dA
             **** ERROR  112
                    449   c437 := 16 / dB
             **** ERROR  112
                    450   c438 := 16 / dZ
             **** ERROR  112
                    451   c439 := 16 / SIZEOF dB
             **** ERROR  101
                    452   c440 := 32 / 0
                    453   c441 := 32 / 1
                    454   c442 := 32 / 5
                    455   c443 := 32 / %7F
                    456   c444 := 32 / %FF
                    457   c445 := 32 / %7FFF
                    458   c446 := 32 / %FFFF
                    459   c447 := 32 / %8000
                    460   c448 := 32 / %12345678
                    461   c449 := 32 / 'A'
                    462   c450 := 32 / 'AB'
                    463   c451 := 32 / K
                    464   c452 := 32 / SIZEOF REC
                    465   c453 := 32 / xdat
             **** ERROR  112
                    466   c454 := 32 / other
             **** ERROR  112
                    467   c455 := 32 / 33
                    468   c456 := 32 / 16
                    469   c457 := 32 / 32
                    470   c458 := 32 / dA
             **** ERROR  112
                    471   c459 := 32 / dB
             **** ERROR  112
                    472   c460 := 32 / dZ
             **** ERROR  112
                    473   c461 := 32 / SIZEOF dB
             **** ERROR  101
                    474   c462 := dA / 0
             **** ERROR  112
                    475   c463 := dA / 1
             **** ERROR  112
                    476   c464 := dA / 5
             **** ERROR  112
                    477   c465 := dA / %7F
             **** ERROR  112
                    478   c466 := dA / %FF
             **** ERROR  112
                    479   c467 := dA / %7FFF
             **** ERROR  112
                    480   c468 := dA / %FFFF
             **** ERROR  112
                    481   c469 := dA / %8000
             **** ERROR  112
                    482   c470 := dA / %12345678
             **** ERROR  112
                    483   c471 := dA / 'A'
             **** ERROR  112
                    484   c472 := dA / 'AB'
             **** ERROR  112
                    485   c473 := dA / K
             **** ERROR  112
                    486   c474 := dA / SIZEOF REC
             **** ERROR  112
                    487   c475 := dA / xdat
             **** ERROR  112
                    488   c476 := dA / other
             **** ERROR  112
                    489   c477 := dA / 33
             **** ERROR  112
                    490   c478 := dA / 16
             **** ERROR  112
                    491   c479 := dA / 32
             **** ERROR  112
                    492   c480 := dA / dA
             **** ERROR  112
                    493   c481 := dA / dB
             **** ERROR  112
                    494   c482 := dA / dZ
             **** ERROR  112
                    495   c483 := dA / SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    496   c484 := dB / 0
             **** ERROR  112
                    497   c485 := dB / 1
             **** ERROR  112
                    498   c486 := dB / 5
             **** ERROR  112
                    499   c487 := dB / %7F
             **** ERROR  112
                    500   c488 := dB / %FF
             **** ERROR  112
                    501   c489 := dB / %7FFF
             **** ERROR  112
                    502   c490 := dB / %FFFF
             **** ERROR  112
                    503   c491 := dB / %8000
             **** ERROR  112
                    504   c492 := dB / %12345678
             **** ERROR  112
                    505   c493 := dB / 'A'
             **** ERROR  112
                    506   c494 := dB / 'AB'
             **** ERROR  112
                    507   c495 := dB / K
             **** ERROR  112
                    508   c496 := dB / SIZEOF REC
             **** ERROR  112
                    509   c497 := dB / xdat
             **** ERROR  112
                    510   c498 := dB / other
             **** ERROR  112
                    511   c499 := dB / 33
             **** ERROR  112
                    512   c500 := dB / 16
             **** ERROR  112
                    513   c501 := dB / 32
             **** ERROR  112
                    514   c502 := dB / dA
             **** ERROR  112
                    515   c503 := dB / dB
             **** ERROR  112
                    516   c504 := dB / dZ
             **** ERROR  112
                    517   c505 := dB / SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    518   c506 := dZ / 0
             **** ERROR  112
                    519   c507 := dZ / 1
             **** ERROR  112
                    520   c508 := dZ / 5
             **** ERROR  112
                    521   c509 := dZ / %7F
             **** ERROR  112
                    522   c510 := dZ / %FF
             **** ERROR  112
                    523   c511 := dZ / %7FFF
             **** ERROR  112
                    524   c512 := dZ / %FFFF
             **** ERROR  112
                    525   c513 := dZ / %8000
             **** ERROR  112
                    526   c514 := dZ / %12345678
             **** ERROR  112
                    527   c515 := dZ / 'A'
             **** ERROR  112
                    528   c516 := dZ / 'AB'
             **** ERROR  112
                    529   c517 := dZ / K
             **** ERROR  112
                    530   c518 := dZ / SIZEOF REC
             **** ERROR  112
                    531   c519 := dZ / xdat
             **** ERROR  112
                    532   c520 := dZ / other
             **** ERROR  112
                    533   c521 := dZ / 33
             **** ERROR  112
                    534   c522 := dZ / 16
             **** ERROR  112
                    535   c523 := dZ / 32
             **** ERROR  112
                    536   c524 := dZ / dA
             **** ERROR  112
                    537   c525 := dZ / dB
             **** ERROR  112
                    538   c526 := dZ / dZ
             **** ERROR  112
                    539   c527 := dZ / SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    540   c528 := SIZEOF dB / 0
             **** ERROR  101
                    541   c529 := SIZEOF dB / 1
             **** ERROR  101
                    542   c530 := SIZEOF dB / 5
             **** ERROR  101
                    543   c531 := SIZEOF dB / %7F
             **** ERROR  101
                    544   c532 := SIZEOF dB / %FF
             **** ERROR  101
                    545   c533 := SIZEOF dB / %7FFF
             **** ERROR  101
                    546   c534 := SIZEOF dB / %FFFF
             **** ERROR  101
                    547   c535 := SIZEOF dB / %8000
             **** ERROR  101
                    548   c536 := SIZEOF dB / %12345678
             **** ERROR  101
                    549   c537 := SIZEOF dB / 'A'
             **** ERROR  101
                    550   c538 := SIZEOF dB / 'AB'
             **** ERROR  101
                    551   c539 := SIZEOF dB / K
             **** ERROR  101
                    552   c540 := SIZEOF dB / SIZEOF REC
             **** ERROR  101
                    553   c541 := SIZEOF dB / xdat
             **** ERROR  101
             **** ERROR  112
                    554   c542 := SIZEOF dB / other
             **** ERROR  101
             **** ERROR  112
                    555   c543 := SIZEOF dB / 33
             **** ERROR  101
                    556   c544 := SIZEOF dB / 16
             **** ERROR  101
                    557   c545 := SIZEOF dB / 32
             **** ERROR  101
                    558   c546 := SIZEOF dB / dA
             **** ERROR  101
             **** ERROR  112
                    559   c547 := SIZEOF dB / dB
             **** ERROR  101
             **** ERROR  112
                    560   c548 := SIZEOF dB / dZ
             **** ERROR  101
             **** ERROR  112
                    561   c549 := SIZEOF dB / SIZEOF dB
             **** ERROR  101
                    562 GLOBAL
0002                563   dA WORD
0004                564   dB ARRAY [3 WORD]
                    565 GLOBAL
0000                566 tproc PROCEDURE
                    567 ENTRY
                    568 back:
0000 1404  0000     569   ldl rr4,#c000
0004 0000  
0006 1404  0000     570   ldl rr4,#c001
000A 0000  
000C 1404  0000     571   ldl rr4,#c002
0010 0000  
0012 1404  0000     572   ldl rr4,#c003
0016 0000  
0018 1404  0000     573   ldl rr4,#c004
001C 0000  
001E 1404  0000     574   ldl rr4,#c005
0022 0000  
0024 1404  0000     575   ldl rr4,#c006
0028 0000  
002A 1404  0000     576   ldl rr4,#c007
002E 0000  
0030 1404  0000     577   ldl rr4,#c008
0034 0000  
0036 1404  0000     578   ldl rr4,#c009
003A 0000  
003C 1404  0000     579   ldl rr4,#c010
0040 0000  
0042 1404  0000     580   ldl rr4,#c011
0046 0000  
0048 1404  0000     581   ldl rr4,#c012
004C 0000  
004E 1404  0000     582   ldl rr4,#c013
0052 0000  
0054 1404  0000     583   ldl rr4,#c014
0058 0000  
005A 1404  0000     584   ldl rr4,#c015
005E 0000  
0060 1404  0000     585   ldl rr4,#c016
0064 0000  
0066 1404  0000     586   ldl rr4,#c017
006A 0000  
006C 1404  0000     587   ldl rr4,#c018
0070 0000  
0072 1404  0000     588   ldl rr4,#c019
0076 0000  
0078 1404  0000     589   ldl rr4,#c020
007C 0000  
007E 1404  0000     590   ldl rr4,#c021
0082 0000  
0084 1404  0000     591   ldl rr4,#c022
0088 0001  
008A 1404  0000     592   ldl rr4,#c023
008E 0001  
0090 1404  0000     593   ldl rr4,#c024
0094 0000  
0096 1404  0000     594   ldl rr4,#c025
009A 0000  
009C 1404  0000     595   ldl rr4,#c026
00A0 0000  
00A2 1404  0000     596   ldl rr4,#c027
00A6 0000  
00A8 1404  0000     597   ldl rr4,#c028
00AC 0000  
00AE 1404  0000     598   ldl rr4,#c029
00B2 0000  
00B4 1404  0000     599   ldl rr4,#c030
00B8 0000  
00BA 1404  0000     600   ldl rr4,#c031
00BE 0000  
00C0 1404  0000     601   ldl rr4,#c032
00C4 0000  
00C6 1404  0000     602   ldl rr4,#c033
00CA 0000  
00CC 1404  0000     603   ldl rr4,#c034
00D0 0000  
00D2 1404  0000     604   ldl rr4,#c035
00D6 0000  
00D8 1404  0000     605   ldl rr4,#c036
00DC 0000  
00DE 1404  0000     606   ldl rr4,#c037
00E2 0000  
00E4 1404  0000     607   ldl rr4,#c038
00E8 0000  
00EA 1404  0000     608   ldl rr4,#c039
00EE 0000  
00F0 1404  0000     609   ldl rr4,#c040
00F4 0000  
00F6 1404  0000     610   ldl rr4,#c041
00FA 0000  
00FC 1404  0000     611   ldl rr4,#c042
0100 0000  
0102 1404  0000     612   ldl rr4,#c043
0106 0001  
0108 1404  0000     613   ldl rr4,#c044
010C 0005  
010E 1404  0000     614   ldl rr4,#c045
0112 0005  
0114 1404  0000     615   ldl rr4,#c046
0118 0001  
011A 1404  0000     616   ldl rr4,#c047
011E 0000  
0120 1404  0000     617   ldl rr4,#c048
0124 0000  
0126 1404  0000     618   ldl rr4,#c049
012A 0000  
012C 1404  0000     619   ldl rr4,#c050
0130 0000  
0132 1404  0000     620   ldl rr4,#c051
0136 0000  
0138 1404  0000     621   ldl rr4,#c052
013C 0000  
013E 1404  0000     622   ldl rr4,#c053
0142 0000  
0144 1404  0000     623   ldl rr4,#c054
0148 0000  
014A 1404  0000     624   ldl rr4,#c055
014E 0000  
0150 1404  0000     625   ldl rr4,#c056
0154 0000  
0156 1404  0000     626   ldl rr4,#c057
015A 0000  
015C 1404  0000     627   ldl rr4,#c058
0160 0000  
0162 1404  0000     628   ldl rr4,#c059
0166 0000  
0168 1404  0000     629   ldl rr4,#c060
016C 0000  
016E 1404  0000     630   ldl rr4,#c061
0172 0000  
0174 1404  0000     631   ldl rr4,#c062
0178 0000  
017A 1404  0000     632   ldl rr4,#c063
017E 0000  
0180 1404  0000     633   ldl rr4,#c064
0184 0000  
0186 1404  0000     634   ldl rr4,#c065
018A 0005  
018C 1404  FFFF     635   ldl rr4,#c066
0190 FFFB  
0192 1404  FFFF     636   ldl rr4,#c067
0196 FFFB  
0198 1404  3333     637   ldl rr4,#c068
019C 3332  
019E 1404  0204     638   ldl rr4,#c069
01A2 0810  
01A4 1404  0101     639   ldl rr4,#c070
01A8 0100  
01AA 1404  0002     640   ldl rr4,#c071
01AE 0003  
01B0 1404  0001     641   ldl rr4,#c072
01B4 0000  
01B6 1404  0001     642   ldl rr4,#c073
01BA FFFF  
01BC 1404  0000     643   ldl rr4,#c074
01C0 000E  
01C2 1404  03F0     644   ldl rr4,#c075
01C6 3F03  
01C8 1404  0003     645   ldl rr4,#c076
01CC EC43  
01CE 1404  2492     646   ldl rr4,#c077
01D2 4923  
01D4 1404  1FFF     647   ldl rr4,#c078
01D8 FFFF  
01DA 1404  0000     648   ldl rr4,#c079
01DE 0000  
01E0 1404  0000     649   ldl rr4,#c080
01E4 0000  
01E6 1404  07C1     650   ldl rr4,#c081
01EA F07B  
01EC 1404  0FFF     651   ldl rr4,#c082
01F0 FFFF  
01F2 1404  07FF     652   ldl rr4,#c083
01F6 FFFF  
01F8 1404  0000     653   ldl rr4,#c084
01FC 0000  
01FE 1404  0000     654   ldl rr4,#c085
0202 0000  
0204 1404  0000     655   ldl rr4,#c086
0208 0000  
020A 1404  FFFF     656   ldl rr4,#c087
020E FFFB  
0210 1404  0000     657   ldl rr4,#c088
0214 007F  
0216 1404  0000     658   ldl rr4,#c089
021A 007F  
021C 1404  0000     659   ldl rr4,#c090
0220 0019  
0222 1404  0000     660   ldl rr4,#c091
0226 0001  
0228 1404  0000     661   ldl rr4,#c092
022C 0000  
022E 1404  0000     662   ldl rr4,#c093
0232 0000  
0234 1404  0000     663   ldl rr4,#c094
0238 0000  
023A 1404  0000     664   ldl rr4,#c095
023E 0000  
0240 1404  0000     665   ldl rr4,#c096
0244 0000  
0246 1404  0000     666   ldl rr4,#c097
024A 0001  
024C 1404  0000     667   ldl rr4,#c098
0250 0000  
0252 1404  0000     668   ldl rr4,#c099
0256 0012  
0258 1404  0000     669   ldl rr4,#c100
025C 000F  
025E 1404  0000     670   ldl rr4,#c101
0262 0000  
0264 1404  0000     671   ldl rr4,#c102
0268 0000  
026A 1404  0000     672   ldl rr4,#c103
026E 0003  
0270 1404  0000     673   ldl rr4,#c104
0274 0007  
0276 1404  0000     674   ldl rr4,#c105
027A 0003  
027C 1404  0000     675   ldl rr4,#c106
0280 0000  
0282 1404  0000     676   ldl rr4,#c107
0286 0000  
0288 1404  0000     677   ldl rr4,#c108
028C 0000  
028E 1404  0000     678   ldl rr4,#c109
0292 007F  
0294 1404  0000     679   ldl rr4,#c110
0298 00FF  
029A 1404  0000     680   ldl rr4,#c111
029E 00FF  
02A0 1404  0000     681   ldl rr4,#c112
02A4 0033  
02A6 1404  0000     682   ldl rr4,#c113
02AA 0002  
02AC 1404  0000     683   ldl rr4,#c114
02B0 0001  
02B2 1404  0000     684   ldl rr4,#c115
02B6 0000  
02B8 1404  0000     685   ldl rr4,#c116
02BC 0000  
02BE 1404  0000     686   ldl rr4,#c117
02C2 0000  
02C4 1404  0000     687   ldl rr4,#c118
02C8 0000  
02CA 1404  0000     688   ldl rr4,#c119
02CE 0003  
02D0 1404  0000     689   ldl rr4,#c120
02D4 0000  
02D6 1404  0000     690   ldl rr4,#c121
02DA 0024  
02DC 1404  0000     691   ldl rr4,#c122
02E0 001F  
02E2 1404  0000     692   ldl rr4,#c123
02E6 0000  
02E8 1404  0000     693   ldl rr4,#c124
02EC 0000  
02EE 1404  0000     694   ldl rr4,#c125
02F2 0007  
02F4 1404  0000     695   ldl rr4,#c126
02F8 000F  
02FA 1404  0000     696   ldl rr4,#c127
02FE 0007  
0300 1404  0000     697   ldl rr4,#c128
0304 0000  
0306 1404  0000     698   ldl rr4,#c129
030A 0000  
030C 1404  0000     699   ldl rr4,#c130
0310 0000  
0312 1404  0000     700   ldl rr4,#c131
0316 00FF  
0318 1404  0000     701   ldl rr4,#c132
031C 7FFF  
031E 1404  0000     702   ldl rr4,#c133
0322 7FFF  
0324 1404  0000     703   ldl rr4,#c134
0328 1999  
032A 1404  0000     704   ldl rr4,#c135
032E 0102  
0330 1404  0000     705   ldl rr4,#c136
0334 0080  
0336 1404  0000     706   ldl rr4,#c137
033A 0001  
033C 1404  0000     707   ldl rr4,#c138
0340 0000  
0342 1404  0000     708   ldl rr4,#c139
0346 0000  
0348 1404  0000     709   ldl rr4,#c140
034C 0000  
034E 1404  0000     710   ldl rr4,#c141
0352 01F8  
0354 1404  0000     711   ldl rr4,#c142
0358 0001  
035A 1404  0000     712   ldl rr4,#c143
035E 1249  
0360 1404  0000     713   ldl rr4,#c144
0364 0FFF  
0366 1404  0000     714   ldl rr4,#c145
036A 0000  
036C 1404  0000     715   ldl rr4,#c146
0370 0000  
0372 1404  0000     716   ldl rr4,#c147
0376 03E0  
0378 1404  0000     717   ldl rr4,#c148
037C 07FF  
037E 1404  0000     718   ldl rr4,#c149
0382 03FF  
0384 1404  0000     719   ldl rr4,#c150
0388 0000  
038A 1404  0000     720   ldl rr4,#c151
038E 0000  
0390 1404  0000     721   ldl rr4,#c152
0394 0000  
0396 1404  0000     722   ldl rr4,#c153
039A 7FFF  
039C 1404  0000     723   ldl rr4,#c154
03A0 FFFF  
03A2 1404  0000     724   ldl rr4,#c155
03A6 FFFF  
03A8 1404  0000     725   ldl rr4,#c156
03AC 3333  
03AE 1404  0000     726   ldl rr4,#c157
03B2 0204  
03B4 1404  0000     727   ldl rr4,#c158
03B8 0101  
03BA 1404  0000     728   ldl rr4,#c159
03BE 0002  
03C0 1404  0000     729   ldl rr4,#c160
03C4 0001  
03C6 1404  0000     730   ldl rr4,#c161
03CA 0001  
03CC 1404  0000     731   ldl rr4,#c162
03D0 0000  
03D2 1404  0000     732   ldl rr4,#c163
03D6 03F0  
03D8 1404  0000     733   ldl rr4,#c164
03DC 0003  
03DE 1404  0000     734   ldl rr4,#c165
03E2 2492  
03E4 1404  0000     735   ldl rr4,#c166
03E8 1FFF  
03EA 1404  0000     736   ldl rr4,#c167
03EE 0000  
03F0 1404  0000     737   ldl rr4,#c168
03F4 0000  
03F6 1404  0000     738   ldl rr4,#c169
03FA 07C1  
03FC 1404  0000     739   ldl rr4,#c170
0400 0FFF  
0402 1404  0000     740   ldl rr4,#c171
0406 07FF  
0408 1404  0000     741   ldl rr4,#c172
040C 0000  
040E 1404  0000     742   ldl rr4,#c173
0412 0000  
0414 1404  0000     743   ldl rr4,#c174
0418 0000  
041A 1404  0000     744   ldl rr4,#c175
041E FFFF  
0420 1404  0000     745   ldl rr4,#c176
0424 8000  
0426 1404  0000     746   ldl rr4,#c177
042A 8000  
042C 1404  0000     747   ldl rr4,#c178
0430 1999  
0432 1404  0000     748   ldl rr4,#c179
0436 0102  
0438 1404  0000     749   ldl rr4,#c180
043C 0080  
043E 1404  0000     750   ldl rr4,#c181
0442 0001  
0444 1404  0000     751   ldl rr4,#c182
0448 0000  
044A 1404  0000     752   ldl rr4,#c183
044E 0001  
0450 1404  0000     753   ldl rr4,#c184
0454 0000  
0456 1404  0000     754   ldl rr4,#c185
045A 01F8  
045C 1404  0000     755   ldl rr4,#c186
0460 0001  
0462 1404  0000     756   ldl rr4,#c187
0466 1249  
0468 1404  0000     757   ldl rr4,#c188
046C 1000  
046E 1404  0000     758   ldl rr4,#c189
0472 0000  
0474 1404  0000     759   ldl rr4,#c190
0478 0000  
047A 1404  0000     760   ldl rr4,#c191
047E 03E0  
0480 1404  0000     761   ldl rr4,#c192
0484 0800  
0486 1404  0000     762   ldl rr4,#c193
048A 0400  
048C 1404  0000     763   ldl rr4,#c194
0490 0000  
0492 1404  0000     764   ldl rr4,#c195
0496 0000  
0498 1404  0000     765   ldl rr4,#c196
049C 0000  
049E 1404  0000     766   ldl rr4,#c197
04A2 8000  
04A4 1404  1234     767   ldl rr4,#c198
04A8 5678  
04AA 1404  1234     768   ldl rr4,#c199
04AE 5678  
04B0 1404  03A4     769   ldl rr4,#c200
04B4 114B  
04B6 1404  0024     770   ldl rr4,#c201
04BA B211  
04BC 1404  0012     771   ldl rr4,#c202
04C0 469D  
04C2 1404  0000     772   ldl rr4,#c203
04C6 2468  
04C8 1404  0000     773   ldl rr4,#c204
04CC 1234  
04CE 1404  0000     774   ldl rr4,#c205
04D2 2468  
04D4 1404  0000     775   ldl rr4,#c206
04D8 0001  
04DA 1404  0047     776   ldl rr4,#c207
04DE B28F  
04E0 1404  0000     777   ldl rr4,#c208
04E4 476A  
04E6 1404  0299     778   ldl rr4,#c209
04EA C335  
04EC 1404  0246     779   ldl rr4,#c210
04F0 8ACF  
04F2 1404  0000     780   ldl rr4,#c211
04F6 0000  
04F8 1404  0000     781   ldl rr4,#c212
04FC 0000  
04FE 1404  008D     782   ldl rr4,#c213
0502 38EC  
0504 1404  0123     783   ldl rr4,#c214
0508 4567  
050A 1404  0091     784   ldl rr4,#c215
050E A2B3  
0510 1404  0000     785   ldl rr4,#c216
0514 0000  
0516 1404  0000     786   ldl rr4,#c217
051A 0000  
051C 1404  0000     787   ldl rr4,#c218
0520 0000  
0522 1404  1234     788   ldl rr4,#c219
0526 5678  
0528 1404  FFFF     789   ldl rr4,#c220
052C FFFF  
052E 1404  FFFF     790   ldl rr4,#c221
0532 FFFF  
0534 1404  3333     791   ldl rr4,#c222
0538 3333  
053A 1404  0204     792   ldl rr4,#c223
053E 0810  
0540 1404  0101     793   ldl rr4,#c224
0544 0101  
0546 1404  0002     794   ldl rr4,#c225
054A 0004  
054C 1404  0001     795   ldl rr4,#c226
0550 0001  
0552 1404  0001     796   ldl rr4,#c227
0556 FFFF  
0558 1404  0000     797   ldl rr4,#c228
055C 000E  
055E 1404  03F0     798   ldl rr4,#c229
0562 3F03  
0564 1404  0003     799   ldl rr4,#c230
0568 EC43  
056A 1404  2492     800   ldl rr4,#c231
056E 4924  
0570 1404  1FFF     801   ldl rr4,#c232
0574 FFFF  
0576 1404  0000     802   ldl rr4,#c233
057A 0000  
057C 1404  0000     803   ldl rr4,#c234
0580 0000  
0582 1404  07C1     804   ldl rr4,#c235
0586 F07C  
0588 1404  0FFF     805   ldl rr4,#c236
058C FFFF  
058E 1404  07FF     806   ldl rr4,#c237
0592 FFFF  
0594 1404  0000     807   ldl rr4,#c238
0598 0000  
059A 1404  0000     808   ldl rr4,#c239
059E 0000  
05A0 1404  0000     809   ldl rr4,#c240
05A4 0000  
05A6 1404  FFFF     810   ldl rr4,#c241
05AA FFFF  
05AC 1404  0000     811   ldl rr4,#c242
05B0 0041  
05B2 1404  0000     812   ldl rr4,#c243
05B6 0041  
05B8 1404  0000     813   ldl rr4,#c244
05BC 000D  
05BE 1404  0000     814   ldl rr4,#c245
05C2 0000  
05C4 1404  0000     815   ldl rr4,#c246
05C8 0000  
05CA 1404  0000     816   ldl rr4,#c247
05CE 0000  
05D0 1404  0000     817   ldl rr4,#c248
05D4 0000  
05D6 1404  0000     818   ldl rr4,#c249
05DA 0000  
05DC 1404  0000     819   ldl rr4,#c250
05E0 0000  
05E2 1404  0000     820   ldl rr4,#c251
05E6 0001  
05E8 1404  0000     821   ldl rr4,#c252
05EC 0000  
05EE 1404  0000     822   ldl rr4,#c253
05F2 0009  
05F4 1404  0000     823   ldl rr4,#c254
05F8 0008  
05FA 1404  0000     824   ldl rr4,#c255
05FE 0000  
0600 1404  0000     825   ldl rr4,#c256
0604 0000  
0606 1404  0000     826   ldl rr4,#c257
060A 0001  
060C 1404  0000     827   ldl rr4,#c258
0610 0004  
0612 1404  0000     828   ldl rr4,#c259
0616 0002  
0618 1404  0000     829   ldl rr4,#c260
061C 0000  
061E 1404  0000     830   ldl rr4,#c261
0622 0000  
0624 1404  0000     831   ldl rr4,#c262
0628 0000  
062A 1404  0000     832   ldl rr4,#c263
062E 0041  
0630 1404  0000     833   ldl rr4,#c264
0634 4142  
0636 1404  0000     834   ldl rr4,#c265
063A 4142  
063C 1404  0000     835   ldl rr4,#c266
0640 0D0D  
0642 1404  0000     836   ldl rr4,#c267
0646 0083  
0648 1404  0000     837   ldl rr4,#c268
064C 0041  
064E 1404  0000     838   ldl rr4,#c269
0652 0000  
0654 1404  0000     839   ldl rr4,#c270
0658 0000  
065A 1404  0000     840   ldl rr4,#c271
065E 0000  
0660 1404  0000     841   ldl rr4,#c272
0664 0000  
0666 1404  0000     842   ldl rr4,#c273
066A 0101  
066C 1404  0000     843   ldl rr4,#c274
0670 0001  
0672 1404  0000     844   ldl rr4,#c275
0676 0952  
0678 1404  0000     845   ldl rr4,#c276
067C 0828  
067E 1404  0000     846   ldl rr4,#c277
0682 0000  
0684 1404  0000     847   ldl rr4,#c278
0688 0000  
068A 1404  0000     848   ldl rr4,#c279
068E 01FA  
0690 1404  0000     849   ldl rr4,#c280
0694 0414  
0696 1404  0000     850   ldl rr4,#c281
069A 020A  
069C 1404  0000     851   ldl rr4,#c282
06A0 0000  
06A2 1404  0000     852   ldl rr4,#c283
06A6 0000  
06A8 1404  0000     853   ldl rr4,#c284
06AC 0000  
06AE 1404  0000     854   ldl rr4,#c285
06B2 4142  
06B4 1404  0000     855   ldl rr4,#c286
06B8 0007  
06BA 1404  0000     856   ldl rr4,#c287
06BE 0007  
06C0 1404  0000     857   ldl rr4,#c288
06C4 0001  
06C6 1404  0000     858   ldl rr4,#c289
06CA 0000  
06CC 1404  0000     859   ldl rr4,#c290
06D0 0000  
06D2 1404  0000     860   ldl rr4,#c291
06D6 0000  
06D8 1404  0000     861   ldl rr4,#c292
06DC 0000  
06DE 1404  0000     862   ldl rr4,#c293
06E2 0000  
06E4 1404  0000     863   ldl rr4,#c294
06E8 0000  
06EA 1404  0000     864   ldl rr4,#c295
06EE 0000  
06F0 1404  0000     865   ldl rr4,#c296
06F4 0000  
06F6 1404  0000     866   ldl rr4,#c297
06FA 0001  
06FC 1404  0000     867   ldl rr4,#c298
0700 0000  
0702 1404  0000     868   ldl rr4,#c299
0706 0000  
0708 1404  0000     869   ldl rr4,#c300
070C 0000  
070E 1404  0000     870   ldl rr4,#c301
0712 0000  
0714 1404  0000     871   ldl rr4,#c302
0718 0000  
071A 1404  0000     872   ldl rr4,#c303
071E 0000  
0720 1404  0000     873   ldl rr4,#c304
0724 0000  
0726 1404  0000     874   ldl rr4,#c305
072A 0000  
072C 1404  0000     875   ldl rr4,#c306
0730 0000  
0732 1404  0000     876   ldl rr4,#c307
0736 0007  
0738 1404  FFFF     877   ldl rr4,#c308
073C FFFD  
073E 1404  FFFF     878   ldl rr4,#c309
0742 FFFD  
0744 1404  3333     879   ldl rr4,#c310
0748 3332  
074A 1404  0204     880   ldl rr4,#c311
074E 0810  
0750 1404  0101     881   ldl rr4,#c312
0754 0100  
0756 1404  0002     882   ldl rr4,#c313
075A 0004  
075C 1404  0001     883   ldl rr4,#c314
0760 0000  
0762 1404  0001     884   ldl rr4,#c315
0766 FFFF  
0768 1404  0000     885   ldl rr4,#c316
076C 000E  
076E 1404  03F0     886   ldl rr4,#c317
0772 3F03  
0774 1404  0003     887   ldl rr4,#c318
0778 EC43  
077A 1404  2492     888   ldl rr4,#c319
077E 4924  
0780 1404  1FFF     889   ldl rr4,#c320
0784 FFFF  
0786 1404  0000     890   ldl rr4,#c321
078A 0000  
078C 1404  0000     891   ldl rr4,#c322
0790 0000  
0792 1404  07C1     892   ldl rr4,#c323
0796 F07C  
0798 1404  0FFF     893   ldl rr4,#c324
079C FFFF  
079E 1404  07FF     894   ldl rr4,#c325
07A2 FFFF  
07A4 1404  0000     895   ldl rr4,#c326
07A8 0000  
07AA 1404  0000     896   ldl rr4,#c327
07AE 0000  
07B0 1404  0000     897   ldl rr4,#c328
07B4 0000  
07B6 1404  FFFF     898   ldl rr4,#c329
07BA FFFD  
07BC 1404  0000     899   ldl rr4,#c330
07C0 0008  
07C2 1404  0000     900   ldl rr4,#c331
07C6 0008  
07C8 1404  0000     901   ldl rr4,#c332
07CC 0001  
07CE 1404  0000     902   ldl rr4,#c333
07D2 0000  
07D4 1404  0000     903   ldl rr4,#c334
07D8 0000  
07DA 1404  0000     904   ldl rr4,#c335
07DE 0000  
07E0 1404  0000     905   ldl rr4,#c336
07E4 0000  
07E6 1404  0000     906   ldl rr4,#c337
07EA 0000  
07EC 1404  0000     907   ldl rr4,#c338
07F0 0000  
07F2 1404  0000     908   ldl rr4,#c339
07F6 0000  
07F8 1404  0000     909   ldl rr4,#c340
07FC 0000  
07FE 1404  0000     910   ldl rr4,#c341
0802 0001  
0804 1404  0000     911   ldl rr4,#c342
0808 0001  
080A 1404  0000     912   ldl rr4,#c343
080E 0000  
0810 1404  0000     913   ldl rr4,#c344
0814 0000  
0816 1404  0000     914   ldl rr4,#c345
081A 0000  
081C 1404  0000     915   ldl rr4,#c346
0820 0000  
0822 1404  0000     916   ldl rr4,#c347
0826 0000  
0828 1404  0000     917   ldl rr4,#c348
082C 0000  
082E 1404  0000     918   ldl rr4,#c349
0832 0000  
0834 1404  0000     919   ldl rr4,#c350
0838 0000  
083A 1404  0000     920   ldl rr4,#c351
083E 0008  
0840 1404  0000     921   ldl rr4,#c352
0844 0000  
0846 1404  0000     922   ldl rr4,#c353
084A 0000  
084C 1404  0000     923   ldl rr4,#c354
0850 0000  
0852 1404  0000     924   ldl rr4,#c355
0856 0000  
0858 1404  0000     925   ldl rr4,#c356
085C 0000  
085E 1404  0000     926   ldl rr4,#c357
0862 0000  
0864 1404  0000     927   ldl rr4,#c358
0868 0000  
086A 1404  0000     928   ldl rr4,#c359
086E 0000  
0870 1404  0000     929   ldl rr4,#c360
0874 0000  
0876 1404  0000     930   ldl rr4,#c361
087A 0000  
087C 1404  0000     931   ldl rr4,#c362
0880 0000  
0882 1404  0000     932   ldl rr4,#c363
0886 0000  
0888 1404  0000     933   ldl rr4,#c364
088C 0000  
088E 1404  0000     934   ldl rr4,#c365
0892 0000  
0894 1404  0000     935   ldl rr4,#c366
0898 0000  
089A 1404  0000     936   ldl rr4,#c367
089E 0000  
08A0 1404  0000     937   ldl rr4,#c368
08A4 0000  
08A6 1404  0000     938   ldl rr4,#c369
08AA 0000  
08AC 1404  0000     939   ldl rr4,#c370
08B0 0000  
08B2 1404  0000     940   ldl rr4,#c371
08B6 0000  
08B8 1404  0000     941   ldl rr4,#c372
08BC 0000  
08BE 1404  0000     942   ldl rr4,#c373
08C2 0000  
08C4 1404  0000     943   ldl rr4,#c374
08C8 0000  
08CA 1404  0000     944   ldl rr4,#c375
08CE 0000  
08D0 1404  0000     945   ldl rr4,#c376
08D4 0000  
08D6 1404  0000     946   ldl rr4,#c377
08DA 0000  
08DC 1404  0000     947   ldl rr4,#c378
08E0 0000  
08E2 1404  0000     948   ldl rr4,#c379
08E6 0000  
08E8 1404  0000     949   ldl rr4,#c380
08EC 0000  
08EE 1404  0000     950   ldl rr4,#c381
08F2 0000  
08F4 1404  0000     951   ldl rr4,#c382
08F8 0000  
08FA 1404  0000     952   ldl rr4,#c383
08FE 0000  
0900 1404  0000     953   ldl rr4,#c384
0904 0000  
0906 1404  0000     954   ldl rr4,#c385
090A 0000  
090C 1404  0000     955   ldl rr4,#c386
0910 0000  
0912 1404  0000     956   ldl rr4,#c387
0916 0000  
0918 1404  0000     957   ldl rr4,#c388
091C 0000  
091E 1404  0000     958   ldl rr4,#c389
0922 0000  
0924 1404  0000     959   ldl rr4,#c390
0928 0000  
092A 1404  0000     960   ldl rr4,#c391
092E 0000  
0930 1404  0000     961   ldl rr4,#c392
0934 0000  
0936 1404  0000     962   ldl rr4,#c393
093A 0000  
093C 1404  0000     963   ldl rr4,#c394
0940 0000  
0942 1404  0000     964   ldl rr4,#c395
0946 0000  
0948 1404  0000     965   ldl rr4,#c396
094C 0021  
094E 1404  0000     966   ldl rr4,#c397
0952 0021  
0954 1404  0000     967   ldl rr4,#c398
0958 0006  
095A 1404  0000     968   ldl rr4,#c399
095E 0000  
0960 1404  0000     969   ldl rr4,#c400
0964 0000  
0966 1404  0000     970   ldl rr4,#c401
096A 0000  
096C 1404  0000     971   ldl rr4,#c402
0970 0000  
0972 1404  0000     972   ldl rr4,#c403
0976 0000  
0978 1404  0000     973   ldl rr4,#c404
097C 0000  
097E 1404  0000     974   ldl rr4,#c405
0982 0000  
0984 1404  0000     975   ldl rr4,#c406
0988 0000  
098A 1404  0000     976   ldl rr4,#c407
098E 0004  
0990 1404  0000     977   ldl rr4,#c408
0994 0004  
0996 1404  0000     978   ldl rr4,#c409
099A 0000  
099C 1404  0000     979   ldl rr4,#c410
09A0 0000  
09A2 1404  0000     980   ldl rr4,#c411
09A6 0001  
09A8 1404  0000     981   ldl rr4,#c412
09AC 0002  
09AE 1404  0000     982   ldl rr4,#c413
09B2 0001  
09B4 1404  0000     983   ldl rr4,#c414
09B8 0000  
09BA 1404  0000     984   ldl rr4,#c415
09BE 0000  
09C0 1404  0000     985   ldl rr4,#c416
09C4 0000  
09C6 1404  0000     986   ldl rr4,#c417
09CA 0021  
09CC 1404  0000     987   ldl rr4,#c418
09D0 0010  
09D2 1404  0000     988   ldl rr4,#c419
09D6 0010  
09D8 1404  0000     989   ldl rr4,#c420
09DC 0003  
09DE 1404  0000     990   ldl rr4,#c421
09E2 0000  
09E4 1404  0000     991   ldl rr4,#c422
09E8 0000  
09EA 1404  0000     992   ldl rr4,#c423
09EE 0000  
09F0 1404  0000     993   ldl rr4,#c424
09F4 0000  
09F6 1404  0000     994   ldl rr4,#c425
09FA 0000  
09FC 1404  0000     995   ldl rr4,#c426
0A00 0000  
0A02 1404  0000     996   ldl rr4,#c427
0A06 0000  
0A08 1404  0000     997   ldl rr4,#c428
0A0C 0000  
0A0E 1404  0000     998   ldl rr4,#c429
0A12 0002  
0A14 1404  0000     999   ldl rr4,#c430
0A18 0002  
0A1A 1404  0000    1000   ldl rr4,#c431
0A1E 0000  
0A20 1404  0000    1001   ldl rr4,#c432
0A24 0000  
0A26 1404  0000    1002   ldl rr4,#c433
0A2A 0000  
0A2C 1404  0000    1003   ldl rr4,#c434
0A30 0001  
0A32 1404  0000    1004   ldl rr4,#c435
0A36 0000  
0A38 1404  0000    1005   ldl rr4,#c436
0A3C 0000  
0A3E 1404  0000    1006   ldl rr4,#c437
0A42 0000  
0A44 1404  0000    1007   ldl rr4,#c438
0A48 0000  
0A4A 1404  0000    1008   ldl rr4,#c439
0A4E 0010  
0A50 1404  0000    1009   ldl rr4,#c440
0A54 0020  
0A56 1404  0000    1010   ldl rr4,#c441
0A5A 0020  
0A5C 1404  0000    1011   ldl rr4,#c442
0A60 0006  
0A62 1404  0000    1012   ldl rr4,#c443
0A66 0000  
0A68 1404  0000    1013   ldl rr4,#c444
0A6C 0000  
0A6E 1404  0000    1014   ldl rr4,#c445
0A72 0000  
0A74 1404  0000    1015   ldl rr4,#c446
0A78 0000  
0A7A 1404  0000    1016   ldl rr4,#c447
0A7E 0000  
0A80 1404  0000    1017   ldl rr4,#c448
0A84 0000  
0A86 1404  0000    1018   ldl rr4,#c449
0A8A 0000  
0A8C 1404  0000    1019   ldl rr4,#c450
0A90 0000  
0A92 1404  0000    1020   ldl rr4,#c451
0A96 0004  
0A98 1404  0000    1021   ldl rr4,#c452
0A9C 0004  
0A9E 1404  0000    1022   ldl rr4,#c453
0AA2 0000  
0AA4 1404  0000    1023   ldl rr4,#c454
0AA8 0000  
0AAA 1404  0000    1024   ldl rr4,#c455
0AAE 0000  
0AB0 1404  0000    1025   ldl rr4,#c456
0AB4 0002  
0AB6 1404  0000    1026   ldl rr4,#c457
0ABA 0001  
0ABC 1404  0000    1027   ldl rr4,#c458
0AC0 0000  
0AC2 1404  0000    1028   ldl rr4,#c459
0AC6 0000  
0AC8 1404  0000    1029   ldl rr4,#c460
0ACC 0000  
0ACE 1404  0000    1030   ldl rr4,#c461
0AD2 0020  
0AD4 1404  0000    1031   ldl rr4,#c462
0AD8 0000  
0ADA 1404  0000    1032   ldl rr4,#c463
0ADE 0000  
0AE0 1404  0000    1033   ldl rr4,#c464
0AE4 0000  
0AE6 1404  0000    1034   ldl rr4,#c465
0AEA 0000  
0AEC 1404  0000    1035   ldl rr4,#c466
0AF0 0000  
0AF2 1404  0000    1036   ldl rr4,#c467
0AF6 0000  
0AF8 1404  0000    1037   ldl rr4,#c468
0AFC 0000  
0AFE 1404  0000    1038   ldl rr4,#c469
0B02 0000  
0B04 1404  0000    1039   ldl rr4,#c470
0B08 0000  
0B0A 1404  0000    1040   ldl rr4,#c471
0B0E 0000  
0B10 1404  0000    1041   ldl rr4,#c472
0B14 0000  
0B16 1404  0000    1042   ldl rr4,#c473
0B1A 0000  
0B1C 1404  0000    1043   ldl rr4,#c474
0B20 0000  
0B22 1404  0000    1044   ldl rr4,#c475
0B26 0000  
0B28 1404  0000    1045   ldl rr4,#c476
0B2C 0000  
0B2E 1404  0000    1046   ldl rr4,#c477
0B32 0000  
0B34 1404  0000    1047   ldl rr4,#c478
0B38 0000  
0B3A 1404  0000    1048   ldl rr4,#c479
0B3E 0000  
0B40 1404  0000    1049   ldl rr4,#c480
0B44 0000  
0B46 1404  0000    1050   ldl rr4,#c481
0B4A 0000  
0B4C 1404  0000    1051   ldl rr4,#c482
0B50 0000  
0B52 1404  0000    1052   ldl rr4,#c483
0B56 0000  
0B58 1404  0000    1053   ldl rr4,#c484
0B5C 0000  
0B5E 1404  0000    1054   ldl rr4,#c485
0B62 0000  
0B64 1404  0000    1055   ldl rr4,#c486
0B68 0000  
0B6A 1404  0000    1056   ldl rr4,#c487
0B6E 0000  
0B70 1404  0000    1057   ldl rr4,#c488
0B74 0000  
0B76 1404  0000    1058   ldl rr4,#c489
0B7A 0000  
0B7C 1404  0000    1059   ldl rr4,#c490
0B80 0000  
0B82 1404  0000    1060   ldl rr4,#c491
0B86 0000  
0B88 1404  0000    1061   ldl rr4,#c492
0B8C 0000  
0B8E 1404  0000    1062   ldl rr4,#c493
0B92 0000  
0B94 1404  0000    1063   ldl rr4,#c494
0B98 0000  
0B9A 1404  0000    1064   ldl rr4,#c495
0B9E 0000  
0BA0 1404  0000    1065   ldl rr4,#c496
0BA4 0000  
0BA6 1404  0000    1066   ldl rr4,#c497
0BAA 0000  
0BAC 1404  0000    1067   ldl rr4,#c498
0BB0 0000  
0BB2 1404  0000    1068   ldl rr4,#c499
0BB6 0000  
0BB8 1404  0000    1069   ldl rr4,#c500
0BBC 0000  
0BBE 1404  0000    1070   ldl rr4,#c501
0BC2 0000  
0BC4 1404  0000    1071   ldl rr4,#c502
0BC8 0000  
0BCA 1404  0000    1072   ldl rr4,#c503
0BCE 0000  
0BD0 1404  0000    1073   ldl rr4,#c504
0BD4 0000  
0BD6 1404  0000    1074   ldl rr4,#c505
0BDA 0000  
0BDC 1404  0000    1075   ldl rr4,#c506
0BE0 0000  
0BE2 1404  0000    1076   ldl rr4,#c507
0BE6 0000  
0BE8 1404  0000    1077   ldl rr4,#c508
0BEC 0000  
0BEE 1404  0000    1078   ldl rr4,#c509
0BF2 0000  
0BF4 1404  0000    1079   ldl rr4,#c510
0BF8 0000  
0BFA 1404  0000    1080   ldl rr4,#c511
0BFE 0000  
0C00 1404  0000    1081   ldl rr4,#c512
0C04 0000  
0C06 1404  0000    1082   ldl rr4,#c513
0C0A 0000  
0C0C 1404  0000    1083   ldl rr4,#c514
0C10 0000  
0C12 1404  0000    1084   ldl rr4,#c515
0C16 0000  
0C18 1404  0000    1085   ldl rr4,#c516
0C1C 0000  
0C1E 1404  0000    1086   ldl rr4,#c517
0C22 0000  
0C24 1404  0000    1087   ldl rr4,#c518
0C28 0000  
0C2A 1404  0000    1088   ldl rr4,#c519
0C2E 0000  
0C30 1404  0000    1089   ldl rr4,#c520
0C34 0000  
0C36 1404  0000    1090   ldl rr4,#c521
0C3A 0000  
0C3C 1404  0000    1091   ldl rr4,#c522
0C40 0000  
0C42 1404  0000    1092   ldl rr4,#c523
0C46 0000  
0C48 1404  0000    1093   ldl rr4,#c524
0C4C 0000  
0C4E 1404  0000    1094   ldl rr4,#c525
0C52 0000  
0C54 1404  0000    1095   ldl rr4,#c526
0C58 0000  
0C5A 1404  0000    1096   ldl rr4,#c527
0C5E 0000  
0C60 1404  0000    1097   ldl rr4,#c528
0C64 0000  
0C66 1404  0000    1098   ldl rr4,#c529
0C6A 0000  
0C6C 1404  0000    1099   ldl rr4,#c530
0C70 0000  
0C72 1404  0000    1100   ldl rr4,#c531
0C76 0000  
0C78 1404  0000    1101   ldl rr4,#c532
0C7C 0000  
0C7E 1404  0000    1102   ldl rr4,#c533
0C82 0000  
0C84 1404  0000    1103   ldl rr4,#c534
0C88 0000  
0C8A 1404  0000    1104   ldl rr4,#c535
0C8E 0000  
0C90 1404  0000    1105   ldl rr4,#c536
0C94 0000  
0C96 1404  0000    1106   ldl rr4,#c537
0C9A 0000  
0C9C 1404  0000    1107   ldl rr4,#c538
0CA0 0000  
0CA2 1404  0000    1108   ldl rr4,#c539
0CA6 0000  
0CA8 1404  0000    1109   ldl rr4,#c540
0CAC 0000  
0CAE 1404  0000    1110   ldl rr4,#c541
0CB2 0000  
0CB4 1404  0000    1111   ldl rr4,#c542
0CB8 0000  
0CBA 1404  0000    1112   ldl rr4,#c543
0CBE 0000  
0CC0 1404  0000    1113   ldl rr4,#c544
0CC4 0000  
0CC6 1404  0000    1114   ldl rr4,#c545
0CCA 0000  
0CCC 1404  0000    1115   ldl rr4,#c546
0CD0 0000  
0CD2 1404  0000    1116   ldl rr4,#c547
0CD6 0000  
0CD8 1404  0000    1117   ldl rr4,#c548
0CDC 0000  
0CDE 1404  0000    1118   ldl rr4,#c549
0CE2 0000  
                   1119 fwd:
0CE4 9E08          1120   ret
0CE6               1121 END tproc
                   1122 GLOBAL
000A               1123   dZ WORD
                   1124 END t

 256 errors
Assembly complete
