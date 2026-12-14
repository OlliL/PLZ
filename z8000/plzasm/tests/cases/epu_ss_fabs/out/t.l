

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
0000 FFFF  FFFF      16   fabs
             **** ERROR   91
0004 FFFF  FFFF      17   fabs f0
             **** ERROR   91
0008 FFFF  FFFF      18   fabs f7
             **** ERROR   91
000C FFFF  FFFF      19   fabs ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fabs ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fabs r4
             **** ERROR   91
0018 FFFF  FFFF      22   fabs rr4
             **** ERROR   91
001C FFFF  FFFF      23   fabs rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fabs rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fabs @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fabs @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fabs #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fabs #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fabs #2
             **** ERROR   91
0038 FFFF  FFFF      30   fabs other
             **** ERROR   91
003C FFFF  FFFF      31   fabs other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fabs r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fabs r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fabs |other|
             **** ERROR   91
004C FFFF  FFFF      35   fabs scon
             **** ERROR   91
0050 FFFF  FFFF      36   fabs pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fabs pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fabs traps
             **** ERROR   91
005C FFFF  FFFF      39   fabs fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fabs user
             **** ERROR   91
0064 FFFF  FFFF      41   fabs fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fabs fop2
             **** ERROR   91
006C FFFF  FFFF      43   fabs ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fabs invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fabs intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fabs sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fabs cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fabs inv
             **** ERROR   91
0084 FFFF  FFFF      49   fabs fov
             **** ERROR   91
0088 FFFF  FFFF      50   fabs un
             **** ERROR   91
008C FFFF  FFFF      51   fabs dz
             **** ERROR   91
0090 FFFF  FFFF      52   fabs inx
             **** ERROR   91
0094 FFFF  FFFF      53   fabs de
             **** ERROR   91
0098 FFFF  FFFF      54   fabs nan
             **** ERROR   91
009C FFFF  FFFF      55   fabs ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fabs inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fabs un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fabs rn
             **** ERROR   91
00AC FFFF  FFFF      59   fabs rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fabs rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fabs rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fabs aff
             **** ERROR   91
00BC FFFF  FFFF      63   fabs proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fabs rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fabs dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fabs sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fabs flags
             **** ERROR   91
00D0 8E04  8080      68   fabs f0,f0
00D4 8E04  8780      69   fabs f0,f7
00D8 FFFF  FFFF      70   fabs f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fabs f0,ff6
             **** ERROR   91
00E0 8F08  8484      72   fabs f0,r4
00E4 FFFF  FFFF      73   fabs f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fabs f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fabs f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fabs f0,@r4
             **** ERROR   91
00F4 0F44  8084      77   fabs f0,@rr4
00F8 FFFF  FFFF      78   fabs f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fabs f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fabs f0,#2
             **** ERROR   91
0104 4F04  8084      81   fabs f0,other
0108 8100' 0000' 
010C 4F44  8084      82   fabs f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fabs f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fabs f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8084      85   fabs f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fabs f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fabs f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fabs f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fabs f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fabs f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fabs f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fabs f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fabs f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fabs f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fabs f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fabs f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fabs f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fabs f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fabs f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fabs f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fabs f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fabs f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fabs f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fabs f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fabs f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fabs f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fabs f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fabs f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fabs f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fabs f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fabs f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fabs f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fabs f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fabs f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fabs f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fabs f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fabs f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fabs f0,flags
             **** ERROR   91
01A6 8E74  8080     119   fabs f7,f0
01AA 8E74  8780     120   fabs f7,f7
01AE FFFF  FFFF     121   fabs f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fabs f7,ff6
             **** ERROR   91
01B6 8F78  8484     123   fabs f7,r4
01BA FFFF  FFFF     124   fabs f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fabs f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fabs f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fabs f7,@r4
             **** ERROR   91
01CA 0F44  8784     128   fabs f7,@rr4
01CE FFFF  FFFF     129   fabs f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fabs f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fabs f7,#2
             **** ERROR   91
