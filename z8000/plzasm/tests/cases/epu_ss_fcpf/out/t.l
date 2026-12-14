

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
0000 FFFF  FFFF      16   fcpf
             **** ERROR   91
0004 FFFF  FFFF      17   fcpf f0
             **** ERROR   91
0008 FFFF  FFFF      18   fcpf f7
             **** ERROR   91
000C FFFF  FFFF      19   fcpf ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fcpf ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fcpf r4
             **** ERROR   91
0018 FFFF  FFFF      22   fcpf rr4
             **** ERROR   91
001C FFFF  FFFF      23   fcpf rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fcpf rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fcpf @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fcpf @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fcpf #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fcpf #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fcpf #2
             **** ERROR   91
0038 FFFF  FFFF      30   fcpf other
             **** ERROR   91
003C FFFF  FFFF      31   fcpf other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fcpf r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fcpf r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fcpf |other|
             **** ERROR   91
004C FFFF  FFFF      35   fcpf scon
             **** ERROR   91
0050 FFFF  FFFF      36   fcpf pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fcpf pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fcpf traps
             **** ERROR   91
005C FFFF  FFFF      39   fcpf fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fcpf user
             **** ERROR   91
0064 FFFF  FFFF      41   fcpf fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fcpf fop2
             **** ERROR   91
006C FFFF  FFFF      43   fcpf ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fcpf invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fcpf intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fcpf sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fcpf cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fcpf inv
             **** ERROR   91
0084 FFFF  FFFF      49   fcpf fov
             **** ERROR   91
0088 FFFF  FFFF      50   fcpf un
             **** ERROR   91
008C FFFF  FFFF      51   fcpf dz
             **** ERROR   91
0090 FFFF  FFFF      52   fcpf inx
             **** ERROR   91
0094 FFFF  FFFF      53   fcpf de
             **** ERROR   91
0098 FFFF  FFFF      54   fcpf nan
             **** ERROR   91
009C FFFF  FFFF      55   fcpf ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fcpf inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fcpf un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fcpf rn
             **** ERROR   91
00AC FFFF  FFFF      59   fcpf rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fcpf rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fcpf rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fcpf aff
             **** ERROR   91
00BC FFFF  FFFF      63   fcpf proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fcpf rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fcpf dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fcpf sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fcpf flags
             **** ERROR   91
00D0 8E00  4010      68   fcpf f0,f0
00D4 8E00  4710      69   fcpf f0,f7
00D8 FFFF  FFFF      70   fcpf f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fcpf f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      72   fcpf f0,r4
             **** ERROR   91
00E4 FFFF  FFFF      73   fcpf f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fcpf f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fcpf f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fcpf f0,@r4
             **** ERROR   91
00F4 FFFF  FFFF      77   fcpf f0,@rr4
             **** ERROR   91
00F8 FFFF  FFFF      78   fcpf f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fcpf f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fcpf f0,#2
             **** ERROR   91
0104 FFFF  FFFF      81   fcpf f0,other
             **** ERROR   91
0108 FFFF  FFFF      82   fcpf f0,other(r4)
             **** ERROR   91
010C FFFF  FFFF      83   fcpf f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0110 FFFF  FFFF      84   fcpf f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
0114 FFFF  FFFF      85   fcpf f0,|other|
             **** ERROR   91
0118 FFFF  FFFF      86   fcpf f0,scon
             **** ERROR   91
011C FFFF  FFFF      87   fcpf f0,pc1
             **** ERROR   91
0120 FFFF  FFFF      88   fcpf f0,pc2
             **** ERROR   91
0124 FFFF  FFFF      89   fcpf f0,traps
             **** ERROR   91
0128 FFFF  FFFF      90   fcpf f0,fflags
             **** ERROR   91
012C FFFF  FFFF      91   fcpf f0,user
             **** ERROR   91
0130 FFFF  FFFF      92   fcpf f0,fop1
             **** ERROR   91
0134 FFFF  FFFF      93   fcpf f0,fop2
             **** ERROR   91
0138 FFFF  FFFF      94   fcpf f0,ouflg
             **** ERROR   91
013C FFFF  FFFF      95   fcpf f0,invflg
             **** ERROR   91
0140 FFFF  FFFF      96   fcpf f0,intflg
             **** ERROR   91
0144 FFFF  FFFF      97   fcpf f0,sysflg
             **** ERROR   91
0148 FFFF  FFFF      98   fcpf f0,cmpflg
             **** ERROR   91
014C FFFF  FFFF      99   fcpf f0,inv
             **** ERROR   91
0150 FFFF  FFFF     100   fcpf f0,fov
             **** ERROR   91
0154 FFFF  FFFF     101   fcpf f0,un
             **** ERROR   91
0158 FFFF  FFFF     102   fcpf f0,dz
             **** ERROR   91
015C FFFF  FFFF     103   fcpf f0,inx
             **** ERROR   91
0160 FFFF  FFFF     104   fcpf f0,de
             **** ERROR   91
