

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 A740            16   bit r4,#-1
             **** ERROR  120
0002 A640            17   bitb rh4,#-1
             **** ERROR   93
             **** ERROR  120
0004 A540            18   set r4,#-1
             **** ERROR  120
0006 A4C0            19   setb rl4,#-1
             **** ERROR   93
             **** ERROR  120
0008 FFFF  FFFF      20   res @r4,#-1
             **** ERROR   91
000C 6200  8100'     21   resb other,#-1
             **** ERROR   93
             **** ERROR  120
0010 0000' 
0012 6750  8100'     22   bit other(r5),#-1
             **** ERROR  120
0016 0000' 
0018 B349  FFFF      23   sla r4,#-1
             **** ERROR   93
001C B249  FFFF      24   slab rh4,#-1
             **** ERROR   93
0020 B34D  FFFF      25   slal rr4,#-1
             **** ERROR   93
0024 B349  0001      26   sra r4,#-1
             **** ERROR   93
0028 B249  0001      27   srab rh4,#-1
             **** ERROR   93
002C B34D  0001      28   sral rr4,#-1
             **** ERROR   93
0030 B341  FFFF      29   sll r4,#-1
             **** ERROR   93
0034 B241  FFFF      30   sllb rh4,#-1
             **** ERROR   93
0038 B345  FFFF      31   slll rr4,#-1
             **** ERROR   93
003C B341  0001      32   srl r4,#-1
             **** ERROR   93
0040 B241  0001      33   srlb rh4,#-1
             **** ERROR   93
0044 B345  0001      34   srll rr4,#-1
             **** ERROR   93
0048 FFFC            35   rl r4,#-1
             **** ERROR   93
004A FFFC            36   rlb rl4,#-1
             **** ERROR   93
004C FFFC            37   rr r4,#-1
             **** ERROR   93
004E FFFC            38   rrb rl4,#-1
             **** ERROR   93
0050 FFFC            39   rlc r4,#-1
             **** ERROR   93
0052 FFFC            40   rlcb rl4,#-1
             **** ERROR   93
0054 FFFC            41   rrc r4,#-1
             **** ERROR   93
0056 FFFC            42   rrcb rl4,#-1
             **** ERROR   93
0058 A940            43   inc r4,#-1
             **** ERROR  120
005A AA40            44   decb rh4,#-1
             **** ERROR  120
005C 6900  8100'     45   inc other,#-1
             **** ERROR  120
0060 0000' 
0062 BD40            46   ldk r4,#-1
             **** ERROR  120
0064 7FFF            47   sc #-1
0066 FFFF  FFFF      48   in r4,#-1
             **** ERROR   91
006A FFFF  FFFF      49   out #-1,r4
             **** ERROR   91
006E FFFF  FFFF      50   inb rh4,#-1
             **** ERROR   91
0072 FFFF  FFFF      51   sin r4,#-1
             **** ERROR   91
0076 C4FF            52   ldb rh4,#-1
0078 000C  FFFF      53   addb rl4,#-1
007C 0A04  FFFF      54   cpb rh4,#-1
0080 2104  FFFF      55   ld r4,#-1
0084 1404  FFFF      56   ldl rr4,#-1
0088 FFFF  
008A FFFF  FFFF      57   rldb rh4,rl-
             **** ERROR   91
008E FFFF  FFFF  
             **** ERROR   91
0092 FFFF  FFFF      58   ldctl r4,#-1
             **** ERROR   91
0096 A740            59   bit r4,#0
0098 A640            60   bitb rh4,#0
009A A540            61   set r4,#0
009C A4C0            62   setb rl4,#0
009E FFFF  FFFF      63   res @r4,#0
             **** ERROR   91
00A2 6200  8100'     64   resb other,#0
00A6 0000' 
00A8 6750  8100'     65   bit other(r5),#0
00AC 0000' 
00AE B349  0000      66   sla r4,#0
00B2 B249  0000      67   slab rh4,#0
00B6 B34D  0000      68   slal rr4,#0
00BA B349  0000      69   sra r4,#0
00BE B249  0000      70   srab rh4,#0
00C2 B34D  0000      71   sral rr4,#0
00C6 B341  0000      72   sll r4,#0
00CA B241  0000      73   sllb rh4,#0
00CE B345  0000      74   slll rr4,#0
00D2 B341  0000      75   srl r4,#0
00D6 B241  0000      76   srlb rh4,#0
00DA B345  0000      77   srll rr4,#0
00DE FFFE            78   rl r4,#0
             **** ERROR   93
00E0 FFFE            79   rlb rl4,#0
             **** ERROR   93
00E2 FFFE            80   rr r4,#0
             **** ERROR   93
00E4 FFFE            81   rrb rl4,#0
             **** ERROR   93
00E6 FFFE            82   rlc r4,#0
             **** ERROR   93
00E8 FFFE            83   rlcb rl4,#0
             **** ERROR   93
00EA FFFE            84   rrc r4,#0
             **** ERROR   93
00EC FFFE            85   rrcb rl4,#0
             **** ERROR   93
00EE A940            86   inc r4,#0
             **** ERROR  120
00F0 AA40            87   decb rh4,#0
             **** ERROR  120
00F2 6900  8100'     88   inc other,#0
             **** ERROR  120
00F6 0000' 
00F8 BD40            89   ldk r4,#0
00FA 7F00            90   sc #0
00FC FFFF  FFFF      91   in r4,#0
             **** ERROR   91
0100 FFFF  FFFF      92   out #0,r4
             **** ERROR   91
0104 FFFF  FFFF      93   inb rh4,#0
             **** ERROR   91
0108 FFFF  FFFF      94   sin r4,#0
             **** ERROR   91
010C C400            95   ldb rh4,#0
010E 000C  0000      96   addb rl4,#0
0112 0A04  0000      97   cpb rh4,#0
0116 2104  0000      98   ld r4,#0
011A 1404  0000      99   ldl rr4,#0
011E 0000  
0120 BE84           100   rldb rh4,rl0
0122 FFFF  FFFF     101   ldctl r4,#0
             **** ERROR   91
0126 A741           102   bit r4,#1
0128 A641           103   bitb rh4,#1
012A A541           104   set r4,#1
012C A4C1           105   setb rl4,#1
012E FFFF  FFFF     106   res @r4,#1
             **** ERROR   91
