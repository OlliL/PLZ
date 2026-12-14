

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
0000 A740            15   bit r4,#-1
             **** ERROR  120
0002 A640            16   bitb rh4,#-1
             **** ERROR   93
             **** ERROR  120
0004 A540            17   set r4,#-1
             **** ERROR  120
0006 A4C0            18   setb rl4,#-1
             **** ERROR   93
             **** ERROR  120
0008 2340            19   res @r4,#-1
             **** ERROR  120
000A 6200  0000'     20   resb other,#-1
             **** ERROR   93
             **** ERROR  120
000E 6750  0000'     21   bit other(r5),#-1
             **** ERROR  120
0012 B349  FFFF      22   sla r4,#-1
             **** ERROR   93
0016 B249  FFFF      23   slab rh4,#-1
             **** ERROR   93
001A B34D  FFFF      24   slal rr4,#-1
             **** ERROR   93
001E B349  0001      25   sra r4,#-1
             **** ERROR   93
0022 B249  0001      26   srab rh4,#-1
             **** ERROR   93
0026 B34D  0001      27   sral rr4,#-1
             **** ERROR   93
002A B341  FFFF      28   sll r4,#-1
             **** ERROR   93
002E B241  FFFF      29   sllb rh4,#-1
             **** ERROR   93
0032 B345  FFFF      30   slll rr4,#-1
             **** ERROR   93
0036 B341  0001      31   srl r4,#-1
             **** ERROR   93
003A B241  0001      32   srlb rh4,#-1
             **** ERROR   93
003E B345  0001      33   srll rr4,#-1
             **** ERROR   93
0042 FFFC            34   rl r4,#-1
             **** ERROR   93
0044 FFFC            35   rlb rl4,#-1
             **** ERROR   93
0046 FFFC            36   rr r4,#-1
             **** ERROR   93
0048 FFFC            37   rrb rl4,#-1
             **** ERROR   93
004A FFFC            38   rlc r4,#-1
             **** ERROR   93
004C FFFC            39   rlcb rl4,#-1
             **** ERROR   93
004E FFFC            40   rrc r4,#-1
             **** ERROR   93
0050 FFFC            41   rrcb rl4,#-1
             **** ERROR   93
0052 A940            42   inc r4,#-1
             **** ERROR  120
0054 AA40            43   decb rh4,#-1
             **** ERROR  120
0056 6900  0000'     44   inc other,#-1
             **** ERROR  120
005A BD40            45   ldk r4,#-1
             **** ERROR  120
005C 7FFF            46   sc #-1
005E FFFF  FFFF      47   in r4,#-1
             **** ERROR   91
0062 FFFF  FFFF      48   out #-1,r4
             **** ERROR   91
0066 FFFF  FFFF      49   inb rh4,#-1
             **** ERROR   91
006A FFFF  FFFF      50   sin r4,#-1
             **** ERROR   91
006E C4FF            51   ldb rh4,#-1
0070 000C  FFFF      52   addb rl4,#-1
0074 0A04  FFFF      53   cpb rh4,#-1
0078 2104  FFFF      54   ld r4,#-1
007C 1404  FFFF      55   ldl rr4,#-1
0080 FFFF  
0082 FFFF  FFFF      56   rldb rh4,rl-
             **** ERROR   91
0086 FFFF  FFFF  
             **** ERROR   91
008A FFFF  FFFF      57   ldctl r4,#-1
             **** ERROR   91
008E A740            58   bit r4,#0
0090 A640            59   bitb rh4,#0
0092 A540            60   set r4,#0
0094 A4C0            61   setb rl4,#0
0096 2340            62   res @r4,#0
0098 6200  0000'     63   resb other,#0
009C 6750  0000'     64   bit other(r5),#0
00A0 B349  0000      65   sla r4,#0
00A4 B249  0000      66   slab rh4,#0
00A8 B34D  0000      67   slal rr4,#0
00AC B349  0000      68   sra r4,#0
00B0 B249  0000      69   srab rh4,#0
00B4 B34D  0000      70   sral rr4,#0
00B8 B341  0000      71   sll r4,#0
00BC B241  0000      72   sllb rh4,#0
00C0 B345  0000      73   slll rr4,#0
00C4 B341  0000      74   srl r4,#0
00C8 B241  0000      75   srlb rh4,#0
00CC B345  0000      76   srll rr4,#0
00D0 FFFE            77   rl r4,#0
             **** ERROR   93
00D2 FFFE            78   rlb rl4,#0
             **** ERROR   93
00D4 FFFE            79   rr r4,#0
             **** ERROR   93
00D6 FFFE            80   rrb rl4,#0
             **** ERROR   93
00D8 FFFE            81   rlc r4,#0
             **** ERROR   93
00DA FFFE            82   rlcb rl4,#0
             **** ERROR   93
00DC FFFE            83   rrc r4,#0
             **** ERROR   93
00DE FFFE            84   rrcb rl4,#0
             **** ERROR   93
00E0 A940            85   inc r4,#0
             **** ERROR  120
00E2 AA40            86   decb rh4,#0
             **** ERROR  120
00E4 6900  0000'     87   inc other,#0
             **** ERROR  120
00E8 BD40            88   ldk r4,#0
00EA 7F00            89   sc #0
00EC FFFF  FFFF      90   in r4,#0
             **** ERROR   91
00F0 FFFF  FFFF      91   out #0,r4
             **** ERROR   91
00F4 FFFF  FFFF      92   inb rh4,#0
             **** ERROR   91
00F8 FFFF  FFFF      93   sin r4,#0
             **** ERROR   91
00FC C400            94   ldb rh4,#0
00FE 000C  0000      95   addb rl4,#0
0102 0A04  0000      96   cpb rh4,#0
0106 2104  0000      97   ld r4,#0
010A 1404  0000      98   ldl rr4,#0
010E 0000  
0110 BE84            99   rldb rh4,rl0
0112 FFFF  FFFF     100   ldctl r4,#0
             **** ERROR   91