0164 FFFF  FFFF     105   fcpf f0,nan
             **** ERROR   91
0168 FFFF  FFFF     106   fcpf f0,ix
             **** ERROR   91
016C FFFF  FFFF     107   fcpf f0,inv fov
             **** ERROR   91
0170 FFFF  FFFF     108   fcpf f0,un dz inx de nan ix
             **** ERROR   91
0174 FFFF  FFFF     109   fcpf f0,rn
             **** ERROR   91
0178 FFFF  FFFF     110   fcpf f0,rz
             **** ERROR   91
017C FFFF  FFFF     111   fcpf f0,rp
             **** ERROR   91
0180 FFFF  FFFF     112   fcpf f0,rm
             **** ERROR   91
0184 FFFF  FFFF     113   fcpf f0,aff
             **** ERROR   91
0188 FFFF  FFFF     114   fcpf f0,proj
             **** ERROR   91
018C FFFF  FFFF     115   fcpf f0,rn aff
             **** ERROR   91
0190 FFFF  FFFF     116   fcpf f0,dbl
             **** ERROR   91
0194 FFFF  FFFF     117   fcpf f0,sgl
             **** ERROR   91
0198 FFFF  FFFF     118   fcpf f0,flags
             **** ERROR   91
019C 8E70  4010     119   fcpf f7,f0
01A0 8E70  4710     120   fcpf f7,f7
01A4 FFFF  FFFF     121   fcpf f7,ff0
             **** ERROR   91
01A8 FFFF  FFFF     122   fcpf f7,ff6
             **** ERROR   91
01AC FFFF  FFFF     123   fcpf f7,r4
             **** ERROR   91
01B0 FFFF  FFFF     124   fcpf f7,rr4
             **** ERROR   91
01B4 FFFF  FFFF     125   fcpf f7,rh4
             **** ERROR   91
01B8 FFFF  FFFF     126   fcpf f7,rq4
             **** ERROR   91
01BC FFFF  FFFF     127   fcpf f7,@r4
             **** ERROR   91
01C0 FFFF  FFFF     128   fcpf f7,@rr4
             **** ERROR   91
01C4 FFFF  FFFF     129   fcpf f7,#%4120
             **** ERROR   91
01C8 FFFF  FFFF     130   fcpf f7,#%41200000
             **** ERROR   91
01CC FFFF  FFFF     131   fcpf f7,#2
             **** ERROR   91
01D0 FFFF  FFFF     132   fcpf f7,other
             **** ERROR   91
01D4 FFFF  FFFF     133   fcpf f7,other(r4)
             **** ERROR   91
01D8 FFFF  FFFF     134   fcpf f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01DC FFFF  FFFF     135   fcpf f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01E0 FFFF  FFFF     136   fcpf f7,|other|
             **** ERROR   91
01E4 FFFF  FFFF     137   fcpf f7,scon
             **** ERROR   91
01E8 FFFF  FFFF     138   fcpf f7,pc1
             **** ERROR   91
01EC FFFF  FFFF     139   fcpf f7,pc2
             **** ERROR   91
01F0 FFFF  FFFF     140   fcpf f7,traps
             **** ERROR   91
01F4 FFFF  FFFF     141   fcpf f7,fflags
             **** ERROR   91
01F8 FFFF  FFFF     142   fcpf f7,user
             **** ERROR   91
01FC FFFF  FFFF     143   fcpf f7,fop1
             **** ERROR   91
0200 FFFF  FFFF     144   fcpf f7,fop2
             **** ERROR   91
0204 FFFF  FFFF     145   fcpf f7,ouflg
             **** ERROR   91
0208 FFFF  FFFF     146   fcpf f7,invflg
             **** ERROR   91
020C FFFF  FFFF     147   fcpf f7,intflg
             **** ERROR   91
0210 FFFF  FFFF     148   fcpf f7,sysflg
             **** ERROR   91
0214 FFFF  FFFF     149   fcpf f7,cmpflg
             **** ERROR   91
0218 FFFF  FFFF     150   fcpf f7,inv
             **** ERROR   91
021C FFFF  FFFF     151   fcpf f7,fov
             **** ERROR   91
0220 FFFF  FFFF     152   fcpf f7,un
             **** ERROR   91
0224 FFFF  FFFF     153   fcpf f7,dz
             **** ERROR   91
0228 FFFF  FFFF     154   fcpf f7,inx
             **** ERROR   91
022C FFFF  FFFF     155   fcpf f7,de
             **** ERROR   91
0230 FFFF  FFFF     156   fcpf f7,nan
             **** ERROR   91
0234 FFFF  FFFF     157   fcpf f7,ix
             **** ERROR   91
0238 FFFF  FFFF     158   fcpf f7,inv fov
             **** ERROR   91
023C FFFF  FFFF     159   fcpf f7,un dz inx de nan ix
             **** ERROR   91
0240 FFFF  FFFF     160   fcpf f7,rn
             **** ERROR   91
0244 FFFF  FFFF     161   fcpf f7,rz
             **** ERROR   91
