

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
0000 FFFF  FFFF      16   flds
             **** ERROR   91
0004 FFFF  FFFF      17   flds f0
             **** ERROR   91
0008 FFFF  FFFF      18   flds f7
             **** ERROR   91
000C FFFF  FFFF      19   flds ff0
             **** ERROR   91
0010 FFFF  FFFF      20   flds ff6
             **** ERROR   91
0014 FFFF  FFFF      21   flds r4
             **** ERROR   91
0018 FFFF  FFFF      22   flds rr4
             **** ERROR   91
001C FFFF  FFFF      23   flds rh4
             **** ERROR   91
0020 FFFF  FFFF      24   flds rq4
             **** ERROR   91
0024 FFFF  FFFF      25   flds @r4
             **** ERROR   91
0028 FFFF  FFFF      26   flds @rr4
             **** ERROR   91
002C FFFF  FFFF      27   flds #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   flds #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   flds #2
             **** ERROR   91
0038 FFFF  FFFF      30   flds other
             **** ERROR   91
003C FFFF  FFFF      31   flds other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   flds r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   flds r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   flds |other|
             **** ERROR   91
004C FFFF  FFFF      35   flds scon
             **** ERROR   91
0050 FFFF  FFFF      36   flds pc1
             **** ERROR   91
0054 FFFF  FFFF      37   flds pc2
             **** ERROR   91
0058 FFFF  FFFF      38   flds traps
             **** ERROR   91
005C FFFF  FFFF      39   flds fflags
             **** ERROR   91
0060 FFFF  FFFF      40   flds user
             **** ERROR   91
0064 FFFF  FFFF      41   flds fop1
             **** ERROR   91
0068 FFFF  FFFF      42   flds fop2
             **** ERROR   91
006C FFFF  FFFF      43   flds ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   flds invflg
             **** ERROR   91
0074 FFFF  FFFF      45   flds intflg
             **** ERROR   91
0078 FFFF  FFFF      46   flds sysflg
             **** ERROR   91
007C FFFF  FFFF      47   flds cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   flds inv
             **** ERROR   91
0084 FFFF  FFFF      49   flds fov
             **** ERROR   91
0088 FFFF  FFFF      50   flds un
             **** ERROR   91
008C FFFF  FFFF      51   flds dz
             **** ERROR   91
0090 FFFF  FFFF      52   flds inx
             **** ERROR   91
0094 FFFF  FFFF      53   flds de
             **** ERROR   91
0098 FFFF  FFFF      54   flds nan
             **** ERROR   91
009C FFFF  FFFF      55   flds ix
             **** ERROR   91
00A0 FFFF  FFFF      56   flds inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   flds un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   flds rn
             **** ERROR   91
00AC FFFF  FFFF      59   flds rz
             **** ERROR   91
00B0 FFFF  FFFF      60   flds rp
             **** ERROR   91
00B4 FFFF  FFFF      61   flds rm
             **** ERROR   91
00B8 FFFF  FFFF      62   flds aff
             **** ERROR   91
00BC FFFF  FFFF      63   flds proj
             **** ERROR   91
00C0 FFFF  FFFF      64   flds rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   flds dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   flds sgl
             **** ERROR   91
00CC FFFF  FFFF      67   flds flags
             **** ERROR   91
00D0 8E04  8000      68   flds f0,f0
00D4 8E04  8700      69   flds f0,f7
00D8 FFFF  FFFF      70   flds f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   flds f0,ff6
             **** ERROR   91
00E0 8F08  8401      72   flds f0,r4
00E4 FFFF  FFFF      73   flds f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   flds f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   flds f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   flds f0,@r4
             **** ERROR   91
00F4 0F44  8001      77   flds f0,@rr4
00F8 FFFF  FFFF      78   flds f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   flds f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   flds f0,#2
             **** ERROR   91
0104 4F04  8001      81   flds f0,other
0108 8100' 0000' 
010C 4F44  8001      82   flds f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   flds f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   flds f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8001      85   flds f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   flds f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   flds f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   flds f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   flds f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   flds f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   flds f0,user
             **** ERROR   91
