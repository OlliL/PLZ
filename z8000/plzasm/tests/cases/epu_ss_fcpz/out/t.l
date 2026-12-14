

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
0000 FFFF  FFFF      16   fcpz
             **** ERROR   91
0004 8E00  0010      17   fcpz f0
0008 8E70  0010      18   fcpz f7
000C FFFF  FFFF      19   fcpz ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fcpz ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fcpz r4
             **** ERROR   91
0018 FFFF  FFFF      22   fcpz rr4
             **** ERROR   91
001C FFFF  FFFF      23   fcpz rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fcpz rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fcpz @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fcpz @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fcpz #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fcpz #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fcpz #2
             **** ERROR   91
0038 FFFF  FFFF      30   fcpz other
             **** ERROR   91
003C FFFF  FFFF      31   fcpz other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fcpz r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fcpz r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fcpz |other|
             **** ERROR   91
004C FFFF  FFFF      35   fcpz scon
             **** ERROR   91
0050 FFFF  FFFF      36   fcpz pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fcpz pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fcpz traps
             **** ERROR   91
005C FFFF  FFFF      39   fcpz fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fcpz user
             **** ERROR   91
0064 FFFF  FFFF      41   fcpz fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fcpz fop2
             **** ERROR   91
006C FFFF  FFFF      43   fcpz ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fcpz invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fcpz intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fcpz sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fcpz cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fcpz inv
             **** ERROR   91
0084 FFFF  FFFF      49   fcpz fov
             **** ERROR   91
0088 FFFF  FFFF      50   fcpz un
             **** ERROR   91
008C FFFF  FFFF      51   fcpz dz
             **** ERROR   91
0090 FFFF  FFFF      52   fcpz inx
             **** ERROR   91
0094 FFFF  FFFF      53   fcpz de
             **** ERROR   91
0098 FFFF  FFFF      54   fcpz nan
             **** ERROR   91
009C FFFF  FFFF      55   fcpz ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fcpz inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fcpz un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fcpz rn
             **** ERROR   91
00AC FFFF  FFFF      59   fcpz rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fcpz rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fcpz rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fcpz aff
             **** ERROR   91
00BC FFFF  FFFF      63   fcpz proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fcpz rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fcpz dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fcpz sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fcpz flags
             **** ERROR   91
00D0 8E00  0010      68   fcpz f0,f0
             **** ERROR   91
00D4 8E00  0010      69   fcpz f0,f7
             **** ERROR   91
00D8 8E00  0010      70   fcpz f0,ff0
             **** ERROR   91
00DC 8E00  0010      71   fcpz f0,ff6
             **** ERROR   91
00E0 8E00  0010      72   fcpz f0,r4
             **** ERROR   91
00E4 8E00  0010      73   fcpz f0,rr4
             **** ERROR   91
00E8 8E00  0010      74   fcpz f0,rh4
             **** ERROR   91
00EC 8E00  0010      75   fcpz f0,rq4
             **** ERROR   91
00F0 8E00  0010      76   fcpz f0,@r4
             **** ERROR   91
00F4 8E00  0010      77   fcpz f0,@rr4
             **** ERROR   91
00F8 8E00  0010      78   fcpz f0,#%4120
             **** ERROR   91
00FC 8E00  0010      79   fcpz f0,#%41200000
             **** ERROR   91
0100 8E00  0010      80   fcpz f0,#2
             **** ERROR   91
0104 8E00  0010      81   fcpz f0,other
             **** ERROR   91
0108 8E00  0010      82   fcpz f0,other(r4)
             **** ERROR   91