0132 6201  8100'    107   resb other,#1
0136 0000' 
0138 6751  8100'    108   bit other(r5),#1
013C 0000' 
013E B349  0001     109   sla r4,#1
0142 B249  0001     110   slab rh4,#1
0146 B34D  0001     111   slal rr4,#1
014A B349  FFFF     112   sra r4,#1
014E B249  FFFF     113   srab rh4,#1
0152 B34D  FFFF     114   sral rr4,#1
0156 B341  0001     115   sll r4,#1
015A B241  0001     116   sllb rh4,#1
015E B345  0001     117   slll rr4,#1
0162 B341  FFFF     118   srl r4,#1
0166 B241  FFFF     119   srlb rh4,#1
016A B345  FFFF     120   srll rr4,#1
016E B340           121   rl r4,#1
0170 B2C0           122   rlb rl4,#1
0172 B344           123   rr r4,#1
0174 B2C4           124   rrb rl4,#1
0176 B348           125   rlc r4,#1
0178 B2C8           126   rlcb rl4,#1
017A B34C           127   rrc r4,#1
017C B2CC           128   rrcb rl4,#1
017E A940           129   inc r4,#1
0180 AA40           130   decb rh4,#1
0182 6900  8100'    131   inc other,#1
0186 0000' 
0188 BD41           132   ldk r4,#1
018A 7F01           133   sc #1
018C FFFF  FFFF     134   in r4,#1
             **** ERROR   91
0190 FFFF  FFFF     135   out #1,r4
             **** ERROR   91
0194 FFFF  FFFF     136   inb rh4,#1
             **** ERROR   91
0198 FFFF  FFFF     137   sin r4,#1
             **** ERROR   91
019C C401           138   ldb rh4,#1
019E 000C  0101     139   addb rl4,#1
01A2 0A04  0101     140   cpb rh4,#1
01A6 2104  0001     141   ld r4,#1
01AA 1404  0000     142   ldl rr4,#1
01AE 0001  
01B0 BE94           143   rldb rh4,rl1
01B2 FFFF  FFFF     144   ldctl r4,#1
             **** ERROR   91
01B6 A742           145   bit r4,#2
01B8 A642           146   bitb rh4,#2
01BA A542           147   set r4,#2
01BC A4C2           148   setb rl4,#2
01BE FFFF  FFFF     149   res @r4,#2
             **** ERROR   91
01C2 6202  8100'    150   resb other,#2
01C6 0000' 
01C8 6752  8100'    151   bit other(r5),#2
01CC 0000' 
01CE B349  0002     152   sla r4,#2
01D2 B249  0002     153   slab rh4,#2
01D6 B34D  0002     154   slal rr4,#2
01DA B349  FFFE     155   sra r4,#2
01DE B249  FFFE     156   srab rh4,#2
01E2 B34D  FFFE     157   sral rr4,#2
01E6 B341  0002     158   sll r4,#2
01EA B241  0002     159   sllb rh4,#2
01EE B345  0002     160   slll rr4,#2
01F2 B341  FFFE     161   srl r4,#2
01F6 B241  FFFE     162   srlb rh4,#2
01FA B345  FFFE     163   srll rr4,#2
01FE B342           164   rl r4,#2
0200 B2C2           165   rlb rl4,#2
0202 B346           166   rr r4,#2
0204 B2C6           167   rrb rl4,#2
0206 B34A           168   rlc r4,#2
0208 B2CA           169   rlcb rl4,#2
020A B34E           170   rrc r4,#2
020C B2CE           171   rrcb rl4,#2
020E A941           172   inc r4,#2
0210 AA41           173   decb rh4,#2
0212 6901  8100'    174   inc other,#2
0216 0000' 
0218 BD42           175   ldk r4,#2
021A 7F02           176   sc #2
021C FFFF  FFFF     177   in r4,#2
             **** ERROR   91
0220 FFFF  FFFF     178   out #2,r4
             **** ERROR   91
0224 FFFF  FFFF     179   inb rh4,#2
             **** ERROR   91
0228 FFFF  FFFF     180   sin r4,#2
             **** ERROR   91
022C C402           181   ldb rh4,#2
022E 000C  0202     182   addb rl4,#2
0232 0A04  0202     183   cpb rh4,#2
0236 2104  0002     184   ld r4,#2
023A 1404  0000     185   ldl rr4,#2
023E 0002  
0240 BEA4           186   rldb rh4,rl2
0242 FFFF  FFFF     187   ldctl r4,#2
             **** ERROR   91
0246 A743           188   bit r4,#3
0248 A643           189   bitb rh4,#3
024A A543           190   set r4,#3
024C A4C3           191   setb rl4,#3
024E FFFF  FFFF     192   res @r4,#3
             **** ERROR   91
0252 6203  8100'    193   resb other,#3
0256 0000' 
0258 6753  8100'    194   bit other(r5),#3
025C 0000' 
025E B349  0003     195   sla r4,#3
0262 B249  0003     196   slab rh4,#3
0266 B34D  0003     197   slal rr4,#3
026A B349  FFFD     198   sra r4,#3
026E B249  FFFD     199   srab rh4,#3
0272 B34D  FFFD     200   sral rr4,#3
0276 B341  0003     201   sll r4,#3
027A B241  0003     202   sllb rh4,#3
027E B345  0003     203   slll rr4,#3
0282 B341  FFFD     204   srl r4,#3
0286 B241  FFFD     205   srlb rh4,#3
028A B345  FFFD     206   srll rr4,#3
028E B344           207   rl r4,#3
             **** ERROR   93
0290 B2C4           208   rlb rl4,#3
             **** ERROR   93
0292 B344           209   rr r4,#3
             **** ERROR   93
0294 B2C4           210   rrb rl4,#3
             **** ERROR   93
0296 B34C           211   rlc r4,#3
             **** ERROR   93
0298 B2CC           212   rlcb rl4,#3
             **** ERROR   93
029A B34C           213   rrc r4,#3
             **** ERROR   93
029C B2CC           214   rrcb rl4,#3
             **** ERROR   93
029E A942           215   inc r4,#3
02A0 AA42           216   decb rh4,#3
02A2 6902  8100'    217   inc other,#3
02A6 0000' 
02A8 BD43           218   ldk r4,#3
02AA 7F03           219   sc #3
02AC FFFF  FFFF     220   in r4,#3
             **** ERROR   91
02B0 FFFF  FFFF     221   out #3,r4
             **** ERROR   91
02B4 FFFF  FFFF     222   inb rh4,#3
             **** ERROR   91
02B8 FFFF  FFFF     223   sin r4,#3
             **** ERROR   91
02BC C403           224   ldb rh4,#3
02BE 000C  0303     225   addb rl4,#3
02C2 0A04  0303     226   cpb rh4,#3
02C6 2104  0003     227   ld r4,#3
02CA 1404  0000     228   ldl rr4,#3
02CE 0003  
02D0 BEB4           229   rldb rh4,rl3
02D2 FFFF  FFFF     230   ldctl r4,#3
             **** ERROR   91