013A FFFF  FFFF      92   flds f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   flds f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   flds f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   flds f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   flds f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   flds f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   flds f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   flds f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   flds f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   flds f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   flds f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   flds f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   flds f0,de
             **** ERROR   91
016E FFFF  FFFF     105   flds f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   flds f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   flds f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   flds f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   flds f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   flds f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   flds f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   flds f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   flds f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   flds f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   flds f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   flds f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   flds f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   flds f0,flags
             **** ERROR   91
01A6 8E74  8000     119   flds f7,f0
01AA 8E74  8700     120   flds f7,f7
01AE FFFF  FFFF     121   flds f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   flds f7,ff6
             **** ERROR   91
01B6 8F78  8401     123   flds f7,r4
01BA FFFF  FFFF     124   flds f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   flds f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   flds f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   flds f7,@r4
             **** ERROR   91
01CA 0F44  8701     128   flds f7,@rr4
01CE FFFF  FFFF     129   flds f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   flds f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   flds f7,#2
             **** ERROR   91
01DA 4F04  8701     132   flds f7,other
01DE 8100' 0000' 
01E2 4F44  8701     133   flds f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   flds f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   flds f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8701     136   flds f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   flds f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   flds f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   flds f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   flds f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   flds f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   flds f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   flds f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   flds f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   flds f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   flds f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   flds f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   flds f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   flds f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   flds f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   flds f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   flds f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   flds f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   flds f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   flds f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   flds f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   flds f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   flds f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   flds f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   flds f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   flds f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   flds f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   flds f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   flds f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   flds f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   flds f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   flds f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   flds f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   flds f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   flds ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   flds ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   flds ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   flds ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   flds ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   flds ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   flds ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   flds ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   flds ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   flds ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   flds ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   flds ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   flds ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   flds ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   flds ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   flds ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   flds ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   flds ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   flds ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   flds ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   flds ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   flds ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   flds ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   flds ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   flds ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   flds ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   flds ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   flds ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   flds ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   flds ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   flds ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   flds ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   flds ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   flds ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   flds ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   flds ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   flds ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   flds ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   flds ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   flds ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   flds ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   flds ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   flds ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   flds ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   flds ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   flds ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   flds ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   flds ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   flds ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   flds ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   flds ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   flds ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   flds ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   flds ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   flds ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   flds ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   flds ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   flds ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   flds ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   flds ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   flds ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   flds ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   flds ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   flds ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   flds ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   flds ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   flds ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   flds ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   flds ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   flds ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   flds ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   flds ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   flds ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   flds ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   flds ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   flds ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   flds ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   flds ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   flds ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   flds ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   flds ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   flds ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   flds ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   flds ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   flds ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   flds ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   flds ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   flds ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   flds ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   flds ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   flds ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   flds ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   flds ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   flds ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   flds ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   flds ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   flds ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   flds ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   flds ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   flds ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   flds ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   flds ff6,flags
             **** ERROR   91
0414 8F00  8401     272   flds r4,f0
0418 8F70  8401     273   flds r4,f7
041C FFFF  FFFF     274   flds r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   flds r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   flds r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   flds r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   flds r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   flds r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   flds r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   flds r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   flds r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   flds r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   flds r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   flds r4,other
             **** ERROR   91
044C FFFF  FFFF     286   flds r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   flds r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   flds r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   flds r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   flds r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   flds r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   flds r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   flds r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   flds r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   flds r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   flds r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   flds r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   flds r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   flds r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   flds r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   flds r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   flds r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   flds r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   flds r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   flds r4,un
             **** ERROR   91