0116 A741           101   bit r4,#1
0118 A641           102   bitb rh4,#1
011A A541           103   set r4,#1
011C A4C1           104   setb rl4,#1
011E 2341           105   res @r4,#1
0120 6201  0000'    106   resb other,#1
0124 6751  0000'    107   bit other(r5),#1
0128 B349  0001     108   sla r4,#1
012C B249  0001     109   slab rh4,#1
0130 B34D  0001     110   slal rr4,#1
0134 B349  FFFF     111   sra r4,#1
0138 B249  FFFF     112   srab rh4,#1
013C B34D  FFFF     113   sral rr4,#1
0140 B341  0001     114   sll r4,#1
0144 B241  0001     115   sllb rh4,#1
0148 B345  0001     116   slll rr4,#1
014C B341  FFFF     117   srl r4,#1
0150 B241  FFFF     118   srlb rh4,#1
0154 B345  FFFF     119   srll rr4,#1
0158 B340           120   rl r4,#1
015A B2C0           121   rlb rl4,#1
015C B344           122   rr r4,#1
015E B2C4           123   rrb rl4,#1
0160 B348           124   rlc r4,#1
0162 B2C8           125   rlcb rl4,#1
0164 B34C           126   rrc r4,#1
0166 B2CC           127   rrcb rl4,#1
0168 A940           128   inc r4,#1
016A AA40           129   decb rh4,#1
016C 6900  0000'    130   inc other,#1
0170 BD41           131   ldk r4,#1
0172 7F01           132   sc #1
0174 FFFF  FFFF     133   in r4,#1
             **** ERROR   91
0178 FFFF  FFFF     134   out #1,r4
             **** ERROR   91
017C FFFF  FFFF     135   inb rh4,#1
             **** ERROR   91
0180 FFFF  FFFF     136   sin r4,#1
             **** ERROR   91
0184 C401           137   ldb rh4,#1
0186 000C  0101     138   addb rl4,#1
018A 0A04  0101     139   cpb rh4,#1
018E 2104  0001     140   ld r4,#1
0192 1404  0000     141   ldl rr4,#1
0196 0001  
0198 BE94           142   rldb rh4,rl1
019A FFFF  FFFF     143   ldctl r4,#1
             **** ERROR   91
019E A742           144   bit r4,#2
01A0 A642           145   bitb rh4,#2
01A2 A542           146   set r4,#2
01A4 A4C2           147   setb rl4,#2
01A6 2342           148   res @r4,#2
01A8 6202  0000'    149   resb other,#2
01AC 6752  0000'    150   bit other(r5),#2
01B0 B349  0002     151   sla r4,#2
01B4 B249  0002     152   slab rh4,#2
01B8 B34D  0002     153   slal rr4,#2
01BC B349  FFFE     154   sra r4,#2
01C0 B249  FFFE     155   srab rh4,#2
01C4 B34D  FFFE     156   sral rr4,#2
01C8 B341  0002     157   sll r4,#2
01CC B241  0002     158   sllb rh4,#2
01D0 B345  0002     159   slll rr4,#2
01D4 B341  FFFE     160   srl r4,#2
01D8 B241  FFFE     161   srlb rh4,#2
01DC B345  FFFE     162   srll rr4,#2
01E0 B342           163   rl r4,#2
01E2 B2C2           164   rlb rl4,#2
01E4 B346           165   rr r4,#2
01E6 B2C6           166   rrb rl4,#2
01E8 B34A           167   rlc r4,#2
01EA B2CA           168   rlcb rl4,#2
01EC B34E           169   rrc r4,#2
01EE B2CE           170   rrcb rl4,#2
01F0 A941           171   inc r4,#2
01F2 AA41           172   decb rh4,#2
01F4 6901  0000'    173   inc other,#2
01F8 BD42           174   ldk r4,#2
01FA 7F02           175   sc #2
01FC FFFF  FFFF     176   in r4,#2
             **** ERROR   91
0200 FFFF  FFFF     177   out #2,r4
             **** ERROR   91
0204 FFFF  FFFF     178   inb rh4,#2
             **** ERROR   91
0208 FFFF  FFFF     179   sin r4,#2
             **** ERROR   91
020C C402           180   ldb rh4,#2
020E 000C  0202     181   addb rl4,#2
0212 0A04  0202     182   cpb rh4,#2
0216 2104  0002     183   ld r4,#2
021A 1404  0000     184   ldl rr4,#2
021E 0002  
0220 BEA4           185   rldb rh4,rl2
0222 FFFF  FFFF     186   ldctl r4,#2
             **** ERROR   91
0226 A743           187   bit r4,#3
0228 A643           188   bitb rh4,#3
022A A543           189   set r4,#3
022C A4C3           190   setb rl4,#3
022E 2343           191   res @r4,#3
0230 6203  0000'    192   resb other,#3
0234 6753  0000'    193   bit other(r5),#3
0238 B349  0003     194   sla r4,#3
023C B249  0003     195   slab rh4,#3
0240 B34D  0003     196   slal rr4,#3
0244 B349  FFFD     197   sra r4,#3
0248 B249  FFFD     198   srab rh4,#3
024C B34D  FFFD     199   sral rr4,#3
0250 B341  0003     200   sll r4,#3
0254 B241  0003     201   sllb rh4,#3
0258 B345  0003     202   slll rr4,#3
025C B341  FFFD     203   srl r4,#3
0260 B241  FFFD     204   srlb rh4,#3
0264 B345  FFFD     205   srll rr4,#3
0268 B344           206   rl r4,#3
             **** ERROR   93
026A B2C4           207   rlb rl4,#3
             **** ERROR   93
026C B344           208   rr r4,#3
             **** ERROR   93
026E B2C4           209   rrb rl4,#3
             **** ERROR   93
0270 B34C           210   rlc r4,#3
             **** ERROR   93
0272 B2CC           211   rlcb rl4,#3
             **** ERROR   93
0274 B34C           212   rrc r4,#3
             **** ERROR   93
0276 B2CC           213   rrcb rl4,#3
             **** ERROR   93
0278 A942           214   inc r4,#3
027A AA42           215   decb rh4,#3
027C 6902  0000'    216   inc other,#3
0280 BD43           217   ldk r4,#3
0282 7F03           218   sc #3
0284 FFFF  FFFF     219   in r4,#3
             **** ERROR   91
0288 FFFF  FFFF     220   out #3,r4
             **** ERROR   91
028C FFFF  FFFF     221   inb rh4,#3
             **** ERROR   91
0290 FFFF  FFFF     222   sin r4,#3
             **** ERROR   91
0294 C403           223   ldb rh4,#3
0296 000C  0303     224   addb rl4,#3
029A 0A04  0303     225   cpb rh4,#3
029E 2104  0003     226   ld r4,#3
02A2 1404  0000     227   ldl rr4,#3
02A6 0003  
02A8 BEB4           228   rldb rh4,rl3
02AA FFFF  FFFF     229   ldctl r4,#3
             **** ERROR   91