02D6 A747           231   bit r4,#7
02D8 A647           232   bitb rh4,#7
02DA A547           233   set r4,#7
02DC A4C7           234   setb rl4,#7
02DE FFFF  FFFF     235   res @r4,#7
             **** ERROR   91
02E2 6207  8100'    236   resb other,#7
02E6 0000' 
02E8 6757  8100'    237   bit other(r5),#7
02EC 0000' 
02EE B349  0007     238   sla r4,#7
02F2 B249  0007     239   slab rh4,#7
02F6 B34D  0007     240   slal rr4,#7
02FA B349  FFF9     241   sra r4,#7
02FE B249  FFF9     242   srab rh4,#7
0302 B34D  FFF9     243   sral rr4,#7
0306 B341  0007     244   sll r4,#7
030A B241  0007     245   sllb rh4,#7
030E B345  0007     246   slll rr4,#7
0312 B341  FFF9     247   srl r4,#7
0316 B241  FFF9     248   srlb rh4,#7
031A B345  FFF9     249   srll rr4,#7
031E B34C           250   rl r4,#7
             **** ERROR   93
0320 B2CC           251   rlb rl4,#7
             **** ERROR   93
0322 B34C           252   rr r4,#7
             **** ERROR   93
0324 B2CC           253   rrb rl4,#7
             **** ERROR   93
0326 B34C           254   rlc r4,#7
             **** ERROR   93
0328 B2CC           255   rlcb rl4,#7
             **** ERROR   93
032A B34C           256   rrc r4,#7
             **** ERROR   93
032C B2CC           257   rrcb rl4,#7
             **** ERROR   93
032E A946           258   inc r4,#7
0330 AA46           259   decb rh4,#7
0332 6906  8100'    260   inc other,#7
0336 0000' 
0338 BD47           261   ldk r4,#7
033A 7F07           262   sc #7
033C FFFF  FFFF     263   in r4,#7
             **** ERROR   91
0340 FFFF  FFFF     264   out #7,r4
             **** ERROR   91
0344 FFFF  FFFF     265   inb rh4,#7
             **** ERROR   91
0348 FFFF  FFFF     266   sin r4,#7
             **** ERROR   91
034C C407           267   ldb rh4,#7
034E 000C  0707     268   addb rl4,#7
0352 0A04  0707     269   cpb rh4,#7
0356 2104  0007     270   ld r4,#7
035A 1404  0000     271   ldl rr4,#7
035E 0007  
0360 BEF4           272   rldb rh4,rl7
0362 FFFF  FFFF     273   ldctl r4,#7
             **** ERROR   91
0366 A748           274   bit r4,#8
0368 A648           275   bitb rh4,#8
             **** ERROR   93
036A A548           276   set r4,#8
036C A4C8           277   setb rl4,#8
             **** ERROR   93
036E FFFF  FFFF     278   res @r4,#8
             **** ERROR   91
0372 6208  8100'    279   resb other,#8
             **** ERROR   93
0376 0000' 
0378 6758  8100'    280   bit other(r5),#8
037C 0000' 
037E B349  0008     281   sla r4,#8
0382 B249  0008     282   slab rh4,#8
0386 B34D  0008     283   slal rr4,#8
038A B349  FFF8     284   sra r4,#8
038E B249  FFF8     285   srab rh4,#8
0392 B34D  FFF8     286   sral rr4,#8
0396 B341  0008     287   sll r4,#8
039A B241  0008     288   sllb rh4,#8
039E B345  0008     289   slll rr4,#8
03A2 B341  FFF8     290   srl r4,#8
03A6 B241  FFF8     291   srlb rh4,#8
03AA B345  FFF8     292   srll rr4,#8
03AE B34E           293   rl r4,#8
             **** ERROR   93
03B0 B2CE           294   rlb rl4,#8
             **** ERROR   93
03B2 B34E           295   rr r4,#8
             **** ERROR   93
03B4 B2CE           296   rrb rl4,#8
             **** ERROR   93
03B6 B34E           297   rlc r4,#8
             **** ERROR   93
03B8 B2CE           298   rlcb rl4,#8
             **** ERROR   93
03BA B34E           299   rrc r4,#8
             **** ERROR   93
03BC B2CE           300   rrcb rl4,#8
             **** ERROR   93
03BE A947           301   inc r4,#8
03C0 AA47           302   decb rh4,#8
03C2 6907  8100'    303   inc other,#8
03C6 0000' 
03C8 BD48           304   ldk r4,#8
03CA 7F08           305   sc #8
03CC FFFF  FFFF     306   in r4,#8
             **** ERROR   91
03D0 FFFF  FFFF     307   out #8,r4
             **** ERROR   91
03D4 FFFF  FFFF     308   inb rh4,#8
             **** ERROR   91
03D8 FFFF  FFFF     309   sin r4,#8
             **** ERROR   91
03DC C408           310   ldb rh4,#8
03DE 000C  0808     311   addb rl4,#8
03E2 0A04  0808     312   cpb rh4,#8
03E6 2104  0008     313   ld r4,#8
03EA 1404  0000     314   ldl rr4,#8
03EE 0008  
03F0 FFFF  FFFF     315   rldb rh4,rl8
             **** ERROR   91
03F4 FFFF  FFFF     316   ldctl r4,#8
             **** ERROR   91
03F8 A749           317   bit r4,#9
03FA A649           318   bitb rh4,#9
             **** ERROR   93
03FC A549           319   set r4,#9
03FE A4C9           320   setb rl4,#9
             **** ERROR   93
0400 FFFF  FFFF     321   res @r4,#9
             **** ERROR   91
0404 6209  8100'    322   resb other,#9
             **** ERROR   93
0408 0000' 
040A 6759  8100'    323   bit other(r5),#9
040E 0000' 
0410 B349  0009     324   sla r4,#9
0414 B249  0009     325   slab rh4,#9
             **** ERROR   93
0418 B34D  0009     326   slal rr4,#9
041C B349  FFF7     327   sra r4,#9
0420 B249  FFF7     328   srab rh4,#9
             **** ERROR   93
0424 B34D  FFF7     329   sral rr4,#9
0428 B341  0009     330   sll r4,#9
042C B241  0009     331   sllb rh4,#9
             **** ERROR   93
0430 B345  0009     332   slll rr4,#9
0434 B341  FFF7     333   srl r4,#9
0438 B241  FFF7     334   srlb rh4,#9
             **** ERROR   93
