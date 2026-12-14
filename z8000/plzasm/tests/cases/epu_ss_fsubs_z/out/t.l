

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
0000 FFFF  FFFF      16   fsubs
             **** ERROR   91
0004 FFFF  FFFF      17   fsubs f0
             **** ERROR   91
0008 FFFF  FFFF      18   fsubs f7
             **** ERROR   91
000C FFFF  FFFF      19   fsubs ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fsubs ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fsubs r4
             **** ERROR   91
0018 FFFF  FFFF      22   fsubs rr4
             **** ERROR   91
001C FFFF  FFFF      23   fsubs rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fsubs rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fsubs @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fsubs @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fsubs #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fsubs #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fsubs #2
             **** ERROR   91
0038 FFFF  FFFF      30   fsubs other
             **** ERROR   91
003C FFFF  FFFF      31   fsubs other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fsubs r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fsubs r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fsubs |other|
             **** ERROR   91
004C FFFF  FFFF      35   fsubs scon
             **** ERROR   91
0050 FFFF  FFFF      36   fsubs pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fsubs pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fsubs traps
             **** ERROR   91
005C FFFF  FFFF      39   fsubs fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fsubs user
             **** ERROR   91
0064 FFFF  FFFF      41   fsubs fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fsubs fop2
             **** ERROR   91
006C FFFF  FFFF      43   fsubs ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fsubs invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fsubs intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fsubs sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fsubs cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fsubs inv
             **** ERROR   91
0084 FFFF  FFFF      49   fsubs fov
             **** ERROR   91
0088 FFFF  FFFF      50   fsubs un
             **** ERROR   91
008C FFFF  FFFF      51   fsubs dz
             **** ERROR   91
0090 FFFF  FFFF      52   fsubs inx
             **** ERROR   91
0094 FFFF  FFFF      53   fsubs de
             **** ERROR   91
0098 FFFF  FFFF      54   fsubs nan
             **** ERROR   91
009C FFFF  FFFF      55   fsubs ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fsubs inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fsubs un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fsubs rn
             **** ERROR   91
00AC FFFF  FFFF      59   fsubs rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fsubs rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fsubs rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fsubs aff
             **** ERROR   91
00BC FFFF  FFFF      63   fsubs proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fsubs rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fsubs dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fsubs sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fsubs flags
             **** ERROR   91
00D0 8E04  4090      68   fsubs f0,f0
00D4 8E04  4790      69   fsubs f0,f7
00D8 FFFF  FFFF      70   fsubs f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fsubs f0,ff6
             **** ERROR   91
00E0 8F08  4491      72   fsubs f0,r4
00E4 FFFF  FFFF      73   fsubs f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fsubs f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fsubs f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fsubs f0,@r4
             **** ERROR   91
00F4 0F44  4091      77   fsubs f0,@rr4
00F8 FFFF  FFFF      78   fsubs f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fsubs f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fsubs f0,#2
             **** ERROR   91
0104 4F04  4091      81   fsubs f0,other
0108 8100' 0000' 
010C 4F44  4091      82   fsubs f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fsubs f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fsubs f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  4091      85   fsubs f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fsubs f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fsubs f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fsubs f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fsubs f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fsubs f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fsubs f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fsubs f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fsubs f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fsubs f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fsubs f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fsubs f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fsubs f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fsubs f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fsubs f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fsubs f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fsubs f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fsubs f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fsubs f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fsubs f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fsubs f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fsubs f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fsubs f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fsubs f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fsubs f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fsubs f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fsubs f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fsubs f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fsubs f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fsubs f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fsubs f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fsubs f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fsubs f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fsubs f0,flags
             **** ERROR   91
01A6 8E74  4090     119   fsubs f7,f0
01AA 8E74  4790     120   fsubs f7,f7
01AE FFFF  FFFF     121   fsubs f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fsubs f7,ff6
             **** ERROR   91
01B6 8F78  4491     123   fsubs f7,r4
01BA FFFF  FFFF     124   fsubs f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fsubs f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fsubs f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fsubs f7,@r4
             **** ERROR   91
01CA 0F44  4791     128   fsubs f7,@rr4
01CE FFFF  FFFF     129   fsubs f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fsubs f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fsubs f7,#2
             **** ERROR   91