02AE A747           230   bit r4,#7
02B0 A647           231   bitb rh4,#7
02B2 A547           232   set r4,#7
02B4 A4C7           233   setb rl4,#7
02B6 2347           234   res @r4,#7
02B8 6207  0000'    235   resb other,#7
02BC 6757  0000'    236   bit other(r5),#7
02C0 B349  0007     237   sla r4,#7
02C4 B249  0007     238   slab rh4,#7
02C8 B34D  0007     239   slal rr4,#7
02CC B349  FFF9     240   sra r4,#7
02D0 B249  FFF9     241   srab rh4,#7
02D4 B34D  FFF9     242   sral rr4,#7
02D8 B341  0007     243   sll r4,#7
02DC B241  0007     244   sllb rh4,#7
02E0 B345  0007     245   slll rr4,#7
02E4 B341  FFF9     246   srl r4,#7
02E8 B241  FFF9     247   srlb rh4,#7
02EC B345  FFF9     248   srll rr4,#7
02F0 B34C           249   rl r4,#7
             **** ERROR   93
02F2 B2CC           250   rlb rl4,#7
             **** ERROR   93
02F4 B34C           251   rr r4,#7
             **** ERROR   93
02F6 B2CC           252   rrb rl4,#7
             **** ERROR   93
02F8 B34C           253   rlc r4,#7
             **** ERROR   93
02FA B2CC           254   rlcb rl4,#7
             **** ERROR   93
02FC B34C           255   rrc r4,#7
             **** ERROR   93
02FE B2CC           256   rrcb rl4,#7
             **** ERROR   93
0300 A946           257   inc r4,#7
0302 AA46           258   decb rh4,#7
0304 6906  0000'    259   inc other,#7
0308 BD47           260   ldk r4,#7
030A 7F07           261   sc #7
030C FFFF  FFFF     262   in r4,#7
             **** ERROR   91
0310 FFFF  FFFF     263   out #7,r4
             **** ERROR   91
0314 FFFF  FFFF     264   inb rh4,#7
             **** ERROR   91
0318 FFFF  FFFF     265   sin r4,#7
             **** ERROR   91
031C C407           266   ldb rh4,#7
031E 000C  0707     267   addb rl4,#7
0322 0A04  0707     268   cpb rh4,#7
0326 2104  0007     269   ld r4,#7
032A 1404  0000     270   ldl rr4,#7
032E 0007  
0330 BEF4           271   rldb rh4,rl7
0332 FFFF  FFFF     272   ldctl r4,#7
             **** ERROR   91
0336 A748           273   bit r4,#8
0338 A648           274   bitb rh4,#8
             **** ERROR   93
033A A548           275   set r4,#8
033C A4C8           276   setb rl4,#8
             **** ERROR   93
033E 2348           277   res @r4,#8
0340 6208  0000'    278   resb other,#8
             **** ERROR   93
0344 6758  0000'    279   bit other(r5),#8
0348 B349  0008     280   sla r4,#8
034C B249  0008     281   slab rh4,#8
0350 B34D  0008     282   slal rr4,#8
0354 B349  FFF8     283   sra r4,#8
0358 B249  FFF8     284   srab rh4,#8
035C B34D  FFF8     285   sral rr4,#8
0360 B341  0008     286   sll r4,#8
0364 B241  0008     287   sllb rh4,#8
0368 B345  0008     288   slll rr4,#8
036C B341  FFF8     289   srl r4,#8
0370 B241  FFF8     290   srlb rh4,#8
0374 B345  FFF8     291   srll rr4,#8
0378 B34E           292   rl r4,#8
             **** ERROR   93
037A B2CE           293   rlb rl4,#8
             **** ERROR   93
037C B34E           294   rr r4,#8
             **** ERROR   93
037E B2CE           295   rrb rl4,#8
             **** ERROR   93
0380 B34E           296   rlc r4,#8
             **** ERROR   93
0382 B2CE           297   rlcb rl4,#8
             **** ERROR   93
0384 B34E           298   rrc r4,#8
             **** ERROR   93
0386 B2CE           299   rrcb rl4,#8
             **** ERROR   93
0388 A947           300   inc r4,#8
038A AA47           301   decb rh4,#8
038C 6907  0000'    302   inc other,#8
0390 BD48           303   ldk r4,#8
0392 7F08           304   sc #8
0394 FFFF  FFFF     305   in r4,#8
             **** ERROR   91
0398 FFFF  FFFF     306   out #8,r4
             **** ERROR   91
039C FFFF  FFFF     307   inb rh4,#8
             **** ERROR   91
03A0 FFFF  FFFF     308   sin r4,#8
             **** ERROR   91
03A4 C408           309   ldb rh4,#8
03A6 000C  0808     310   addb rl4,#8
03AA 0A04  0808     311   cpb rh4,#8
03AE 2104  0008     312   ld r4,#8
03B2 1404  0000     313   ldl rr4,#8
03B6 0008  
03B8 FFFF  FFFF     314   rldb rh4,rl8
             **** ERROR   91
03BC FFFF  FFFF     315   ldctl r4,#8
             **** ERROR   91
03C0 A749           316   bit r4,#9
03C2 A649           317   bitb rh4,#9
             **** ERROR   93
03C4 A549           318   set r4,#9
03C6 A4C9           319   setb rl4,#9
             **** ERROR   93
03C8 2349           320   res @r4,#9
03CA 6209  0000'    321   resb other,#9
             **** ERROR   93
03CE 6759  0000'    322   bit other(r5),#9
03D2 B349  0009     323   sla r4,#9
03D6 B249  0009     324   slab rh4,#9
             **** ERROR   93
03DA B34D  0009     325   slal rr4,#9
03DE B349  FFF7     326   sra r4,#9
03E2 B249  FFF7     327   srab rh4,#9
             **** ERROR   93
03E6 B34D  FFF7     328   sral rr4,#9
03EA B341  0009     329   sll r4,#9
03EE B241  0009     330   sllb rh4,#9
             **** ERROR   93
03F2 B345  0009     331   slll rr4,#9
03F6 B341  FFF7     332   srl r4,#9
03FA B241  FFF7     333   srlb rh4,#9
             **** ERROR   93
03FE B345  FFF7     334   srll rr4,#9
0402 B350           335   rl r4,#9
             **** ERROR   93