043C B345  FFF7     335   srll rr4,#9
0440 B350           336   rl r4,#9
             **** ERROR   93
0442 B2D0           337   rlb rl4,#9
             **** ERROR   93
0444 B354           338   rr r4,#9
             **** ERROR   93
0446 B2D4           339   rrb rl4,#9
             **** ERROR   93
0448 B358           340   rlc r4,#9
             **** ERROR   93
044A B2D8           341   rlcb rl4,#9
             **** ERROR   93
044C B35C           342   rrc r4,#9
             **** ERROR   93
044E B2DC           343   rrcb rl4,#9
             **** ERROR   93
0450 A948           344   inc r4,#9
0452 AA48           345   decb rh4,#9
0454 6908  8100'    346   inc other,#9
0458 0000' 
045A BD49           347   ldk r4,#9
045C 7F09           348   sc #9
045E FFFF  FFFF     349   in r4,#9
             **** ERROR   91
0462 FFFF  FFFF     350   out #9,r4
             **** ERROR   91
0466 FFFF  FFFF     351   inb rh4,#9
             **** ERROR   91
046A FFFF  FFFF     352   sin r4,#9
             **** ERROR   91
046E C409           353   ldb rh4,#9
0470 000C  0909     354   addb rl4,#9
0474 0A04  0909     355   cpb rh4,#9
0478 2104  0009     356   ld r4,#9
047C 1404  0000     357   ldl rr4,#9
0480 0009  
0482 FFFF  FFFF     358   rldb rh4,rl9
             **** ERROR   91
0486 FFFF  FFFF     359   ldctl r4,#9
             **** ERROR   91
048A A74F           360   bit r4,#15
048C A64F           361   bitb rh4,#15
             **** ERROR   93
048E A54F           362   set r4,#15
0490 A4CF           363   setb rl4,#15
             **** ERROR   93
0492 FFFF  FFFF     364   res @r4,#15
             **** ERROR   91
0496 620F  8100'    365   resb other,#15
             **** ERROR   93
049A 0000' 
049C 675F  8100'    366   bit other(r5),#15
04A0 0000' 
04A2 B349  000F     367   sla r4,#15
04A6 B249  000F     368   slab rh4,#15
             **** ERROR   93
04AA B34D  000F     369   slal rr4,#15
04AE B349  FFF1     370   sra r4,#15
04B2 B249  FFF1     371   srab rh4,#15
             **** ERROR   93
04B6 B34D  FFF1     372   sral rr4,#15
04BA B341  000F     373   sll r4,#15
04BE B241  000F     374   sllb rh4,#15
             **** ERROR   93
04C2 B345  000F     375   slll rr4,#15
04C6 B341  FFF1     376   srl r4,#15
04CA B241  FFF1     377   srlb rh4,#15
             **** ERROR   93
04CE B345  FFF1     378   srll rr4,#15
04D2 B35C           379   rl r4,#15
             **** ERROR   93
04D4 B2DC           380   rlb rl4,#15
             **** ERROR   93
04D6 B35C           381   rr r4,#15
             **** ERROR   93
04D8 B2DC           382   rrb rl4,#15
             **** ERROR   93
04DA B35C           383   rlc r4,#15
             **** ERROR   93
04DC B2DC           384   rlcb rl4,#15
             **** ERROR   93
04DE B35C           385   rrc r4,#15
             **** ERROR   93
04E0 B2DC           386   rrcb rl4,#15
             **** ERROR   93
04E2 A94E           387   inc r4,#15
04E4 AA4E           388   decb rh4,#15
04E6 690E  8100'    389   inc other,#15
04EA 0000' 
04EC BD4F           390   ldk r4,#15
04EE 7F0F           391   sc #15
04F0 FFFF  FFFF     392   in r4,#15
             **** ERROR   91
04F4 FFFF  FFFF     393   out #15,r4
             **** ERROR   91
04F8 FFFF  FFFF     394   inb rh4,#15
             **** ERROR   91
04FC FFFF  FFFF     395   sin r4,#15
             **** ERROR   91
0500 C40F           396   ldb rh4,#15
0502 000C  0F0F     397   addb rl4,#15
0506 0A04  0F0F     398   cpb rh4,#15
050A 2104  000F     399   ld r4,#15
050E 1404  0000     400   ldl rr4,#15
0512 000F  
0514 BE94           401   rldb rh4,rl1
0516 FFFF  FFFF     402   ldctl r4,#15
             **** ERROR   91
051A A740           403   bit r4,#16
             **** ERROR  120
051C A640           404   bitb rh4,#16
             **** ERROR   93
             **** ERROR  120
051E A540           405   set r4,#16
             **** ERROR  120
0520 A4C0           406   setb rl4,#16
             **** ERROR   93
             **** ERROR  120
0522 FFFF  FFFF     407   res @r4,#16
             **** ERROR   91
0526 6200  8100'    408   resb other,#16
             **** ERROR   93
             **** ERROR  120
052A 0000' 
052C 6750  8100'    409   bit other(r5),#16
             **** ERROR  120
0530 0000' 
0532 B349  0010     410   sla r4,#16
0536 B249  0010     411   slab rh4,#16
             **** ERROR   93
053A B34D  0010     412   slal rr4,#16
053E B349  FFF0     413   sra r4,#16
0542 B249  FFF0     414   srab rh4,#16
             **** ERROR   93
0546 B34D  FFF0     415   sral rr4,#16
054A B341  0010     416   sll r4,#16
054E B241  0010     417   sllb rh4,#16
             **** ERROR   93
0552 B345  0010     418   slll rr4,#16
0556 B341  FFF0     419   srl r4,#16
055A B241  FFF0     420   srlb rh4,#16
             **** ERROR   93
055E B345  FFF0     421   srll rr4,#16
0562 B35E           422   rl r4,#16
             **** ERROR   93
0564 B2DE           423   rlb rl4,#16
             **** ERROR   93
0566 B35E           424   rr r4,#16
             **** ERROR   93
0568 B2DE           425   rrb rl4,#16
             **** ERROR   93
056A B35E           426   rlc r4,#16
             **** ERROR   93
056C B2DE           427   rlcb rl4,#16
             **** ERROR   93
056E B35E           428   rrc r4,#16
             **** ERROR   93
0570 B2DE           429   rrcb rl4,#16
             **** ERROR   93
0572 A94F           430   inc r4,#16
0574 AA4F           431   decb rh4,#16
0576 690F  8100'    432   inc other,#16
057A 0000' 
057C BD40           433   ldk r4,#16
             **** ERROR  120
057E 7F10           434   sc #16
0580 FFFF  FFFF     435   in r4,#16
             **** ERROR   91
