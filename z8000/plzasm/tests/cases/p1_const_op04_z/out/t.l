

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
                     12   c000 := 0 MOD 0
                     13   c001 := 0 MOD 1
                     14   c002 := 0 MOD 5
                     15   c003 := 0 MOD -5
                     16   c004 := 0 MOD %7F
                     17   c005 := 0 MOD %FF
                     18   c006 := 0 MOD %7FFF
                     19   c007 := 0 MOD %FFFF
                     20   c008 := 0 MOD %8000
                     21   c009 := 0 MOD %12345678
                     22   c010 := 0 MOD %FFFFFFFF
                     23   c011 := 0 MOD 'A'
                     24   c012 := 0 MOD 'AB'
                     25   c013 := 0 MOD K
                     26   c014 := 0 MOD KN
                     27   c015 := 0 MOD SIZEOF REC
                     28   c016 := 0 MOD xdat
             **** ERROR  112
                     29   c017 := 0 MOD other
             **** ERROR  112
                     30   c018 := 0 MOD 33
                     31   c019 := 0 MOD 16
                     32   c020 := 0 MOD 32
                     33   c021 := 0 MOD dA
             **** ERROR  112
                     34   c022 := 0 MOD dB
             **** ERROR  112
                     35   c023 := 0 MOD dZ
             **** ERROR  112
                     36   c024 := 0 MOD SIZEOF dB
             **** ERROR  101
                     37   c025 := 1 MOD 0
                     38   c026 := 1 MOD 1
                     39   c027 := 1 MOD 5
                     40   c028 := 1 MOD -5
                     41   c029 := 1 MOD %7F
                     42   c030 := 1 MOD %FF
                     43   c031 := 1 MOD %7FFF
                     44   c032 := 1 MOD %FFFF
                     45   c033 := 1 MOD %8000
                     46   c034 := 1 MOD %12345678
                     47   c035 := 1 MOD %FFFFFFFF
                     48   c036 := 1 MOD 'A'
                     49   c037 := 1 MOD 'AB'
                     50   c038 := 1 MOD K
                     51   c039 := 1 MOD KN
                     52   c040 := 1 MOD SIZEOF REC
                     53   c041 := 1 MOD xdat
             **** ERROR  112
                     54   c042 := 1 MOD other
             **** ERROR  112
                     55   c043 := 1 MOD 33
                     56   c044 := 1 MOD 16
                     57   c045 := 1 MOD 32
                     58   c046 := 1 MOD dA
             **** ERROR  112
                     59   c047 := 1 MOD dB
             **** ERROR  112
                     60   c048 := 1 MOD dZ
             **** ERROR  112
                     61   c049 := 1 MOD SIZEOF dB
             **** ERROR  101
                     62   c050 := 5 MOD 0
                     63   c051 := 5 MOD 1
                     64   c052 := 5 MOD 5
                     65   c053 := 5 MOD -5
                     66   c054 := 5 MOD %7F
                     67   c055 := 5 MOD %FF
                     68   c056 := 5 MOD %7FFF
                     69   c057 := 5 MOD %FFFF
                     70   c058 := 5 MOD %8000
                     71   c059 := 5 MOD %12345678
                     72   c060 := 5 MOD %FFFFFFFF
                     73   c061 := 5 MOD 'A'
                     74   c062 := 5 MOD 'AB'
                     75   c063 := 5 MOD K
                     76   c064 := 5 MOD KN
                     77   c065 := 5 MOD SIZEOF REC
                     78   c066 := 5 MOD xdat
             **** ERROR  112
                     79   c067 := 5 MOD other
             **** ERROR  112
                     80   c068 := 5 MOD 33
                     81   c069 := 5 MOD 16
                     82   c070 := 5 MOD 32
                     83   c071 := 5 MOD dA
             **** ERROR  112
                     84   c072 := 5 MOD dB
             **** ERROR  112
                     85   c073 := 5 MOD dZ
             **** ERROR  112
                     86   c074 := 5 MOD SIZEOF dB
             **** ERROR  101
                     87   c075 := -5 MOD 0
                     88   c076 := -5 MOD 1
                     89   c077 := -5 MOD 5
                     90   c078 := -5 MOD -5
                     91   c079 := -5 MOD %7F
                     92   c080 := -5 MOD %FF
                     93   c081 := -5 MOD %7FFF
                     94   c082 := -5 MOD %FFFF
                     95   c083 := -5 MOD %8000
                     96   c084 := -5 MOD %12345678
                     97   c085 := -5 MOD %FFFFFFFF
                     98   c086 := -5 MOD 'A'
                     99   c087 := -5 MOD 'AB'
                    100   c088 := -5 MOD K
                    101   c089 := -5 MOD KN
                    102   c090 := -5 MOD SIZEOF REC
                    103   c091 := -5 MOD xdat
             **** ERROR  112
                    104   c092 := -5 MOD other
             **** ERROR  112
                    105   c093 := -5 MOD 33
                    106   c094 := -5 MOD 16
                    107   c095 := -5 MOD 32
                    108   c096 := -5 MOD dA
             **** ERROR  112
                    109   c097 := -5 MOD dB
             **** ERROR  112
                    110   c098 := -5 MOD dZ
             **** ERROR  112
                    111   c099 := -5 MOD SIZEOF dB
             **** ERROR  101
                    112   c100 := %7F MOD 0
                    113   c101 := %7F MOD 1
                    114   c102 := %7F MOD 5
                    115   c103 := %7F MOD -5
                    116   c104 := %7F MOD %7F
                    117   c105 := %7F MOD %FF
                    118   c106 := %7F MOD %7FFF
                    119   c107 := %7F MOD %FFFF
                    120   c108 := %7F MOD %8000
                    121   c109 := %7F MOD %12345678
                    122   c110 := %7F MOD %FFFFFFFF
                    123   c111 := %7F MOD 'A'
                    124   c112 := %7F MOD 'AB'
                    125   c113 := %7F MOD K
                    126   c114 := %7F MOD KN
                    127   c115 := %7F MOD SIZEOF REC
                    128   c116 := %7F MOD xdat
             **** ERROR  112
                    129   c117 := %7F MOD other
             **** ERROR  112
                    130   c118 := %7F MOD 33
                    131   c119 := %7F MOD 16
                    132   c120 := %7F MOD 32
                    133   c121 := %7F MOD dA
             **** ERROR  112
                    134   c122 := %7F MOD dB
             **** ERROR  112
                    135   c123 := %7F MOD dZ
             **** ERROR  112
                    136   c124 := %7F MOD SIZEOF dB
             **** ERROR  101
                    137   c125 := %FF MOD 0
                    138   c126 := %FF MOD 1
                    139   c127 := %FF MOD 5
                    140   c128 := %FF MOD -5
                    141   c129 := %FF MOD %7F
                    142   c130 := %FF MOD %FF
                    143   c131 := %FF MOD %7FFF
                    144   c132 := %FF MOD %FFFF
                    145   c133 := %FF MOD %8000
                    146   c134 := %FF MOD %12345678
                    147   c135 := %FF MOD %FFFFFFFF
                    148   c136 := %FF MOD 'A'
                    149   c137 := %FF MOD 'AB'
                    150   c138 := %FF MOD K
                    151   c139 := %FF MOD KN
                    152   c140 := %FF MOD SIZEOF REC
                    153   c141 := %FF MOD xdat
             **** ERROR  112
                    154   c142 := %FF MOD other
             **** ERROR  112
                    155   c143 := %FF MOD 33
                    156   c144 := %FF MOD 16
                    157   c145 := %FF MOD 32
                    158   c146 := %FF MOD dA
             **** ERROR  112
                    159   c147 := %FF MOD dB
             **** ERROR  112
                    160   c148 := %FF MOD dZ
             **** ERROR  112
                    161   c149 := %FF MOD SIZEOF dB
             **** ERROR  101
                    162   c150 := %7FFF MOD 0
                    163   c151 := %7FFF MOD 1
                    164   c152 := %7FFF MOD 5
                    165   c153 := %7FFF MOD -5
                    166   c154 := %7FFF MOD %7F
                    167   c155 := %7FFF MOD %FF
                    168   c156 := %7FFF MOD %7FFF
                    169   c157 := %7FFF MOD %FFFF
                    170   c158 := %7FFF MOD %8000
                    171   c159 := %7FFF MOD %12345678
                    172   c160 := %7FFF MOD %FFFFFFFF
                    173   c161 := %7FFF MOD 'A'
                    174   c162 := %7FFF MOD 'AB'
                    175   c163 := %7FFF MOD K
                    176   c164 := %7FFF MOD KN
                    177   c165 := %7FFF MOD SIZEOF REC
                    178   c166 := %7FFF MOD xdat
             **** ERROR  112
                    179   c167 := %7FFF MOD other
             **** ERROR  112
                    180   c168 := %7FFF MOD 33
                    181   c169 := %7FFF MOD 16
                    182   c170 := %7FFF MOD 32
                    183   c171 := %7FFF MOD dA
             **** ERROR  112
                    184   c172 := %7FFF MOD dB
             **** ERROR  112
                    185   c173 := %7FFF MOD dZ
             **** ERROR  112
                    186   c174 := %7FFF MOD SIZEOF dB
             **** ERROR  101
                    187   c175 := %FFFF MOD 0
                    188   c176 := %FFFF MOD 1
                    189   c177 := %FFFF MOD 5
                    190   c178 := %FFFF MOD -5
                    191   c179 := %FFFF MOD %7F
                    192   c180 := %FFFF MOD %FF
                    193   c181 := %FFFF MOD %7FFF
                    194   c182 := %FFFF MOD %FFFF
                    195   c183 := %FFFF MOD %8000
                    196   c184 := %FFFF MOD %12345678
                    197   c185 := %FFFF MOD %FFFFFFFF
                    198   c186 := %FFFF MOD 'A'
                    199   c187 := %FFFF MOD 'AB'
                    200   c188 := %FFFF MOD K
                    201   c189 := %FFFF MOD KN
                    202   c190 := %FFFF MOD SIZEOF REC
                    203   c191 := %FFFF MOD xdat
             **** ERROR  112
                    204   c192 := %FFFF MOD other
             **** ERROR  112
                    205   c193 := %FFFF MOD 33
                    206   c194 := %FFFF MOD 16
                    207   c195 := %FFFF MOD 32
                    208   c196 := %FFFF MOD dA
             **** ERROR  112
                    209   c197 := %FFFF MOD dB
             **** ERROR  112
                    210   c198 := %FFFF MOD dZ
             **** ERROR  112
                    211   c199 := %FFFF MOD SIZEOF dB
             **** ERROR  101
                    212   c200 := %8000 MOD 0
                    213   c201 := %8000 MOD 1
                    214   c202 := %8000 MOD 5
                    215   c203 := %8000 MOD -5
                    216   c204 := %8000 MOD %7F
                    217   c205 := %8000 MOD %FF
                    218   c206 := %8000 MOD %7FFF
                    219   c207 := %8000 MOD %FFFF
                    220   c208 := %8000 MOD %8000
                    221   c209 := %8000 MOD %12345678
                    222   c210 := %8000 MOD %FFFFFFFF
                    223   c211 := %8000 MOD 'A'
                    224   c212 := %8000 MOD 'AB'
                    225   c213 := %8000 MOD K
                    226   c214 := %8000 MOD KN
                    227   c215 := %8000 MOD SIZEOF REC
                    228   c216 := %8000 MOD xdat
             **** ERROR  112
                    229   c217 := %8000 MOD other
             **** ERROR  112
                    230   c218 := %8000 MOD 33
                    231   c219 := %8000 MOD 16
                    232   c220 := %8000 MOD 32
                    233   c221 := %8000 MOD dA
             **** ERROR  112
                    234   c222 := %8000 MOD dB
             **** ERROR  112
                    235   c223 := %8000 MOD dZ
             **** ERROR  112
                    236   c224 := %8000 MOD SIZEOF dB
             **** ERROR  101
                    237   c225 := %12345678 MOD 0
                    238   c226 := %12345678 MOD 1
                    239   c227 := %12345678 MOD 5
                    240   c228 := %12345678 MOD -5
                    241   c229 := %12345678 MOD %7F
                    242   c230 := %12345678 MOD %FF
                    243   c231 := %12345678 MOD %7FFF
                    244   c232 := %12345678 MOD %FFFF
                    245   c233 := %12345678 MOD %8000
                    246   c234 := %12345678 MOD %12345678
                    247   c235 := %12345678 MOD %FFFFFFFF
                    248   c236 := %12345678 MOD 'A'
                    249   c237 := %12345678 MOD 'AB'
                    250   c238 := %12345678 MOD K
                    251   c239 := %12345678 MOD KN
                    252   c240 := %12345678 MOD SIZEOF REC
                    253   c241 := %12345678 MOD xdat
             **** ERROR  112
                    254   c242 := %12345678 MOD other
             **** ERROR  112
                    255   c243 := %12345678 MOD 33
                    256   c244 := %12345678 MOD 16
                    257   c245 := %12345678 MOD 32
                    258   c246 := %12345678 MOD dA
             **** ERROR  112
                    259   c247 := %12345678 MOD dB
             **** ERROR  112
                    260   c248 := %12345678 MOD dZ
             **** ERROR  112
                    261   c249 := %12345678 MOD SIZEOF dB
             **** ERROR  101
                    262   c250 := %FFFFFFFF MOD 0
                    263   c251 := %FFFFFFFF MOD 1
                    264   c252 := %FFFFFFFF MOD 5
                    265   c253 := %FFFFFFFF MOD -5
                    266   c254 := %FFFFFFFF MOD %7F
                    267   c255 := %FFFFFFFF MOD %FF
                    268   c256 := %FFFFFFFF MOD %7FFF
                    269   c257 := %FFFFFFFF MOD %FFFF
                    270   c258 := %FFFFFFFF MOD %8000
                    271   c259 := %FFFFFFFF MOD %12345678
                    272   c260 := %FFFFFFFF MOD %FFFFFFFF
                    273   c261 := %FFFFFFFF MOD 'A'
                    274   c262 := %FFFFFFFF MOD 'AB'
                    275   c263 := %FFFFFFFF MOD K
                    276   c264 := %FFFFFFFF MOD KN
                    277   c265 := %FFFFFFFF MOD SIZEOF REC
                    278   c266 := %FFFFFFFF MOD xdat
             **** ERROR  112
                    279   c267 := %FFFFFFFF MOD other
             **** ERROR  112
                    280   c268 := %FFFFFFFF MOD 33
                    281   c269 := %FFFFFFFF MOD 16
                    282   c270 := %FFFFFFFF MOD 32
                    283   c271 := %FFFFFFFF MOD dA
             **** ERROR  112
                    284   c272 := %FFFFFFFF MOD dB
             **** ERROR  112
                    285   c273 := %FFFFFFFF MOD dZ
             **** ERROR  112
                    286   c274 := %FFFFFFFF MOD SIZEOF dB
             **** ERROR  101
                    287   c275 := 'A' MOD 0
                    288   c276 := 'A' MOD 1
                    289   c277 := 'A' MOD 5
                    290   c278 := 'A' MOD -5
                    291   c279 := 'A' MOD %7F
                    292   c280 := 'A' MOD %FF
                    293   c281 := 'A' MOD %7FFF
                    294   c282 := 'A' MOD %FFFF
                    295   c283 := 'A' MOD %8000
                    296   c284 := 'A' MOD %12345678
                    297   c285 := 'A' MOD %FFFFFFFF
                    298   c286 := 'A' MOD 'A'
                    299   c287 := 'A' MOD 'AB'
                    300   c288 := 'A' MOD K
                    301   c289 := 'A' MOD KN
                    302   c290 := 'A' MOD SIZEOF REC
                    303   c291 := 'A' MOD xdat
             **** ERROR  112
                    304   c292 := 'A' MOD other
             **** ERROR  112
                    305   c293 := 'A' MOD 33
                    306   c294 := 'A' MOD 16
                    307   c295 := 'A' MOD 32
                    308   c296 := 'A' MOD dA
             **** ERROR  112
                    309   c297 := 'A' MOD dB
             **** ERROR  112
                    310   c298 := 'A' MOD dZ
             **** ERROR  112
                    311   c299 := 'A' MOD SIZEOF dB
             **** ERROR  101
                    312   c300 := 'AB' MOD 0
                    313   c301 := 'AB' MOD 1
                    314   c302 := 'AB' MOD 5
                    315   c303 := 'AB' MOD -5
                    316   c304 := 'AB' MOD %7F
                    317   c305 := 'AB' MOD %FF
                    318   c306 := 'AB' MOD %7FFF
                    319   c307 := 'AB' MOD %FFFF
                    320   c308 := 'AB' MOD %8000
                    321   c309 := 'AB' MOD %12345678
                    322   c310 := 'AB' MOD %FFFFFFFF
                    323   c311 := 'AB' MOD 'A'
                    324   c312 := 'AB' MOD 'AB'
                    325   c313 := 'AB' MOD K
                    326   c314 := 'AB' MOD KN
                    327   c315 := 'AB' MOD SIZEOF REC
                    328   c316 := 'AB' MOD xdat
             **** ERROR  112
                    329   c317 := 'AB' MOD other
             **** ERROR  112
                    330   c318 := 'AB' MOD 33
                    331   c319 := 'AB' MOD 16
                    332   c320 := 'AB' MOD 32
                    333   c321 := 'AB' MOD dA
             **** ERROR  112
                    334   c322 := 'AB' MOD dB
             **** ERROR  112
                    335   c323 := 'AB' MOD dZ
             **** ERROR  112
                    336   c324 := 'AB' MOD SIZEOF dB
             **** ERROR  101
                    337   c325 := K MOD 0
                    338   c326 := K MOD 1
                    339   c327 := K MOD 5
                    340   c328 := K MOD -5
                    341   c329 := K MOD %7F
                    342   c330 := K MOD %FF
                    343   c331 := K MOD %7FFF
                    344   c332 := K MOD %FFFF
                    345   c333 := K MOD %8000
                    346   c334 := K MOD %12345678
                    347   c335 := K MOD %FFFFFFFF
                    348   c336 := K MOD 'A'
                    349   c337 := K MOD 'AB'
                    350   c338 := K MOD K
                    351   c339 := K MOD KN
                    352   c340 := K MOD SIZEOF REC
                    353   c341 := K MOD xdat
             **** ERROR  112
                    354   c342 := K MOD other
             **** ERROR  112
                    355   c343 := K MOD 33
                    356   c344 := K MOD 16
                    357   c345 := K MOD 32
                    358   c346 := K MOD dA
             **** ERROR  112
                    359   c347 := K MOD dB
             **** ERROR  112
                    360   c348 := K MOD dZ
             **** ERROR  112
                    361   c349 := K MOD SIZEOF dB
             **** ERROR  101
                    362   c350 := KN MOD 0
                    363   c351 := KN MOD 1
                    364   c352 := KN MOD 5
                    365   c353 := KN MOD -5
                    366   c354 := KN MOD %7F
                    367   c355 := KN MOD %FF
                    368   c356 := KN MOD %7FFF
                    369   c357 := KN MOD %FFFF
                    370   c358 := KN MOD %8000
                    371   c359 := KN MOD %12345678
                    372   c360 := KN MOD %FFFFFFFF
                    373   c361 := KN MOD 'A'
                    374   c362 := KN MOD 'AB'
                    375   c363 := KN MOD K
                    376   c364 := KN MOD KN
                    377   c365 := KN MOD SIZEOF REC
                    378   c366 := KN MOD xdat
             **** ERROR  112
                    379   c367 := KN MOD other
             **** ERROR  112
                    380   c368 := KN MOD 33
                    381   c369 := KN MOD 16
                    382   c370 := KN MOD 32
                    383   c371 := KN MOD dA
             **** ERROR  112
                    384   c372 := KN MOD dB
             **** ERROR  112
                    385   c373 := KN MOD dZ
             **** ERROR  112
                    386   c374 := KN MOD SIZEOF dB
             **** ERROR  101
                    387   c375 := SIZEOF REC MOD 0
                    388   c376 := SIZEOF REC MOD 1
                    389   c377 := SIZEOF REC MOD 5
                    390   c378 := SIZEOF REC MOD -5
                    391   c379 := SIZEOF REC MOD %7F
                    392   c380 := SIZEOF REC MOD %FF
                    393   c381 := SIZEOF REC MOD %7FFF
                    394   c382 := SIZEOF REC MOD %FFFF
                    395   c383 := SIZEOF REC MOD %8000
                    396   c384 := SIZEOF REC MOD %12345678
                    397   c385 := SIZEOF REC MOD %FFFFFFFF
                    398   c386 := SIZEOF REC MOD 'A'
                    399   c387 := SIZEOF REC MOD 'AB'
                    400   c388 := SIZEOF REC MOD K
                    401   c389 := SIZEOF REC MOD KN
                    402   c390 := SIZEOF REC MOD SIZEOF REC
                    403   c391 := SIZEOF REC MOD xdat
             **** ERROR  112
                    404   c392 := SIZEOF REC MOD other
             **** ERROR  112
                    405   c393 := SIZEOF REC MOD 33
                    406   c394 := SIZEOF REC MOD 16
                    407   c395 := SIZEOF REC MOD 32
                    408   c396 := SIZEOF REC MOD dA
             **** ERROR  112
                    409   c397 := SIZEOF REC MOD dB
             **** ERROR  112
                    410   c398 := SIZEOF REC MOD dZ
             **** ERROR  112
                    411   c399 := SIZEOF REC MOD SIZEOF dB
             **** ERROR  101
                    412   c400 := xdat MOD 0
             **** ERROR  112
                    413   c401 := xdat MOD 1
             **** ERROR  112
                    414   c402 := xdat MOD 5
             **** ERROR  112
                    415   c403 := xdat MOD -5
             **** ERROR  112
                    416   c404 := xdat MOD %7F
             **** ERROR  112
                    417   c405 := xdat MOD %FF
             **** ERROR  112
                    418   c406 := xdat MOD %7FFF
             **** ERROR  112
                    419   c407 := xdat MOD %FFFF
             **** ERROR  112
                    420   c408 := xdat MOD %8000
             **** ERROR  112
                    421   c409 := xdat MOD %12345678
             **** ERROR  112
                    422   c410 := xdat MOD %FFFFFFFF
             **** ERROR  112
                    423   c411 := xdat MOD 'A'
             **** ERROR  112
                    424   c412 := xdat MOD 'AB'
             **** ERROR  112
                    425   c413 := xdat MOD K
             **** ERROR  112
                    426   c414 := xdat MOD KN
             **** ERROR  112
                    427   c415 := xdat MOD SIZEOF REC
             **** ERROR  112
                    428   c416 := xdat MOD xdat
             **** ERROR  112
                    429   c417 := xdat MOD other
             **** ERROR  112
                    430   c418 := xdat MOD 33
             **** ERROR  112
                    431   c419 := xdat MOD 16
             **** ERROR  112
                    432   c420 := xdat MOD 32
             **** ERROR  112
                    433   c421 := xdat MOD dA
             **** ERROR  112
                    434   c422 := xdat MOD dB
             **** ERROR  112
                    435   c423 := xdat MOD dZ
             **** ERROR  112
                    436   c424 := xdat MOD SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    437   c425 := other MOD 0
             **** ERROR  112
                    438   c426 := other MOD 1
             **** ERROR  112
                    439   c427 := other MOD 5
             **** ERROR  112
                    440   c428 := other MOD -5
             **** ERROR  112
                    441   c429 := other MOD %7F
             **** ERROR  112
                    442   c430 := other MOD %FF
             **** ERROR  112
                    443   c431 := other MOD %7FFF
             **** ERROR  112
                    444   c432 := other MOD %FFFF
             **** ERROR  112
                    445   c433 := other MOD %8000
             **** ERROR  112
                    446   c434 := other MOD %12345678
             **** ERROR  112
                    447   c435 := other MOD %FFFFFFFF
             **** ERROR  112
                    448   c436 := other MOD 'A'
             **** ERROR  112
                    449   c437 := other MOD 'AB'
             **** ERROR  112
                    450   c438 := other MOD K
             **** ERROR  112
                    451   c439 := other MOD KN
             **** ERROR  112
                    452   c440 := other MOD SIZEOF REC
             **** ERROR  112
                    453   c441 := other MOD xdat
             **** ERROR  112
                    454   c442 := other MOD other
             **** ERROR  112
                    455   c443 := other MOD 33
             **** ERROR  112
                    456   c444 := other MOD 16
             **** ERROR  112
                    457   c445 := other MOD 32
             **** ERROR  112
                    458   c446 := other MOD dA
             **** ERROR  112
                    459   c447 := other MOD dB
             **** ERROR  112
                    460   c448 := other MOD dZ
             **** ERROR  112
                    461   c449 := other MOD SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    462   c450 := 33 MOD 0
                    463   c451 := 33 MOD 1
                    464   c452 := 33 MOD 5
                    465   c453 := 33 MOD -5
                    466   c454 := 33 MOD %7F
                    467   c455 := 33 MOD %FF
                    468   c456 := 33 MOD %7FFF
                    469   c457 := 33 MOD %FFFF
                    470   c458 := 33 MOD %8000
                    471   c459 := 33 MOD %12345678
                    472   c460 := 33 MOD %FFFFFFFF
                    473   c461 := 33 MOD 'A'
                    474   c462 := 33 MOD 'AB'
                    475   c463 := 33 MOD K
                    476   c464 := 33 MOD KN
                    477   c465 := 33 MOD SIZEOF REC
                    478   c466 := 33 MOD xdat
             **** ERROR  112
                    479   c467 := 33 MOD other
             **** ERROR  112
                    480   c468 := 33 MOD 33
                    481   c469 := 33 MOD 16
                    482   c470 := 33 MOD 32
                    483   c471 := 33 MOD dA
             **** ERROR  112
                    484   c472 := 33 MOD dB
             **** ERROR  112
                    485   c473 := 33 MOD dZ
             **** ERROR  112
                    486   c474 := 33 MOD SIZEOF dB
             **** ERROR  101
                    487   c475 := 16 MOD 0
                    488   c476 := 16 MOD 1
                    489   c477 := 16 MOD 5
                    490   c478 := 16 MOD -5
                    491   c479 := 16 MOD %7F
                    492   c480 := 16 MOD %FF
                    493   c481 := 16 MOD %7FFF
                    494   c482 := 16 MOD %FFFF
                    495   c483 := 16 MOD %8000
                    496   c484 := 16 MOD %12345678
                    497   c485 := 16 MOD %FFFFFFFF
                    498   c486 := 16 MOD 'A'
                    499   c487 := 16 MOD 'AB'
                    500   c488 := 16 MOD K
                    501   c489 := 16 MOD KN
                    502   c490 := 16 MOD SIZEOF REC
                    503   c491 := 16 MOD xdat
             **** ERROR  112
                    504   c492 := 16 MOD other
             **** ERROR  112
                    505   c493 := 16 MOD 33
                    506   c494 := 16 MOD 16
                    507   c495 := 16 MOD 32
                    508   c496 := 16 MOD dA
             **** ERROR  112
                    509   c497 := 16 MOD dB
             **** ERROR  112
                    510   c498 := 16 MOD dZ
             **** ERROR  112
                    511   c499 := 16 MOD SIZEOF dB
             **** ERROR  101
                    512   c500 := 32 MOD 0
                    513   c501 := 32 MOD 1
                    514   c502 := 32 MOD 5
                    515   c503 := 32 MOD -5
                    516   c504 := 32 MOD %7F
                    517   c505 := 32 MOD %FF
                    518   c506 := 32 MOD %7FFF
                    519   c507 := 32 MOD %FFFF
                    520   c508 := 32 MOD %8000
                    521   c509 := 32 MOD %12345678
                    522   c510 := 32 MOD %FFFFFFFF
                    523   c511 := 32 MOD 'A'
                    524   c512 := 32 MOD 'AB'
                    525   c513 := 32 MOD K
                    526   c514 := 32 MOD KN
                    527   c515 := 32 MOD SIZEOF REC
                    528   c516 := 32 MOD xdat
             **** ERROR  112
                    529   c517 := 32 MOD other
             **** ERROR  112
                    530   c518 := 32 MOD 33
                    531   c519 := 32 MOD 16
                    532   c520 := 32 MOD 32
                    533   c521 := 32 MOD dA
             **** ERROR  112
                    534   c522 := 32 MOD dB
             **** ERROR  112
                    535   c523 := 32 MOD dZ
             **** ERROR  112
                    536   c524 := 32 MOD SIZEOF dB
             **** ERROR  101
                    537   c525 := dA MOD 0
             **** ERROR  112
                    538   c526 := dA MOD 1
             **** ERROR  112
                    539   c527 := dA MOD 5
             **** ERROR  112
                    540   c528 := dA MOD -5
             **** ERROR  112
                    541   c529 := dA MOD %7F
             **** ERROR  112
                    542   c530 := dA MOD %FF
             **** ERROR  112
                    543   c531 := dA MOD %7FFF
             **** ERROR  112
                    544   c532 := dA MOD %FFFF
             **** ERROR  112
                    545   c533 := dA MOD %8000
             **** ERROR  112
                    546   c534 := dA MOD %12345678
             **** ERROR  112
                    547   c535 := dA MOD %FFFFFFFF
             **** ERROR  112
                    548   c536 := dA MOD 'A'
             **** ERROR  112
                    549   c537 := dA MOD 'AB'
             **** ERROR  112
                    550   c538 := dA MOD K
             **** ERROR  112
                    551   c539 := dA MOD KN
             **** ERROR  112
                    552   c540 := dA MOD SIZEOF REC
             **** ERROR  112
                    553   c541 := dA MOD xdat
             **** ERROR  112
                    554   c542 := dA MOD other
             **** ERROR  112
                    555   c543 := dA MOD 33
             **** ERROR  112
                    556   c544 := dA MOD 16
             **** ERROR  112
                    557   c545 := dA MOD 32
             **** ERROR  112
                    558   c546 := dA MOD dA
             **** ERROR  112
                    559   c547 := dA MOD dB
             **** ERROR  112
                    560   c548 := dA MOD dZ
             **** ERROR  112
                    561   c549 := dA MOD SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    562   c550 := dB MOD 0
             **** ERROR  112
                    563   c551 := dB MOD 1
             **** ERROR  112
                    564   c552 := dB MOD 5
             **** ERROR  112
                    565   c553 := dB MOD -5
             **** ERROR  112
                    566   c554 := dB MOD %7F
             **** ERROR  112
                    567   c555 := dB MOD %FF
             **** ERROR  112
                    568   c556 := dB MOD %7FFF
             **** ERROR  112
                    569   c557 := dB MOD %FFFF
             **** ERROR  112
                    570   c558 := dB MOD %8000
             **** ERROR  112
                    571   c559 := dB MOD %12345678
             **** ERROR  112
                    572   c560 := dB MOD %FFFFFFFF
             **** ERROR  112
                    573   c561 := dB MOD 'A'
             **** ERROR  112
                    574   c562 := dB MOD 'AB'
             **** ERROR  112
                    575   c563 := dB MOD K
             **** ERROR  112
                    576   c564 := dB MOD KN
             **** ERROR  112
                    577   c565 := dB MOD SIZEOF REC
             **** ERROR  112
                    578   c566 := dB MOD xdat
             **** ERROR  112
                    579   c567 := dB MOD other
             **** ERROR  112
                    580   c568 := dB MOD 33
             **** ERROR  112
                    581   c569 := dB MOD 16
             **** ERROR  112
                    582   c570 := dB MOD 32
             **** ERROR  112
                    583   c571 := dB MOD dA
             **** ERROR  112
                    584   c572 := dB MOD dB
             **** ERROR  112
                    585   c573 := dB MOD dZ
             **** ERROR  112
                    586   c574 := dB MOD SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    587   c575 := dZ MOD 0
             **** ERROR  112
                    588   c576 := dZ MOD 1
             **** ERROR  112
                    589   c577 := dZ MOD 5
             **** ERROR  112
                    590   c578 := dZ MOD -5
             **** ERROR  112
                    591   c579 := dZ MOD %7F
             **** ERROR  112
                    592   c580 := dZ MOD %FF
             **** ERROR  112
                    593   c581 := dZ MOD %7FFF
             **** ERROR  112
                    594   c582 := dZ MOD %FFFF
             **** ERROR  112
                    595   c583 := dZ MOD %8000
             **** ERROR  112
                    596   c584 := dZ MOD %12345678
             **** ERROR  112
                    597   c585 := dZ MOD %FFFFFFFF
             **** ERROR  112
                    598   c586 := dZ MOD 'A'
             **** ERROR  112
                    599   c587 := dZ MOD 'AB'
             **** ERROR  112
                    600   c588 := dZ MOD K
             **** ERROR  112
                    601   c589 := dZ MOD KN
             **** ERROR  112
                    602   c590 := dZ MOD SIZEOF REC
             **** ERROR  112
                    603   c591 := dZ MOD xdat
             **** ERROR  112
                    604   c592 := dZ MOD other
             **** ERROR  112
                    605   c593 := dZ MOD 33
             **** ERROR  112
                    606   c594 := dZ MOD 16
             **** ERROR  112
                    607   c595 := dZ MOD 32
             **** ERROR  112
                    608   c596 := dZ MOD dA
             **** ERROR  112
                    609   c597 := dZ MOD dB
             **** ERROR  112
                    610   c598 := dZ MOD dZ
             **** ERROR  112
                    611   c599 := dZ MOD SIZEOF dB
             **** ERROR  101
             **** ERROR  112
                    612   c600 := SIZEOF dB MOD 0
             **** ERROR  101
                    613   c601 := SIZEOF dB MOD 1
             **** ERROR  101
                    614   c602 := SIZEOF dB MOD 5
             **** ERROR  101
                    615   c603 := SIZEOF dB MOD -5
             **** ERROR  101
                    616   c604 := SIZEOF dB MOD %7F
             **** ERROR  101
                    617   c605 := SIZEOF dB MOD %FF
             **** ERROR  101
                    618   c606 := SIZEOF dB MOD %7FFF
             **** ERROR  101
                    619   c607 := SIZEOF dB MOD %FFFF
             **** ERROR  101
                    620   c608 := SIZEOF dB MOD %8000
             **** ERROR  101
                    621   c609 := SIZEOF dB MOD %12345678
             **** ERROR  101
                    622   c610 := SIZEOF dB MOD %FFFFFFFF
             **** ERROR  101
                    623   c611 := SIZEOF dB MOD 'A'
             **** ERROR  101
                    624   c612 := SIZEOF dB MOD 'AB'
             **** ERROR  101
                    625   c613 := SIZEOF dB MOD K
             **** ERROR  101
                    626   c614 := SIZEOF dB MOD KN
             **** ERROR  101
                    627   c615 := SIZEOF dB MOD SIZEOF REC
             **** ERROR  101
                    628   c616 := SIZEOF dB MOD xdat
             **** ERROR  101
             **** ERROR  112
                    629   c617 := SIZEOF dB MOD other
             **** ERROR  101
             **** ERROR  112
                    630   c618 := SIZEOF dB MOD 33
             **** ERROR  101
                    631   c619 := SIZEOF dB MOD 16
             **** ERROR  101
                    632   c620 := SIZEOF dB MOD 32
             **** ERROR  101
                    633   c621 := SIZEOF dB MOD dA
             **** ERROR  101
             **** ERROR  112
                    634   c622 := SIZEOF dB MOD dB
             **** ERROR  101
             **** ERROR  112
                    635   c623 := SIZEOF dB MOD dZ
             **** ERROR  101
             **** ERROR  112
                    636   c624 := SIZEOF dB MOD SIZEOF dB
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
0006 1404  0000     645   ldl rr4,#c001
000A 0000  
000C 1404  0000     646   ldl rr4,#c002
0010 0000  
0012 1404  0000     647   ldl rr4,#c003
0016 0000  
0018 1404  0000     648   ldl rr4,#c004
001C 0000  
001E 1404  0000     649   ldl rr4,#c005
0022 0000  
0024 1404  0000     650   ldl rr4,#c006
0028 0000  
002A 1404  0000     651   ldl rr4,#c007
002E 0000  
0030 1404  0000     652   ldl rr4,#c008
0034 0000  
0036 1404  0000     653   ldl rr4,#c009
003A 0000  
003C 1404  0000     654   ldl rr4,#c010
0040 0000  
0042 1404  0000     655   ldl rr4,#c011
0046 0000  
0048 1404  0000     656   ldl rr4,#c012
004C 0000  
004E 1404  0000     657   ldl rr4,#c013
0052 0000  
0054 1404  0000     658   ldl rr4,#c014
0058 0000  
005A 1404  0000     659   ldl rr4,#c015
005E 0000  
0060 1404  0000     660   ldl rr4,#c016
0064 0000  
0066 1404  0000     661   ldl rr4,#c017
006A 0000  
006C 1404  0000     662   ldl rr4,#c018
0070 0000  
0072 1404  0000     663   ldl rr4,#c019
0076 0000  
0078 1404  0000     664   ldl rr4,#c020
007C 0000  
007E 1404  0000     665   ldl rr4,#c021
0082 0000  
0084 1404  0000     666   ldl rr4,#c022
0088 0000  
008A 1404  0000     667   ldl rr4,#c023
008E 0000  
0090 1404  0000     668   ldl rr4,#c024
0094 0000  
0096 1404  0000     669   ldl rr4,#c025
009A 0000  
009C 1404  0000     670   ldl rr4,#c026
00A0 0000  
00A2 1404  0000     671   ldl rr4,#c027
00A6 0001  
00A8 1404  0000     672   ldl rr4,#c028
00AC 0001  
00AE 1404  0000     673   ldl rr4,#c029
00B2 0001  
00B4 1404  0000     674   ldl rr4,#c030
00B8 0001  
00BA 1404  0000     675   ldl rr4,#c031
00BE 0001  
00C0 1404  0000     676   ldl rr4,#c032
00C4 0001  
00C6 1404  0000     677   ldl rr4,#c033
00CA 0001  
00CC 1404  0000     678   ldl rr4,#c034
00D0 0001  
00D2 1404  0000     679   ldl rr4,#c035
00D6 0001  
00D8 1404  0000     680   ldl rr4,#c036
00DC 0001  
00DE 1404  0000     681   ldl rr4,#c037
00E2 0001  
00E4 1404  0000     682   ldl rr4,#c038
00E8 0001  
00EA 1404  0000     683   ldl rr4,#c039
00EE 0001  
00F0 1404  0000     684   ldl rr4,#c040
00F4 0001  
00F6 1404  0000     685   ldl rr4,#c041
00FA 0000  
00FC 1404  0000     686   ldl rr4,#c042
0100 0000  
0102 1404  0000     687   ldl rr4,#c043
0106 0001  
0108 1404  0000     688   ldl rr4,#c044
010C 0001  
010E 1404  0000     689   ldl rr4,#c045
0112 0001  
0114 1404  0000     690   ldl rr4,#c046
0118 0000  
011A 1404  0000     691   ldl rr4,#c047
011E 0000  
0120 1404  0000     692   ldl rr4,#c048
0124 0000  
0126 1404  0000     693   ldl rr4,#c049
012A 0000  
012C 1404  0000     694   ldl rr4,#c050
0130 0000  
0132 1404  0000     695   ldl rr4,#c051
0136 0000  
0138 1404  0000     696   ldl rr4,#c052
013C 0000  
013E 1404  0000     697   ldl rr4,#c053
0142 0005  
0144 1404  0000     698   ldl rr4,#c054
0148 0005  
014A 1404  0000     699   ldl rr4,#c055
014E 0005  
0150 1404  0000     700   ldl rr4,#c056
0154 0005  
0156 1404  0000     701   ldl rr4,#c057
015A 0005  
015C 1404  0000     702   ldl rr4,#c058
0160 0005  
0162 1404  0000     703   ldl rr4,#c059
0166 0005  
0168 1404  0000     704   ldl rr4,#c060
016C 0005  
016E 1404  0000     705   ldl rr4,#c061
0172 0005  
0174 1404  0000     706   ldl rr4,#c062
0178 0005  
017A 1404  0000     707   ldl rr4,#c063
017E 0005  
0180 1404  0000     708   ldl rr4,#c064
0184 0005  
0186 1404  0000     709   ldl rr4,#c065
018A 0005  
018C 1404  0000     710   ldl rr4,#c066
0190 0000  
0192 1404  0000     711   ldl rr4,#c067
0196 0000  
0198 1404  0000     712   ldl rr4,#c068
019C 0005  
019E 1404  0000     713   ldl rr4,#c069
01A2 0005  
01A4 1404  0000     714   ldl rr4,#c070
01A8 0005  
01AA 1404  0000     715   ldl rr4,#c071
01AE 0000  
01B0 1404  0000     716   ldl rr4,#c072
01B4 0000  
01B6 1404  0000     717   ldl rr4,#c073
01BA 0000  
01BC 1404  0000     718   ldl rr4,#c074
01C0 0000  
01C2 1404  0000     719   ldl rr4,#c075
01C6 0000  
01C8 1404  0000     720   ldl rr4,#c076
01CC 0000  
01CE 1404  0000     721   ldl rr4,#c077
01D2 0001  
01D4 1404  0000     722   ldl rr4,#c078
01D8 0000  
01DA 1404  0000     723   ldl rr4,#c079
01DE 000B  
01E0 1404  0000     724   ldl rr4,#c080
01E4 00FB  
01E6 1404  0000     725   ldl rr4,#c081
01EA 7FFE  
01EC 1404  0000     726   ldl rr4,#c082
01F0 FFFB  
01F2 1404  0000     727   ldl rr4,#c083
01F6 7FFB  
01F8 1404  0123     728   ldl rr4,#c084
01FC 456B  
01FE 1404  FFFF     729   ldl rr4,#c085
0202 FFFB  
0204 1404  0000     730   ldl rr4,#c086
0208 0038  
020A 1404  0000     731   ldl rr4,#c087
020E 13B5  
0210 1404  0000     732   ldl rr4,#c088
0214 0006  
0216 1404  FFFF     733   ldl rr4,#c089
021A FFFB  
021C 1404  0000     734   ldl rr4,#c090
0220 0003  
0222 1404  0000     735   ldl rr4,#c091
0226 0000  
0228 1404  0000     736   ldl rr4,#c092
022C 0000  
022E 1404  0000     737   ldl rr4,#c093
0232 0020  
0234 1404  0000     738   ldl rr4,#c094
0238 000B  
023A 1404  0000     739   ldl rr4,#c095
023E 001B  
0240 1404  0000     740   ldl rr4,#c096
0244 0000  
0246 1404  0000     741   ldl rr4,#c097
024A 0000  
024C 1404  0000     742   ldl rr4,#c098
0250 0000  
0252 1404  0000     743   ldl rr4,#c099
0256 0000  
0258 1404  0000     744   ldl rr4,#c100
025C 0000  
025E 1404  0000     745   ldl rr4,#c101
0262 0000  
0264 1404  0000     746   ldl rr4,#c102
0268 0002  
026A 1404  0000     747   ldl rr4,#c103
026E 007F  
0270 1404  0000     748   ldl rr4,#c104
0274 0000  
0276 1404  0000     749   ldl rr4,#c105
027A 007F  
027C 1404  0000     750   ldl rr4,#c106
0280 007F  
0282 1404  0000     751   ldl rr4,#c107
0286 007F  
0288 1404  0000     752   ldl rr4,#c108
028C 007F  
028E 1404  0000     753   ldl rr4,#c109
0292 007F  
0294 1404  0000     754   ldl rr4,#c110
0298 007F  
029A 1404  0000     755   ldl rr4,#c111
029E 003E  
02A0 1404  0000     756   ldl rr4,#c112
02A4 007F  
02A6 1404  0000     757   ldl rr4,#c113
02AA 0001  
02AC 1404  0000     758   ldl rr4,#c114
02B0 007F  
02B2 1404  0000     759   ldl rr4,#c115
02B6 0007  
02B8 1404  0000     760   ldl rr4,#c116
02BC 0000  
02BE 1404  0000     761   ldl rr4,#c117
02C2 0000  
02C4 1404  0000     762   ldl rr4,#c118
02C8 001C  
02CA 1404  0000     763   ldl rr4,#c119
02CE 000F  
02D0 1404  0000     764   ldl rr4,#c120
02D4 001F  
02D6 1404  0000     765   ldl rr4,#c121
02DA 0000  
02DC 1404  0000     766   ldl rr4,#c122
02E0 0000  
02E2 1404  0000     767   ldl rr4,#c123
02E6 0000  
02E8 1404  0000     768   ldl rr4,#c124
02EC 0000  
02EE 1404  0000     769   ldl rr4,#c125
02F2 0000  
02F4 1404  0000     770   ldl rr4,#c126
02F8 0000  
02FA 1404  0000     771   ldl rr4,#c127
02FE 0000  
0300 1404  0000     772   ldl rr4,#c128
0304 00FF  
0306 1404  0000     773   ldl rr4,#c129
030A 0001  
030C 1404  0000     774   ldl rr4,#c130
0310 0000  
0312 1404  0000     775   ldl rr4,#c131
0316 00FF  
0318 1404  0000     776   ldl rr4,#c132
031C 00FF  
031E 1404  0000     777   ldl rr4,#c133
0322 00FF  
0324 1404  0000     778   ldl rr4,#c134
0328 00FF  
032A 1404  0000     779   ldl rr4,#c135
032E 00FF  
0330 1404  0000     780   ldl rr4,#c136
0334 003C  
0336 1404  0000     781   ldl rr4,#c137
033A 00FF  
033C 1404  0000     782   ldl rr4,#c138
0340 0003  
0342 1404  0000     783   ldl rr4,#c139
0346 00FF  
0348 1404  0000     784   ldl rr4,#c140
034C 0007  
034E 1404  0000     785   ldl rr4,#c141
0352 0000  
0354 1404  0000     786   ldl rr4,#c142
0358 0000  
035A 1404  0000     787   ldl rr4,#c143
035E 0018  
0360 1404  0000     788   ldl rr4,#c144
0364 000F  
0366 1404  0000     789   ldl rr4,#c145
036A 001F  
036C 1404  0000     790   ldl rr4,#c146
0370 0000  
0372 1404  0000     791   ldl rr4,#c147
0376 0000  
0378 1404  0000     792   ldl rr4,#c148
037C 0000  
037E 1404  0000     793   ldl rr4,#c149
0382 0000  
0384 1404  0000     794   ldl rr4,#c150
0388 0000  
038A 1404  0000     795   ldl rr4,#c151
038E 0000  
0390 1404  0000     796   ldl rr4,#c152
0394 0002  
0396 1404  0000     797   ldl rr4,#c153
039A 7FFF  
039C 1404  0000     798   ldl rr4,#c154
03A0 0001  
03A2 1404  0000     799   ldl rr4,#c155
03A6 007F  
03A8 1404  0000     800   ldl rr4,#c156
03AC 0000  
03AE 1404  0000     801   ldl rr4,#c157
03B2 7FFF  
03B4 1404  0000     802   ldl rr4,#c158
03B8 7FFF  
03BA 1404  0000     803   ldl rr4,#c159
03BE 7FFF  
03C0 1404  0000     804   ldl rr4,#c160
03C4 7FFF  
03C6 1404  0000     805   ldl rr4,#c161
03CA 0007  
03CC 1404  0000     806   ldl rr4,#c162
03D0 3EBD  
03D2 1404  0000     807   ldl rr4,#c163
03D6 0000  
03D8 1404  0000     808   ldl rr4,#c164
03DC 7FFF  
03DE 1404  0000     809   ldl rr4,#c165
03E2 0007  
03E4 1404  0000     810   ldl rr4,#c166
03E8 0000  
03EA 1404  0000     811   ldl rr4,#c167
03EE 0000  
03F0 1404  0000     812   ldl rr4,#c168
03F4 001F  
03F6 1404  0000     813   ldl rr4,#c169
03FA 000F  
03FC 1404  0000     814   ldl rr4,#c170
0400 001F  
0402 1404  0000     815   ldl rr4,#c171
0406 0000  
0408 1404  0000     816   ldl rr4,#c172
040C 0000  
040E 1404  0000     817   ldl rr4,#c173
0412 0000  
0414 1404  0000     818   ldl rr4,#c174
0418 0000  
041A 1404  0000     819   ldl rr4,#c175
041E 0000  
0420 1404  0000     820   ldl rr4,#c176
0424 0000  
0426 1404  0000     821   ldl rr4,#c177
042A 0000  
042C 1404  0000     822   ldl rr4,#c178
0430 FFFF  
0432 1404  0000     823   ldl rr4,#c179
0436 0003  
0438 1404  0000     824   ldl rr4,#c180
043C 0000  
043E 1404  0000     825   ldl rr4,#c181
0442 0001  
0444 1404  0000     826   ldl rr4,#c182
0448 0000  
044A 1404  0000     827   ldl rr4,#c183
044E 7FFF  
0450 1404  0000     828   ldl rr4,#c184
0454 FFFF  
0456 1404  0000     829   ldl rr4,#c185
045A FFFF  
045C 1404  0000     830   ldl rr4,#c186
0460 000F  
0462 1404  0000     831   ldl rr4,#c187
0466 3C39  
0468 1404  0000     832   ldl rr4,#c188
046C 0001  
046E 1404  0000     833   ldl rr4,#c189
0472 FFFF  
0474 1404  0000     834   ldl rr4,#c190
0478 0007  
047A 1404  0000     835   ldl rr4,#c191
047E 0000  
0480 1404  0000     836   ldl rr4,#c192
0484 0000  
0486 1404  0000     837   ldl rr4,#c193
048A 001E  
048C 1404  0000     838   ldl rr4,#c194
0490 000F  
0492 1404  0000     839   ldl rr4,#c195
0496 001F  
0498 1404  0000     840   ldl rr4,#c196
049C 0000  
049E 1404  0000     841   ldl rr4,#c197
04A2 0000  
04A4 1404  0000     842   ldl rr4,#c198
04A8 0000  
04AA 1404  0000     843   ldl rr4,#c199
04AE 0000  
04B0 1404  0000     844   ldl rr4,#c200
04B4 0000  
04B6 1404  0000     845   ldl rr4,#c201
04BA 0000  
04BC 1404  0000     846   ldl rr4,#c202
04C0 0003  
04C2 1404  0000     847   ldl rr4,#c203
04C6 8000  
04C8 1404  0000     848   ldl rr4,#c204
04CC 0002  
04CE 1404  0000     849   ldl rr4,#c205
04D2 0080  
04D4 1404  0000     850   ldl rr4,#c206
04D8 0001  
04DA 1404  0000     851   ldl rr4,#c207
04DE 8000  
04E0 1404  0000     852   ldl rr4,#c208
04E4 0000  
04E6 1404  0000     853   ldl rr4,#c209
04EA 8000  
04EC 1404  0000     854   ldl rr4,#c210
04F0 8000  
04F2 1404  0000     855   ldl rr4,#c211
04F6 0008  
04F8 1404  0000     856   ldl rr4,#c212
04FC 3EBE  
04FE 1404  0000     857   ldl rr4,#c213
0502 0001  
0504 1404  0000     858   ldl rr4,#c214
0508 8000  
050A 1404  0000     859   ldl rr4,#c215
050E 0000  
0510 1404  0000     860   ldl rr4,#c216
0514 0000  
0516 1404  0000     861   ldl rr4,#c217
051A 0000  
051C 1404  0000     862   ldl rr4,#c218
0520 0020  
0522 1404  0000     863   ldl rr4,#c219
0526 0000  
0528 1404  0000     864   ldl rr4,#c220
052C 0000  
052E 1404  0000     865   ldl rr4,#c221
0532 0000  
0534 1404  0000     866   ldl rr4,#c222
0538 0000  
053A 1404  0000     867   ldl rr4,#c223
053E 0000  
0540 1404  0000     868   ldl rr4,#c224
0544 0000  
0546 1404  0000     869   ldl rr4,#c225
054A 0000  
054C 1404  0000     870   ldl rr4,#c226
0550 0000  
0552 1404  0000     871   ldl rr4,#c227
0556 0001  
0558 1404  1234     872   ldl rr4,#c228
055C 5678  
055E 1404  0000     873   ldl rr4,#c229
0562 0009  
0564 1404  0000     874   ldl rr4,#c230
0568 0015  
056A 1404  0000     875   ldl rr4,#c231
056E 7AE0  
0570 1404  0000     876   ldl rr4,#c232
0574 68AC  
0576 1404  0000     877   ldl rr4,#c233
057A 5678  
057C 1404  0000     878   ldl rr4,#c234
0580 0000  
0582 1404  1234     879   ldl rr4,#c235
0586 5678  
0588 1404  0000     880   ldl rr4,#c236
058C 0029  
058E 1404  0000     881   ldl rr4,#c237
0592 0324  
0594 1404  0000     882   ldl rr4,#c238
0598 0005  
059A 1404  1234     883   ldl rr4,#c239
059E 5678  
05A0 1404  0000     884   ldl rr4,#c240
05A4 0000  
05A6 1404  0000     885   ldl rr4,#c241
05AA 0000  
05AC 1404  0000     886   ldl rr4,#c242
05B0 0000  
05B2 1404  0000     887   ldl rr4,#c243
05B6 000C  
05B8 1404  0000     888   ldl rr4,#c244
05BC 0008  
05BE 1404  0000     889   ldl rr4,#c245
05C2 0018  
05C4 1404  0000     890   ldl rr4,#c246
05C8 0000  
05CA 1404  0000     891   ldl rr4,#c247
05CE 0000  
05D0 1404  0000     892   ldl rr4,#c248
05D4 0000  
05D6 1404  0000     893   ldl rr4,#c249
05DA 0000  
05DC 1404  0000     894   ldl rr4,#c250
05E0 0000  
05E2 1404  0000     895   ldl rr4,#c251
05E6 0000  
05E8 1404  0000     896   ldl rr4,#c252
05EC 0000  
05EE 1404  0000     897   ldl rr4,#c253
05F2 0004  
05F4 1404  0000     898   ldl rr4,#c254
05F8 000F  
05FA 1404  0000     899   ldl rr4,#c255
05FE 0000  
0600 1404  0000     900   ldl rr4,#c256
0604 0003  
0606 1404  0000     901   ldl rr4,#c257
060A 0000  
060C 1404  0000     902   ldl rr4,#c258
0610 7FFF  
0612 1404  0123     903   ldl rr4,#c259
0616 456F  
0618 1404  0000     904   ldl rr4,#c260
061C 0000  
061E 1404  0000     905   ldl rr4,#c261
0622 003C  
0624 1404  0000     906   ldl rr4,#c262
0628 13B9  
062A 1404  0000     907   ldl rr4,#c263
062E 0003  
0630 1404  0000     908   ldl rr4,#c264
0634 0002  
0636 1404  0000     909   ldl rr4,#c265
063A 0007  
063C 1404  0000     910   ldl rr4,#c266
0640 0000  
0642 1404  0000     911   ldl rr4,#c267
0646 0000  
0648 1404  0000     912   ldl rr4,#c268
064C 0003  
064E 1404  0000     913   ldl rr4,#c269
0652 000F  
0654 1404  0000     914   ldl rr4,#c270
0658 001F  
065A 1404  0000     915   ldl rr4,#c271
065E 0000  
0660 1404  0000     916   ldl rr4,#c272
0664 0000  
0666 1404  0000     917   ldl rr4,#c273
066A 0000  
066C 1404  0000     918   ldl rr4,#c274
0670 0000  
0672 1404  0000     919   ldl rr4,#c275
0676 0000  
0678 1404  0000     920   ldl rr4,#c276
067C 0000  
067E 1404  0000     921   ldl rr4,#c277
0682 0000  
0684 1404  0000     922   ldl rr4,#c278
0688 0041  
068A 1404  0000     923   ldl rr4,#c279
068E 0041  
0690 1404  0000     924   ldl rr4,#c280
0694 0041  
0696 1404  0000     925   ldl rr4,#c281
069A 0041  
069C 1404  0000     926   ldl rr4,#c282
06A0 0041  
06A2 1404  0000     927   ldl rr4,#c283
06A6 0041  
06A8 1404  0000     928   ldl rr4,#c284
06AC 0041  
06AE 1404  0000     929   ldl rr4,#c285
06B2 0041  
06B4 1404  0000     930   ldl rr4,#c286
06B8 0000  
06BA 1404  0000     931   ldl rr4,#c287
06BE 0041  
06C0 1404  0000     932   ldl rr4,#c288
06C4 0002  
06C6 1404  0000     933   ldl rr4,#c289
06CA 0041  
06CC 1404  0000     934   ldl rr4,#c290
06D0 0001  
06D2 1404  0000     935   ldl rr4,#c291
06D6 0000  
06D8 1404  0000     936   ldl rr4,#c292
06DC 0000  
06DE 1404  0000     937   ldl rr4,#c293
06E2 0020  
06E4 1404  0000     938   ldl rr4,#c294
06E8 0001  
06EA 1404  0000     939   ldl rr4,#c295
06EE 0001  
06F0 1404  0000     940   ldl rr4,#c296
06F4 0000  
06F6 1404  0000     941   ldl rr4,#c297
06FA 0000  
06FC 1404  0000     942   ldl rr4,#c298
0700 0000  
0702 1404  0000     943   ldl rr4,#c299
0706 0000  
0708 1404  0000     944   ldl rr4,#c300
070C 0000  
070E 1404  0000     945   ldl rr4,#c301
0712 0000  
0714 1404  0000     946   ldl rr4,#c302
0718 0001  
071A 1404  0000     947   ldl rr4,#c303
071E 4142  
0720 1404  0000     948   ldl rr4,#c304
0724 0045  
0726 1404  0000     949   ldl rr4,#c305
072A 0083  
072C 1404  0000     950   ldl rr4,#c306
0730 4142  
0732 1404  0000     951   ldl rr4,#c307
0736 4142  
0738 1404  0000     952   ldl rr4,#c308
073C 4142  
073E 1404  0000     953   ldl rr4,#c309
0742 4142  
0744 1404  0000     954   ldl rr4,#c310
0748 4142  
074A 1404  0000     955   ldl rr4,#c311
074E 0001  
0750 1404  0000     956   ldl rr4,#c312
0754 0000  
0756 1404  0000     957   ldl rr4,#c313
075A 0004  
075C 1404  0000     958   ldl rr4,#c314
0760 4142  
0762 1404  0000     959   ldl rr4,#c315
0766 0002  
0768 1404  0000     960   ldl rr4,#c316
076C 0000  
076E 1404  0000     961   ldl rr4,#c317
0772 0000  
0774 1404  0000     962   ldl rr4,#c318
0778 0008  
077A 1404  0000     963   ldl rr4,#c319
077E 0002  
0780 1404  0000     964   ldl rr4,#c320
0784 0002  
0786 1404  0000     965   ldl rr4,#c321
078A 0000  
078C 1404  0000     966   ldl rr4,#c322
0790 0000  
0792 1404  0000     967   ldl rr4,#c323
0796 0000  
0798 1404  0000     968   ldl rr4,#c324
079C 0000  
079E 1404  0000     969   ldl rr4,#c325
07A2 0000  
07A4 1404  0000     970   ldl rr4,#c326
07A8 0000  
07AA 1404  0000     971   ldl rr4,#c327
07AE 0002  
07B0 1404  0000     972   ldl rr4,#c328
07B4 0007  
07B6 1404  0000     973   ldl rr4,#c329
07BA 0007  
07BC 1404  0000     974   ldl rr4,#c330
07C0 0007  
07C2 1404  0000     975   ldl rr4,#c331
07C6 0007  
07C8 1404  0000     976   ldl rr4,#c332
07CC 0007  
07CE 1404  0000     977   ldl rr4,#c333
07D2 0007  
07D4 1404  0000     978   ldl rr4,#c334
07D8 0007  
07DA 1404  0000     979   ldl rr4,#c335
07DE 0007  
07E0 1404  0000     980   ldl rr4,#c336
07E4 0007  
07E6 1404  0000     981   ldl rr4,#c337
07EA 0007  
07EC 1404  0000     982   ldl rr4,#c338
07F0 0000  
07F2 1404  0000     983   ldl rr4,#c339
07F6 0007  
07F8 1404  0000     984   ldl rr4,#c340
07FC 0007  
07FE 1404  0000     985   ldl rr4,#c341
0802 0000  
0804 1404  0000     986   ldl rr4,#c342
0808 0000  
080A 1404  0000     987   ldl rr4,#c343
080E 0007  
0810 1404  0000     988   ldl rr4,#c344
0814 0007  
0816 1404  0000     989   ldl rr4,#c345
081A 0007  
081C 1404  0000     990   ldl rr4,#c346
0820 0000  
0822 1404  0000     991   ldl rr4,#c347
0826 0000  
0828 1404  0000     992   ldl rr4,#c348
082C 0000  
082E 1404  0000     993   ldl rr4,#c349
0832 0000  
0834 1404  0000     994   ldl rr4,#c350
0838 0000  
083A 1404  0000     995   ldl rr4,#c351
083E 0000  
0840 1404  0000     996   ldl rr4,#c352
0844 0003  
0846 1404  0000     997   ldl rr4,#c353
084A 0002  
084C 1404  0000     998   ldl rr4,#c354
0850 000D  
0852 1404  0000     999   ldl rr4,#c355
0856 00FD  
0858 1404  0000    1000   ldl rr4,#c356
085C 0001  
085E 1404  0000    1001   ldl rr4,#c357
0862 FFFD  
0864 1404  0000    1002   ldl rr4,#c358
0868 7FFD  
086A 1404  0123    1003   ldl rr4,#c359
086E 456D  
0870 1404  FFFF    1004   ldl rr4,#c360
0874 FFFD  
0876 1404  0000    1005   ldl rr4,#c361
087A 003A  
087C 1404  0000    1006   ldl rr4,#c362
0880 13B7  
0882 1404  0000    1007   ldl rr4,#c363
0886 0001  
0888 1404  0000    1008   ldl rr4,#c364
088C 0000  
088E 1404  0000    1009   ldl rr4,#c365
0892 0005  
0894 1404  0000    1010   ldl rr4,#c366
0898 0000  
089A 1404  0000    1011   ldl rr4,#c367
089E 0000  
08A0 1404  0000    1012   ldl rr4,#c368
08A4 0001  
08A6 1404  0000    1013   ldl rr4,#c369
08AA 000D  
08AC 1404  0000    1014   ldl rr4,#c370
08B0 001D  
08B2 1404  0000    1015   ldl rr4,#c371
08B6 0000  
08B8 1404  0000    1016   ldl rr4,#c372
08BC 0000  
08BE 1404  0000    1017   ldl rr4,#c373
08C2 0000  
08C4 1404  0000    1018   ldl rr4,#c374
08C8 0000  
08CA 1404  0000    1019   ldl rr4,#c375
08CE 0000  
08D0 1404  0000    1020   ldl rr4,#c376
08D4 0000  
08D6 1404  0000    1021   ldl rr4,#c377
08DA 0003  
08DC 1404  0000    1022   ldl rr4,#c378
08E0 0008  
08E2 1404  0000    1023   ldl rr4,#c379
08E6 0008  
08E8 1404  0000    1024   ldl rr4,#c380
08EC 0008  
08EE 1404  0000    1025   ldl rr4,#c381
08F2 0008  
08F4 1404  0000    1026   ldl rr4,#c382
08F8 0008  
08FA 1404  0000    1027   ldl rr4,#c383
08FE 0008  
0900 1404  0000    1028   ldl rr4,#c384
0904 0008  
0906 1404  0000    1029   ldl rr4,#c385
090A 0008  
090C 1404  0000    1030   ldl rr4,#c386
0910 0008  
0912 1404  0000    1031   ldl rr4,#c387
0916 0008  
0918 1404  0000    1032   ldl rr4,#c388
091C 0001  
091E 1404  0000    1033   ldl rr4,#c389
0922 0008  
0924 1404  0000    1034   ldl rr4,#c390
0928 0000  
092A 1404  0000    1035   ldl rr4,#c391
092E 0000  
0930 1404  0000    1036   ldl rr4,#c392
0934 0000  
0936 1404  0000    1037   ldl rr4,#c393
093A 0008  
093C 1404  0000    1038   ldl rr4,#c394
0940 0008  
0942 1404  0000    1039   ldl rr4,#c395
0946 0008  
0948 1404  0000    1040   ldl rr4,#c396
094C 0000  
094E 1404  0000    1041   ldl rr4,#c397
0952 0000  
0954 1404  0000    1042   ldl rr4,#c398
0958 0000  
095A 1404  0000    1043   ldl rr4,#c399
095E 0000  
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
0A8C 1404  0000    1094   ldl rr4,#c450
0A90 0000  
0A92 1404  0000    1095   ldl rr4,#c451
0A96 0000  
0A98 1404  0000    1096   ldl rr4,#c452
0A9C 0003  
0A9E 1404  0000    1097   ldl rr4,#c453
0AA2 0021  
0AA4 1404  0000    1098   ldl rr4,#c454
0AA8 0021  
0AAA 1404  0000    1099   ldl rr4,#c455
0AAE 0021  
0AB0 1404  0000    1100   ldl rr4,#c456
0AB4 0021  
0AB6 1404  0000    1101   ldl rr4,#c457
0ABA 0021  
0ABC 1404  0000    1102   ldl rr4,#c458
0AC0 0021  
0AC2 1404  0000    1103   ldl rr4,#c459
0AC6 0021  
0AC8 1404  0000    1104   ldl rr4,#c460
0ACC 0021  
0ACE 1404  0000    1105   ldl rr4,#c461
0AD2 0021  
0AD4 1404  0000    1106   ldl rr4,#c462
0AD8 0021  
0ADA 1404  0000    1107   ldl rr4,#c463
0ADE 0005  
0AE0 1404  0000    1108   ldl rr4,#c464
0AE4 0021  
0AE6 1404  0000    1109   ldl rr4,#c465
0AEA 0001  
0AEC 1404  0000    1110   ldl rr4,#c466
0AF0 0000  
0AF2 1404  0000    1111   ldl rr4,#c467
0AF6 0000  
0AF8 1404  0000    1112   ldl rr4,#c468
0AFC 0000  
0AFE 1404  0000    1113   ldl rr4,#c469
0B02 0001  
0B04 1404  0000    1114   ldl rr4,#c470
0B08 0001  
0B0A 1404  0000    1115   ldl rr4,#c471
0B0E 0000  
0B10 1404  0000    1116   ldl rr4,#c472
0B14 0000  
0B16 1404  0000    1117   ldl rr4,#c473
0B1A 0000  
0B1C 1404  0000    1118   ldl rr4,#c474
0B20 0000  
0B22 1404  0000    1119   ldl rr4,#c475
0B26 0000  
0B28 1404  0000    1120   ldl rr4,#c476
0B2C 0000  
0B2E 1404  0000    1121   ldl rr4,#c477
0B32 0001  
0B34 1404  0000    1122   ldl rr4,#c478
0B38 0010  
0B3A 1404  0000    1123   ldl rr4,#c479
0B3E 0010  
0B40 1404  0000    1124   ldl rr4,#c480
0B44 0010  
0B46 1404  0000    1125   ldl rr4,#c481
0B4A 0010  
0B4C 1404  0000    1126   ldl rr4,#c482
0B50 0010  
0B52 1404  0000    1127   ldl rr4,#c483
0B56 0010  
0B58 1404  0000    1128   ldl rr4,#c484
0B5C 0010  
0B5E 1404  0000    1129   ldl rr4,#c485
0B62 0010  
0B64 1404  0000    1130   ldl rr4,#c486
0B68 0010  
0B6A 1404  0000    1131   ldl rr4,#c487
0B6E 0010  
0B70 1404  0000    1132   ldl rr4,#c488
0B74 0002  
0B76 1404  0000    1133   ldl rr4,#c489
0B7A 0010  
0B7C 1404  0000    1134   ldl rr4,#c490
0B80 0000  
0B82 1404  0000    1135   ldl rr4,#c491
0B86 0000  
0B88 1404  0000    1136   ldl rr4,#c492
0B8C 0000  
0B8E 1404  0000    1137   ldl rr4,#c493
0B92 0010  
0B94 1404  0000    1138   ldl rr4,#c494
0B98 0000  
0B9A 1404  0000    1139   ldl rr4,#c495
0B9E 0010  
0BA0 1404  0000    1140   ldl rr4,#c496
0BA4 0000  
0BA6 1404  0000    1141   ldl rr4,#c497
0BAA 0000  
0BAC 1404  0000    1142   ldl rr4,#c498
0BB0 0000  
0BB2 1404  0000    1143   ldl rr4,#c499
0BB6 0000  
0BB8 1404  0000    1144   ldl rr4,#c500
0BBC 0000  
0BBE 1404  0000    1145   ldl rr4,#c501
0BC2 0000  
0BC4 1404  0000    1146   ldl rr4,#c502
0BC8 0002  
0BCA 1404  0000    1147   ldl rr4,#c503
0BCE 0020  
0BD0 1404  0000    1148   ldl rr4,#c504
0BD4 0020  
0BD6 1404  0000    1149   ldl rr4,#c505
0BDA 0020  
0BDC 1404  0000    1150   ldl rr4,#c506
0BE0 0020  
0BE2 1404  0000    1151   ldl rr4,#c507
0BE6 0020  
0BE8 1404  0000    1152   ldl rr4,#c508
0BEC 0020  
0BEE 1404  0000    1153   ldl rr4,#c509
0BF2 0020  
0BF4 1404  0000    1154   ldl rr4,#c510
0BF8 0020  
0BFA 1404  0000    1155   ldl rr4,#c511
0BFE 0020  
0C00 1404  0000    1156   ldl rr4,#c512
0C04 0020  
0C06 1404  0000    1157   ldl rr4,#c513
0C0A 0004  
0C0C 1404  0000    1158   ldl rr4,#c514
0C10 0020  
0C12 1404  0000    1159   ldl rr4,#c515
0C16 0000  
0C18 1404  0000    1160   ldl rr4,#c516
0C1C 0000  
0C1E 1404  0000    1161   ldl rr4,#c517
0C22 0000  
0C24 1404  0000    1162   ldl rr4,#c518
0C28 0020  
0C2A 1404  0000    1163   ldl rr4,#c519
0C2E 0000  
0C30 1404  0000    1164   ldl rr4,#c520
0C34 0000  
0C36 1404  0000    1165   ldl rr4,#c521
0C3A 0000  
0C3C 1404  0000    1166   ldl rr4,#c522
0C40 0000  
0C42 1404  0000    1167   ldl rr4,#c523
0C46 0000  
0C48 1404  0000    1168   ldl rr4,#c524
0C4C 0000  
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
0E16 1404  0000    1245   ldl rr4,#c601
0E1A 0000  
0E1C 1404  0000    1246   ldl rr4,#c602
0E20 0000  
0E22 1404  0000    1247   ldl rr4,#c603
0E26 0000  
0E28 1404  0000    1248   ldl rr4,#c604
0E2C 0000  
0E2E 1404  0000    1249   ldl rr4,#c605
0E32 0000  
0E34 1404  0000    1250   ldl rr4,#c606
0E38 0000  
0E3A 1404  0000    1251   ldl rr4,#c607
0E3E 0000  
0E40 1404  0000    1252   ldl rr4,#c608
0E44 0000  
0E46 1404  0000    1253   ldl rr4,#c609
0E4A 0000  
0E4C 1404  0000    1254   ldl rr4,#c610
0E50 0000  
0E52 1404  0000    1255   ldl rr4,#c611
0E56 0000  
0E58 1404  0000    1256   ldl rr4,#c612
0E5C 0000  
0E5E 1404  0000    1257   ldl rr4,#c613
0E62 0000  
0E64 1404  0000    1258   ldl rr4,#c614
0E68 0000  
0E6A 1404  0000    1259   ldl rr4,#c615
0E6E 0000  
0E70 1404  0000    1260   ldl rr4,#c616
0E74 0000  
0E76 1404  0000    1261   ldl rr4,#c617
0E7A 0000  
0E7C 1404  0000    1262   ldl rr4,#c618
0E80 0000  
0E82 1404  0000    1263   ldl rr4,#c619
0E86 0000  
0E88 1404  0000    1264   ldl rr4,#c620
0E8C 0000  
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

 274 errors
Assembly complete