0404 B2D0           336   rlb rl4,#9
             **** ERROR   93
0406 B354           337   rr r4,#9
             **** ERROR   93
0408 B2D4           338   rrb rl4,#9
             **** ERROR   93
040A B358           339   rlc r4,#9
             **** ERROR   93
040C B2D8           340   rlcb rl4,#9
             **** ERROR   93
040E B35C           341   rrc r4,#9
             **** ERROR   93
0410 B2DC           342   rrcb rl4,#9
             **** ERROR   93
0412 A948           343   inc r4,#9
0414 AA48           344   decb rh4,#9
0416 6908  0000'    345   inc other,#9
041A BD49           346   ldk r4,#9
041C 7F09           347   sc #9
041E FFFF  FFFF     348   in r4,#9
             **** ERROR   91
0422 FFFF  FFFF     349   out #9,r4
             **** ERROR   91
0426 FFFF  FFFF     350   inb rh4,#9
             **** ERROR   91
042A FFFF  FFFF     351   sin r4,#9
             **** ERROR   91
042E C409           352   ldb rh4,#9
0430 000C  0909     353   addb rl4,#9
0434 0A04  0909     354   cpb rh4,#9
0438 2104  0009     355   ld r4,#9
043C 1404  0000     356   ldl rr4,#9
0440 0009  
0442 FFFF  FFFF     357   rldb rh4,rl9
             **** ERROR   91
0446 FFFF  FFFF     358   ldctl r4,#9
             **** ERROR   91
044A A74F           359   bit r4,#15
044C A64F           360   bitb rh4,#15
             **** ERROR   93
044E A54F           361   set r4,#15
0450 A4CF           362   setb rl4,#15
             **** ERROR   93
0452 234F           363   res @r4,#15
0454 620F  0000'    364   resb other,#15
             **** ERROR   93
0458 675F  0000'    365   bit other(r5),#15
045C B349  000F     366   sla r4,#15
0460 B249  000F     367   slab rh4,#15
             **** ERROR   93
0464 B34D  000F     368   slal rr4,#15
0468 B349  FFF1     369   sra r4,#15
046C B249  FFF1     370   srab rh4,#15
             **** ERROR   93
0470 B34D  FFF1     371   sral rr4,#15
0474 B341  000F     372   sll r4,#15
0478 B241  000F     373   sllb rh4,#15
             **** ERROR   93
047C B345  000F     374   slll rr4,#15
0480 B341  FFF1     375   srl r4,#15
0484 B241  FFF1     376   srlb rh4,#15
             **** ERROR   93
0488 B345  FFF1     377   srll rr4,#15
048C B35C           378   rl r4,#15
             **** ERROR   93
048E B2DC           379   rlb rl4,#15
             **** ERROR   93
0490 B35C           380   rr r4,#15
             **** ERROR   93
0492 B2DC           381   rrb rl4,#15
             **** ERROR   93
0494 B35C           382   rlc r4,#15
             **** ERROR   93
0496 B2DC           383   rlcb rl4,#15
             **** ERROR   93
0498 B35C           384   rrc r4,#15
             **** ERROR   93
049A B2DC           385   rrcb rl4,#15
             **** ERROR   93
049C A94E           386   inc r4,#15
049E AA4E           387   decb rh4,#15
04A0 690E  0000'    388   inc other,#15
04A4 BD4F           389   ldk r4,#15
04A6 7F0F           390   sc #15
04A8 FFFF  FFFF     391   in r4,#15
             **** ERROR   91
04AC FFFF  FFFF     392   out #15,r4
             **** ERROR   91
04B0 FFFF  FFFF     393   inb rh4,#15
             **** ERROR   91
04B4 FFFF  FFFF     394   sin r4,#15
             **** ERROR   91
04B8 C40F           395   ldb rh4,#15
04BA 000C  0F0F     396   addb rl4,#15
04BE 0A04  0F0F     397   cpb rh4,#15
04C2 2104  000F     398   ld r4,#15
04C6 1404  0000     399   ldl rr4,#15
04CA 000F  
04CC BE94           400   rldb rh4,rl1
04CE FFFF  FFFF     401   ldctl r4,#15
             **** ERROR   91
04D2 A740           402   bit r4,#16
             **** ERROR  120
04D4 A640           403   bitb rh4,#16
             **** ERROR   93
             **** ERROR  120
04D6 A540           404   set r4,#16
             **** ERROR  120
04D8 A4C0           405   setb rl4,#16
             **** ERROR   93
             **** ERROR  120
04DA 2340           406   res @r4,#16
             **** ERROR  120
04DC 6200  0000'    407   resb other,#16
             **** ERROR   93
             **** ERROR  120
04E0 6750  0000'    408   bit other(r5),#16
             **** ERROR  120
04E4 B349  0010     409   sla r4,#16
04E8 B249  0010     410   slab rh4,#16
             **** ERROR   93
04EC B34D  0010     411   slal rr4,#16
04F0 B349  FFF0     412   sra r4,#16
04F4 B249  FFF0     413   srab rh4,#16
             **** ERROR   93
04F8 B34D  FFF0     414   sral rr4,#16
04FC B341  0010     415   sll r4,#16
0500 B241  0010     416   sllb rh4,#16
             **** ERROR   93
0504 B345  0010     417   slll rr4,#16
0508 B341  FFF0     418   srl r4,#16
050C B241  FFF0     419   srlb rh4,#16
             **** ERROR   93
0510 B345  FFF0     420   srll rr4,#16
0514 B35E           421   rl r4,#16
             **** ERROR   93
0516 B2DE           422   rlb rl4,#16
             **** ERROR   93
0518 B35E           423   rr r4,#16
             **** ERROR   93
051A B2DE           424   rrb rl4,#16
             **** ERROR   93
051C B35E           425   rlc r4,#16
             **** ERROR   93
051E B2DE           426   rlcb rl4,#16
             **** ERROR   93
0520 B35E           427   rrc r4,#16
             **** ERROR   93
0522 B2DE           428   rrcb rl4,#16
             **** ERROR   93
0524 A94F           429   inc r4,#16
0526 AA4F           430   decb rh4,#16
0528 690F  0000'    431   inc other,#16
052C BD40           432   ldk r4,#16
             **** ERROR  120
052E 7F10           433   sc #16
0530 FFFF  FFFF     434   in r4,#16
             **** ERROR   91