0584 FFFF  FFFF     436   out #16,r4
             **** ERROR   91
0588 FFFF  FFFF     437   inb rh4,#16
             **** ERROR   91
058C FFFF  FFFF     438   sin r4,#16
             **** ERROR   91
0590 C410           439   ldb rh4,#16
0592 000C  1010     440   addb rl4,#16
0596 0A04  1010     441   cpb rh4,#16
059A 2104  0010     442   ld r4,#16
059E 1404  0000     443   ldl rr4,#16
05A2 0010  
05A4 BE94           444   rldb rh4,rl1
05A6 FFFF  FFFF     445   ldctl r4,#16
             **** ERROR   91
05AA A740           446   bit r4,#17
             **** ERROR  120
05AC A640           447   bitb rh4,#17
             **** ERROR   93
             **** ERROR  120
05AE A540           448   set r4,#17
             **** ERROR  120
05B0 A4C0           449   setb rl4,#17
             **** ERROR   93
             **** ERROR  120
05B2 FFFF  FFFF     450   res @r4,#17
             **** ERROR   91
05B6 6200  8100'    451   resb other,#17
             **** ERROR   93
             **** ERROR  120
05BA 0000' 
05BC 6750  8100'    452   bit other(r5),#17
             **** ERROR  120
05C0 0000' 
05C2 B349  0011     453   sla r4,#17
             **** ERROR   93
05C6 B249  0011     454   slab rh4,#17
             **** ERROR   93
05CA B34D  0011     455   slal rr4,#17
05CE B349  FFEF     456   sra r4,#17
             **** ERROR   93
05D2 B249  FFEF     457   srab rh4,#17
             **** ERROR   93
05D6 B34D  FFEF     458   sral rr4,#17
05DA B341  0011     459   sll r4,#17
             **** ERROR   93
05DE B241  0011     460   sllb rh4,#17
             **** ERROR   93
05E2 B345  0011     461   slll rr4,#17
05E6 B341  FFEF     462   srl r4,#17
             **** ERROR   93
05EA B241  FFEF     463   srlb rh4,#17
             **** ERROR   93
05EE B345  FFEF     464   srll rr4,#17
05F2 B360           465   rl r4,#17
             **** ERROR   93
05F4 B2E0           466   rlb rl4,#17
             **** ERROR   93
05F6 B364           467   rr r4,#17
             **** ERROR   93
05F8 B2E4           468   rrb rl4,#17
             **** ERROR   93
05FA B368           469   rlc r4,#17
             **** ERROR   93
05FC B2E8           470   rlcb rl4,#17
             **** ERROR   93
05FE B36C           471   rrc r4,#17
             **** ERROR   93
0600 B2EC           472   rrcb rl4,#17
             **** ERROR   93
0602 A940           473   inc r4,#17
             **** ERROR  120
0604 AA40           474   decb rh4,#17
             **** ERROR  120
0606 6900  8100'    475   inc other,#17
             **** ERROR  120
060A 0000' 
060C BD40           476   ldk r4,#17
             **** ERROR  120
060E 7F11           477   sc #17
0610 FFFF  FFFF     478   in r4,#17
             **** ERROR   91
0614 FFFF  FFFF     479   out #17,r4
             **** ERROR   91
0618 FFFF  FFFF     480   inb rh4,#17
             **** ERROR   91
061C FFFF  FFFF     481   sin r4,#17
             **** ERROR   91
0620 C411           482   ldb rh4,#17
0622 000C  1111     483   addb rl4,#17
0626 0A04  1111     484   cpb rh4,#17
062A 2104  0011     485   ld r4,#17
062E 1404  0000     486   ldl rr4,#17
0632 0011  
0634 BE94           487   rldb rh4,rl1
0636 FFFF  FFFF     488   ldctl r4,#17
             **** ERROR   91
063A A740           489   bit r4,#31
             **** ERROR  120
063C A640           490   bitb rh4,#31
             **** ERROR   93
             **** ERROR  120
063E A540           491   set r4,#31
             **** ERROR  120
0640 A4C0           492   setb rl4,#31
             **** ERROR   93
             **** ERROR  120
0642 FFFF  FFFF     493   res @r4,#31
             **** ERROR   91
0646 6200  8100'    494   resb other,#31
             **** ERROR   93
             **** ERROR  120
064A 0000' 
064C 6750  8100'    495   bit other(r5),#31
             **** ERROR  120
0650 0000' 
0652 B349  001F     496   sla r4,#31
             **** ERROR   93
0656 B249  001F     497   slab rh4,#31
             **** ERROR   93
065A B34D  001F     498   slal rr4,#31
065E B349  FFE1     499   sra r4,#31
             **** ERROR   93
0662 B249  FFE1     500   srab rh4,#31
             **** ERROR   93
0666 B34D  FFE1     501   sral rr4,#31
066A B341  001F     502   sll r4,#31
             **** ERROR   93
066E B241  001F     503   sllb rh4,#31
             **** ERROR   93
0672 B345  001F     504   slll rr4,#31
0676 B341  FFE1     505   srl r4,#31
             **** ERROR   93
067A B241  FFE1     506   srlb rh4,#31
             **** ERROR   93
067E B345  FFE1     507   srll rr4,#31
0682 B37C           508   rl r4,#31
             **** ERROR   93
0684 B2FC           509   rlb rl4,#31
             **** ERROR   93
0686 B37C           510   rr r4,#31
             **** ERROR   93
0688 B2FC           511   rrb rl4,#31
             **** ERROR   93
068A B37C           512   rlc r4,#31
             **** ERROR   93
068C B2FC           513   rlcb rl4,#31
             **** ERROR   93
068E B37C           514   rrc r4,#31
             **** ERROR   93
0690 B2FC           515   rrcb rl4,#31
             **** ERROR   93
0692 A940           516   inc r4,#31
             **** ERROR  120
0694 AA40           517   decb rh4,#31
             **** ERROR  120
0696 6900  8100'    518   inc other,#31
             **** ERROR  120
069A 0000' 
069C BD40           519   ldk r4,#31
             **** ERROR  120
069E 7F1F           520   sc #31
06A0 FFFF  FFFF     521   in r4,#31
             **** ERROR   91
06A4 FFFF  FFFF     522   out #31,r4
             **** ERROR   91
06A8 FFFF  FFFF     523   inb rh4,#31
             **** ERROR   91
06AC FFFF  FFFF     524   sin r4,#31
             **** ERROR   91
