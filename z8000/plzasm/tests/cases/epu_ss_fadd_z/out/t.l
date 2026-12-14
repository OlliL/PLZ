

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
0000 FFFF  FFFF      16   fadd
             **** ERROR   91
0004 FFFF  FFFF      17   fadd f0
             **** ERROR   91
0008 FFFF  FFFF      18   fadd f7
             **** ERROR   91
000C FFFF  FFFF      19   fadd ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fadd ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fadd r4
             **** ERROR   91
0018 FFFF  FFFF      22   fadd rr4
             **** ERROR   91
001C FFFF  FFFF      23   fadd rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fadd rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fadd @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fadd @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fadd #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fadd #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fadd #2
             **** ERROR   91
0038 FFFF  FFFF      30   fadd other
             **** ERROR   91
003C FFFF  FFFF      31   fadd other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fadd r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fadd r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fadd |other|
             **** ERROR   91
004C FFFF  FFFF      35   fadd scon
             **** ERROR   91
0050 FFFF  FFFF      36   fadd pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fadd pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fadd traps
             **** ERROR   91
005C FFFF  FFFF      39   fadd fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fadd user
             **** ERROR   91
0064 FFFF  FFFF      41   fadd fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fadd fop2
             **** ERROR   91
006C FFFF  FFFF      43   fadd ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fadd invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fadd intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fadd sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fadd cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fadd inv
             **** ERROR   91
0084 FFFF  FFFF      49   fadd fov
             **** ERROR   91
0088 FFFF  FFFF      50   fadd un
             **** ERROR   91
008C FFFF  FFFF      51   fadd dz
             **** ERROR   91
0090 FFFF  FFFF      52   fadd inx
             **** ERROR   91
0094 FFFF  FFFF      53   fadd de
             **** ERROR   91
0098 FFFF  FFFF      54   fadd nan
             **** ERROR   91
009C FFFF  FFFF      55   fadd ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fadd inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fadd un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fadd rn
             **** ERROR   91
00AC FFFF  FFFF      59   fadd rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fadd rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fadd rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fadd aff
             **** ERROR   91
00BC FFFF  FFFF      63   fadd proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fadd rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fadd dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fadd sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fadd flags
             **** ERROR   91
00D0 8E04  4080      68   fadd f0,f0
00D4 8E04  4780      69   fadd f0,f7
00D8 FFFF  FFFF      70   fadd f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fadd f0,ff6
             **** ERROR   91
00E0 8F08  4484      72   fadd f0,r4
00E4 FFFF  FFFF      73   fadd f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fadd f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fadd f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fadd f0,@r4
             **** ERROR   91
00F4 0F44  4084      77   fadd f0,@rr4
00F8 FFFF  FFFF      78   fadd f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fadd f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fadd f0,#2
             **** ERROR   91
0104 4F04  4084      81   fadd f0,other
0108 8100' 0000' 
010C 4F44  4084      82   fadd f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fadd f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fadd f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  4084      85   fadd f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fadd f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fadd f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fadd f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fadd f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fadd f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fadd f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fadd f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fadd f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fadd f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fadd f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fadd f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fadd f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fadd f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fadd f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fadd f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fadd f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fadd f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fadd f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fadd f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fadd f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fadd f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fadd f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fadd f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fadd f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fadd f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fadd f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fadd f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fadd f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fadd f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fadd f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fadd f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fadd f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fadd f0,flags
             **** ERROR   91
01A6 8E74  4080     119   fadd f7,f0
01AA 8E74  4780     120   fadd f7,f7
01AE FFFF  FFFF     121   fadd f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fadd f7,ff6
             **** ERROR   91
01B6 8F78  4484     123   fadd f7,r4
01BA FFFF  FFFF     124   fadd f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fadd f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fadd f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fadd f7,@r4
             **** ERROR   91
01CA 0F44  4784     128   fadd f7,@rr4
01CE FFFF  FFFF     129   fadd f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fadd f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fadd f7,#2
             **** ERROR   91