0534 FFFF  FFFF     435   out #16,r4
             **** ERROR   91
0538 FFFF  FFFF     436   inb rh4,#16
             **** ERROR   91
053C FFFF  FFFF     437   sin r4,#16
             **** ERROR   91
0540 C410           438   ldb rh4,#16
0542 000C  1010     439   addb rl4,#16
0546 0A04  1010     440   cpb rh4,#16
054A 2104  0010     441   ld r4,#16
054E 1404  0000     442   ldl rr4,#16
0552 0010  
0554 BE94           443   rldb rh4,rl1
0556 FFFF  FFFF     444   ldctl r4,#16
             **** ERROR   91
055A A740           445   bit r4,#17
             **** ERROR  120
055C A640           446   bitb rh4,#17
             **** ERROR   93
             **** ERROR  120
055E A540           447   set r4,#17
             **** ERROR  120
0560 A4C0           448   setb rl4,#17
             **** ERROR   93
             **** ERROR  120
0562 2340           449   res @r4,#17
             **** ERROR  120
0564 6200  0000'    450   resb other,#17
             **** ERROR   93
             **** ERROR  120
0568 6750  0000'    451   bit other(r5),#17
             **** ERROR  120
056C B349  0011     452   sla r4,#17
             **** ERROR   93
0570 B249  0011     453   slab rh4,#17
             **** ERROR   93
0574 B34D  0011     454   slal rr4,#17
0578 B349  FFEF     455   sra r4,#17
             **** ERROR   93
057C B249  FFEF     456   srab rh4,#17
             **** ERROR   93
0580 B34D  FFEF     457   sral rr4,#17
0584 B341  0011     458   sll r4,#17
             **** ERROR   93
0588 B241  0011     459   sllb rh4,#17
             **** ERROR   93
058C B345  0011     460   slll rr4,#17
0590 B341  FFEF     461   srl r4,#17
             **** ERROR   93
0594 B241  FFEF     462   srlb rh4,#17
             **** ERROR   93
0598 B345  FFEF     463   srll rr4,#17
059C B360           464   rl r4,#17
             **** ERROR   93
059E B2E0           465   rlb rl4,#17
             **** ERROR   93
05A0 B364           466   rr r4,#17
             **** ERROR   93
05A2 B2E4           467   rrb rl4,#17
             **** ERROR   93
05A4 B368           468   rlc r4,#17
             **** ERROR   93
05A6 B2E8           469   rlcb rl4,#17
             **** ERROR   93
05A8 B36C           470   rrc r4,#17
             **** ERROR   93
05AA B2EC           471   rrcb rl4,#17
             **** ERROR   93
05AC A940           472   inc r4,#17
             **** ERROR  120
05AE AA40           473   decb rh4,#17
             **** ERROR  120
05B0 6900  0000'    474   inc other,#17
             **** ERROR  120
05B4 BD40           475   ldk r4,#17
             **** ERROR  120
05B6 7F11           476   sc #17
05B8 FFFF  FFFF     477   in r4,#17
             **** ERROR   91
05BC FFFF  FFFF     478   out #17,r4
             **** ERROR   91
05C0 FFFF  FFFF     479   inb rh4,#17
             **** ERROR   91
05C4 FFFF  FFFF     480   sin r4,#17
             **** ERROR   91
05C8 C411           481   ldb rh4,#17
05CA 000C  1111     482   addb rl4,#17
05CE 0A04  1111     483   cpb rh4,#17
05D2 2104  0011     484   ld r4,#17
05D6 1404  0000     485   ldl rr4,#17
05DA 0011  
05DC BE94           486   rldb rh4,rl1
05DE FFFF  FFFF     487   ldctl r4,#17
             **** ERROR   91
05E2 A740           488   bit r4,#31
             **** ERROR  120
05E4 A640           489   bitb rh4,#31
             **** ERROR   93
             **** ERROR  120
05E6 A540           490   set r4,#31
             **** ERROR  120
05E8 A4C0           491   setb rl4,#31
             **** ERROR   93
             **** ERROR  120
05EA 2340           492   res @r4,#31
             **** ERROR  120
05EC 6200  0000'    493   resb other,#31
             **** ERROR   93
             **** ERROR  120
05F0 6750  0000'    494   bit other(r5),#31
             **** ERROR  120
05F4 B349  001F     495   sla r4,#31
             **** ERROR   93
05F8 B249  001F     496   slab rh4,#31
             **** ERROR   93
05FC B34D  001F     497   slal rr4,#31
0600 B349  FFE1     498   sra r4,#31
             **** ERROR   93
0604 B249  FFE1     499   srab rh4,#31
             **** ERROR   93
0608 B34D  FFE1     500   sral rr4,#31
060C B341  001F     501   sll r4,#31
             **** ERROR   93
0610 B241  001F     502   sllb rh4,#31
             **** ERROR   93
0614 B345  001F     503   slll rr4,#31
0618 B341  FFE1     504   srl r4,#31
             **** ERROR   93
061C B241  FFE1     505   srlb rh4,#31
             **** ERROR   93
0620 B345  FFE1     506   srll rr4,#31
0624 B37C           507   rl r4,#31
             **** ERROR   93
0626 B2FC           508   rlb rl4,#31
             **** ERROR   93
0628 B37C           509   rr r4,#31
             **** ERROR   93
062A B2FC           510   rrb rl4,#31
             **** ERROR   93
062C B37C           511   rlc r4,#31
             **** ERROR   93
062E B2FC           512   rlcb rl4,#31
             **** ERROR   93
0630 B37C           513   rrc r4,#31
             **** ERROR   93
0632 B2FC           514   rrcb rl4,#31
             **** ERROR   93
0634 A940           515   inc r4,#31
             **** ERROR  120
0636 AA40           516   decb rh4,#31
             **** ERROR  120
0638 6900  0000'    517   inc other,#31
             **** ERROR  120
063C BD40           518   ldk r4,#31
             **** ERROR  120
063E 7F1F           519   sc #31
0640 FFFF  FFFF     520   in r4,#31
             **** ERROR   91
0644 FFFF  FFFF     521   out #31,r4
             **** ERROR   91
0648 FFFF  FFFF     522   inb rh4,#31
             **** ERROR   91
064C FFFF  FFFF     523   sin r4,#31
             **** ERROR   91