06B0 C41F           525   ldb rh4,#31
06B2 000C  1F1F     526   addb rl4,#31
06B6 0A04  1F1F     527   cpb rh4,#31
06BA 2104  001F     528   ld r4,#31
06BE 1404  0000     529   ldl rr4,#31
06C2 001F  
06C4 BEB4           530   rldb rh4,rl3
06C6 FFFF  FFFF     531   ldctl r4,#31
             **** ERROR   91
06CA A740           532   bit r4,#32
             **** ERROR  120
06CC A640           533   bitb rh4,#32
             **** ERROR   93
             **** ERROR  120
06CE A540           534   set r4,#32
             **** ERROR  120
06D0 A4C0           535   setb rl4,#32
             **** ERROR   93
             **** ERROR  120
06D2 FFFF  FFFF     536   res @r4,#32
             **** ERROR   91
06D6 6200  8100'    537   resb other,#32
             **** ERROR   93
             **** ERROR  120
06DA 0000' 
06DC 6750  8100'    538   bit other(r5),#32
             **** ERROR  120
06E0 0000' 
06E2 B349  0020     539   sla r4,#32
             **** ERROR   93
06E6 B249  0020     540   slab rh4,#32
             **** ERROR   93
06EA B34D  0020     541   slal rr4,#32
06EE B349  FFE0     542   sra r4,#32
             **** ERROR   93
06F2 B249  FFE0     543   srab rh4,#32
             **** ERROR   93
06F6 B34D  FFE0     544   sral rr4,#32
06FA B341  0020     545   sll r4,#32
             **** ERROR   93
06FE B241  0020     546   sllb rh4,#32
             **** ERROR   93
0702 B345  0020     547   slll rr4,#32
0706 B341  FFE0     548   srl r4,#32
             **** ERROR   93
070A B241  FFE0     549   srlb rh4,#32
             **** ERROR   93
070E B345  FFE0     550   srll rr4,#32
0712 B37E           551   rl r4,#32
             **** ERROR   93
0714 B2FE           552   rlb rl4,#32
             **** ERROR   93
0716 B37E           553   rr r4,#32
             **** ERROR   93
0718 B2FE           554   rrb rl4,#32
             **** ERROR   93
071A B37E           555   rlc r4,#32
             **** ERROR   93
071C B2FE           556   rlcb rl4,#32
             **** ERROR   93
071E B37E           557   rrc r4,#32
             **** ERROR   93
0720 B2FE           558   rrcb rl4,#32
             **** ERROR   93
0722 A940           559   inc r4,#32
             **** ERROR  120
0724 AA40           560   decb rh4,#32
             **** ERROR  120
0726 6900  8100'    561   inc other,#32
             **** ERROR  120
072A 0000' 
072C BD40           562   ldk r4,#32
             **** ERROR  120
072E 7F20           563   sc #32
0730 FFFF  FFFF     564   in r4,#32
             **** ERROR   91
0734 FFFF  FFFF     565   out #32,r4
             **** ERROR   91
0738 FFFF  FFFF     566   inb rh4,#32
             **** ERROR   91
073C FFFF  FFFF     567   sin r4,#32
             **** ERROR   91
0740 C420           568   ldb rh4,#32
0742 000C  2020     569   addb rl4,#32
0746 0A04  2020     570   cpb rh4,#32
074A 2104  0020     571   ld r4,#32
074E 1404  0000     572   ldl rr4,#32
0752 0020  
0754 BEB4           573   rldb rh4,rl3
0756 FFFF  FFFF     574   ldctl r4,#32
             **** ERROR   91
075A A740           575   bit r4,#33
             **** ERROR  120
075C A640           576   bitb rh4,#33
             **** ERROR   93
             **** ERROR  120
075E A540           577   set r4,#33
             **** ERROR  120
0760 A4C0           578   setb rl4,#33
             **** ERROR   93
             **** ERROR  120
0762 FFFF  FFFF     579   res @r4,#33
             **** ERROR   91
0766 6200  8100'    580   resb other,#33
             **** ERROR   93
             **** ERROR  120
076A 0000' 
076C 6750  8100'    581   bit other(r5),#33
             **** ERROR  120
0770 0000' 
0772 B349  0021     582   sla r4,#33
             **** ERROR   93
0776 B249  0021     583   slab rh4,#33
             **** ERROR   93
077A B34D  0021     584   slal rr4,#33
             **** ERROR   93
077E B349  FFDF     585   sra r4,#33
             **** ERROR   93
0782 B249  FFDF     586   srab rh4,#33
             **** ERROR   93
0786 B34D  FFDF     587   sral rr4,#33
             **** ERROR   93
078A B341  0021     588   sll r4,#33
             **** ERROR   93
078E B241  0021     589   sllb rh4,#33
             **** ERROR   93
0792 B345  0021     590   slll rr4,#33
             **** ERROR   93
0796 B341  FFDF     591   srl r4,#33
             **** ERROR   93
079A B241  FFDF     592   srlb rh4,#33
             **** ERROR   93
079E B345  FFDF     593   srll rr4,#33
             **** ERROR   93
07A2 B340           594   rl r4,#33
             **** ERROR   93
07A4 B2C0           595   rlb rl4,#33
             **** ERROR   93
07A6 B344           596   rr r4,#33
             **** ERROR   93
07A8 B2C4           597   rrb rl4,#33
             **** ERROR   93
07AA B348           598   rlc r4,#33
             **** ERROR   93
07AC B2C8           599   rlcb rl4,#33
             **** ERROR   93
07AE B34C           600   rrc r4,#33
             **** ERROR   93
07B0 B2CC           601   rrcb rl4,#33
             **** ERROR   93
07B2 A940           602   inc r4,#33
             **** ERROR  120
07B4 AA40           603   decb rh4,#33
             **** ERROR  120
07B6 6900  8100'    604   inc other,#33
             **** ERROR  120
07BA 0000' 
07BC BD40           605   ldk r4,#33
             **** ERROR  120
07BE 7F21           606   sc #33
07C0 FFFF  FFFF     607   in r4,#33
             **** ERROR   91
07C4 FFFF  FFFF     608   out #33,r4
             **** ERROR   91
07C8 FFFF  FFFF     609   inb rh4,#33
             **** ERROR   91
07CC FFFF  FFFF     610   sin r4,#33
             **** ERROR   91
07D0 C421           611   ldb rh4,#33
07D2 000C  2121     612   addb rl4,#33
07D6 0A04  2121     613   cpb rh4,#33
07DA 2104  0021     614   ld r4,#33
07DE 1404  0000     615   ldl rr4,#33
07E2 0021  
07E4 BEB4           616   rldb rh4,rl3
07E6 FFFF  FFFF     617   ldctl r4,#33
             **** ERROR   91