0248 FFFF  FFFF     162   fcpf f7,rp
             **** ERROR   91
024C FFFF  FFFF     163   fcpf f7,rm
             **** ERROR   91
0250 FFFF  FFFF     164   fcpf f7,aff
             **** ERROR   91
0254 FFFF  FFFF     165   fcpf f7,proj
             **** ERROR   91
0258 FFFF  FFFF     166   fcpf f7,rn aff
             **** ERROR   91
025C FFFF  FFFF     167   fcpf f7,dbl
             **** ERROR   91
0260 FFFF  FFFF     168   fcpf f7,sgl
             **** ERROR   91
0264 FFFF  FFFF     169   fcpf f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fcpf ff0,f0
             **** ERROR   91
026C FFFF  FFFF     171   fcpf ff0,f7
             **** ERROR   91
0270 FFFF  FFFF     172   fcpf ff0,ff0
             **** ERROR   91
0274 FFFF  FFFF     173   fcpf ff0,ff6
             **** ERROR   91
0278 FFFF  FFFF     174   fcpf ff0,r4
             **** ERROR   91
027C FFFF  FFFF     175   fcpf ff0,rr4
             **** ERROR   91
0280 FFFF  FFFF     176   fcpf ff0,rh4
             **** ERROR   91
0284 FFFF  FFFF     177   fcpf ff0,rq4
             **** ERROR   91
0288 FFFF  FFFF     178   fcpf ff0,@r4
             **** ERROR   91
028C FFFF  FFFF     179   fcpf ff0,@rr4
             **** ERROR   91
0290 FFFF  FFFF     180   fcpf ff0,#%4120
             **** ERROR   91
0294 FFFF  FFFF     181   fcpf ff0,#%41200000
             **** ERROR   91
0298 FFFF  FFFF     182   fcpf ff0,#2
             **** ERROR   91
029C FFFF  FFFF     183   fcpf ff0,other
             **** ERROR   91
02A0 FFFF  FFFF     184   fcpf ff0,other(r4)
             **** ERROR   91
02A4 FFFF  FFFF     185   fcpf ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02A8 FFFF  FFFF     186   fcpf ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02AC FFFF  FFFF     187   fcpf ff0,|other|
             **** ERROR   91
02B0 FFFF  FFFF     188   fcpf ff0,scon
             **** ERROR   91
02B4 FFFF  FFFF     189   fcpf ff0,pc1
             **** ERROR   91
02B8 FFFF  FFFF     190   fcpf ff0,pc2
             **** ERROR   91
02BC FFFF  FFFF     191   fcpf ff0,traps
             **** ERROR   91
02C0 FFFF  FFFF     192   fcpf ff0,fflags
             **** ERROR   91
02C4 FFFF  FFFF     193   fcpf ff0,user
             **** ERROR   91
02C8 FFFF  FFFF     194   fcpf ff0,fop1
             **** ERROR   91
02CC FFFF  FFFF     195   fcpf ff0,fop2
             **** ERROR   91
02D0 FFFF  FFFF     196   fcpf ff0,ouflg
             **** ERROR   91
02D4 FFFF  FFFF     197   fcpf ff0,invflg
             **** ERROR   91
02D8 FFFF  FFFF     198   fcpf ff0,intflg
             **** ERROR   91
02DC FFFF  FFFF     199   fcpf ff0,sysflg
             **** ERROR   91
02E0 FFFF  FFFF     200   fcpf ff0,cmpflg
             **** ERROR   91
02E4 FFFF  FFFF     201   fcpf ff0,inv
             **** ERROR   91
02E8 FFFF  FFFF     202   fcpf ff0,fov
             **** ERROR   91
02EC FFFF  FFFF     203   fcpf ff0,un
             **** ERROR   91
02F0 FFFF  FFFF     204   fcpf ff0,dz
             **** ERROR   91
02F4 FFFF  FFFF     205   fcpf ff0,inx
             **** ERROR   91
02F8 FFFF  FFFF     206   fcpf ff0,de
             **** ERROR   91
02FC FFFF  FFFF     207   fcpf ff0,nan
             **** ERROR   91
0300 FFFF  FFFF     208   fcpf ff0,ix
             **** ERROR   91
0304 FFFF  FFFF     209   fcpf ff0,inv fov
             **** ERROR   91
0308 FFFF  FFFF     210   fcpf ff0,un dz inx de nan ix
             **** ERROR   91
030C FFFF  FFFF     211   fcpf ff0,rn
             **** ERROR   91
0310 FFFF  FFFF     212   fcpf ff0,rz
             **** ERROR   91
0314 FFFF  FFFF     213   fcpf ff0,rp
             **** ERROR   91
0318 FFFF  FFFF     214   fcpf ff0,rm
             **** ERROR   91
031C FFFF  FFFF     215   fcpf ff0,aff
             **** ERROR   91
0320 FFFF  FFFF     216   fcpf ff0,proj
             **** ERROR   91