0650 C41F           524   ldb rh4,#31
0652 000C  1F1F     525   addb rl4,#31
0656 0A04  1F1F     526   cpb rh4,#31
065A 2104  001F     527   ld r4,#31
065E 1404  0000     528   ldl rr4,#31
0662 001F  
0664 BEB4           529   rldb rh4,rl3
0666 FFFF  FFFF     530   ldctl r4,#31
             **** ERROR   91
066A A740           531   bit r4,#32
             **** ERROR  120
066C A640           532   bitb rh4,#32
             **** ERROR   93
             **** ERROR  120
066E A540           533   set r4,#32
             **** ERROR  120
0670 A4C0           534   setb rl4,#32
             **** ERROR   93
             **** ERROR  120
0672 2340           535   res @r4,#32
             **** ERROR  120
0674 6200  0000'    536   resb other,#32
             **** ERROR   93
             **** ERROR  120
0678 6750  0000'    537   bit other(r5),#32
             **** ERROR  120
067C B349  0020     538   sla r4,#32
             **** ERROR   93
0680 B249  0020     539   slab rh4,#32
             **** ERROR   93
0684 B34D  0020     540   slal rr4,#32
0688 B349  FFE0     541   sra r4,#32
             **** ERROR   93
068C B249  FFE0     542   srab rh4,#32
             **** ERROR   93
0690 B34D  FFE0     543   sral rr4,#32
0694 B341  0020     544   sll r4,#32
             **** ERROR   93
0698 B241  0020     545   sllb rh4,#32
             **** ERROR   93
069C B345  0020     546   slll rr4,#32
06A0 B341  FFE0     547   srl r4,#32
             **** ERROR   93
06A4 B241  FFE0     548   srlb rh4,#32
             **** ERROR   93
06A8 B345  FFE0     549   srll rr4,#32
06AC B37E           550   rl r4,#32
             **** ERROR   93
06AE B2FE           551   rlb rl4,#32
             **** ERROR   93
06B0 B37E           552   rr r4,#32
             **** ERROR   93
06B2 B2FE           553   rrb rl4,#32
             **** ERROR   93
06B4 B37E           554   rlc r4,#32
             **** ERROR   93
06B6 B2FE           555   rlcb rl4,#32
             **** ERROR   93
06B8 B37E           556   rrc r4,#32
             **** ERROR   93
06BA B2FE           557   rrcb rl4,#32
             **** ERROR   93
06BC A940           558   inc r4,#32
             **** ERROR  120
06BE AA40           559   decb rh4,#32
             **** ERROR  120
06C0 6900  0000'    560   inc other,#32
             **** ERROR  120
06C4 BD40           561   ldk r4,#32
             **** ERROR  120
06C6 7F20           562   sc #32
06C8 FFFF  FFFF     563   in r4,#32
             **** ERROR   91
06CC FFFF  FFFF     564   out #32,r4
             **** ERROR   91
06D0 FFFF  FFFF     565   inb rh4,#32
             **** ERROR   91
06D4 FFFF  FFFF     566   sin r4,#32
             **** ERROR   91
06D8 C420           567   ldb rh4,#32
06DA 000C  2020     568   addb rl4,#32
06DE 0A04  2020     569   cpb rh4,#32
06E2 2104  0020     570   ld r4,#32
06E6 1404  0000     571   ldl rr4,#32
06EA 0020  
06EC BEB4           572   rldb rh4,rl3
06EE FFFF  FFFF     573   ldctl r4,#32
             **** ERROR   91
06F2 A740           574   bit r4,#33
             **** ERROR  120
06F4 A640           575   bitb rh4,#33
             **** ERROR   93
             **** ERROR  120
06F6 A540           576   set r4,#33
             **** ERROR  120
06F8 A4C0           577   setb rl4,#33
             **** ERROR   93
             **** ERROR  120
06FA 2340           578   res @r4,#33
             **** ERROR  120
06FC 6200  0000'    579   resb other,#33
             **** ERROR   93
             **** ERROR  120
0700 6750  0000'    580   bit other(r5),#33
             **** ERROR  120
0704 B349  0021     581   sla r4,#33
             **** ERROR   93
0708 B249  0021     582   slab rh4,#33
             **** ERROR   93
070C B34D  0021     583   slal rr4,#33
             **** ERROR   93
0710 B349  FFDF     584   sra r4,#33
             **** ERROR   93
0714 B249  FFDF     585   srab rh4,#33
             **** ERROR   93
0718 B34D  FFDF     586   sral rr4,#33
             **** ERROR   93
071C B341  0021     587   sll r4,#33
             **** ERROR   93
0720 B241  0021     588   sllb rh4,#33
             **** ERROR   93
0724 B345  0021     589   slll rr4,#33
             **** ERROR   93
0728 B341  FFDF     590   srl r4,#33
             **** ERROR   93
072C B241  FFDF     591   srlb rh4,#33
             **** ERROR   93
0730 B345  FFDF     592   srll rr4,#33
             **** ERROR   93
0734 B340           593   rl r4,#33
             **** ERROR   93
0736 B2C0           594   rlb rl4,#33
             **** ERROR   93
0738 B344           595   rr r4,#33
             **** ERROR   93
073A B2C4           596   rrb rl4,#33
             **** ERROR   93
073C B348           597   rlc r4,#33
             **** ERROR   93
073E B2C8           598   rlcb rl4,#33
             **** ERROR   93
0740 B34C           599   rrc r4,#33
             **** ERROR   93
0742 B2CC           600   rrcb rl4,#33
             **** ERROR   93
0744 A940           601   inc r4,#33
             **** ERROR  120
0746 AA40           602   decb rh4,#33
             **** ERROR  120
0748 6900  0000'    603   inc other,#33
             **** ERROR  120
074C BD40           604   ldk r4,#33
             **** ERROR  120
074E 7F21           605   sc #33
0750 FFFF  FFFF     606   in r4,#33
             **** ERROR   91
0754 FFFF  FFFF     607   out #33,r4
             **** ERROR   91
0758 FFFF  FFFF     608   inb rh4,#33
             **** ERROR   91
075C FFFF  FFFF     609   sin r4,#33
             **** ERROR   91
0760 C421           610   ldb rh4,#33
0762 000C  2121     611   addb rl4,#33
0766 0A04  2121     612   cpb rh4,#33
076A 2104  0021     613   ld r4,#33
076E 1404  0000     614   ldl rr4,#33
0772 0021  
0774 BEB4           615   rldb rh4,rl3
0776 FFFF  FFFF     616   ldctl r4,#33
             **** ERROR   91