049C FFFF  FFFF     306   flds r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   flds r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   flds r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   flds r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   flds r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   flds r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   flds r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   flds r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   flds r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   flds r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   flds r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   flds r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   flds r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   flds r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   flds r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   flds r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   flds r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   flds @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   flds @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   flds @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   flds @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   flds @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   flds @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   flds @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   flds @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   flds @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   flds @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   flds @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   flds @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   flds @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   flds @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   flds @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   flds @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   flds @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   flds @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   flds @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   flds @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   flds @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   flds @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   flds @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   flds @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   flds @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   flds @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   flds @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   flds @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   flds @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   flds @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   flds @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   flds @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   flds @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   flds @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   flds @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   flds @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   flds @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   flds @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   flds @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   flds @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   flds @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   flds @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   flds @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   flds @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   flds @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   flds @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   flds @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   flds @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   flds @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   flds @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   flds @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   flds scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   flds scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   flds scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   flds pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   flds pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   flds pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   flds pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   flds pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   flds pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   flds traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   flds traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   flds traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   flds fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   flds fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   flds fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   flds user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   flds user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   flds user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   flds fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   flds fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   flds fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   flds fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   flds fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   flds fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   flds ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   flds ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   flds ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   flds invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   flds invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   flds invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   flds intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   flds intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   flds intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   flds sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   flds sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   flds sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   flds cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   flds cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   flds cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   flds inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   flds inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   flds inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   flds fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   flds fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   flds fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   flds un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   flds un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   flds un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   flds dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   flds dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   flds dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   flds inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   flds inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   flds inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   flds de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   flds de,r4
             **** ERROR   91
068C FFFF  FFFF     430   flds de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   flds nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   flds nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   flds nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   flds ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   flds ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   flds ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   flds inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   flds inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   flds inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   flds un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   flds un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   flds un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   flds rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   flds rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   flds rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   flds rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   flds rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   flds rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   flds rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   flds rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   flds rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   flds rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   flds rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   flds rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   flds aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   flds aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   flds aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   flds proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   flds proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   flds proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   flds rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   flds rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   flds rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   flds dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   flds dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   flds dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   flds sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   flds sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   flds sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   flds flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   flds flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   flds flags,@r4
             **** ERROR   91
0738 4F0C  8001     473   flds other,f0
073C 8100' 0000' 
0740 FFFF  FFFF     474   flds other,r4
             **** ERROR   91
0744 FFFF  FFFF     475   flds other,@r4
             **** ERROR   91
0748 FFFF  FFFF     476   flds #2,f0
             **** ERROR   91
074C FFFF  FFFF     477   flds #2,r4
             **** ERROR   91
0750 FFFF  FFFF     478   flds #2,@r4
             **** ERROR   91
0754 FFFF  FFFF     479   flds rr4,f0
             **** ERROR   91
0758 FFFF  FFFF     480   flds rr4,r4
             **** ERROR   91
075C FFFF  FFFF     481   flds rr4,@r4
             **** ERROR   91
0760 FFFF  FFFF     482   flds rh4,f0
             **** ERROR   91
0764 FFFF  FFFF     483   flds rh4,r4
             **** ERROR   91
0768 FFFF  FFFF     484   flds rh4,@r4
             **** ERROR   91
076C 4F4C  8001     485   flds other(r4),f0
0770 8100' 0000' 
0774 FFFF  FFFF     486   flds other(r4),r4
             **** ERROR   91
0778 FFFF  FFFF     487   flds other(r4),@r4
             **** ERROR   91
077C FFFF  FFFF     488   flds r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     489   flds r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     490   flds r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     491   flds r4(r5),f0
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     492   flds r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0790 FFFF  FFFF     493   flds r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0794 FFFF  FFFF     494   flds f0,f1,f2
             **** ERROR   91
0798 FFFF  FFFF     495   flds f0,@r4,#2
             **** ERROR   91
079C FFFF  FFFF     496   flds f0,r4,#4
             **** ERROR   91
07A0 FFFF  FFFF     497   flds @r4,f0,#2
             **** ERROR   91
                    498 fwd:
07A4 9E08           499   ret
07A6 01  
07A6                500 END tproc
                    501 END t

 484 errors
Assembly complete