01DA 4F04  8784     132   fabs f7,other
01DE 8100' 0000' 
01E2 4F44  8784     133   fabs f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fabs f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fabs f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8784     136   fabs f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fabs f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fabs f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fabs f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fabs f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fabs f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fabs f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fabs f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fabs f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fabs f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fabs f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fabs f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fabs f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fabs f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fabs f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fabs f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fabs f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fabs f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fabs f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fabs f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fabs f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fabs f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fabs f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fabs f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fabs f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fabs f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fabs f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fabs f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fabs f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fabs f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fabs f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fabs f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fabs f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fabs f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fabs ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fabs ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fabs ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fabs ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fabs ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fabs ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fabs ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fabs ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fabs ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fabs ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fabs ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fabs ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fabs ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fabs ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fabs ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fabs ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fabs ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fabs ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fabs ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fabs ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fabs ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fabs ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fabs ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fabs ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fabs ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fabs ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fabs ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fabs ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fabs ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fabs ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fabs ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fabs ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fabs ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fabs ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fabs ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fabs ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fabs ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fabs ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fabs ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fabs ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fabs ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fabs ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fabs ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fabs ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fabs ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fabs ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fabs ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fabs ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fabs ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fabs ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fabs ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fabs ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fabs ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fabs ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fabs ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fabs ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fabs ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fabs ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fabs ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fabs ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fabs ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fabs ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fabs ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fabs ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fabs ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fabs ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fabs ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fabs ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fabs ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fabs ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fabs ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fabs ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fabs ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fabs ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fabs ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fabs ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fabs ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fabs ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fabs ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fabs ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fabs ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fabs ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fabs ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fabs ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fabs ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fabs ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fabs ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fabs ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fabs ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fabs ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fabs ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fabs ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fabs ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fabs ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fabs ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fabs ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fabs ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fabs ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fabs ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fabs ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fabs ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fabs ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fabs r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fabs r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fabs r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fabs r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fabs r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fabs r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fabs r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fabs r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fabs r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fabs r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fabs r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fabs r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fabs r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fabs r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fabs r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fabs r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fabs r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fabs r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fabs r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fabs r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fabs r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fabs r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fabs r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fabs r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fabs r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fabs r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fabs r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fabs r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fabs r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fabs r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fabs r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fabs r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fabs r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fabs r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fabs r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fabs r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fabs r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fabs r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fabs r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fabs r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fabs r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fabs r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fabs r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fabs r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fabs r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fabs r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fabs r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fabs r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fabs r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fabs r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fabs r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fabs @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fabs @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fabs @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fabs @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fabs @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fabs @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fabs @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fabs @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fabs @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fabs @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fabs @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fabs @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fabs @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fabs @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fabs @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fabs @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fabs @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fabs @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fabs @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fabs @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fabs @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fabs @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fabs @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fabs @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fabs @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fabs @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fabs @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fabs @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fabs @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fabs @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fabs @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fabs @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fabs @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fabs @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fabs @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fabs @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fabs @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fabs @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fabs @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fabs @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fabs @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fabs @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fabs @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fabs @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fabs @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fabs @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fabs @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fabs @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fabs @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fabs @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fabs @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fabs scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fabs scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fabs scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fabs pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fabs pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fabs pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fabs pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fabs pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fabs pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fabs traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fabs traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fabs traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fabs fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fabs fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fabs fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fabs user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fabs user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fabs user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fabs fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fabs fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fabs fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fabs fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fabs fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fabs fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fabs ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fabs ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fabs ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fabs invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fabs invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fabs invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fabs intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fabs intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fabs intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fabs sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fabs sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fabs sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fabs cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fabs cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fabs cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fabs inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fabs inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fabs inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fabs fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fabs fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fabs fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fabs un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fabs un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fabs un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fabs dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fabs dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fabs dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fabs inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fabs inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fabs inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fabs de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fabs de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fabs de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fabs nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fabs nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fabs nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fabs ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fabs ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fabs ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fabs inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fabs inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fabs inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fabs un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fabs un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fabs un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fabs rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fabs rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fabs rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fabs rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fabs rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fabs rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fabs rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fabs rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fabs rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fabs rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fabs rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fabs rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fabs aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fabs aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fabs aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fabs proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fabs proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fabs proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fabs rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fabs rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fabs rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fabs dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fabs dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fabs dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fabs sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fabs sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fabs sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fabs flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fabs flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fabs flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fabs other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fabs other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fabs other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fabs #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fabs #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fabs #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fabs rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fabs rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fabs rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fabs rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fabs rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fabs rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fabs other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fabs other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fabs other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fabs r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fabs r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fabs r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fabs r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fabs r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fabs r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fabs f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fabs f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fabs f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fabs @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 04  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