077A A740           617   bit r4,#255
             **** ERROR  120
077C A640           618   bitb rh4,#255
             **** ERROR   93
             **** ERROR  120
077E A540           619   set r4,#255
             **** ERROR  120
0780 A4C0           620   setb rl4,#255
             **** ERROR   93
             **** ERROR  120
0782 2340           621   res @r4,#255
             **** ERROR  120
0784 6200  0000'    622   resb other,#255
             **** ERROR   93
             **** ERROR  120
0788 6750  0000'    623   bit other(r5),#255
             **** ERROR  120
078C B349  00FF     624   sla r4,#255
             **** ERROR   93
0790 B249  00FF     625   slab rh4,#255
             **** ERROR   93
0794 B34D  00FF     626   slal rr4,#255
             **** ERROR   93
0798 B349  FF01     627   sra r4,#255
             **** ERROR   93
079C B249  FF01     628   srab rh4,#255
             **** ERROR   93
07A0 B34D  FF01     629   sral rr4,#255
             **** ERROR   93
07A4 B341  00FF     630   sll r4,#255
             **** ERROR   93
07A8 B241  00FF     631   sllb rh4,#255
             **** ERROR   93
07AC B345  00FF     632   slll rr4,#255
             **** ERROR   93
07B0 B341  FF01     633   srl r4,#255
             **** ERROR   93
07B4 B241  FF01     634   srlb rh4,#255
             **** ERROR   93
07B8 B345  FF01     635   srll rr4,#255
             **** ERROR   93
07BC B3FC           636   rl r4,#255
             **** ERROR   93
07BE B3FC           637   rlb rl4,#255
             **** ERROR   93
07C0 B3FC           638   rr r4,#255
             **** ERROR   93
07C2 B3FC           639   rrb rl4,#255
             **** ERROR   93
07C4 B3FC           640   rlc r4,#255
             **** ERROR   93
07C6 B3FC           641   rlcb rl4,#255
             **** ERROR   93
07C8 B3FC           642   rrc r4,#255
             **** ERROR   93
07CA B3FC           643   rrcb rl4,#255
             **** ERROR   93
07CC A940           644   inc r4,#255
             **** ERROR  120
07CE AA40           645   decb rh4,#255
             **** ERROR  120
07D0 6900  0000'    646   inc other,#255
             **** ERROR  120
07D4 BD40           647   ldk r4,#255
             **** ERROR  120
07D6 7FFF           648   sc #255
07D8 FFFF  FFFF     649   in r4,#255
             **** ERROR   91
07DC FFFF  FFFF     650   out #255,r4
             **** ERROR   91
07E0 FFFF  FFFF     651   inb rh4,#255
             **** ERROR   91
07E4 FFFF  FFFF     652   sin r4,#255
             **** ERROR   91
07E8 C4FF           653   ldb rh4,#255
07EA 000C  FFFF     654   addb rl4,#255
07EE 0A04  FFFF     655   cpb rh4,#255
07F2 2104  00FF     656   ld r4,#255
07F6 1404  0000     657   ldl rr4,#255
07FA 00FF  
07FC BEA4           658   rldb rh4,rl2
07FE FFFF  FFFF     659   ldctl r4,#255
             **** ERROR   91
0802 A740           660   bit r4,#256
             **** ERROR  120
0804 A640           661   bitb rh4,#256
             **** ERROR   93
             **** ERROR  120
0806 A540           662   set r4,#256
             **** ERROR  120
0808 A4C0           663   setb rl4,#256
             **** ERROR   93
             **** ERROR  120
080A 2340           664   res @r4,#256
             **** ERROR  120
080C 6200  0000'    665   resb other,#256
             **** ERROR   93
             **** ERROR  120
0810 6750  0000'    666   bit other(r5),#256
             **** ERROR  120
0814 B349  0100     667   sla r4,#256
             **** ERROR   93
0818 B249  0100     668   slab rh4,#256
             **** ERROR   93
081C B34D  0100     669   slal rr4,#256
             **** ERROR   93
0820 B349  FF00     670   sra r4,#256
             **** ERROR   93
0824 B249  FF00     671   srab rh4,#256
             **** ERROR   93
0828 B34D  FF00     672   sral rr4,#256
             **** ERROR   93
082C B341  0100     673   sll r4,#256
             **** ERROR   93
0830 B241  0100     674   sllb rh4,#256
             **** ERROR   93
0834 B345  0100     675   slll rr4,#256
             **** ERROR   93
0838 B341  FF00     676   srl r4,#256
             **** ERROR   93
083C B241  FF00     677   srlb rh4,#256
             **** ERROR   93
0840 B345  FF00     678   srll rr4,#256
             **** ERROR   93
0844 B3FE           679   rl r4,#256
             **** ERROR   93
0846 B3FE           680   rlb rl4,#256
             **** ERROR   93
0848 B3FE           681   rr r4,#256
             **** ERROR   93
084A B3FE           682   rrb rl4,#256
             **** ERROR   93
084C B3FE           683   rlc r4,#256
             **** ERROR   93
084E B3FE           684   rlcb rl4,#256
             **** ERROR   93
0850 B3FE           685   rrc r4,#256
             **** ERROR   93
0852 B3FE           686   rrcb rl4,#256
             **** ERROR   93
0854 A940           687   inc r4,#256
             **** ERROR  120
0856 AA40           688   decb rh4,#256
             **** ERROR  120
0858 6900  0000'    689   inc other,#256
             **** ERROR  120
085C BD40           690   ldk r4,#256
             **** ERROR  120
085E 7F00           691   sc #256
             **** ERROR  120
0860 FFFF  FFFF     692   in r4,#256
             **** ERROR   91
0864 FFFF  FFFF     693   out #256,r4
             **** ERROR   91
0868 FFFF  FFFF     694   inb rh4,#256
             **** ERROR   91
086C FFFF  FFFF     695   sin r4,#256
             **** ERROR   91
0870 C400           696   ldb rh4,#256
             **** ERROR  120
0872 000C  0000     697   addb rl4,#256
             **** ERROR  120
0876 0A04  0000     698   cpb rh4,#256
             **** ERROR  120
087A 2104  0100     699   ld r4,#256
087E 1404  0000     700   ldl rr4,#256
0882 0100  
0884 BEA4           701   rldb rh4,rl2
0886 FFFF  FFFF     702   ldctl r4,#256
             **** ERROR   91