0324 FFFF  FFFF     217   fcpf ff0,rn aff
             **** ERROR   91
0328 FFFF  FFFF     218   fcpf ff0,dbl
             **** ERROR   91
032C FFFF  FFFF     219   fcpf ff0,sgl
             **** ERROR   91
0330 FFFF  FFFF     220   fcpf ff0,flags
             **** ERROR   91
0334 FFFF  FFFF     221   fcpf ff6,f0
             **** ERROR   91
0338 FFFF  FFFF     222   fcpf ff6,f7
             **** ERROR   91
033C FFFF  FFFF     223   fcpf ff6,ff0
             **** ERROR   91
0340 FFFF  FFFF     224   fcpf ff6,ff6
             **** ERROR   91
0344 FFFF  FFFF     225   fcpf ff6,r4
             **** ERROR   91
0348 FFFF  FFFF     226   fcpf ff6,rr4
             **** ERROR   91
034C FFFF  FFFF     227   fcpf ff6,rh4
             **** ERROR   91
0350 FFFF  FFFF     228   fcpf ff6,rq4
             **** ERROR   91
0354 FFFF  FFFF     229   fcpf ff6,@r4
             **** ERROR   91
0358 FFFF  FFFF     230   fcpf ff6,@rr4
             **** ERROR   91
035C FFFF  FFFF     231   fcpf ff6,#%4120
             **** ERROR   91
0360 FFFF  FFFF     232   fcpf ff6,#%41200000
             **** ERROR   91
0364 FFFF  FFFF     233   fcpf ff6,#2
             **** ERROR   91
0368 FFFF  FFFF     234   fcpf ff6,other
             **** ERROR   91
036C FFFF  FFFF     235   fcpf ff6,other(r4)
             **** ERROR   91
0370 FFFF  FFFF     236   fcpf ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0374 FFFF  FFFF     237   fcpf ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
0378 FFFF  FFFF     238   fcpf ff6,|other|
             **** ERROR   91
037C FFFF  FFFF     239   fcpf ff6,scon
             **** ERROR   91
0380 FFFF  FFFF     240   fcpf ff6,pc1
             **** ERROR   91
0384 FFFF  FFFF     241   fcpf ff6,pc2
             **** ERROR   91
0388 FFFF  FFFF     242   fcpf ff6,traps
             **** ERROR   91
038C FFFF  FFFF     243   fcpf ff6,fflags
             **** ERROR   91
0390 FFFF  FFFF     244   fcpf ff6,user
             **** ERROR   91
0394 FFFF  FFFF     245   fcpf ff6,fop1
             **** ERROR   91
0398 FFFF  FFFF     246   fcpf ff6,fop2
             **** ERROR   91
039C FFFF  FFFF     247   fcpf ff6,ouflg
             **** ERROR   91
03A0 FFFF  FFFF     248   fcpf ff6,invflg
             **** ERROR   91
03A4 FFFF  FFFF     249   fcpf ff6,intflg
             **** ERROR   91
03A8 FFFF  FFFF     250   fcpf ff6,sysflg
             **** ERROR   91
03AC FFFF  FFFF     251   fcpf ff6,cmpflg
             **** ERROR   91
03B0 FFFF  FFFF     252   fcpf ff6,inv
             **** ERROR   91
03B4 FFFF  FFFF     253   fcpf ff6,fov
             **** ERROR   91
03B8 FFFF  FFFF     254   fcpf ff6,un
             **** ERROR   91
03BC FFFF  FFFF     255   fcpf ff6,dz
             **** ERROR   91
03C0 FFFF  FFFF     256   fcpf ff6,inx
             **** ERROR   91
03C4 FFFF  FFFF     257   fcpf ff6,de
             **** ERROR   91
03C8 FFFF  FFFF     258   fcpf ff6,nan
             **** ERROR   91
03CC FFFF  FFFF     259   fcpf ff6,ix
             **** ERROR   91
03D0 FFFF  FFFF     260   fcpf ff6,inv fov
             **** ERROR   91
03D4 FFFF  FFFF     261   fcpf ff6,un dz inx de nan ix
             **** ERROR   91
03D8 FFFF  FFFF     262   fcpf ff6,rn
             **** ERROR   91
03DC FFFF  FFFF     263   fcpf ff6,rz
             **** ERROR   91
03E0 FFFF  FFFF     264   fcpf ff6,rp
             **** ERROR   91
03E4 FFFF  FFFF     265   fcpf ff6,rm
             **** ERROR   91
03E8 FFFF  FFFF     266   fcpf ff6,aff
             **** ERROR   91
03EC FFFF  FFFF     267   fcpf ff6,proj
             **** ERROR   91
03F0 FFFF  FFFF     268   fcpf ff6,rn aff
             **** ERROR   91
03F4 FFFF  FFFF     269   fcpf ff6,dbl
             **** ERROR   91
03F8 FFFF  FFFF     270   fcpf ff6,sgl
             **** ERROR   91
03FC FFFF  FFFF     271   fcpf ff6,flags
             **** ERROR   91
