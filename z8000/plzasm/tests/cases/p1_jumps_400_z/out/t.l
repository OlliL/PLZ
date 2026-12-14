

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
                     11 GLOBAL
0000                 12 tproc PROCEDURE
                     13 ENTRY
                     14 back:
0000 5E08  0642'     15   jp lab000
0004 5E08  0644'     16   jp lab001
0008 5E08  0646'     17   jp lab002
000C 5E08  0648'     18   jp lab003
0010 5E08  064A'     19   jp lab004
0014 5E08  064C'     20   jp lab005
0018 5E08  064E'     21   jp lab006
001C 5E08  0650'     22   jp lab007
0020 5E08  0652'     23   jp lab008
0024 5E08  0654'     24   jp lab009
0028 5E08  0656'     25   jp lab010
002C 5E08  0658'     26   jp lab011
0030 5E08  065A'     27   jp lab012
0034 5E08  065C'     28   jp lab013
0038 5E08  065E'     29   jp lab014
003C 5E08  0660'     30   jp lab015
0040 5E08  0662'     31   jp lab016
0044 5E08  0664'     32   jp lab017
0048 5E08  0666'     33   jp lab018
004C 5E08  0668'     34   jp lab019
0050 5E08  066A'     35   jp lab020
0054 5E08  066C'     36   jp lab021
0058 5E08  066E'     37   jp lab022
005C 5E08  0670'     38   jp lab023
0060 5E08  0672'     39   jp lab024
0064 5E08  0674'     40   jp lab025
0068 5E08  0676'     41   jp lab026
006C 5E08  0678'     42   jp lab027
0070 5E08  067A'     43   jp lab028
0074 5E08  067C'     44   jp lab029
0078 5E08  067E'     45   jp lab030
007C 5E08  0680'     46   jp lab031
0080 5E08  0682'     47   jp lab032
0084 5E08  0684'     48   jp lab033
0088 5E08  0686'     49   jp lab034
008C 5E08  0688'     50   jp lab035
0090 5E08  068A'     51   jp lab036
0094 5E08  068C'     52   jp lab037
0098 5E08  068E'     53   jp lab038
009C 5E08  0690'     54   jp lab039
00A0 5E08  0692'     55   jp lab040
00A4 5E08  0694'     56   jp lab041
00A8 5E08  0696'     57   jp lab042
00AC 5E08  0698'     58   jp lab043
00B0 5E08  069A'     59   jp lab044
00B4 5E08  069C'     60   jp lab045
00B8 5E08  069E'     61   jp lab046
00BC 5E08  06A0'     62   jp lab047
00C0 5E08  06A2'     63   jp lab048
00C4 5E08  06A4'     64   jp lab049
00C8 5E08  06A6'     65   jp lab050
00CC 5E08  06A8'     66   jp lab051
00D0 5E08  06AA'     67   jp lab052
00D4 5E08  06AC'     68   jp lab053
00D8 5E08  06AE'     69   jp lab054
00DC 5E08  06B0'     70   jp lab055
00E0 5E08  06B2'     71   jp lab056
00E4 5E08  06B4'     72   jp lab057
00E8 5E08  06B6'     73   jp lab058
00EC 5E08  06B8'     74   jp lab059
00F0 5E08  06BA'     75   jp lab060
00F4 5E08  06BC'     76   jp lab061
00F8 5E08  06BE'     77   jp lab062
00FC 5E08  06C0'     78   jp lab063
0100 5E08  06C2'     79   jp lab064
0104 5E08  06C4'     80   jp lab065
0108 5E08  06C6'     81   jp lab066
010C 5E08  06C8'     82   jp lab067
0110 5E08  06CA'     83   jp lab068
0114 5E08  06CC'     84   jp lab069
0118 5E08  06CE'     85   jp lab070
011C 5E08  06D0'     86   jp lab071
0120 5E08  06D2'     87   jp lab072
0124 5E08  06D4'     88   jp lab073
0128 5E08  06D6'     89   jp lab074
012C 5E08  06D8'     90   jp lab075
0130 5E08  06DA'     91   jp lab076
0134 5E08  06DC'     92   jp lab077
0138 5E08  06DE'     93   jp lab078
013C 5E08  06E0'     94   jp lab079
0140 5E08  06E2'     95   jp lab080
0144 5E08  06E4'     96   jp lab081
0148 5E08  06E6'     97   jp lab082
014C 5E08  06E8'     98   jp lab083
0150 5E08  06EA'     99   jp lab084
0154 5E08  06EC'    100   jp lab085
0158 5E08  06EE'    101   jp lab086
015C 5E08  06F0'    102   jp lab087
0160 5E08  06F2'    103   jp lab088
0164 5E08  06F4'    104   jp lab089
0168 5E08  06F6'    105   jp lab090
016C 5E08  06F8'    106   jp lab091
0170 5E08  06FA'    107   jp lab092
0174 5E08  06FC'    108   jp lab093
0178 5E08  06FE'    109   jp lab094
017C 5E08  0700'    110   jp lab095
0180 5E08  0702'    111   jp lab096
0184 5E08  0704'    112   jp lab097
0188 5E08  0706'    113   jp lab098
018C 5E08  0708'    114   jp lab099
0190 5E08  070A'    115   jp lab100
0194 5E08  070C'    116   jp lab101
0198 5E08  070E'    117   jp lab102
019C 5E08  0710'    118   jp lab103
01A0 5E08  0712'    119   jp lab104
01A4 5E08  0714'    120   jp lab105
01A8 5E08  0716'    121   jp lab106
01AC 5E08  0718'    122   jp lab107
01B0 5E08  071A'    123   jp lab108
01B4 5E08  071C'    124   jp lab109
01B8 5E08  071E'    125   jp lab110
01BC 5E08  0720'    126   jp lab111
01C0 5E08  0722'    127   jp lab112
01C4 5E08  0724'    128   jp lab113
01C8 5E08  0726'    129   jp lab114
01CC 5E08  0728'    130   jp lab115
01D0 5E08  072A'    131   jp lab116
01D4 5E08  072C'    132   jp lab117
01D8 5E08  072E'    133   jp lab118
01DC 5E08  0730'    134   jp lab119
01E0 5E08  0732'    135   jp lab120
01E4 5E08  0734'    136   jp lab121
01E8 5E08  0736'    137   jp lab122
01EC 5E08  0738'    138   jp lab123
01F0 5E08  073A'    139   jp lab124
01F4 5E08  073C'    140   jp lab125
01F8 5E08  073E'    141   jp lab126
01FC 5E08  0740'    142   jp lab127
0200 5E08  0742'    143   jp lab128
0204 5E08  0744'    144   jp lab129
0208 5E08  0746'    145   jp lab130
020C 5E08  0748'    146   jp lab131
0210 5E08  074A'    147   jp lab132
0214 5E08  074C'    148   jp lab133
0218 5E08  074E'    149   jp lab134
021C 5E08  0750'    150   jp lab135
0220 5E08  0752'    151   jp lab136
0224 5E08  0754'    152   jp lab137
0228 5E08  0756'    153   jp lab138
022C 5E08  0758'    154   jp lab139
0230 5E08  075A'    155   jp lab140
0234 5E08  075C'    156   jp lab141
0238 5E08  075E'    157   jp lab142
023C 5E08  0760'    158   jp lab143
0240 5E08  0762'    159   jp lab144
0244 5E08  0764'    160   jp lab145
0248 5E08  0766'    161   jp lab146
024C 5E08  0768'    162   jp lab147
0250 5E08  076A'    163   jp lab148
0254 5E08  076C'    164   jp lab149
0258 5E08  076E'    165   jp lab150
025C 5E08  0770'    166   jp lab151
0260 5E08  0772'    167   jp lab152
0264 5E08  0774'    168   jp lab153
0268 5E08  0776'    169   jp lab154
026C 5E08  0778'    170   jp lab155
0270 5E08  077A'    171   jp lab156
0274 5E08  077C'    172   jp lab157
0278 5E08  077E'    173   jp lab158
027C 5E08  0780'    174   jp lab159
0280 5E08  0782'    175   jp lab160
0284 5E08  0784'    176   jp lab161
0288 5E08  0786'    177   jp lab162
028C 5E08  0788'    178   jp lab163
0290 5E08  078A'    179   jp lab164
0294 5E08  078C'    180   jp lab165
0298 5E08  078E'    181   jp lab166
029C 5E08  0790'    182   jp lab167
02A0 5E08  0792'    183   jp lab168
02A4 5E08  0794'    184   jp lab169
02A8 5E08  0796'    185   jp lab170
02AC 5E08  0798'    186   jp lab171
02B0 5E08  079A'    187   jp lab172
02B4 5E08  079C'    188   jp lab173
02B8 5E08  079E'    189   jp lab174
02BC 5E08  07A0'    190   jp lab175
02C0 5E08  07A2'    191   jp lab176
02C4 5E08  07A4'    192   jp lab177
02C8 5E08  07A6'    193   jp lab178
02CC 5E08  07A8'    194   jp lab179
02D0 5E08  07AA'    195   jp lab180
02D4 5E08  07AC'    196   jp lab181
02D8 5E08  07AE'    197   jp lab182
02DC 5E08  07B0'    198   jp lab183
02E0 5E08  07B2'    199   jp lab184
02E4 5E08  07B4'    200   jp lab185
02E8 5E08  07B6'    201   jp lab186
02EC 5E08  07B8'    202   jp lab187
02F0 5E08  07BA'    203   jp lab188
02F4 5E08  07BC'    204   jp lab189
02F8 5E08  07BE'    205   jp lab190
02FC 5E08  07C0'    206   jp lab191
0300 5E08  07C2'    207   jp lab192
0304 5E08  07C4'    208   jp lab193
0308 5E08  07C6'    209   jp lab194
030C 5E08  07C8'    210   jp lab195
0310 5E08  07CA'    211   jp lab196
0314 5E08  07CC'    212   jp lab197
0318 5E08  07CE'    213   jp lab198
031C 5E08  07D0'    214   jp lab199
0320 5E08  07D2'    215   jp lab200
0324 5E08  07D4'    216   jp lab201
0328 5E08  07D6'    217   jp lab202
032C 5E08  07D8'    218   jp lab203
0330 5E08  07DA'    219   jp lab204
0334 5E08  07DC'    220   jp lab205
0338 5E08  07DE'    221   jp lab206
033C 5E08  07E0'    222   jp lab207
0340 5E08  07E2'    223   jp lab208
0344 5E08  07E4'    224   jp lab209
0348 5E08  07E6'    225   jp lab210
034C 5E08  07E8'    226   jp lab211
0350 5E08  07EA'    227   jp lab212
0354 5E08  07EC'    228   jp lab213
0358 5E08  07EE'    229   jp lab214
035C 5E08  07F0'    230   jp lab215
0360 5E08  07F2'    231   jp lab216
0364 5E08  07F4'    232   jp lab217
0368 5E08  07F6'    233   jp lab218
036C 5E08  07F8'    234   jp lab219
0370 5E08  07FA'    235   jp lab220
0374 5E08  07FC'    236   jp lab221
0378 5E08  07FE'    237   jp lab222
037C 5E08  0800'    238   jp lab223
0380 5E08  0802'    239   jp lab224
0384 5E08  0804'    240   jp lab225
0388 5E08  0806'    241   jp lab226
038C 5E08  0808'    242   jp lab227
0390 5E08  080A'    243   jp lab228
0394 5E08  080C'    244   jp lab229
0398 5E08  080E'    245   jp lab230
039C 5E08  0810'    246   jp lab231
03A0 5E08  0812'    247   jp lab232
03A4 5E08  0814'    248   jp lab233
03A8 5E08  0816'    249   jp lab234
03AC 5E08  0818'    250   jp lab235
03B0 5E08  081A'    251   jp lab236
03B4 5E08  081C'    252   jp lab237
03B8 5E08  081E'    253   jp lab238
03BC 5E08  0820'    254   jp lab239
03C0 5E08  0822'    255   jp lab240
03C4 5E08  0824'    256   jp lab241
03C8 5E08  0826'    257   jp lab242
03CC 5E08  0828'    258   jp lab243
03D0 5E08  082A'    259   jp lab244
03D4 5E08  082C'    260   jp lab245
03D8 5E08  082E'    261   jp lab246
03DC 5E08  0830'    262   jp lab247
03E0 5E08  0832'    263   jp lab248
03E4 5E08  0834'    264   jp lab249
03E8 5E08  0836'    265   jp lab250
03EC 5E08  0838'    266   jp lab251
03F0 5E08  083A'    267   jp lab252
03F4 5E08  083C'    268   jp lab253
03F8 5E08  083E'    269   jp lab254
03FC 5E08  0840'    270   jp lab255
0400 5E08  0842'    271   jp lab256
0404 5E08  0844'    272   jp lab257
0408 5E08  0846'    273   jp lab258
040C 5E08  0848'    274   jp lab259
0410 5E08  084A'    275   jp lab260
0414 5E08  084C'    276   jp lab261
0418 5E08  084E'    277   jp lab262
041C 5E08  0850'    278   jp lab263
0420 5E08  0852'    279   jp lab264
0424 5E08  0854'    280   jp lab265
0428 5E08  0856'    281   jp lab266
042C 5E08  0858'    282   jp lab267
0430 5E08  085A'    283   jp lab268
0434 5E08  085C'    284   jp lab269
0438 5E08  085E'    285   jp lab270
043C 5E08  0860'    286   jp lab271
0440 5E08  0862'    287   jp lab272
0444 5E08  0864'    288   jp lab273
0448 5E08  0866'    289   jp lab274
044C 5E08  0868'    290   jp lab275
0450 5E08  086A'    291   jp lab276
0454 5E08  086C'    292   jp lab277
0458 5E08  086E'    293   jp lab278
045C 5E08  0870'    294   jp lab279
0460 5E08  0872'    295   jp lab280
0464 5E08  0874'    296   jp lab281
0468 5E08  0876'    297   jp lab282
046C 5E08  0878'    298   jp lab283
0470 5E08  087A'    299   jp lab284
0474 5E08  087C'    300   jp lab285
0478 5E08  087E'    301   jp lab286
047C 5E08  0880'    302   jp lab287
0480 5E08  0882'    303   jp lab288
0484 5E08  0884'    304   jp lab289
0488 5E08  0886'    305   jp lab290
048C 5E08  0888'    306   jp lab291
0490 5E08  088A'    307   jp lab292
0494 5E08  088C'    308   jp lab293
0498 5E08  088E'    309   jp lab294
049C 5E08  0890'    310   jp lab295
04A0 5E08  0892'    311   jp lab296
04A4 5E08  0894'    312   jp lab297
04A8 5E08  0896'    313   jp lab298
04AC 5E08  0898'    314   jp lab299
04B0 5E08  089A'    315   jp lab300
04B4 5E08  089C'    316   jp lab301
04B8 5E08  089E'    317   jp lab302
04BC 5E08  08A0'    318   jp lab303
04C0 5E08  08A2'    319   jp lab304
04C4 5E08  08A4'    320   jp lab305
04C8 5E08  08A6'    321   jp lab306
04CC 5E08  08A8'    322   jp lab307
04D0 5E08  08AA'    323   jp lab308
04D4 5E08  08AC'    324   jp lab309
04D8 5E08  08AE'    325   jp lab310
04DC 5E08  08B0'    326   jp lab311
04E0 5E08  08B2'    327   jp lab312
04E4 5E08  08B4'    328   jp lab313
04E8 5E08  08B6'    329   jp lab314
04EC 5E08  08B8'    330   jp lab315
04F0 5E08  08BA'    331   jp lab316
04F4 5E08  08BC'    332   jp lab317
04F8 5E08  08BE'    333   jp lab318
04FC 5E08  08C0'    334   jp lab319
0500 5E08  08C2'    335   jp lab320
0504 5E08  08C4'    336   jp lab321
0508 5E08  08C6'    337   jp lab322
050C 5E08  08C8'    338   jp lab323
0510 5E08  08CA'    339   jp lab324
0514 5E08  08CC'    340   jp lab325
0518 5E08  08CE'    341   jp lab326
051C 5E08  08D0'    342   jp lab327
0520 5E08  08D2'    343   jp lab328
0524 5E08  08D4'    344   jp lab329
0528 5E08  08D6'    345   jp lab330
052C 5E08  08D8'    346   jp lab331
0530 5E08  08DA'    347   jp lab332
0534 5E08  08DC'    348   jp lab333
0538 5E08  08DE'    349   jp lab334
053C 5E08  08E0'    350   jp lab335
0540 5E08  08E2'    351   jp lab336
0544 5E08  08E4'    352   jp lab337
0548 5E08  08E6'    353   jp lab338
054C 5E08  08E8'    354   jp lab339
0550 5E08  08EA'    355   jp lab340
0554 5E08  08EC'    356   jp lab341
0558 5E08  08EE'    357   jp lab342
055C 5E08  08F0'    358   jp lab343
0560 5E08  08F2'    359   jp lab344
0564 5E08  08F4'    360   jp lab345
0568 5E08  08F6'    361   jp lab346
056C 5E08  08F8'    362   jp lab347
0570 5E08  08FA'    363   jp lab348
0574 5E08  08FC'    364   jp lab349
0578 5E08  08FE'    365   jp lab350
057C 5E08  0900'    366   jp lab351
0580 5E08  0902'    367   jp lab352
0584 5E08  0904'    368   jp lab353
0588 5E08  0906'    369   jp lab354
058C 5E08  0908'    370   jp lab355
0590 5E08  090A'    371   jp lab356
0594 5E08  090C'    372   jp lab357
0598 5E08  090E'    373   jp lab358
059C 5E08  0910'    374   jp lab359
05A0 5E08  0912'    375   jp lab360
05A4 5E08  0914'    376   jp lab361
05A8 5E08  0916'    377   jp lab362
05AC 5E08  0918'    378   jp lab363
05B0 5E08  091A'    379   jp lab364
05B4 5E08  091C'    380   jp lab365
05B8 5E08  091E'    381   jp lab366
05BC 5E08  0920'    382   jp lab367
05C0 5E08  0922'    383   jp lab368
05C4 5E08  0924'    384   jp lab369
05C8 5E08  0926'    385   jp lab370
05CC 5E08  0928'    386   jp lab371
05D0 5E08  092A'    387   jp lab372
05D4 5E08  092C'    388   jp lab373
05D8 5E08  092E'    389   jp lab374
05DC 5E08  0930'    390   jp lab375
05E0 5E08  0932'    391   jp lab376
05E4 5E08  0934'    392   jp lab377
05E8 5E08  0936'    393   jp lab378
05EC 5E08  0938'    394   jp lab379
05F0 5E08  093A'    395   jp lab380
05F4 5E08  093C'    396   jp lab381
05F8 5E08  093E'    397   jp lab382
05FC 5E08  0940'    398   jp lab383
0600 5E08  0942'    399   jp lab384
0604 5E08  0944'    400   jp lab385
0608 5E08  0946'    401   jp lab386
060C 5E08  0948'    402   jp lab387
0610 5E08  094A'    403   jp lab388
0614 5E08  094C'    404   jp lab389
0618 5E08  094E'    405   jp lab390
061C 5E08  0950'    406   jp lab391
0620 5E08  0952'    407   jp lab392
0624 5E08  0954'    408   jp lab393
0628 5E08  0956'    409   jp lab394
062C 5E08  0958'    410   jp lab395
0630 5E08  095A'    411   jp lab396
0634 5E08  095C'    412   jp lab397
0638 5E08  095E'    413   jp lab398
063C 5E08  0960'    414   jp lab399
0640 8D07           415   nop
0642 8D07           416   lab000: nop
0644 8D07           417   lab001: nop
0646 8D07           418   lab002: nop
0648 8D07           419   lab003: nop
064A 8D07           420   lab004: nop
064C 8D07           421   lab005: nop
064E 8D07           422   lab006: nop
0650 8D07           423   lab007: nop
0652 8D07           424   lab008: nop
0654 8D07           425   lab009: nop
0656 8D07           426   lab010: nop
0658 8D07           427   lab011: nop
065A 8D07           428   lab012: nop
065C 8D07           429   lab013: nop
065E 8D07           430   lab014: nop
0660 8D07           431   lab015: nop
0662 8D07           432   lab016: nop
0664 8D07           433   lab017: nop
0666 8D07           434   lab018: nop
0668 8D07           435   lab019: nop
066A 8D07           436   lab020: nop
066C 8D07           437   lab021: nop
066E 8D07           438   lab022: nop
0670 8D07           439   lab023: nop
0672 8D07           440   lab024: nop
0674 8D07           441   lab025: nop
0676 8D07           442   lab026: nop
0678 8D07           443   lab027: nop
067A 8D07           444   lab028: nop
067C 8D07           445   lab029: nop
067E 8D07           446   lab030: nop
0680 8D07           447   lab031: nop
0682 8D07           448   lab032: nop
0684 8D07           449   lab033: nop
0686 8D07           450   lab034: nop
0688 8D07           451   lab035: nop
068A 8D07           452   lab036: nop
068C 8D07           453   lab037: nop
068E 8D07           454   lab038: nop
0690 8D07           455   lab039: nop
0692 8D07           456   lab040: nop
0694 8D07           457   lab041: nop
0696 8D07           458   lab042: nop
0698 8D07           459   lab043: nop
069A 8D07           460   lab044: nop
069C 8D07           461   lab045: nop
069E 8D07           462   lab046: nop
06A0 8D07           463   lab047: nop
06A2 8D07           464   lab048: nop
06A4 8D07           465   lab049: nop
06A6 8D07           466   lab050: nop
06A8 8D07           467   lab051: nop
06AA 8D07           468   lab052: nop
06AC 8D07           469   lab053: nop
06AE 8D07           470   lab054: nop
06B0 8D07           471   lab055: nop
06B2 8D07           472   lab056: nop
06B4 8D07           473   lab057: nop
06B6 8D07           474   lab058: nop
06B8 8D07           475   lab059: nop
06BA 8D07           476   lab060: nop
06BC 8D07           477   lab061: nop
06BE 8D07           478   lab062: nop
06C0 8D07           479   lab063: nop
06C2 8D07           480   lab064: nop
06C4 8D07           481   lab065: nop
06C6 8D07           482   lab066: nop
06C8 8D07           483   lab067: nop
06CA 8D07           484   lab068: nop
06CC 8D07           485   lab069: nop
06CE 8D07           486   lab070: nop
06D0 8D07           487   lab071: nop
06D2 8D07           488   lab072: nop
06D4 8D07           489   lab073: nop
06D6 8D07           490   lab074: nop
06D8 8D07           491   lab075: nop
06DA 8D07           492   lab076: nop
06DC 8D07           493   lab077: nop
06DE 8D07           494   lab078: nop
06E0 8D07           495   lab079: nop
06E2 8D07           496   lab080: nop
06E4 8D07           497   lab081: nop
06E6 8D07           498   lab082: nop
06E8 8D07           499   lab083: nop
06EA 8D07           500   lab084: nop
06EC 8D07           501   lab085: nop
06EE 8D07           502   lab086: nop
06F0 8D07           503   lab087: nop
06F2 8D07           504   lab088: nop
06F4 8D07           505   lab089: nop
06F6 8D07           506   lab090: nop
06F8 8D07           507   lab091: nop
06FA 8D07           508   lab092: nop
06FC 8D07           509   lab093: nop
06FE 8D07           510   lab094: nop
0700 8D07           511   lab095: nop
0702 8D07           512   lab096: nop
0704 8D07           513   lab097: nop
0706 8D07           514   lab098: nop
0708 8D07           515   lab099: nop
070A 8D07           516   lab100: nop
070C 8D07           517   lab101: nop
070E 8D07           518   lab102: nop
0710 8D07           519   lab103: nop
0712 8D07           520   lab104: nop
0714 8D07           521   lab105: nop
0716 8D07           522   lab106: nop
0718 8D07           523   lab107: nop
071A 8D07           524   lab108: nop
071C 8D07           525   lab109: nop
071E 8D07           526   lab110: nop
0720 8D07           527   lab111: nop
0722 8D07           528   lab112: nop
0724 8D07           529   lab113: nop
0726 8D07           530   lab114: nop
0728 8D07           531   lab115: nop
072A 8D07           532   lab116: nop
072C 8D07           533   lab117: nop
072E 8D07           534   lab118: nop
0730 8D07           535   lab119: nop
0732 8D07           536   lab120: nop
0734 8D07           537   lab121: nop
0736 8D07           538   lab122: nop
0738 8D07           539   lab123: nop
073A 8D07           540   lab124: nop
073C 8D07           541   lab125: nop
073E 8D07           542   lab126: nop
0740 8D07           543   lab127: nop
0742 8D07           544   lab128: nop
0744 8D07           545   lab129: nop
0746 8D07           546   lab130: nop
0748 8D07           547   lab131: nop
074A 8D07           548   lab132: nop
074C 8D07           549   lab133: nop
074E 8D07           550   lab134: nop
0750 8D07           551   lab135: nop
0752 8D07           552   lab136: nop
0754 8D07           553   lab137: nop
0756 8D07           554   lab138: nop
0758 8D07           555   lab139: nop
075A 8D07           556   lab140: nop
075C 8D07           557   lab141: nop
075E 8D07           558   lab142: nop
0760 8D07           559   lab143: nop
0762 8D07           560   lab144: nop
0764 8D07           561   lab145: nop
0766 8D07           562   lab146: nop
0768 8D07           563   lab147: nop
076A 8D07           564   lab148: nop
076C 8D07           565   lab149: nop
076E 8D07           566   lab150: nop
0770 8D07           567   lab151: nop
0772 8D07           568   lab152: nop
0774 8D07           569   lab153: nop
0776 8D07           570   lab154: nop
0778 8D07           571   lab155: nop
077A 8D07           572   lab156: nop
077C 8D07           573   lab157: nop
077E 8D07           574   lab158: nop
0780 8D07           575   lab159: nop
0782 8D07           576   lab160: nop
0784 8D07           577   lab161: nop
0786 8D07           578   lab162: nop
0788 8D07           579   lab163: nop
078A 8D07           580   lab164: nop
078C 8D07           581   lab165: nop
078E 8D07           582   lab166: nop
0790 8D07           583   lab167: nop
0792 8D07           584   lab168: nop
0794 8D07           585   lab169: nop
0796 8D07           586   lab170: nop
0798 8D07           587   lab171: nop
079A 8D07           588   lab172: nop
079C 8D07           589   lab173: nop
079E 8D07           590   lab174: nop
07A0 8D07           591   lab175: nop
07A2 8D07           592   lab176: nop
07A4 8D07           593   lab177: nop
07A6 8D07           594   lab178: nop
07A8 8D07           595   lab179: nop
07AA 8D07           596   lab180: nop
07AC 8D07           597   lab181: nop
07AE 8D07           598   lab182: nop
07B0 8D07           599   lab183: nop
07B2 8D07           600   lab184: nop
07B4 8D07           601   lab185: nop
07B6 8D07           602   lab186: nop
07B8 8D07           603   lab187: nop
07BA 8D07           604   lab188: nop
07BC 8D07           605   lab189: nop
07BE 8D07           606   lab190: nop
07C0 8D07           607   lab191: nop
07C2 8D07           608   lab192: nop
07C4 8D07           609   lab193: nop
07C6 8D07           610   lab194: nop
07C8 8D07           611   lab195: nop
07CA 8D07           612   lab196: nop
07CC 8D07           613   lab197: nop
07CE 8D07           614   lab198: nop
07D0 8D07           615   lab199: nop
07D2 8D07           616   lab200: nop
07D4 8D07           617   lab201: nop
07D6 8D07           618   lab202: nop
07D8 8D07           619   lab203: nop
07DA 8D07           620   lab204: nop
07DC 8D07           621   lab205: nop
07DE 8D07           622   lab206: nop
07E0 8D07           623   lab207: nop
07E2 8D07           624   lab208: nop
07E4 8D07           625   lab209: nop
07E6 8D07           626   lab210: nop
07E8 8D07           627   lab211: nop
07EA 8D07           628   lab212: nop
07EC 8D07           629   lab213: nop
07EE 8D07           630   lab214: nop
07F0 8D07           631   lab215: nop
07F2 8D07           632   lab216: nop
07F4 8D07           633   lab217: nop
07F6 8D07           634   lab218: nop
07F8 8D07           635   lab219: nop
07FA 8D07           636   lab220: nop
07FC 8D07           637   lab221: nop
07FE 8D07           638   lab222: nop
0800 8D07           639   lab223: nop
0802 8D07           640   lab224: nop
0804 8D07           641   lab225: nop
0806 8D07           642   lab226: nop
0808 8D07           643   lab227: nop
080A 8D07           644   lab228: nop
080C 8D07           645   lab229: nop
080E 8D07           646   lab230: nop
0810 8D07           647   lab231: nop
0812 8D07           648   lab232: nop
0814 8D07           649   lab233: nop
0816 8D07           650   lab234: nop
0818 8D07           651   lab235: nop
081A 8D07           652   lab236: nop
081C 8D07           653   lab237: nop
081E 8D07           654   lab238: nop
0820 8D07           655   lab239: nop
0822 8D07           656   lab240: nop
0824 8D07           657   lab241: nop
0826 8D07           658   lab242: nop
0828 8D07           659   lab243: nop
082A 8D07           660   lab244: nop
082C 8D07           661   lab245: nop
082E 8D07           662   lab246: nop
0830 8D07           663   lab247: nop
0832 8D07           664   lab248: nop
0834 8D07           665   lab249: nop
0836 8D07           666   lab250: nop
0838 8D07           667   lab251: nop
083A 8D07           668   lab252: nop
083C 8D07           669   lab253: nop
083E 8D07           670   lab254: nop
0840 8D07           671   lab255: nop
0842 8D07           672   lab256: nop
0844 8D07           673   lab257: nop
0846 8D07           674   lab258: nop
0848 8D07           675   lab259: nop
084A 8D07           676   lab260: nop
084C 8D07           677   lab261: nop
084E 8D07           678   lab262: nop
0850 8D07           679   lab263: nop
0852 8D07           680   lab264: nop
0854 8D07           681   lab265: nop
0856 8D07           682   lab266: nop
0858 8D07           683   lab267: nop
085A 8D07           684   lab268: nop
085C 8D07           685   lab269: nop
085E 8D07           686   lab270: nop
0860 8D07           687   lab271: nop
0862 8D07           688   lab272: nop
0864 8D07           689   lab273: nop
0866 8D07           690   lab274: nop
0868 8D07           691   lab275: nop
086A 8D07           692   lab276: nop
086C 8D07           693   lab277: nop
086E 8D07           694   lab278: nop
0870 8D07           695   lab279: nop
0872 8D07           696   lab280: nop
0874 8D07           697   lab281: nop
0876 8D07           698   lab282: nop
0878 8D07           699   lab283: nop
087A 8D07           700   lab284: nop
087C 8D07           701   lab285: nop
087E 8D07           702   lab286: nop
0880 8D07           703   lab287: nop
0882 8D07           704   lab288: nop
0884 8D07           705   lab289: nop
0886 8D07           706   lab290: nop
0888 8D07           707   lab291: nop
088A 8D07           708   lab292: nop
088C 8D07           709   lab293: nop
088E 8D07           710   lab294: nop
0890 8D07           711   lab295: nop
0892 8D07           712   lab296: nop
0894 8D07           713   lab297: nop
0896 8D07           714   lab298: nop
0898 8D07           715   lab299: nop
089A 8D07           716   lab300: nop
089C 8D07           717   lab301: nop
089E 8D07           718   lab302: nop
08A0 8D07           719   lab303: nop
08A2 8D07           720   lab304: nop
08A4 8D07           721   lab305: nop
08A6 8D07           722   lab306: nop
08A8 8D07           723   lab307: nop
08AA 8D07           724   lab308: nop
08AC 8D07           725   lab309: nop
08AE 8D07           726   lab310: nop
08B0 8D07           727   lab311: nop
08B2 8D07           728   lab312: nop
08B4 8D07           729   lab313: nop
08B6 8D07           730   lab314: nop
08B8 8D07           731   lab315: nop
08BA 8D07           732   lab316: nop
08BC 8D07           733   lab317: nop
08BE 8D07           734   lab318: nop
08C0 8D07           735   lab319: nop
08C2 8D07           736   lab320: nop
08C4 8D07           737   lab321: nop
08C6 8D07           738   lab322: nop
08C8 8D07           739   lab323: nop
08CA 8D07           740   lab324: nop
08CC 8D07           741   lab325: nop
08CE 8D07           742   lab326: nop
08D0 8D07           743   lab327: nop
08D2 8D07           744   lab328: nop
08D4 8D07           745   lab329: nop
08D6 8D07           746   lab330: nop
08D8 8D07           747   lab331: nop
08DA 8D07           748   lab332: nop
08DC 8D07           749   lab333: nop
08DE 8D07           750   lab334: nop
08E0 8D07           751   lab335: nop
08E2 8D07           752   lab336: nop
08E4 8D07           753   lab337: nop
08E6 8D07           754   lab338: nop
08E8 8D07           755   lab339: nop
08EA 8D07           756   lab340: nop
08EC 8D07           757   lab341: nop
08EE 8D07           758   lab342: nop
08F0 8D07           759   lab343: nop
08F2 8D07           760   lab344: nop
08F4 8D07           761   lab345: nop
08F6 8D07           762   lab346: nop
08F8 8D07           763   lab347: nop
08FA 8D07           764   lab348: nop
08FC 8D07           765   lab349: nop
08FE 8D07           766   lab350: nop
0900 8D07           767   lab351: nop
0902 8D07           768   lab352: nop
0904 8D07           769   lab353: nop
0906 8D07           770   lab354: nop
0908 8D07           771   lab355: nop
090A 8D07           772   lab356: nop
090C 8D07           773   lab357: nop
090E 8D07           774   lab358: nop
0910 8D07           775   lab359: nop
0912 8D07           776   lab360: nop
0914 8D07           777   lab361: nop
0916 8D07           778   lab362: nop
0918 8D07           779   lab363: nop
091A 8D07           780   lab364: nop
091C 8D07           781   lab365: nop
091E 8D07           782   lab366: nop
0920 8D07           783   lab367: nop
0922 8D07           784   lab368: nop
0924 8D07           785   lab369: nop
0926 8D07           786   lab370: nop
0928 8D07           787   lab371: nop
092A 8D07           788   lab372: nop
092C 8D07           789   lab373: nop
092E 8D07           790   lab374: nop
0930 8D07           791   lab375: nop
0932 8D07           792   lab376: nop
0934 8D07           793   lab377: nop
0936 8D07           794   lab378: nop
0938 8D07           795   lab379: nop
093A 8D07           796   lab380: nop
093C 8D07           797   lab381: nop
093E 8D07           798   lab382: nop
0940 8D07           799   lab383: nop
0942 8D07           800   lab384: nop
0944 8D07           801   lab385: nop
0946 8D07           802   lab386: nop
0948 8D07           803   lab387: nop
094A 8D07           804   lab388: nop
094C 8D07           805   lab389: nop
094E 8D07           806   lab390: nop
0950 8D07           807   lab391: nop
0952 8D07           808   lab392: nop
0954 8D07           809   lab393: nop
0956 8D07           810   lab394: nop
0958 8D07           811   lab395: nop
095A 8D07           812   lab396: nop
095C 8D07           813   lab397: nop
095E 8D07           814   lab398: nop
0960 8D07           815   lab399: nop
                    816 fwd:
0962 9E08           817   ret
0964                818 END tproc
                    819 END t

   0 errors
Assembly complete