07EA A740           618   bit r4,#255
             **** ERROR  120
07EC A640           619   bitb rh4,#255
             **** ERROR   93
             **** ERROR  120
07EE A540           620   set r4,#255
             **** ERROR  120
07F0 A4C0           621   setb rl4,#255
             **** ERROR   93
             **** ERROR  120
07F2 FFFF  FFFF     622   res @r4,#255
             **** ERROR   91
07F6 6200  8100'    623   resb other,#255
             **** ERROR   93
             **** ERROR  120
07FA 0000' 
07FC 6750  8100'    624   bit other(r5),#255
             **** ERROR  120
0800 0000' 
0802 B349  00FF     625   sla r4,#255
             **** ERROR   93
0806 B249  00FF     626   slab rh4,#255
             **** ERROR   93
080A B34D  00FF     627   slal rr4,#255
             **** ERROR   93
080E B349  FF01     628   sra r4,#255
             **** ERROR   93
0812 B249  FF01     629   srab rh4,#255
             **** ERROR   93
0816 B34D  FF01     630   sral rr4,#255
             **** ERROR   93
081A B341  00FF     631   sll r4,#255
             **** ERROR   93
081E B241  00FF     632   sllb rh4,#255
             **** ERROR   93
0822 B345  00FF     633   slll rr4,#255
             **** ERROR   93
0826 B341  FF01     634   srl r4,#255
             **** ERROR   93
082A B241  FF01     635   srlb rh4,#255
             **** ERROR   93
082E B345  FF01     636   srll rr4,#255
             **** ERROR   93
0832 B3FC           637   rl r4,#255
             **** ERROR   93
0834 B3FC           638   rlb rl4,#255
             **** ERROR   93
0836 B3FC           639   rr r4,#255
             **** ERROR   93
0838 B3FC           640   rrb rl4,#255
             **** ERROR   93
083A B3FC           641   rlc r4,#255
             **** ERROR   93
083C B3FC           642   rlcb rl4,#255
             **** ERROR   93
083E B3FC           643   rrc r4,#255
             **** ERROR   93
0840 B3FC           644   rrcb rl4,#255
             **** ERROR   93
0842 A940           645   inc r4,#255
             **** ERROR  120
0844 AA40           646   decb rh4,#255
             **** ERROR  120
0846 6900  8100'    647   inc other,#255
             **** ERROR  120
084A 0000' 
084C BD40           648   ldk r4,#255
             **** ERROR  120
084E 7FFF           649   sc #255
0850 FFFF  FFFF     650   in r4,#255
             **** ERROR   91
0854 FFFF  FFFF     651   out #255,r4
             **** ERROR   91
0858 FFFF  FFFF     652   inb rh4,#255
             **** ERROR   91
085C FFFF  FFFF     653   sin r4,#255
             **** ERROR   91
0860 C4FF           654   ldb rh4,#255
0862 000C  FFFF     655   addb rl4,#255
0866 0A04  FFFF     656   cpb rh4,#255
086A 2104  00FF     657   ld r4,#255
086E 1404  0000     658   ldl rr4,#255
0872 00FF  
0874 BEA4           659   rldb rh4,rl2
0876 FFFF  FFFF     660   ldctl r4,#255
             **** ERROR   91
087A A740           661   bit r4,#256
             **** ERROR  120
087C A640           662   bitb rh4,#256
             **** ERROR   93
             **** ERROR  120
087E A540           663   set r4,#256
             **** ERROR  120
0880 A4C0           664   setb rl4,#256
             **** ERROR   93
             **** ERROR  120
0882 FFFF  FFFF     665   res @r4,#256
             **** ERROR   91
0886 6200  8100'    666   resb other,#256
             **** ERROR   93
             **** ERROR  120
088A 0000' 
088C 6750  8100'    667   bit other(r5),#256
             **** ERROR  120
0890 0000' 
0892 B349  0100     668   sla r4,#256
             **** ERROR   93
0896 B249  0100     669   slab rh4,#256
             **** ERROR   93
089A B34D  0100     670   slal rr4,#256
             **** ERROR   93
089E B349  FF00     671   sra r4,#256
             **** ERROR   93
08A2 B249  FF00     672   srab rh4,#256
             **** ERROR   93
08A6 B34D  FF00     673   sral rr4,#256
             **** ERROR   93
08AA B341  0100     674   sll r4,#256
             **** ERROR   93
08AE B241  0100     675   sllb rh4,#256
             **** ERROR   93
08B2 B345  0100     676   slll rr4,#256
             **** ERROR   93
08B6 B341  FF00     677   srl r4,#256
             **** ERROR   93
08BA B241  FF00     678   srlb rh4,#256
             **** ERROR   93
08BE B345  FF00     679   srll rr4,#256
             **** ERROR   93
08C2 B3FE           680   rl r4,#256
             **** ERROR   93
08C4 B3FE           681   rlb rl4,#256
             **** ERROR   93
08C6 B3FE           682   rr r4,#256
             **** ERROR   93
08C8 B3FE           683   rrb rl4,#256
             **** ERROR   93
08CA B3FE           684   rlc r4,#256
             **** ERROR   93
08CC B3FE           685   rlcb rl4,#256
             **** ERROR   93
08CE B3FE           686   rrc r4,#256
             **** ERROR   93
08D0 B3FE           687   rrcb rl4,#256
             **** ERROR   93
08D2 A940           688   inc r4,#256
             **** ERROR  120
08D4 AA40           689   decb rh4,#256
             **** ERROR  120
08D6 6900  8100'    690   inc other,#256
             **** ERROR  120
08DA 0000' 
08DC BD40           691   ldk r4,#256
             **** ERROR  120
08DE 7F00           692   sc #256
             **** ERROR  120
08E0 FFFF  FFFF     693   in r4,#256
             **** ERROR   91
08E4 FFFF  FFFF     694   out #256,r4
             **** ERROR   91
08E8 FFFF  FFFF     695   inb rh4,#256
             **** ERROR   91
08EC FFFF  FFFF     696   sin r4,#256
             **** ERROR   91
08F0 C400           697   ldb rh4,#256
             **** ERROR  120
08F2 000C  0000     698   addb rl4,#256
             **** ERROR  120
08F6 0A04  0000     699   cpb rh4,#256
             **** ERROR  120
08FA 2104  0100     700   ld r4,#256
08FE 1404  0000     701   ldl rr4,#256
0902 0100  
0904 BEA4           702   rldb rh4,rl2
0906 FFFF  FFFF     703   ldctl r4,#256
             **** ERROR   91