0400 FFFF  FFFF     272   fcpf r4,f0
             **** ERROR   91
0404 FFFF  FFFF     273   fcpf r4,f7
             **** ERROR   91
0408 FFFF  FFFF     274   fcpf r4,ff0
             **** ERROR   91
040C FFFF  FFFF     275   fcpf r4,ff6
             **** ERROR   91
0410 FFFF  FFFF     276   fcpf r4,r4
             **** ERROR   91
0414 FFFF  FFFF     277   fcpf r4,rr4
             **** ERROR   91
0418 FFFF  FFFF     278   fcpf r4,rh4
             **** ERROR   91
041C FFFF  FFFF     279   fcpf r4,rq4
             **** ERROR   91
0420 FFFF  FFFF     280   fcpf r4,@r4
             **** ERROR   91
0424 FFFF  FFFF     281   fcpf r4,@rr4
             **** ERROR   91
0428 FFFF  FFFF     282   fcpf r4,#%4120
             **** ERROR   91
042C FFFF  FFFF     283   fcpf r4,#%41200000
             **** ERROR   91
0430 FFFF  FFFF     284   fcpf r4,#2
             **** ERROR   91
0434 FFFF  FFFF     285   fcpf r4,other
             **** ERROR   91
0438 FFFF  FFFF     286   fcpf r4,other(r4)
             **** ERROR   91
043C FFFF  FFFF     287   fcpf r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0440 FFFF  FFFF     288   fcpf r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0444 FFFF  FFFF     289   fcpf r4,|other|
             **** ERROR   91
0448 FFFF  FFFF     290   fcpf r4,scon
             **** ERROR   91
044C FFFF  FFFF     291   fcpf r4,pc1
             **** ERROR   91
0450 FFFF  FFFF     292   fcpf r4,pc2
             **** ERROR   91
0454 FFFF  FFFF     293   fcpf r4,traps
             **** ERROR   91
0458 FFFF  FFFF     294   fcpf r4,fflags
             **** ERROR   91
045C FFFF  FFFF     295   fcpf r4,user
             **** ERROR   91
0460 FFFF  FFFF     296   fcpf r4,fop1
             **** ERROR   91
0464 FFFF  FFFF     297   fcpf r4,fop2
             **** ERROR   91
0468 FFFF  FFFF     298   fcpf r4,ouflg
             **** ERROR   91
046C FFFF  FFFF     299   fcpf r4,invflg
             **** ERROR   91
0470 FFFF  FFFF     300   fcpf r4,intflg
             **** ERROR   91
0474 FFFF  FFFF     301   fcpf r4,sysflg
             **** ERROR   91
0478 FFFF  FFFF     302   fcpf r4,cmpflg
             **** ERROR   91
047C FFFF  FFFF     303   fcpf r4,inv
             **** ERROR   91
0480 FFFF  FFFF     304   fcpf r4,fov
             **** ERROR   91
0484 FFFF  FFFF     305   fcpf r4,un
             **** ERROR   91
0488 FFFF  FFFF     306   fcpf r4,dz
             **** ERROR   91
048C FFFF  FFFF     307   fcpf r4,inx
             **** ERROR   91
0490 FFFF  FFFF     308   fcpf r4,de
             **** ERROR   91
0494 FFFF  FFFF     309   fcpf r4,nan
             **** ERROR   91
0498 FFFF  FFFF     310   fcpf r4,ix
             **** ERROR   91
049C FFFF  FFFF     311   fcpf r4,inv fov
             **** ERROR   91
04A0 FFFF  FFFF     312   fcpf r4,un dz inx de nan ix
             **** ERROR   91
04A4 FFFF  FFFF     313   fcpf r4,rn
             **** ERROR   91
04A8 FFFF  FFFF     314   fcpf r4,rz
             **** ERROR   91
04AC FFFF  FFFF     315   fcpf r4,rp
             **** ERROR   91
04B0 FFFF  FFFF     316   fcpf r4,rm
             **** ERROR   91
04B4 FFFF  FFFF     317   fcpf r4,aff
             **** ERROR   91
04B8 FFFF  FFFF     318   fcpf r4,proj
             **** ERROR   91
04BC FFFF  FFFF     319   fcpf r4,rn aff
             **** ERROR   91
04C0 FFFF  FFFF     320   fcpf r4,dbl
             **** ERROR   91
04C4 FFFF  FFFF     321   fcpf r4,sgl
             **** ERROR   91
04C8 FFFF  FFFF     322   fcpf r4,flags
             **** ERROR   91
04CC FFFF  FFFF     323   fcpf @r4,f0
             **** ERROR   91
04D0 FFFF  FFFF     324   fcpf @r4,f7
             **** ERROR   91
04D4 FFFF  FFFF     325   fcpf @r4,ff0
             **** ERROR   91
04D8 FFFF  FFFF     326   fcpf @r4,ff6
             **** ERROR   91
04DC FFFF  FFFF     327   fcpf @r4,r4
             **** ERROR   91