088A A740           703   bit r4,#%FFFF
             **** ERROR  120
088C A640           704   bitb rh4,#%FFFF
             **** ERROR   93
             **** ERROR  120
088E A540           705   set r4,#%FFFF
             **** ERROR  120
0890 A4C0           706   setb rl4,#%FFFF
             **** ERROR   93
             **** ERROR  120
0892 2340           707   res @r4,#%FFFF
             **** ERROR  120
0894 6200  0000'    708   resb other,#%FFFF
             **** ERROR   93
             **** ERROR  120
0898 6750  0000'    709   bit other(r5),#%FFFF
             **** ERROR  120
089C B349  FFFF     710   sla r4,#%FFFF
             **** ERROR   93
08A0 B249  FFFF     711   slab rh4,#%FFFF
             **** ERROR   93
08A4 B34D  FFFF     712   slal rr4,#%FFFF
             **** ERROR   93
08A8 B349  0001     713   sra r4,#%FFFF
             **** ERROR   93
08AC B249  0001     714   srab rh4,#%FFFF
             **** ERROR   93
08B0 B34D  0001     715   sral rr4,#%FFFF
             **** ERROR   93
08B4 B341  FFFF     716   sll r4,#%FFFF
             **** ERROR   93
08B8 B241  FFFF     717   sllb rh4,#%FFFF
             **** ERROR   93
08BC B345  FFFF     718   slll rr4,#%FFFF
             **** ERROR   93
08C0 B341  0001     719   srl r4,#%FFFF
             **** ERROR   93
08C4 B241  0001     720   srlb rh4,#%FFFF
             **** ERROR   93
08C8 B345  0001     721   srll rr4,#%FFFF
             **** ERROR   93
08CC FFFC           722   rl r4,#%FFFF
             **** ERROR   93
08CE FFFC           723   rlb rl4,#%FFFF
             **** ERROR   93
08D0 FFFC           724   rr r4,#%FFFF
             **** ERROR   93
08D2 FFFC           725   rrb rl4,#%FFFF
             **** ERROR   93
08D4 FFFC           726   rlc r4,#%FFFF
             **** ERROR   93
08D6 FFFC           727   rlcb rl4,#%FFFF
             **** ERROR   93
08D8 FFFC           728   rrc r4,#%FFFF
             **** ERROR   93
08DA FFFC           729   rrcb rl4,#%FFFF
             **** ERROR   93
08DC A940           730   inc r4,#%FFFF
             **** ERROR  120
08DE AA40           731   decb rh4,#%FFFF
             **** ERROR  120
08E0 6900  0000'    732   inc other,#%FFFF
             **** ERROR  120
08E4 BD40           733   ldk r4,#%FFFF
             **** ERROR  120
08E6 7FFF           734   sc #%FFFF
08E8 FFFF  FFFF     735   in r4,#%FFFF
             **** ERROR   91
08EC FFFF  FFFF     736   out #%FFFF,r4
             **** ERROR   91
08F0 FFFF  FFFF     737   inb rh4,#%FFFF
             **** ERROR   91
08F4 FFFF  FFFF     738   sin r4,#%FFFF
             **** ERROR   91
08F8 C4FF           739   ldb rh4,#%FFFF
08FA 000C  FFFF     740   addb rl4,#%FFFF
08FE 0A04  FFFF     741   cpb rh4,#%FFFF
0902 2104  FFFF     742   ld r4,#%FFFF
0906 1404  0000     743   ldl rr4,#%FFFF
090A FFFF  
090C FFFF  FFFF     744   rldb rh4,rl%
             **** ERROR    1
             **** ERROR   13
             **** ERROR   91
0910 FFFF  FFFF  
             **** ERROR   91
0914 FFFF  FFFF     745   ldctl r4,#%FFFF
             **** ERROR   91
0918 A747           746   bit r4,#K
091A A647           747   bitb rh4,#K
091C A547           748   set r4,#K
091E A4C7           749   setb rl4,#K
0920 2347           750   res @r4,#K
0922 6207  0000'    751   resb other,#K
0926 6757  0000'    752   bit other(r5),#K
092A B349  0007     753   sla r4,#K
092E B249  0007     754   slab rh4,#K
0932 B34D  0007     755   slal rr4,#K
0936 B349  FFF9     756   sra r4,#K
093A B249  FFF9     757   srab rh4,#K
093E B34D  FFF9     758   sral rr4,#K
0942 B341  0007     759   sll r4,#K
0946 B241  0007     760   sllb rh4,#K
094A B345  0007     761   slll rr4,#K
094E B341  FFF9     762   srl r4,#K
0952 B241  FFF9     763   srlb rh4,#K
0956 B345  FFF9     764   srll rr4,#K
095A B34C           765   rl r4,#K
             **** ERROR   93
095C B2CC           766   rlb rl4,#K
             **** ERROR   93
095E B34C           767   rr r4,#K
             **** ERROR   93
0960 B2CC           768   rrb rl4,#K
             **** ERROR   93
0962 B34C           769   rlc r4,#K
             **** ERROR   93
0964 B2CC           770   rlcb rl4,#K
             **** ERROR   93
0966 B34C           771   rrc r4,#K
             **** ERROR   93
0968 B2CC           772   rrcb rl4,#K
             **** ERROR   93
096A A946           773   inc r4,#K
096C AA46           774   decb rh4,#K
096E 6906  0000'    775   inc other,#K
0972 BD47           776   ldk r4,#K
0974 7F07           777   sc #K
0976 FFFF  FFFF     778   in r4,#K
             **** ERROR   91
097A FFFF  FFFF     779   out #K,r4
             **** ERROR   91
097E FFFF  FFFF     780   inb rh4,#K
             **** ERROR   91
0982 FFFF  FFFF     781   sin r4,#K
             **** ERROR   91
0986 C407           782   ldb rh4,#K
0988 000C  0707     783   addb rl4,#K
098C 0A04  0707     784   cpb rh4,#K
0990 2104  0007     785   ld r4,#K
0994 1404  0000     786   ldl rr4,#K
0998 0007  
099A FFFF  FFFF     787   rldb rh4,rlK
             **** ERROR   91
099E FFFF  FFFF     788   ldctl r4,#K
             **** ERROR   91
                    789 fwd:
09A2 9E08           790   ret
09A4                791 END tproc
                    792 END t

 462 errors
Assembly complete
