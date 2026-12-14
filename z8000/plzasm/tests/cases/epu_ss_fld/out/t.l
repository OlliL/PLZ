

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
0000 FFFF  FFFF      16   fld
             **** ERROR   91
0004 FFFF  FFFF      17   fld f0
             **** ERROR   91
0008 FFFF  FFFF      18   fld f7
             **** ERROR   91
000C FFFF  FFFF      19   fld ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fld ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fld r4
             **** ERROR   91
0018 FFFF  FFFF      22   fld rr4
             **** ERROR   91
001C FFFF  FFFF      23   fld rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fld rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fld @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fld @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fld #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fld #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fld #2
             **** ERROR   91
0038 FFFF  FFFF      30   fld other
             **** ERROR   91
003C FFFF  FFFF      31   fld other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fld r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fld r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fld |other|
             **** ERROR   91
004C FFFF  FFFF      35   fld scon
             **** ERROR   91
0050 FFFF  FFFF      36   fld pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fld pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fld traps
             **** ERROR   91
005C FFFF  FFFF      39   fld fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fld user
             **** ERROR   91
0064 FFFF  FFFF      41   fld fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fld fop2
             **** ERROR   91
006C FFFF  FFFF      43   fld ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fld invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fld intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fld sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fld cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fld inv
             **** ERROR   91
0084 FFFF  FFFF      49   fld fov
             **** ERROR   91
0088 FFFF  FFFF      50   fld un
             **** ERROR   91
008C FFFF  FFFF      51   fld dz
             **** ERROR   91
0090 FFFF  FFFF      52   fld inx
             **** ERROR   91
0094 FFFF  FFFF      53   fld de
             **** ERROR   91
0098 FFFF  FFFF      54   fld nan
             **** ERROR   91
009C FFFF  FFFF      55   fld ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fld inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fld un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fld rn
             **** ERROR   91
00AC FFFF  FFFF      59   fld rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fld rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fld rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fld aff
             **** ERROR   91
00BC FFFF  FFFF      63   fld proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fld rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fld dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fld sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fld flags
             **** ERROR   91
00D0 8E04  8000      68   fld f0,f0
00D4 8E04  8700      69   fld f0,f7
00D8 FFFF  FFFF      70   fld f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fld f0,ff6
             **** ERROR   91
00E0 8F08  8404      72   fld f0,r4
00E4 FFFF  FFFF      73   fld f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fld f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fld f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fld f0,@r4
             **** ERROR   91
00F4 0F44  8004      77   fld f0,@rr4
00F8 FFFF  FFFF      78   fld f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fld f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fld f0,#2
             **** ERROR   91
0104 4F04  8004      81   fld f0,other
0108 8100' 0000' 
010C 4F44  8004      82   fld f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fld f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fld f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8004      85   fld f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fld f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fld f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fld f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fld f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fld f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fld f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fld f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fld f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fld f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fld f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fld f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fld f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fld f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fld f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fld f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fld f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fld f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fld f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fld f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fld f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fld f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fld f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fld f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fld f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fld f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fld f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fld f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fld f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fld f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fld f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fld f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fld f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fld f0,flags
             **** ERROR   91
01A6 8E74  8000     119   fld f7,f0
01AA 8E74  8700     120   fld f7,f7
01AE FFFF  FFFF     121   fld f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fld f7,ff6
             **** ERROR   91
01B6 8F78  8404     123   fld f7,r4
01BA FFFF  FFFF     124   fld f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fld f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fld f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fld f7,@r4
             **** ERROR   91
01CA 0F44  8704     128   fld f7,@rr4
01CE FFFF  FFFF     129   fld f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fld f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fld f7,#2
             **** ERROR   91
01DA 4F04  8704     132   fld f7,other
01DE 8100' 0000' 
01E2 4F44  8704     133   fld f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fld f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fld f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8704     136   fld f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fld f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fld f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fld f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fld f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fld f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fld f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fld f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fld f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fld f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fld f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fld f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fld f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fld f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fld f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fld f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fld f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fld f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fld f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fld f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fld f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fld f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fld f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fld f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fld f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fld f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fld f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fld f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fld f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fld f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fld f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fld f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fld f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fld f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fld ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fld ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fld ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fld ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fld ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fld ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fld ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fld ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fld ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fld ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fld ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fld ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fld ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fld ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fld ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fld ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fld ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fld ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fld ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fld ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fld ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fld ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fld ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fld ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fld ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fld ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fld ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fld ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fld ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fld ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fld ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fld ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fld ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fld ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fld ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fld ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fld ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fld ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fld ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fld ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fld ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fld ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fld ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fld ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fld ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fld ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fld ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fld ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fld ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fld ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fld ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fld ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fld ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fld ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fld ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fld ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fld ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fld ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fld ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fld ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fld ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fld ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fld ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fld ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fld ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fld ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fld ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fld ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fld ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fld ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fld ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fld ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fld ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fld ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fld ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fld ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fld ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fld ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fld ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fld ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fld ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fld ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fld ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fld ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fld ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fld ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fld ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fld ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fld ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fld ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fld ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fld ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fld ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fld ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fld ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fld ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fld ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fld ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fld ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fld ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fld ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fld ff6,flags
             **** ERROR   91
