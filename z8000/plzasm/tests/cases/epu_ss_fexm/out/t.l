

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
0000 FFFF  FFFF      16   fexm
             **** ERROR   91
0004 8E00  0030      17   fexm f0
0008 8E70  0030      18   fexm f7
000C FFFF  FFFF      19   fexm ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fexm ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fexm r4
             **** ERROR   91
0018 FFFF  FFFF      22   fexm rr4
             **** ERROR   91
001C FFFF  FFFF      23   fexm rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fexm rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fexm @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fexm @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fexm #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fexm #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fexm #2
             **** ERROR   91
0038 FFFF  FFFF      30   fexm other
             **** ERROR   91
003C FFFF  FFFF      31   fexm other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fexm r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fexm r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fexm |other|
             **** ERROR   91
004C FFFF  FFFF      35   fexm scon
             **** ERROR   91
0050 FFFF  FFFF      36   fexm pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fexm pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fexm traps
             **** ERROR   91
005C FFFF  FFFF      39   fexm fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fexm user
             **** ERROR   91
0064 FFFF  FFFF      41   fexm fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fexm fop2
             **** ERROR   91
006C FFFF  FFFF      43   fexm ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fexm invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fexm intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fexm sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fexm cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fexm inv
             **** ERROR   91
0084 FFFF  FFFF      49   fexm fov
             **** ERROR   91
0088 FFFF  FFFF      50   fexm un
             **** ERROR   91
008C FFFF  FFFF      51   fexm dz
             **** ERROR   91
0090 FFFF  FFFF      52   fexm inx
             **** ERROR   91
0094 FFFF  FFFF      53   fexm de
             **** ERROR   91
0098 FFFF  FFFF      54   fexm nan
             **** ERROR   91
009C FFFF  FFFF      55   fexm ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fexm inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fexm un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fexm rn
             **** ERROR   91
00AC FFFF  FFFF      59   fexm rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fexm rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fexm rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fexm aff
             **** ERROR   91
00BC FFFF  FFFF      63   fexm proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fexm rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fexm dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fexm sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fexm flags
             **** ERROR   91
00D0 8E00  0030      68   fexm f0,f0
             **** ERROR   91
00D4 8E00  0030      69   fexm f0,f7
             **** ERROR   91
00D8 8E00  0030      70   fexm f0,ff0
             **** ERROR   91
00DC 8E00  0030      71   fexm f0,ff6
             **** ERROR   91
00E0 8E00  0030      72   fexm f0,r4
             **** ERROR   91
00E4 8E00  0030      73   fexm f0,rr4
             **** ERROR   91
00E8 8E00  0030      74   fexm f0,rh4
             **** ERROR   91
00EC 8E00  0030      75   fexm f0,rq4
             **** ERROR   91
00F0 8E00  0030      76   fexm f0,@r4
             **** ERROR   91
00F4 8E00  0030      77   fexm f0,@rr4
             **** ERROR   91
00F8 8E00  0030      78   fexm f0,#%4120
             **** ERROR   91
00FC 8E00  0030      79   fexm f0,#%41200000
             **** ERROR   91
0100 8E00  0030      80   fexm f0,#2
             **** ERROR   91
0104 8E00  0030      81   fexm f0,other
             **** ERROR   91
0108 8E00  0030      82   fexm f0,other(r4)
             **** ERROR   91