04E0 FFFF  FFFF     328   fcpf @r4,rr4
             **** ERROR   91
04E4 FFFF  FFFF     329   fcpf @r4,rh4
             **** ERROR   91
04E8 FFFF  FFFF     330   fcpf @r4,rq4
             **** ERROR   91
04EC FFFF  FFFF     331   fcpf @r4,@r4
             **** ERROR   91
04F0 FFFF  FFFF     332   fcpf @r4,@rr4
             **** ERROR   91
04F4 FFFF  FFFF     333   fcpf @r4,#%4120
             **** ERROR   91
04F8 FFFF  FFFF     334   fcpf @r4,#%41200000
             **** ERROR   91
04FC FFFF  FFFF     335   fcpf @r4,#2
             **** ERROR   91
0500 FFFF  FFFF     336   fcpf @r4,other
             **** ERROR   91
0504 FFFF  FFFF     337   fcpf @r4,other(r4)
             **** ERROR   91
0508 FFFF  FFFF     338   fcpf @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
050C FFFF  FFFF     339   fcpf @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0510 FFFF  FFFF     340   fcpf @r4,|other|
             **** ERROR   91
0514 FFFF  FFFF     341   fcpf @r4,scon
             **** ERROR   91
0518 FFFF  FFFF     342   fcpf @r4,pc1
             **** ERROR   91
051C FFFF  FFFF     343   fcpf @r4,pc2
             **** ERROR   91
0520 FFFF  FFFF     344   fcpf @r4,traps
             **** ERROR   91
0524 FFFF  FFFF     345   fcpf @r4,fflags
             **** ERROR   91
0528 FFFF  FFFF     346   fcpf @r4,user
             **** ERROR   91
052C FFFF  FFFF     347   fcpf @r4,fop1
             **** ERROR   91
0530 FFFF  FFFF     348   fcpf @r4,fop2
             **** ERROR   91
0534 FFFF  FFFF     349   fcpf @r4,ouflg
             **** ERROR   91
0538 FFFF  FFFF     350   fcpf @r4,invflg
             **** ERROR   91
053C FFFF  FFFF     351   fcpf @r4,intflg
             **** ERROR   91
0540 FFFF  FFFF     352   fcpf @r4,sysflg
             **** ERROR   91
0544 FFFF  FFFF     353   fcpf @r4,cmpflg
             **** ERROR   91
0548 FFFF  FFFF     354   fcpf @r4,inv
             **** ERROR   91
054C FFFF  FFFF     355   fcpf @r4,fov
             **** ERROR   91
0550 FFFF  FFFF     356   fcpf @r4,un
             **** ERROR   91
0554 FFFF  FFFF     357   fcpf @r4,dz
             **** ERROR   91
0558 FFFF  FFFF     358   fcpf @r4,inx
             **** ERROR   91
055C FFFF  FFFF     359   fcpf @r4,de
             **** ERROR   91
0560 FFFF  FFFF     360   fcpf @r4,nan
             **** ERROR   91
0564 FFFF  FFFF     361   fcpf @r4,ix
             **** ERROR   91
0568 FFFF  FFFF     362   fcpf @r4,inv fov
             **** ERROR   91
056C FFFF  FFFF     363   fcpf @r4,un dz inx de nan ix
             **** ERROR   91
0570 FFFF  FFFF     364   fcpf @r4,rn
             **** ERROR   91
0574 FFFF  FFFF     365   fcpf @r4,rz
             **** ERROR   91
0578 FFFF  FFFF     366   fcpf @r4,rp
             **** ERROR   91
057C FFFF  FFFF     367   fcpf @r4,rm
             **** ERROR   91
0580 FFFF  FFFF     368   fcpf @r4,aff
             **** ERROR   91
0584 FFFF  FFFF     369   fcpf @r4,proj
             **** ERROR   91
0588 FFFF  FFFF     370   fcpf @r4,rn aff
             **** ERROR   91
058C FFFF  FFFF     371   fcpf @r4,dbl
             **** ERROR   91
0590 FFFF  FFFF     372   fcpf @r4,sgl
             **** ERROR   91
0594 FFFF  FFFF     373   fcpf @r4,flags
             **** ERROR   91
0598 FFFF  FFFF     374   fcpf scon,f0
             **** ERROR   91
059C FFFF  FFFF     375   fcpf scon,r4
             **** ERROR   91
05A0 FFFF  FFFF     376   fcpf scon,@r4
             **** ERROR   91
05A4 FFFF  FFFF     377   fcpf pc1,f0
             **** ERROR   91
05A8 FFFF  FFFF     378   fcpf pc1,r4
             **** ERROR   91
05AC FFFF  FFFF     379   fcpf pc1,@r4
             **** ERROR   91
05B0 FFFF  FFFF     380   fcpf pc2,f0
             **** ERROR   91
05B4 FFFF  FFFF     381   fcpf pc2,r4
             **** ERROR   91
05B8 FFFF  FFFF     382   fcpf pc2,@r4
             **** ERROR   91