01DA 4F04  4791     132   fsubs f7,other
01DE 8100' 0000' 
01E2 4F44  4791     133   fsubs f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fsubs f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fsubs f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  4791     136   fsubs f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fsubs f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fsubs f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fsubs f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fsubs f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fsubs f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fsubs f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fsubs f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fsubs f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fsubs f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fsubs f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fsubs f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fsubs f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fsubs f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fsubs f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fsubs f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fsubs f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fsubs f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fsubs f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fsubs f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fsubs f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fsubs f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fsubs f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fsubs f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fsubs f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fsubs f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fsubs f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fsubs f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fsubs f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fsubs f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fsubs f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fsubs f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fsubs f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fsubs f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fsubs ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fsubs ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fsubs ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fsubs ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fsubs ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fsubs ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fsubs ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fsubs ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fsubs ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fsubs ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fsubs ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fsubs ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fsubs ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fsubs ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fsubs ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fsubs ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fsubs ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fsubs ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fsubs ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fsubs ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fsubs ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fsubs ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fsubs ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fsubs ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fsubs ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fsubs ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fsubs ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fsubs ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fsubs ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fsubs ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fsubs ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fsubs ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fsubs ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fsubs ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fsubs ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fsubs ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fsubs ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fsubs ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fsubs ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fsubs ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fsubs ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fsubs ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fsubs ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fsubs ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fsubs ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fsubs ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fsubs ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fsubs ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fsubs ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fsubs ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fsubs ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fsubs ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fsubs ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fsubs ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fsubs ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fsubs ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fsubs ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fsubs ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fsubs ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fsubs ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fsubs ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fsubs ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fsubs ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fsubs ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fsubs ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fsubs ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fsubs ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fsubs ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fsubs ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fsubs ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fsubs ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fsubs ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fsubs ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fsubs ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fsubs ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fsubs ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fsubs ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fsubs ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fsubs ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fsubs ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fsubs ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fsubs ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fsubs ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fsubs ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fsubs ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fsubs ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fsubs ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fsubs ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fsubs ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fsubs ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fsubs ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fsubs ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fsubs ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fsubs ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fsubs ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fsubs ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fsubs ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fsubs ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fsubs ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fsubs ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fsubs ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fsubs ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fsubs r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fsubs r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fsubs r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fsubs r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fsubs r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fsubs r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fsubs r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fsubs r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fsubs r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fsubs r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fsubs r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fsubs r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fsubs r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fsubs r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fsubs r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fsubs r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fsubs r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fsubs r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fsubs r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fsubs r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fsubs r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fsubs r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fsubs r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fsubs r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fsubs r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fsubs r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fsubs r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fsubs r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fsubs r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fsubs r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fsubs r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fsubs r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fsubs r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fsubs r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fsubs r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fsubs r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fsubs r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fsubs r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fsubs r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fsubs r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fsubs r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fsubs r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fsubs r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fsubs r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fsubs r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fsubs r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fsubs r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fsubs r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fsubs r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fsubs r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fsubs r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fsubs @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fsubs @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fsubs @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fsubs @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fsubs @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fsubs @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fsubs @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fsubs @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fsubs @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fsubs @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fsubs @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fsubs @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fsubs @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fsubs @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fsubs @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fsubs @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fsubs @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fsubs @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fsubs @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fsubs @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fsubs @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fsubs @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fsubs @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fsubs @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fsubs @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fsubs @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fsubs @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fsubs @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fsubs @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fsubs @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fsubs @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fsubs @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fsubs @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fsubs @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fsubs @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fsubs @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fsubs @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fsubs @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fsubs @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fsubs @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fsubs @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fsubs @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fsubs @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fsubs @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fsubs @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fsubs @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fsubs @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fsubs @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fsubs @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fsubs @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fsubs @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fsubs scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fsubs scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fsubs scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fsubs pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fsubs pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fsubs pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fsubs pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fsubs pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fsubs pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fsubs traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fsubs traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fsubs traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fsubs fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fsubs fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fsubs fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fsubs user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fsubs user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fsubs user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fsubs fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fsubs fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fsubs fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fsubs fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fsubs fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fsubs fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fsubs ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fsubs ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fsubs ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fsubs invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fsubs invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fsubs invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fsubs intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fsubs intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fsubs intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fsubs sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fsubs sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fsubs sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fsubs cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fsubs cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fsubs cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fsubs inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fsubs inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fsubs inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fsubs fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fsubs fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fsubs fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fsubs un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fsubs un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fsubs un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fsubs dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fsubs dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fsubs dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fsubs inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fsubs inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fsubs inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fsubs de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fsubs de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fsubs de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fsubs nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fsubs nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fsubs nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fsubs ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fsubs ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fsubs ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fsubs inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fsubs inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fsubs inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fsubs un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fsubs un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fsubs un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fsubs rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fsubs rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fsubs rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fsubs rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fsubs rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fsubs rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fsubs rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fsubs rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fsubs rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fsubs rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fsubs rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fsubs rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fsubs aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fsubs aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fsubs aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fsubs proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fsubs proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fsubs proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fsubs rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fsubs rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fsubs rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fsubs dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fsubs dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fsubs dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fsubs sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fsubs sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fsubs sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fsubs flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fsubs flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fsubs flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fsubs other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fsubs other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fsubs other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fsubs #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fsubs #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fsubs #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fsubs rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fsubs rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fsubs rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fsubs rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fsubs rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fsubs rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fsubs other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fsubs other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fsubs other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fsubs r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fsubs r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fsubs r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fsubs r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fsubs r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fsubs r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fsubs f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fsubs f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fsubs f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fsubs @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 01  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