010C 8E00  0030      83   fexm f0,r4(#2)
             **** ERROR   91
0110 8E00  0030      84   fexm f0,r4(r5)
             **** ERROR   91
0114 8E00  0030      85   fexm f0,|other|
             **** ERROR   91
0118 8E00  0030      86   fexm f0,scon
             **** ERROR   91
011C 8E00  0030      87   fexm f0,pc1
             **** ERROR   91
0120 8E00  0030      88   fexm f0,pc2
             **** ERROR   91
0124 8E00  0030      89   fexm f0,traps
             **** ERROR   91
0128 8E00  0030      90   fexm f0,fflags
             **** ERROR   91
012C 8E00  0030      91   fexm f0,user
             **** ERROR   91
0130 8E00  0030      92   fexm f0,fop1
             **** ERROR   91
0134 8E00  0030      93   fexm f0,fop2
             **** ERROR   91
0138 8E00  0030      94   fexm f0,ouflg
             **** ERROR   91
013C 8E00  0030      95   fexm f0,invflg
             **** ERROR   91
0140 8E00  0030      96   fexm f0,intflg
             **** ERROR   91
0144 8E00  0030      97   fexm f0,sysflg
             **** ERROR   91
0148 8E00  0030      98   fexm f0,cmpflg
             **** ERROR   91
014C 8E00  0030      99   fexm f0,inv
             **** ERROR   91
0150 8E00  0030     100   fexm f0,fov
             **** ERROR   91
0154 8E00  0030     101   fexm f0,un
             **** ERROR   91
0158 8E00  0030     102   fexm f0,dz
             **** ERROR   91
015C 8E00  0030     103   fexm f0,inx
             **** ERROR   91
0160 8E00  0030     104   fexm f0,de
             **** ERROR   91
0164 8E00  0030     105   fexm f0,nan
             **** ERROR   91
0168 8E00  0030     106   fexm f0,ix
             **** ERROR   91
016C 8E00  0030     107   fexm f0,inv fov
             **** ERROR   91
0170 8E00  0030     108   fexm f0,un dz inx de nan ix
             **** ERROR   91
0174 8E00  0030     109   fexm f0,rn
             **** ERROR   91
0178 8E00  0030     110   fexm f0,rz
             **** ERROR   91
017C 8E00  0030     111   fexm f0,rp
             **** ERROR   91
0180 8E00  0030     112   fexm f0,rm
             **** ERROR   91
0184 8E00  0030     113   fexm f0,aff
             **** ERROR   91
0188 8E00  0030     114   fexm f0,proj
             **** ERROR   91
018C 8E00  0030     115   fexm f0,rn aff
             **** ERROR   91
0190 8E00  0030     116   fexm f0,dbl
             **** ERROR   91
0194 8E00  0030     117   fexm f0,sgl
             **** ERROR   91
0198 8E00  0030     118   fexm f0,flags
             **** ERROR   91
019C 8E70  0030     119   fexm f7,f0
             **** ERROR   91
01A0 8E70  0030     120   fexm f7,f7
             **** ERROR   91
01A4 8E70  0030     121   fexm f7,ff0
             **** ERROR   91
01A8 8E70  0030     122   fexm f7,ff6
             **** ERROR   91
01AC 8E70  0030     123   fexm f7,r4
             **** ERROR   91
01B0 8E70  0030     124   fexm f7,rr4
             **** ERROR   91
01B4 8E70  0030     125   fexm f7,rh4
             **** ERROR   91
01B8 8E70  0030     126   fexm f7,rq4
             **** ERROR   91
01BC 8E70  0030     127   fexm f7,@r4
             **** ERROR   91
01C0 8E70  0030     128   fexm f7,@rr4
             **** ERROR   91
01C4 8E70  0030     129   fexm f7,#%4120
             **** ERROR   91
01C8 8E70  0030     130   fexm f7,#%41200000
             **** ERROR   91
01CC 8E70  0030     131   fexm f7,#2
             **** ERROR   91
01D0 8E70  0030     132   fexm f7,other
             **** ERROR   91
01D4 8E70  0030     133   fexm f7,other(r4)
             **** ERROR   91
01D8 8E70  0030     134   fexm f7,r4(#2)
             **** ERROR   91
01DC 8E70  0030     135   fexm f7,r4(r5)
             **** ERROR   91
01E0 8E70  0030     136   fexm f7,|other|
             **** ERROR   91
01E4 8E70  0030     137   fexm f7,scon
             **** ERROR   91
01E8 8E70  0030     138   fexm f7,pc1
             **** ERROR   91
01EC 8E70  0030     139   fexm f7,pc2
             **** ERROR   91
01F0 8E70  0030     140   fexm f7,traps
             **** ERROR   91
01F4 8E70  0030     141   fexm f7,fflags
             **** ERROR   91
01F8 8E70  0030     142   fexm f7,user
             **** ERROR   91
01FC 8E70  0030     143   fexm f7,fop1
             **** ERROR   91
0200 8E70  0030     144   fexm f7,fop2
             **** ERROR   91
0204 8E70  0030     145   fexm f7,ouflg
             **** ERROR   91
0208 8E70  0030     146   fexm f7,invflg
             **** ERROR   91
020C 8E70  0030     147   fexm f7,intflg
             **** ERROR   91
0210 8E70  0030     148   fexm f7,sysflg
             **** ERROR   91
0214 8E70  0030     149   fexm f7,cmpflg
             **** ERROR   91
0218 8E70  0030     150   fexm f7,inv
             **** ERROR   91
021C 8E70  0030     151   fexm f7,fov
             **** ERROR   91
0220 8E70  0030     152   fexm f7,un
             **** ERROR   91
0224 8E70  0030     153   fexm f7,dz
             **** ERROR   91
0228 8E70  0030     154   fexm f7,inx
             **** ERROR   91
022C 8E70  0030     155   fexm f7,de
             **** ERROR   91
0230 8E70  0030     156   fexm f7,nan
             **** ERROR   91
0234 8E70  0030     157   fexm f7,ix
             **** ERROR   91
0238 8E70  0030     158   fexm f7,inv fov
             **** ERROR   91
023C 8E70  0030     159   fexm f7,un dz inx de nan ix
             **** ERROR   91
0240 8E70  0030     160   fexm f7,rn
             **** ERROR   91
0244 8E70  0030     161   fexm f7,rz
             **** ERROR   91
0248 8E70  0030     162   fexm f7,rp
             **** ERROR   91
024C 8E70  0030     163   fexm f7,rm
             **** ERROR   91
0250 8E70  0030     164   fexm f7,aff
             **** ERROR   91
0254 8E70  0030     165   fexm f7,proj
             **** ERROR   91
0258 8E70  0030     166   fexm f7,rn aff
             **** ERROR   91
025C 8E70  0030     167   fexm f7,dbl
             **** ERROR   91
0260 8E70  0030     168   fexm f7,sgl
             **** ERROR   91
0264 8E70  0030     169   fexm f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fexm ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fexm ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fexm ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fexm ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fexm ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fexm ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fexm ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fexm ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fexm ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fexm ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fexm ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fexm ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fexm ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fexm ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fexm ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fexm ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fexm ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fexm ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fexm ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fexm ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fexm ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fexm ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fexm ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fexm ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fexm ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fexm ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fexm ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fexm ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fexm ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fexm ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fexm ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fexm ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fexm ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fexm ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fexm ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fexm ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fexm ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fexm ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fexm ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fexm ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fexm ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fexm ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fexm ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fexm ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fexm ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fexm ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fexm ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fexm ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fexm ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fexm ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fexm ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fexm ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fexm ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fexm ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fexm ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fexm ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fexm ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fexm ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fexm ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fexm ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fexm ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fexm ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fexm ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fexm ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fexm ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fexm ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fexm ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fexm ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fexm ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fexm ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fexm ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fexm ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fexm ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fexm ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fexm ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fexm ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fexm ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fexm ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fexm ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fexm ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fexm ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fexm ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fexm ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fexm ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fexm ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fexm ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fexm ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fexm ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fexm ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fexm ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fexm ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fexm ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fexm ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fexm ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fexm ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fexm ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fexm ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fexm ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fexm ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fexm ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fexm ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fexm ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fexm r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fexm r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fexm r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fexm r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fexm r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fexm r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fexm r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fexm r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fexm r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fexm r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fexm r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fexm r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fexm r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fexm r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fexm r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fexm r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fexm r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fexm r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fexm r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fexm r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fexm r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fexm r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fexm r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fexm r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fexm r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fexm r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fexm r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fexm r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fexm r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fexm r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fexm r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fexm r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fexm r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fexm r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fexm r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fexm r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fexm r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fexm r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fexm r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fexm r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fexm r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fexm r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fexm r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fexm r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fexm r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fexm r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fexm r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fexm r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fexm r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fexm r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fexm r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fexm @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fexm @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fexm @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fexm @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fexm @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fexm @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fexm @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fexm @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fexm @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fexm @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fexm @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fexm @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fexm @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fexm @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fexm @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fexm @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fexm @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fexm @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fexm @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fexm @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fexm @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fexm @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fexm @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fexm @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fexm @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fexm @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fexm @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fexm @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fexm @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fexm @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fexm @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fexm @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fexm @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fexm @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fexm @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fexm @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fexm @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fexm @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fexm @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fexm @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fexm @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fexm @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fexm @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fexm @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fexm @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fexm @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fexm @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fexm @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fexm @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fexm @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fexm @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fexm scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fexm scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fexm scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fexm pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fexm pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fexm pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fexm pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fexm pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fexm pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fexm traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fexm traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fexm traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fexm fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fexm fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fexm fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fexm user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fexm user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fexm user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fexm fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fexm fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fexm fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fexm fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fexm fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fexm fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fexm ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fexm ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fexm ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fexm invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fexm invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fexm invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fexm intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fexm intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fexm intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fexm sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fexm sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fexm sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fexm cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fexm cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fexm cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 FFFF  FFFF     413   fexm inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fexm inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fexm inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fexm fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fexm fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fexm fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fexm un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fexm un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fexm un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fexm dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fexm dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fexm dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fexm inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fexm inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fexm inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fexm de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fexm de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fexm de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fexm nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fexm nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fexm nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fexm ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fexm ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fexm ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fexm inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fexm inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fexm inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fexm un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fexm un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fexm un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC FFFF  FFFF     443   fexm rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fexm rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fexm rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fexm rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fexm rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fexm rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fexm rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fexm rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fexm rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fexm rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fexm rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fexm rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fexm aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fexm aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fexm aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fexm proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fexm proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fexm proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fexm rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fexm rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fexm rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fexm dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fexm dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fexm dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fexm sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fexm sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fexm sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fexm flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fexm flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fexm flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fexm other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fexm other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fexm other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fexm #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fexm #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fexm #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fexm rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fexm rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fexm rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fexm rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fexm rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fexm rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fexm other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fexm other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fexm other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fexm r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fexm r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fexm r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fexm r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fexm r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fexm r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 8E00  0030     494   fexm f0,f1,f2
             **** ERROR   91
077C 8E00  0030     495   fexm f0,@r4,#2
             **** ERROR   91
0780 8E00  0030     496   fexm f0,r4,#4
             **** ERROR   91
0784 FFFF  FFFF     497   fexm @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 813 errors
Assembly complete