01DA 4F04  4784     132   fadd f7,other
01DE 8100' 0000' 
01E2 4F44  4784     133   fadd f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fadd f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fadd f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  4784     136   fadd f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fadd f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fadd f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fadd f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fadd f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fadd f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fadd f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fadd f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fadd f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fadd f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fadd f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fadd f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fadd f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fadd f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fadd f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fadd f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fadd f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fadd f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fadd f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fadd f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fadd f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fadd f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fadd f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fadd f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fadd f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fadd f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fadd f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fadd f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fadd f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fadd f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fadd f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fadd f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fadd f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fadd f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fadd ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fadd ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fadd ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fadd ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fadd ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fadd ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fadd ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fadd ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fadd ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fadd ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fadd ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fadd ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fadd ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fadd ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fadd ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fadd ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fadd ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fadd ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fadd ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fadd ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fadd ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fadd ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fadd ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fadd ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fadd ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fadd ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fadd ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fadd ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fadd ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fadd ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fadd ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fadd ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fadd ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fadd ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fadd ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fadd ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fadd ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fadd ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fadd ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fadd ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fadd ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fadd ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fadd ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fadd ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fadd ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fadd ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fadd ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fadd ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fadd ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fadd ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fadd ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fadd ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fadd ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fadd ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fadd ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fadd ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fadd ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fadd ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fadd ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fadd ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fadd ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fadd ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fadd ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fadd ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fadd ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fadd ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fadd ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fadd ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fadd ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fadd ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fadd ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fadd ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fadd ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fadd ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fadd ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fadd ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fadd ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fadd ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fadd ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fadd ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fadd ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fadd ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fadd ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fadd ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fadd ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fadd ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fadd ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fadd ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fadd ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fadd ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fadd ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fadd ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fadd ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fadd ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fadd ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fadd ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fadd ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fadd ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fadd ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fadd ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fadd ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fadd ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fadd r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fadd r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fadd r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fadd r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fadd r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fadd r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fadd r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fadd r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fadd r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fadd r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fadd r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fadd r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fadd r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fadd r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fadd r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fadd r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fadd r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fadd r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fadd r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fadd r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fadd r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fadd r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fadd r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fadd r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fadd r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fadd r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fadd r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fadd r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fadd r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fadd r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fadd r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fadd r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fadd r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fadd r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fadd r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fadd r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fadd r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fadd r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fadd r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fadd r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fadd r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fadd r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fadd r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fadd r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fadd r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fadd r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fadd r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fadd r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fadd r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fadd r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fadd r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fadd @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fadd @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fadd @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fadd @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fadd @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fadd @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fadd @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fadd @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fadd @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fadd @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fadd @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fadd @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fadd @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fadd @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fadd @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fadd @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fadd @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fadd @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fadd @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fadd @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fadd @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fadd @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fadd @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fadd @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fadd @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fadd @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fadd @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fadd @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fadd @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fadd @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fadd @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fadd @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fadd @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fadd @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fadd @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fadd @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fadd @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fadd @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fadd @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fadd @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fadd @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fadd @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fadd @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fadd @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fadd @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fadd @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fadd @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fadd @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fadd @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fadd @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fadd @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fadd scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fadd scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fadd scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fadd pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fadd pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fadd pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fadd pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fadd pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fadd pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fadd traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fadd traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fadd traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fadd fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fadd fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fadd fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fadd user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fadd user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fadd user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fadd fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fadd fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fadd fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fadd fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fadd fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fadd fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fadd ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fadd ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fadd ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fadd invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fadd invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fadd invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fadd intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fadd intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fadd intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fadd sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fadd sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fadd sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fadd cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fadd cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fadd cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fadd inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fadd inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fadd inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fadd fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fadd fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fadd fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fadd un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fadd un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fadd un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fadd dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fadd dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fadd dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fadd inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fadd inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fadd inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fadd de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fadd de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fadd de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fadd nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fadd nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fadd nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fadd ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fadd ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fadd ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fadd inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fadd inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fadd inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fadd un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fadd un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fadd un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fadd rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fadd rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fadd rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fadd rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fadd rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fadd rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fadd rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fadd rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fadd rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fadd rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fadd rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fadd rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fadd aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fadd aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fadd aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fadd proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fadd proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fadd proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fadd rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fadd rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fadd rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fadd dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fadd dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fadd dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fadd sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fadd sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fadd sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fadd flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fadd flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fadd flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fadd other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fadd other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fadd other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fadd #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fadd #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fadd #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fadd rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fadd rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fadd rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fadd rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fadd rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fadd rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fadd other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fadd other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fadd other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fadd r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fadd r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fadd r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fadd r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fadd r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fadd r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fadd f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fadd f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fadd f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fadd @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 04  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