090A A740           704   bit r4,#%FFFF
             **** ERROR  120
090C A640           705   bitb rh4,#%FFFF
             **** ERROR   93
             **** ERROR  120
090E A540           706   set r4,#%FFFF
             **** ERROR  120
0910 A4C0           707   setb rl4,#%FFFF
             **** ERROR   93
             **** ERROR  120
0912 FFFF  FFFF     708   res @r4,#%FFFF
             **** ERROR   91
0916 6200  8100'    709   resb other,#%FFFF
             **** ERROR   93
             **** ERROR  120
091A 0000' 
091C 6750  8100'    710   bit other(r5),#%FFFF
             **** ERROR  120
0920 0000' 
0922 B349  FFFF     711   sla r4,#%FFFF
             **** ERROR   93
0926 B249  FFFF     712   slab rh4,#%FFFF
             **** ERROR   93
092A B34D  FFFF     713   slal rr4,#%FFFF
             **** ERROR   93
092E B349  0001     714   sra r4,#%FFFF
             **** ERROR   93
0932 B249  0001     715   srab rh4,#%FFFF
             **** ERROR   93
0936 B34D  0001     716   sral rr4,#%FFFF
             **** ERROR   93
093A B341  FFFF     717   sll r4,#%FFFF
             **** ERROR   93
093E B241  FFFF     718   sllb rh4,#%FFFF
             **** ERROR   93
0942 B345  FFFF     719   slll rr4,#%FFFF
             **** ERROR   93
0946 B341  0001     720   srl r4,#%FFFF
             **** ERROR   93
094A B241  0001     721   srlb rh4,#%FFFF
             **** ERROR   93
094E B345  0001     722   srll rr4,#%FFFF
             **** ERROR   93
0952 FFFC           723   rl r4,#%FFFF
             **** ERROR   93
0954 FFFC           724   rlb rl4,#%FFFF
             **** ERROR   93
0956 FFFC           725   rr r4,#%FFFF
             **** ERROR   93
0958 FFFC           726   rrb rl4,#%FFFF
             **** ERROR   93
095A FFFC           727   rlc r4,#%FFFF
             **** ERROR   93
095C FFFC           728   rlcb rl4,#%FFFF
             **** ERROR   93
095E FFFC           729   rrc r4,#%FFFF
             **** ERROR   93
0960 FFFC           730   rrcb rl4,#%FFFF
             **** ERROR   93
0962 A940           731   inc r4,#%FFFF
             **** ERROR  120
0964 AA40           732   decb rh4,#%FFFF
             **** ERROR  120
0966 6900  8100'    733   inc other,#%FFFF
             **** ERROR  120
096A 0000' 
096C BD40           734   ldk r4,#%FFFF
             **** ERROR  120
096E 7FFF           735   sc #%FFFF
0970 FFFF  FFFF     736   in r4,#%FFFF
             **** ERROR   91
0974 FFFF  FFFF     737   out #%FFFF,r4
             **** ERROR   91
0978 FFFF  FFFF     738   inb rh4,#%FFFF
             **** ERROR   91
097C FFFF  FFFF     739   sin r4,#%FFFF
             **** ERROR   91
0980 C4FF           740   ldb rh4,#%FFFF
0982 000C  FFFF     741   addb rl4,#%FFFF
0986 0A04  FFFF     742   cpb rh4,#%FFFF
098A 2104  FFFF     743   ld r4,#%FFFF
098E 1404  0000     744   ldl rr4,#%FFFF
0992 FFFF  
0994 FFFF  FFFF     745   rldb rh4,rl%
             **** ERROR    1
             **** ERROR   13
             **** ERROR   91
0998 FFFF  FFFF  
             **** ERROR   91
099C FFFF  FFFF     746   ldctl r4,#%FFFF
             **** ERROR   91
09A0 A747           747   bit r4,#K
09A2 A647           748   bitb rh4,#K
09A4 A547           749   set r4,#K
09A6 A4C7           750   setb rl4,#K
09A8 FFFF  FFFF     751   res @r4,#K
             **** ERROR   91
09AC 6207  8100'    752   resb other,#K
09B0 0000' 
09B2 6757  8100'    753   bit other(r5),#K
09B6 0000' 
09B8 B349  0007     754   sla r4,#K
09BC B249  0007     755   slab rh4,#K
09C0 B34D  0007     756   slal rr4,#K
09C4 B349  FFF9     757   sra r4,#K
09C8 B249  FFF9     758   srab rh4,#K
09CC B34D  FFF9     759   sral rr4,#K
09D0 B341  0007     760   sll r4,#K
09D4 B241  0007     761   sllb rh4,#K
09D8 B345  0007     762   slll rr4,#K
09DC B341  FFF9     763   srl r4,#K
09E0 B241  FFF9     764   srlb rh4,#K
09E4 B345  FFF9     765   srll rr4,#K
09E8 B34C           766   rl r4,#K
             **** ERROR   93
09EA B2CC           767   rlb rl4,#K
             **** ERROR   93
09EC B34C           768   rr r4,#K
             **** ERROR   93
09EE B2CC           769   rrb rl4,#K
             **** ERROR   93
09F0 B34C           770   rlc r4,#K
             **** ERROR   93
09F2 B2CC           771   rlcb rl4,#K
             **** ERROR   93
09F4 B34C           772   rrc r4,#K
             **** ERROR   93
09F6 B2CC           773   rrcb rl4,#K
             **** ERROR   93
09F8 A946           774   inc r4,#K
09FA AA46           775   decb rh4,#K
09FC 6906  8100'    776   inc other,#K
0A00 0000' 
0A02 BD47           777   ldk r4,#K
0A04 7F07           778   sc #K
0A06 FFFF  FFFF     779   in r4,#K
             **** ERROR   91
0A0A FFFF  FFFF     780   out #K,r4
             **** ERROR   91
0A0E FFFF  FFFF     781   inb rh4,#K
             **** ERROR   91
0A12 FFFF  FFFF     782   sin r4,#K
             **** ERROR   91
0A16 C407           783   ldb rh4,#K
0A18 000C  0707     784   addb rl4,#K
0A1C 0A04  0707     785   cpb rh4,#K
0A20 2104  0007     786   ld r4,#K
0A24 1404  0000     787   ldl rr4,#K
0A28 0007  
0A2A FFFF  FFFF     788   rldb rh4,rlK
             **** ERROR   91
0A2E FFFF  FFFF     789   ldctl r4,#K
             **** ERROR   91
                    790 fwd:
0A32 9E08           791   ret
0A34                792 END tproc
                    793 END t

 471 errors
Assembly complete