010C 8E00  0010      83   fcpz f0,r4(#2)
             **** ERROR   91
0110 8E00  0010      84   fcpz f0,r4(r5)
             **** ERROR   91
0114 8E00  0010      85   fcpz f0,|other|
             **** ERROR   91
0118 8E00  0010      86   fcpz f0,scon
             **** ERROR   91
011C 8E00  0010      87   fcpz f0,pc1
             **** ERROR   91
0120 8E00  0010      88   fcpz f0,pc2
             **** ERROR   91
0124 8E00  0010      89   fcpz f0,traps
             **** ERROR   91
0128 8E00  0010      90   fcpz f0,fflags
             **** ERROR   91
012C 8E00  0010      91   fcpz f0,user
             **** ERROR   91
0130 8E00  0010      92   fcpz f0,fop1
             **** ERROR   91
0134 8E00  0010      93   fcpz f0,fop2
             **** ERROR   91
0138 8E00  0010      94   fcpz f0,ouflg
             **** ERROR   91
013C 8E00  0010      95   fcpz f0,invflg
             **** ERROR   91
0140 8E00  0010      96   fcpz f0,intflg
             **** ERROR   91
0144 8E00  0010      97   fcpz f0,sysflg
             **** ERROR   91
0148 8E00  0010      98   fcpz f0,cmpflg
             **** ERROR   91
014C 8E00  0010      99   fcpz f0,inv
             **** ERROR   91
0150 8E00  0010     100   fcpz f0,fov
             **** ERROR   91
0154 8E00  0010     101   fcpz f0,un
             **** ERROR   91
0158 8E00  0010     102   fcpz f0,dz
             **** ERROR   91
015C 8E00  0010     103   fcpz f0,inx
             **** ERROR   91
0160 8E00  0010     104   fcpz f0,de
             **** ERROR   91
0164 8E00  0010     105   fcpz f0,nan
             **** ERROR   91
0168 8E00  0010     106   fcpz f0,ix
             **** ERROR   91
016C 8E00  0010     107   fcpz f0,inv fov
             **** ERROR   91
0170 8E00  0010     108   fcpz f0,un dz inx de nan ix
             **** ERROR   91
0174 8E00  0010     109   fcpz f0,rn
             **** ERROR   91
0178 8E00  0010     110   fcpz f0,rz
             **** ERROR   91
017C 8E00  0010     111   fcpz f0,rp
             **** ERROR   91
0180 8E00  0010     112   fcpz f0,rm
             **** ERROR   91
0184 8E00  0010     113   fcpz f0,aff
             **** ERROR   91
0188 8E00  0010     114   fcpz f0,proj
             **** ERROR   91
018C 8E00  0010     115   fcpz f0,rn aff
             **** ERROR   91
0190 8E00  0010     116   fcpz f0,dbl
             **** ERROR   91
0194 8E00  0010     117   fcpz f0,sgl
             **** ERROR   91
0198 8E00  0010     118   fcpz f0,flags
             **** ERROR   91
019C 8E70  0010     119   fcpz f7,f0
             **** ERROR   91
01A0 8E70  0010     120   fcpz f7,f7
             **** ERROR   91
01A4 8E70  0010     121   fcpz f7,ff0
             **** ERROR   91
01A8 8E70  0010     122   fcpz f7,ff6
             **** ERROR   91
01AC 8E70  0010     123   fcpz f7,r4
             **** ERROR   91
01B0 8E70  0010     124   fcpz f7,rr4
             **** ERROR   91
01B4 8E70  0010     125   fcpz f7,rh4
             **** ERROR   91
01B8 8E70  0010     126   fcpz f7,rq4
             **** ERROR   91
01BC 8E70  0010     127   fcpz f7,@r4
             **** ERROR   91
01C0 8E70  0010     128   fcpz f7,@rr4
             **** ERROR   91
01C4 8E70  0010     129   fcpz f7,#%4120
             **** ERROR   91
01C8 8E70  0010     130   fcpz f7,#%41200000
             **** ERROR   91
01CC 8E70  0010     131   fcpz f7,#2
             **** ERROR   91
01D0 8E70  0010     132   fcpz f7,other
             **** ERROR   91
01D4 8E70  0010     133   fcpz f7,other(r4)
             **** ERROR   91
01D8 8E70  0010     134   fcpz f7,r4(#2)
             **** ERROR   91
01DC 8E70  0010     135   fcpz f7,r4(r5)
             **** ERROR   91
01E0 8E70  0010     136   fcpz f7,|other|
             **** ERROR   91
01E4 8E70  0010     137   fcpz f7,scon
             **** ERROR   91
01E8 8E70  0010     138   fcpz f7,pc1
             **** ERROR   91
01EC 8E70  0010     139   fcpz f7,pc2
             **** ERROR   91
01F0 8E70  0010     140   fcpz f7,traps
             **** ERROR   91
01F4 8E70  0010     141   fcpz f7,fflags
             **** ERROR   91
01F8 8E70  0010     142   fcpz f7,user
             **** ERROR   91
01FC 8E70  0010     143   fcpz f7,fop1
             **** ERROR   91
0200 8E70  0010     144   fcpz f7,fop2
             **** ERROR   91
0204 8E70  0010     145   fcpz f7,ouflg
             **** ERROR   91
0208 8E70  0010     146   fcpz f7,invflg
             **** ERROR   91
020C 8E70  0010     147   fcpz f7,intflg
             **** ERROR   91
0210 8E70  0010     148   fcpz f7,sysflg
             **** ERROR   91
0214 8E70  0010     149   fcpz f7,cmpflg
             **** ERROR   91
0218 8E70  0010     150   fcpz f7,inv
             **** ERROR   91
021C 8E70  0010     151   fcpz f7,fov
             **** ERROR   91
0220 8E70  0010     152   fcpz f7,un
             **** ERROR   91
0224 8E70  0010     153   fcpz f7,dz
             **** ERROR   91
0228 8E70  0010     154   fcpz f7,inx
             **** ERROR   91
022C 8E70  0010     155   fcpz f7,de
             **** ERROR   91
0230 8E70  0010     156   fcpz f7,nan
             **** ERROR   91
0234 8E70  0010     157   fcpz f7,ix
             **** ERROR   91
0238 8E70  0010     158   fcpz f7,inv fov
             **** ERROR   91
023C 8E70  0010     159   fcpz f7,un dz inx de nan ix
             **** ERROR   91
0240 8E70  0010     160   fcpz f7,rn
             **** ERROR   91
0244 8E70  0010     161   fcpz f7,rz
             **** ERROR   91
0248 8E70  0010     162   fcpz f7,rp
             **** ERROR   91
024C 8E70  0010     163   fcpz f7,rm
             **** ERROR   91
0250 8E70  0010     164   fcpz f7,aff
             **** ERROR   91
0254 8E70  0010     165   fcpz f7,proj
             **** ERROR   91
0258 8E70  0010     166   fcpz f7,rn aff
             **** ERROR   91
025C 8E70  0010     167   fcpz f7,dbl
             **** ERROR   91
0260 8E70  0010     168   fcpz f7,sgl
             **** ERROR   91
0264 8E70  0010     169   fcpz f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fcpz ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fcpz ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fcpz ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fcpz ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fcpz ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fcpz ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fcpz ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fcpz ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fcpz ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fcpz ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fcpz ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fcpz ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fcpz ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fcpz ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fcpz ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fcpz ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fcpz ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fcpz ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fcpz ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fcpz ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fcpz ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fcpz ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fcpz ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fcpz ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fcpz ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fcpz ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fcpz ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fcpz ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fcpz ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fcpz ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fcpz ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fcpz ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fcpz ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fcpz ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fcpz ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fcpz ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fcpz ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fcpz ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fcpz ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fcpz ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fcpz ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fcpz ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fcpz ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fcpz ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fcpz ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fcpz ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fcpz ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fcpz ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fcpz ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fcpz ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fcpz ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fcpz ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fcpz ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fcpz ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fcpz ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fcpz ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fcpz ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fcpz ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fcpz ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fcpz ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fcpz ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fcpz ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fcpz ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fcpz ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fcpz ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fcpz ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fcpz ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fcpz ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fcpz ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fcpz ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fcpz ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fcpz ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fcpz ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fcpz ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fcpz ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fcpz ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fcpz ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fcpz ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fcpz ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fcpz ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fcpz ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fcpz ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fcpz ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fcpz ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fcpz ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fcpz ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fcpz ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fcpz ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fcpz ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fcpz ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fcpz ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fcpz ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fcpz ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fcpz ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fcpz ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fcpz ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fcpz ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fcpz ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fcpz ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fcpz ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fcpz ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fcpz ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fcpz r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fcpz r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fcpz r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fcpz r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fcpz r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fcpz r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fcpz r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fcpz r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fcpz r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fcpz r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fcpz r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fcpz r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fcpz r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fcpz r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fcpz r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fcpz r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fcpz r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fcpz r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fcpz r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fcpz r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fcpz r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fcpz r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fcpz r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fcpz r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fcpz r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fcpz r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fcpz r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fcpz r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fcpz r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fcpz r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fcpz r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fcpz r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fcpz r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fcpz r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fcpz r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fcpz r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fcpz r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fcpz r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fcpz r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fcpz r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fcpz r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fcpz r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fcpz r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fcpz r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fcpz r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fcpz r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fcpz r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fcpz r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fcpz r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fcpz r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fcpz r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fcpz @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fcpz @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fcpz @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fcpz @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fcpz @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fcpz @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fcpz @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fcpz @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fcpz @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fcpz @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fcpz @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fcpz @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fcpz @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fcpz @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fcpz @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fcpz @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fcpz @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fcpz @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fcpz @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fcpz @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fcpz @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fcpz @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fcpz @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fcpz @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fcpz @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fcpz @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fcpz @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fcpz @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fcpz @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fcpz @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fcpz @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fcpz @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fcpz @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fcpz @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fcpz @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fcpz @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fcpz @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fcpz @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fcpz @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fcpz @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fcpz @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fcpz @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fcpz @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fcpz @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fcpz @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fcpz @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fcpz @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fcpz @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fcpz @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fcpz @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fcpz @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fcpz scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fcpz scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fcpz scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fcpz pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fcpz pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fcpz pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fcpz pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fcpz pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fcpz pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fcpz traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fcpz traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fcpz traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fcpz fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fcpz fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fcpz fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fcpz user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fcpz user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fcpz user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fcpz fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fcpz fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fcpz fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fcpz fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fcpz fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fcpz fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fcpz ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fcpz ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fcpz ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fcpz invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fcpz invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fcpz invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fcpz intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fcpz intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fcpz intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fcpz sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fcpz sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fcpz sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fcpz cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fcpz cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fcpz cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 FFFF  FFFF     413   fcpz inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fcpz inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fcpz inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fcpz fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fcpz fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fcpz fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fcpz un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fcpz un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fcpz un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fcpz dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fcpz dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fcpz dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fcpz inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fcpz inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fcpz inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fcpz de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fcpz de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fcpz de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fcpz nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fcpz nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fcpz nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fcpz ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fcpz ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fcpz ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fcpz inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fcpz inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fcpz inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fcpz un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fcpz un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fcpz un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC FFFF  FFFF     443   fcpz rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fcpz rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fcpz rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fcpz rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fcpz rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fcpz rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fcpz rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fcpz rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fcpz rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fcpz rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fcpz rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fcpz rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fcpz aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fcpz aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fcpz aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fcpz proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fcpz proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fcpz proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fcpz rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fcpz rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fcpz rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fcpz dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fcpz dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fcpz dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fcpz sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fcpz sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fcpz sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fcpz flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fcpz flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fcpz flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fcpz other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fcpz other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fcpz other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fcpz #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fcpz #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fcpz #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fcpz rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fcpz rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fcpz rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fcpz rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fcpz rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fcpz rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fcpz other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fcpz other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fcpz other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fcpz r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fcpz r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fcpz r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fcpz r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fcpz r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fcpz r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 8E00  0010     494   fcpz f0,f1,f2
             **** ERROR   91
077C 8E00  0010     495   fcpz f0,@r4,#2
             **** ERROR   91
0780 8E00  0010     496   fcpz f0,r4,#4
             **** ERROR   91
0784 FFFF  FFFF     497   fcpz @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 813 errors
Assembly complete