0414 8F00  8404     272   fld r4,f0
0418 8F70  8404     273   fld r4,f7
041C FFFF  FFFF     274   fld r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fld r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fld r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fld r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fld r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fld r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fld r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fld r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fld r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fld r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fld r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fld r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fld r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fld r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fld r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fld r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fld r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fld r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fld r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fld r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fld r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fld r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fld r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fld r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fld r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fld r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fld r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fld r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fld r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fld r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fld r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fld r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fld r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fld r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fld r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fld r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fld r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fld r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fld r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fld r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fld r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fld r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fld r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fld r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fld r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fld r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fld r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fld r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fld r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fld @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fld @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fld @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fld @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fld @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fld @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fld @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fld @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fld @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fld @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fld @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fld @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fld @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fld @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fld @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fld @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fld @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fld @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fld @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fld @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fld @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fld @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fld @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fld @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fld @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fld @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fld @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fld @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fld @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fld @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fld @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fld @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fld @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fld @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fld @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fld @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fld @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fld @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fld @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fld @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fld @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fld @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fld @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fld @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fld @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fld @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fld @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fld @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fld @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fld @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fld @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fld scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fld scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fld scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fld pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fld pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fld pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fld pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fld pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fld pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fld traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fld traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fld traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fld fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fld fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fld fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fld user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fld user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fld user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fld fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fld fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fld fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fld fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fld fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fld fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fld ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fld ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fld ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fld invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fld invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fld invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fld intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fld intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fld intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fld sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fld sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fld sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fld cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fld cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fld cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fld inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fld inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fld inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fld fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fld fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fld fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fld un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fld un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fld un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fld dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fld dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fld dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fld inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fld inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fld inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fld de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fld de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fld de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fld nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fld nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fld nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fld ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fld ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fld ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fld inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fld inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fld inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fld un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fld un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fld un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fld rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fld rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fld rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fld rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fld rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fld rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fld rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fld rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fld rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fld rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fld rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fld rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fld aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fld aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fld aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fld proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fld proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fld proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fld rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fld rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fld rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fld dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fld dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fld dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fld sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fld sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fld sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fld flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fld flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fld flags,@r4
             **** ERROR   91
0738 4F0C  8004     473   fld other,f0
073C 8100' 0000' 
0740 FFFF  FFFF     474   fld other,r4
             **** ERROR   91
0744 FFFF  FFFF     475   fld other,@r4
             **** ERROR   91
0748 FFFF  FFFF     476   fld #2,f0
             **** ERROR   91
074C FFFF  FFFF     477   fld #2,r4
             **** ERROR   91
0750 FFFF  FFFF     478   fld #2,@r4
             **** ERROR   91
0754 FFFF  FFFF     479   fld rr4,f0
             **** ERROR   91
0758 FFFF  FFFF     480   fld rr4,r4
             **** ERROR   91
075C FFFF  FFFF     481   fld rr4,@r4
             **** ERROR   91
0760 FFFF  FFFF     482   fld rh4,f0
             **** ERROR   91
0764 FFFF  FFFF     483   fld rh4,r4
             **** ERROR   91
0768 FFFF  FFFF     484   fld rh4,@r4
             **** ERROR   91
076C 4F4C  8004     485   fld other(r4),f0
0770 8100' 0000' 
0774 FFFF  FFFF     486   fld other(r4),r4
             **** ERROR   91
0778 FFFF  FFFF     487   fld other(r4),@r4
             **** ERROR   91
077C FFFF  FFFF     488   fld r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     489   fld r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     490   fld r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     491   fld r4(r5),f0
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     492   fld r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0790 FFFF  FFFF     493   fld r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0794 FFFF  FFFF     494   fld f0,f1,f2
             **** ERROR   91
0798 FFFF  FFFF     495   fld f0,@r4,#2
             **** ERROR   91
079C FFFF  FFFF     496   fld f0,r4,#4
             **** ERROR   91
07A0 FFFF  FFFF     497   fld @r4,f0,#2
             **** ERROR   91
                    498 fwd:
07A4 9E08           499   ret
07A6 04  
07A6                500 END tproc
                    501 END t

 484 errors
Assembly complete