05BC FFFF  FFFF     383   fcpf traps,f0
             **** ERROR   91
05C0 FFFF  FFFF     384   fcpf traps,r4
             **** ERROR   91
05C4 FFFF  FFFF     385   fcpf traps,@r4
             **** ERROR   91
05C8 FFFF  FFFF     386   fcpf fflags,f0
             **** ERROR   91
05CC FFFF  FFFF     387   fcpf fflags,r4
             **** ERROR   91
05D0 FFFF  FFFF     388   fcpf fflags,@r4
             **** ERROR   91
05D4 FFFF  FFFF     389   fcpf user,f0
             **** ERROR   91
05D8 FFFF  FFFF     390   fcpf user,r4
             **** ERROR   91
05DC FFFF  FFFF     391   fcpf user,@r4
             **** ERROR   91
05E0 FFFF  FFFF     392   fcpf fop1,f0
             **** ERROR   91
05E4 FFFF  FFFF     393   fcpf fop1,r4
             **** ERROR   91
05E8 FFFF  FFFF     394   fcpf fop1,@r4
             **** ERROR   91
05EC FFFF  FFFF     395   fcpf fop2,f0
             **** ERROR   91
05F0 FFFF  FFFF     396   fcpf fop2,r4
             **** ERROR   91
05F4 FFFF  FFFF     397   fcpf fop2,@r4
             **** ERROR   91
05F8 FFFF  FFFF     398   fcpf ouflg,f0
             **** ERROR   91
05FC FFFF  FFFF     399   fcpf ouflg,r4
             **** ERROR   91
0600 FFFF  FFFF     400   fcpf ouflg,@r4
             **** ERROR   91
0604 FFFF  FFFF     401   fcpf invflg,f0
             **** ERROR   91
0608 FFFF  FFFF     402   fcpf invflg,r4
             **** ERROR   91
060C FFFF  FFFF     403   fcpf invflg,@r4
             **** ERROR   91
0610 FFFF  FFFF     404   fcpf intflg,f0
             **** ERROR   91
0614 FFFF  FFFF     405   fcpf intflg,r4
             **** ERROR   91
0618 FFFF  FFFF     406   fcpf intflg,@r4
             **** ERROR   91
061C FFFF  FFFF     407   fcpf sysflg,f0
             **** ERROR   91
0620 FFFF  FFFF     408   fcpf sysflg,r4
             **** ERROR   91
0624 FFFF  FFFF     409   fcpf sysflg,@r4
             **** ERROR   91
0628 FFFF  FFFF     410   fcpf cmpflg,f0
             **** ERROR   91
062C FFFF  FFFF     411   fcpf cmpflg,r4
             **** ERROR   91
0630 FFFF  FFFF     412   fcpf cmpflg,@r4
             **** ERROR   91
0634 FFFF  FFFF     413   fcpf inv,f0
             **** ERROR   91
0638 FFFF  FFFF     414   fcpf inv,r4
             **** ERROR   91
063C FFFF  FFFF     415   fcpf inv,@r4
             **** ERROR   91
0640 FFFF  FFFF     416   fcpf fov,f0
             **** ERROR   91
0644 FFFF  FFFF     417   fcpf fov,r4
             **** ERROR   91
0648 FFFF  FFFF     418   fcpf fov,@r4
             **** ERROR   91
064C FFFF  FFFF     419   fcpf un,f0
             **** ERROR   91
0650 FFFF  FFFF     420   fcpf un,r4
             **** ERROR   91
0654 FFFF  FFFF     421   fcpf un,@r4
             **** ERROR   91
0658 FFFF  FFFF     422   fcpf dz,f0
             **** ERROR   91
065C FFFF  FFFF     423   fcpf dz,r4
             **** ERROR   91
0660 FFFF  FFFF     424   fcpf dz,@r4
             **** ERROR   91
0664 FFFF  FFFF     425   fcpf inx,f0
             **** ERROR   91
0668 FFFF  FFFF     426   fcpf inx,r4
             **** ERROR   91
066C FFFF  FFFF     427   fcpf inx,@r4
             **** ERROR   91
0670 FFFF  FFFF     428   fcpf de,f0
             **** ERROR   91
0674 FFFF  FFFF     429   fcpf de,r4
             **** ERROR   91
0678 FFFF  FFFF     430   fcpf de,@r4
             **** ERROR   91
067C FFFF  FFFF     431   fcpf nan,f0
             **** ERROR   91
0680 FFFF  FFFF     432   fcpf nan,r4
             **** ERROR   91
0684 FFFF  FFFF     433   fcpf nan,@r4
             **** ERROR   91
0688 FFFF  FFFF     434   fcpf ix,f0
             **** ERROR   91
068C FFFF  FFFF     435   fcpf ix,r4
             **** ERROR   91
0690 FFFF  FFFF     436   fcpf ix,@r4
             **** ERROR   91
0694 FFFF  FFFF     437   fcpf inv fov,f0
             **** ERROR   91
0698 FFFF  FFFF     438   fcpf inv fov,r4
             **** ERROR   91
069C FFFF  FFFF     439   fcpf inv fov,@r4
             **** ERROR   91
06A0 FFFF  FFFF     440   fcpf un dz inx de nan ix,f0
             **** ERROR   91
06A4 FFFF  FFFF     441   fcpf un dz inx de nan ix,r4
             **** ERROR   91
06A8 FFFF  FFFF     442   fcpf un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fcpf rn,f0
             **** ERROR   91
06B0 FFFF  FFFF     444   fcpf rn,r4
             **** ERROR   91
06B4 FFFF  FFFF     445   fcpf rn,@r4
             **** ERROR   91
06B8 FFFF  FFFF     446   fcpf rz,f0
             **** ERROR   91
06BC FFFF  FFFF     447   fcpf rz,r4
             **** ERROR   91
06C0 FFFF  FFFF     448   fcpf rz,@r4
             **** ERROR   91
06C4 FFFF  FFFF     449   fcpf rp,f0
             **** ERROR   91
06C8 FFFF  FFFF     450   fcpf rp,r4
             **** ERROR   91
06CC FFFF  FFFF     451   fcpf rp,@r4
             **** ERROR   91
06D0 FFFF  FFFF     452   fcpf rm,f0
             **** ERROR   91
06D4 FFFF  FFFF     453   fcpf rm,r4
             **** ERROR   91
06D8 FFFF  FFFF     454   fcpf rm,@r4
             **** ERROR   91
06DC FFFF  FFFF     455   fcpf aff,f0
             **** ERROR   91
06E0 FFFF  FFFF     456   fcpf aff,r4
             **** ERROR   91
06E4 FFFF  FFFF     457   fcpf aff,@r4
             **** ERROR   91
06E8 FFFF  FFFF     458   fcpf proj,f0
             **** ERROR   91
06EC FFFF  FFFF     459   fcpf proj,r4
             **** ERROR   91
06F0 FFFF  FFFF     460   fcpf proj,@r4
             **** ERROR   91
06F4 FFFF  FFFF     461   fcpf rn aff,f0
             **** ERROR   91
06F8 FFFF  FFFF     462   fcpf rn aff,r4
             **** ERROR   91
06FC FFFF  FFFF     463   fcpf rn aff,@r4
             **** ERROR   91
0700 FFFF  FFFF     464   fcpf dbl,f0
             **** ERROR   91
0704 FFFF  FFFF     465   fcpf dbl,r4
             **** ERROR   91
0708 FFFF  FFFF     466   fcpf dbl,@r4
             **** ERROR   91
070C FFFF  FFFF     467   fcpf sgl,f0
             **** ERROR   91
0710 FFFF  FFFF     468   fcpf sgl,r4
             **** ERROR   91
0714 FFFF  FFFF     469   fcpf sgl,@r4
             **** ERROR   91
0718 FFFF  FFFF     470   fcpf flags,f0
             **** ERROR   91
071C FFFF  FFFF     471   fcpf flags,r4
             **** ERROR   91
0720 FFFF  FFFF     472   fcpf flags,@r4
             **** ERROR   91
0724 FFFF  FFFF     473   fcpf other,f0
             **** ERROR   91
0728 FFFF  FFFF     474   fcpf other,r4
             **** ERROR   91
072C FFFF  FFFF     475   fcpf other,@r4
             **** ERROR   91
0730 FFFF  FFFF     476   fcpf #2,f0
             **** ERROR   91
0734 FFFF  FFFF     477   fcpf #2,r4
             **** ERROR   91
0738 FFFF  FFFF     478   fcpf #2,@r4
             **** ERROR   91
073C FFFF  FFFF     479   fcpf rr4,f0
             **** ERROR   91
0740 FFFF  FFFF     480   fcpf rr4,r4
             **** ERROR   91
0744 FFFF  FFFF     481   fcpf rr4,@r4
             **** ERROR   91
0748 FFFF  FFFF     482   fcpf rh4,f0
             **** ERROR   91
074C FFFF  FFFF     483   fcpf rh4,r4
             **** ERROR   91
0750 FFFF  FFFF     484   fcpf rh4,@r4
             **** ERROR   91
0754 FFFF  FFFF     485   fcpf other(r4),f0
             **** ERROR   91
0758 FFFF  FFFF     486   fcpf other(r4),r4
             **** ERROR   91
075C FFFF  FFFF     487   fcpf other(r4),@r4
             **** ERROR   91
0760 FFFF  FFFF     488   fcpf r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0764 FFFF  FFFF     489   fcpf r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0768 FFFF  FFFF     490   fcpf r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
076C FFFF  FFFF     491   fcpf r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0770 FFFF  FFFF     492   fcpf r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0774 FFFF  FFFF     493   fcpf r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0778 8E00  4110     494   fcpf f0,f1,f2
             **** ERROR   91
077C FFFF  FFFF     495   fcpf f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fcpf f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fcpf @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 501 errors
Assembly complete
