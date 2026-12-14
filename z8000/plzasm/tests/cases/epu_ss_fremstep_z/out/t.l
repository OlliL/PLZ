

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
0000 FFFF  FFFF      16   fremstep
             **** ERROR   91
0004 FFFF  FFFF      17   fremstep f0
             **** ERROR   91
0008 FFFF  FFFF      18   fremstep f7
             **** ERROR   91
000C FFFF  FFFF      19   fremstep ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fremstep ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fremstep r4
             **** ERROR   91
0018 FFFF  FFFF      22   fremstep rr4
             **** ERROR   91
001C FFFF  FFFF      23   fremstep rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fremstep rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fremstep @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fremstep @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fremstep #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fremstep #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fremstep #2
             **** ERROR   91
0038 FFFF  FFFF      30   fremstep other
             **** ERROR   91
003C FFFF  FFFF      31   fremstep other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fremstep r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fremstep r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fremstep |other|
             **** ERROR   91
004C FFFF  FFFF      35   fremstep scon
             **** ERROR   91
0050 FFFF  FFFF      36   fremstep pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fremstep pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fremstep traps
             **** ERROR   91
005C FFFF  FFFF      39   fremstep fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fremstep user
             **** ERROR   91
0064 FFFF  FFFF      41   fremstep fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fremstep fop2
             **** ERROR   91
006C FFFF  FFFF      43   fremstep ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fremstep invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fremstep intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fremstep sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fremstep cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fremstep inv
             **** ERROR   91
0084 FFFF  FFFF      49   fremstep fov
             **** ERROR   91
0088 FFFF  FFFF      50   fremstep un
             **** ERROR   91
008C FFFF  FFFF      51   fremstep dz
             **** ERROR   91
0090 FFFF  FFFF      52   fremstep inx
             **** ERROR   91
0094 FFFF  FFFF      53   fremstep de
             **** ERROR   91
0098 FFFF  FFFF      54   fremstep nan
             **** ERROR   91
009C FFFF  FFFF      55   fremstep ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fremstep inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fremstep un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fremstep rn
             **** ERROR   91
00AC FFFF  FFFF      59   fremstep rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fremstep rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fremstep rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fremstep aff
             **** ERROR   91
00BC FFFF  FFFF      63   fremstep proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fremstep rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fremstep dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fremstep sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fremstep flags
             **** ERROR   91
00D0 8E00  40C0      68   fremstep f0,f0
00D4 8E00  47C0      69   fremstep f0,f7
00D8 FFFF  FFFF      70   fremstep f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fremstep f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      72   fremstep f0,r4
             **** ERROR   91
00E4 FFFF  FFFF      73   fremstep f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fremstep f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fremstep f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fremstep f0,@r4
             **** ERROR   91
00F4 FFFF  FFFF      77   fremstep f0,@rr4
             **** ERROR   91
00F8 FFFF  FFFF      78   fremstep f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fremstep f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fremstep f0,#2
             **** ERROR   91
0104 FFFF  FFFF      81   fremstep f0,other
             **** ERROR   91
0108 FFFF  FFFF      82   fremstep f0,other(r4)
             **** ERROR   91
010C FFFF  FFFF      83   fremstep f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0110 FFFF  FFFF      84   fremstep f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
0114 FFFF  FFFF      85   fremstep f0,|other|
             **** ERROR   91
0118 FFFF  FFFF      86   fremstep f0,scon
             **** ERROR   91
011C FFFF  FFFF      87   fremstep f0,pc1
             **** ERROR   91
0120 FFFF  FFFF      88   fremstep f0,pc2
             **** ERROR   91
0124 FFFF  FFFF      89   fremstep f0,traps
             **** ERROR   91
0128 FFFF  FFFF      90   fremstep f0,fflags
             **** ERROR   91
012C FFFF  FFFF      91   fremstep f0,user
             **** ERROR   91
0130 FFFF  FFFF      92   fremstep f0,fop1
             **** ERROR   91
0134 FFFF  FFFF      93   fremstep f0,fop2
             **** ERROR   91
0138 FFFF  FFFF      94   fremstep f0,ouflg
             **** ERROR   91
013C FFFF  FFFF      95   fremstep f0,invflg
             **** ERROR   91
0140 FFFF  FFFF      96   fremstep f0,intflg
             **** ERROR   91
0144 FFFF  FFFF      97   fremstep f0,sysflg
             **** ERROR   91
0148 FFFF  FFFF      98   fremstep f0,cmpflg
             **** ERROR   91
014C FFFF  FFFF      99   fremstep f0,inv
             **** ERROR   91
0150 FFFF  FFFF     100   fremstep f0,fov
             **** ERROR   91
0154 FFFF  FFFF     101   fremstep f0,un
             **** ERROR   91
0158 FFFF  FFFF     102   fremstep f0,dz
             **** ERROR   91
015C FFFF  FFFF     103   fremstep f0,inx
             **** ERROR   91
0160 FFFF  FFFF     104   fremstep f0,de
             **** ERROR   91
0164 FFFF  FFFF     105   fremstep f0,nan
             **** ERROR   91
0168 FFFF  FFFF     106   fremstep f0,ix
             **** ERROR   91
016C FFFF  FFFF     107   fremstep f0,inv fov
             **** ERROR   91
0170 FFFF  FFFF     108   fremstep f0,un dz inx de nan ix
             **** ERROR   91
0174 FFFF  FFFF     109   fremstep f0,rn
             **** ERROR   91
0178 FFFF  FFFF     110   fremstep f0,rz
             **** ERROR   91
017C FFFF  FFFF     111   fremstep f0,rp
             **** ERROR   91
0180 FFFF  FFFF     112   fremstep f0,rm
             **** ERROR   91
0184 FFFF  FFFF     113   fremstep f0,aff
             **** ERROR   91
0188 FFFF  FFFF     114   fremstep f0,proj
             **** ERROR   91
018C FFFF  FFFF     115   fremstep f0,rn aff
             **** ERROR   91
0190 FFFF  FFFF     116   fremstep f0,dbl
             **** ERROR   91
0194 FFFF  FFFF     117   fremstep f0,sgl
             **** ERROR   91
0198 FFFF  FFFF     118   fremstep f0,flags
             **** ERROR   91
019C 8E70  40C0     119   fremstep f7,f0
01A0 8E70  47C0     120   fremstep f7,f7
01A4 FFFF  FFFF     121   fremstep f7,ff0
             **** ERROR   91
01A8 FFFF  FFFF     122   fremstep f7,ff6
             **** ERROR   91
01AC FFFF  FFFF     123   fremstep f7,r4
             **** ERROR   91
01B0 FFFF  FFFF     124   fremstep f7,rr4
             **** ERROR   91
01B4 FFFF  FFFF     125   fremstep f7,rh4
             **** ERROR   91
01B8 FFFF  FFFF     126   fremstep f7,rq4
             **** ERROR   91
01BC FFFF  FFFF     127   fremstep f7,@r4
             **** ERROR   91
01C0 FFFF  FFFF     128   fremstep f7,@rr4
             **** ERROR   91
01C4 FFFF  FFFF     129   fremstep f7,#%4120
             **** ERROR   91
01C8 FFFF  FFFF     130   fremstep f7,#%41200000
             **** ERROR   91
01CC FFFF  FFFF     131   fremstep f7,#2
             **** ERROR   91
01D0 FFFF  FFFF     132   fremstep f7,other
             **** ERROR   91
01D4 FFFF  FFFF     133   fremstep f7,other(r4)
             **** ERROR   91
01D8 FFFF  FFFF     134   fremstep f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01DC FFFF  FFFF     135   fremstep f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01E0 FFFF  FFFF     136   fremstep f7,|other|
             **** ERROR   91
01E4 FFFF  FFFF     137   fremstep f7,scon
             **** ERROR   91
01E8 FFFF  FFFF     138   fremstep f7,pc1
             **** ERROR   91
01EC FFFF  FFFF     139   fremstep f7,pc2
             **** ERROR   91
01F0 FFFF  FFFF     140   fremstep f7,traps
             **** ERROR   91
01F4 FFFF  FFFF     141   fremstep f7,fflags
             **** ERROR   91
01F8 FFFF  FFFF     142   fremstep f7,user
             **** ERROR   91
01FC FFFF  FFFF     143   fremstep f7,fop1
             **** ERROR   91
0200 FFFF  FFFF     144   fremstep f7,fop2
             **** ERROR   91
0204 FFFF  FFFF     145   fremstep f7,ouflg
             **** ERROR   91
0208 FFFF  FFFF     146   fremstep f7,invflg
             **** ERROR   91
020C FFFF  FFFF     147   fremstep f7,intflg
             **** ERROR   91
0210 FFFF  FFFF     148   fremstep f7,sysflg
             **** ERROR   91
0214 FFFF  FFFF     149   fremstep f7,cmpflg
             **** ERROR   91
0218 FFFF  FFFF     150   fremstep f7,inv
             **** ERROR   91
021C FFFF  FFFF     151   fremstep f7,fov
             **** ERROR   91
0220 FFFF  FFFF     152   fremstep f7,un
             **** ERROR   91
0224 FFFF  FFFF     153   fremstep f7,dz
             **** ERROR   91
0228 FFFF  FFFF     154   fremstep f7,inx
             **** ERROR   91
022C FFFF  FFFF     155   fremstep f7,de
             **** ERROR   91
0230 FFFF  FFFF     156   fremstep f7,nan
             **** ERROR   91
0234 FFFF  FFFF     157   fremstep f7,ix
             **** ERROR   91
0238 FFFF  FFFF     158   fremstep f7,inv fov
             **** ERROR   91
023C FFFF  FFFF     159   fremstep f7,un dz inx de nan ix
             **** ERROR   91
0240 FFFF  FFFF     160   fremstep f7,rn
             **** ERROR   91
0244 FFFF  FFFF     161   fremstep f7,rz
             **** ERROR   91
0248 FFFF  FFFF     162   fremstep f7,rp
             **** ERROR   91
024C FFFF  FFFF     163   fremstep f7,rm
             **** ERROR   91
0250 FFFF  FFFF     164   fremstep f7,aff
             **** ERROR   91
0254 FFFF  FFFF     165   fremstep f7,proj
             **** ERROR   91
0258 FFFF  FFFF     166   fremstep f7,rn aff
             **** ERROR   91
025C FFFF  FFFF     167   fremstep f7,dbl
             **** ERROR   91
0260 FFFF  FFFF     168   fremstep f7,sgl
             **** ERROR   91
0264 FFFF  FFFF     169   fremstep f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fremstep ff0,f0
             **** ERROR   91
026C FFFF  FFFF     171   fremstep ff0,f7
             **** ERROR   91
0270 FFFF  FFFF     172   fremstep ff0,ff0
             **** ERROR   91
0274 FFFF  FFFF     173   fremstep ff0,ff6
             **** ERROR   91
0278 FFFF  FFFF     174   fremstep ff0,r4
             **** ERROR   91
027C FFFF  FFFF     175   fremstep ff0,rr4
             **** ERROR   91
0280 FFFF  FFFF     176   fremstep ff0,rh4
             **** ERROR   91
0284 FFFF  FFFF     177   fremstep ff0,rq4
             **** ERROR   91
0288 FFFF  FFFF     178   fremstep ff0,@r4
             **** ERROR   91
028C FFFF  FFFF     179   fremstep ff0,@rr4
             **** ERROR   91
0290 FFFF  FFFF     180   fremstep ff0,#%4120
             **** ERROR   91
0294 FFFF  FFFF     181   fremstep ff0,#%41200000
             **** ERROR   91
0298 FFFF  FFFF     182   fremstep ff0,#2
             **** ERROR   91
029C FFFF  FFFF     183   fremstep ff0,other
             **** ERROR   91
02A0 FFFF  FFFF     184   fremstep ff0,other(r4)
             **** ERROR   91
02A4 FFFF  FFFF     185   fremstep ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02A8 FFFF  FFFF     186   fremstep ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02AC FFFF  FFFF     187   fremstep ff0,|other|
             **** ERROR   91
02B0 FFFF  FFFF     188   fremstep ff0,scon
             **** ERROR   91
02B4 FFFF  FFFF     189   fremstep ff0,pc1
             **** ERROR   91
02B8 FFFF  FFFF     190   fremstep ff0,pc2
             **** ERROR   91
02BC FFFF  FFFF     191   fremstep ff0,traps
             **** ERROR   91
02C0 FFFF  FFFF     192   fremstep ff0,fflags
             **** ERROR   91
02C4 FFFF  FFFF     193   fremstep ff0,user
             **** ERROR   91
02C8 FFFF  FFFF     194   fremstep ff0,fop1
             **** ERROR   91
02CC FFFF  FFFF     195   fremstep ff0,fop2
             **** ERROR   91
02D0 FFFF  FFFF     196   fremstep ff0,ouflg
             **** ERROR   91
02D4 FFFF  FFFF     197   fremstep ff0,invflg
             **** ERROR   91
02D8 FFFF  FFFF     198   fremstep ff0,intflg
             **** ERROR   91
02DC FFFF  FFFF     199   fremstep ff0,sysflg
             **** ERROR   91
02E0 FFFF  FFFF     200   fremstep ff0,cmpflg
             **** ERROR   91
02E4 FFFF  FFFF     201   fremstep ff0,inv
             **** ERROR   91
02E8 FFFF  FFFF     202   fremstep ff0,fov
             **** ERROR   91
02EC FFFF  FFFF     203   fremstep ff0,un
             **** ERROR   91
02F0 FFFF  FFFF     204   fremstep ff0,dz
             **** ERROR   91
02F4 FFFF  FFFF     205   fremstep ff0,inx
             **** ERROR   91
02F8 FFFF  FFFF     206   fremstep ff0,de
             **** ERROR   91
02FC FFFF  FFFF     207   fremstep ff0,nan
             **** ERROR   91
0300 FFFF  FFFF     208   fremstep ff0,ix
             **** ERROR   91
0304 FFFF  FFFF     209   fremstep ff0,inv fov
             **** ERROR   91
0308 FFFF  FFFF     210   fremstep ff0,un dz inx de nan ix
             **** ERROR   91
030C FFFF  FFFF     211   fremstep ff0,rn
             **** ERROR   91
0310 FFFF  FFFF     212   fremstep ff0,rz
             **** ERROR   91
0314 FFFF  FFFF     213   fremstep ff0,rp
             **** ERROR   91
0318 FFFF  FFFF     214   fremstep ff0,rm
             **** ERROR   91
031C FFFF  FFFF     215   fremstep ff0,aff
             **** ERROR   91
0320 FFFF  FFFF     216   fremstep ff0,proj
             **** ERROR   91
0324 FFFF  FFFF     217   fremstep ff0,rn aff
             **** ERROR   91
0328 FFFF  FFFF     218   fremstep ff0,dbl
             **** ERROR   91
032C FFFF  FFFF     219   fremstep ff0,sgl
             **** ERROR   91
0330 FFFF  FFFF     220   fremstep ff0,flags
             **** ERROR   91
0334 FFFF  FFFF     221   fremstep ff6,f0
             **** ERROR   91
0338 FFFF  FFFF     222   fremstep ff6,f7
             **** ERROR   91
033C FFFF  FFFF     223   fremstep ff6,ff0
             **** ERROR   91
0340 FFFF  FFFF     224   fremstep ff6,ff6
             **** ERROR   91
0344 FFFF  FFFF     225   fremstep ff6,r4
             **** ERROR   91
0348 FFFF  FFFF     226   fremstep ff6,rr4
             **** ERROR   91
034C FFFF  FFFF     227   fremstep ff6,rh4
             **** ERROR   91
0350 FFFF  FFFF     228   fremstep ff6,rq4
             **** ERROR   91
0354 FFFF  FFFF     229   fremstep ff6,@r4
             **** ERROR   91
0358 FFFF  FFFF     230   fremstep ff6,@rr4
             **** ERROR   91
035C FFFF  FFFF     231   fremstep ff6,#%4120
             **** ERROR   91
0360 FFFF  FFFF     232   fremstep ff6,#%41200000
             **** ERROR   91
0364 FFFF  FFFF     233   fremstep ff6,#2
             **** ERROR   91
0368 FFFF  FFFF     234   fremstep ff6,other
             **** ERROR   91
036C FFFF  FFFF     235   fremstep ff6,other(r4)
             **** ERROR   91
0370 FFFF  FFFF     236   fremstep ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0374 FFFF  FFFF     237   fremstep ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
0378 FFFF  FFFF     238   fremstep ff6,|other|
             **** ERROR   91
037C FFFF  FFFF     239   fremstep ff6,scon
             **** ERROR   91
0380 FFFF  FFFF     240   fremstep ff6,pc1
             **** ERROR   91
0384 FFFF  FFFF     241   fremstep ff6,pc2
             **** ERROR   91
0388 FFFF  FFFF     242   fremstep ff6,traps
             **** ERROR   91
038C FFFF  FFFF     243   fremstep ff6,fflags
             **** ERROR   91
0390 FFFF  FFFF     244   fremstep ff6,user
             **** ERROR   91
0394 FFFF  FFFF     245   fremstep ff6,fop1
             **** ERROR   91
0398 FFFF  FFFF     246   fremstep ff6,fop2
             **** ERROR   91
039C FFFF  FFFF     247   fremstep ff6,ouflg
             **** ERROR   91
03A0 FFFF  FFFF     248   fremstep ff6,invflg
             **** ERROR   91
03A4 FFFF  FFFF     249   fremstep ff6,intflg
             **** ERROR   91
03A8 FFFF  FFFF     250   fremstep ff6,sysflg
             **** ERROR   91
03AC FFFF  FFFF     251   fremstep ff6,cmpflg
             **** ERROR   91
03B0 FFFF  FFFF     252   fremstep ff6,inv
             **** ERROR   91
03B4 FFFF  FFFF     253   fremstep ff6,fov
             **** ERROR   91
03B8 FFFF  FFFF     254   fremstep ff6,un
             **** ERROR   91
03BC FFFF  FFFF     255   fremstep ff6,dz
             **** ERROR   91
03C0 FFFF  FFFF     256   fremstep ff6,inx
             **** ERROR   91
03C4 FFFF  FFFF     257   fremstep ff6,de
             **** ERROR   91
03C8 FFFF  FFFF     258   fremstep ff6,nan
             **** ERROR   91
03CC FFFF  FFFF     259   fremstep ff6,ix
             **** ERROR   91
03D0 FFFF  FFFF     260   fremstep ff6,inv fov
             **** ERROR   91
03D4 FFFF  FFFF     261   fremstep ff6,un dz inx de nan ix
             **** ERROR   91
03D8 FFFF  FFFF     262   fremstep ff6,rn
             **** ERROR   91
03DC FFFF  FFFF     263   fremstep ff6,rz
             **** ERROR   91
03E0 FFFF  FFFF     264   fremstep ff6,rp
             **** ERROR   91
03E4 FFFF  FFFF     265   fremstep ff6,rm
             **** ERROR   91
03E8 FFFF  FFFF     266   fremstep ff6,aff
             **** ERROR   91
03EC FFFF  FFFF     267   fremstep ff6,proj
             **** ERROR   91
03F0 FFFF  FFFF     268   fremstep ff6,rn aff
             **** ERROR   91
03F4 FFFF  FFFF     269   fremstep ff6,dbl
             **** ERROR   91
03F8 FFFF  FFFF     270   fremstep ff6,sgl
             **** ERROR   91
03FC FFFF  FFFF     271   fremstep ff6,flags
             **** ERROR   91
0400 FFFF  FFFF     272   fremstep r4,f0
             **** ERROR   91
0404 FFFF  FFFF     273   fremstep r4,f7
             **** ERROR   91
0408 FFFF  FFFF     274   fremstep r4,ff0
             **** ERROR   91
040C FFFF  FFFF     275   fremstep r4,ff6
             **** ERROR   91
0410 FFFF  FFFF     276   fremstep r4,r4
             **** ERROR   91
0414 FFFF  FFFF     277   fremstep r4,rr4
             **** ERROR   91
0418 FFFF  FFFF     278   fremstep r4,rh4
             **** ERROR   91
041C FFFF  FFFF     279   fremstep r4,rq4
             **** ERROR   91
0420 FFFF  FFFF     280   fremstep r4,@r4
             **** ERROR   91
0424 FFFF  FFFF     281   fremstep r4,@rr4
             **** ERROR   91
0428 FFFF  FFFF     282   fremstep r4,#%4120
             **** ERROR   91
042C FFFF  FFFF     283   fremstep r4,#%41200000
             **** ERROR   91
0430 FFFF  FFFF     284   fremstep r4,#2
             **** ERROR   91
0434 FFFF  FFFF     285   fremstep r4,other
             **** ERROR   91
0438 FFFF  FFFF     286   fremstep r4,other(r4)
             **** ERROR   91
043C FFFF  FFFF     287   fremstep r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0440 FFFF  FFFF     288   fremstep r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0444 FFFF  FFFF     289   fremstep r4,|other|
             **** ERROR   91
0448 FFFF  FFFF     290   fremstep r4,scon
             **** ERROR   91
044C FFFF  FFFF     291   fremstep r4,pc1
             **** ERROR   91
0450 FFFF  FFFF     292   fremstep r4,pc2
             **** ERROR   91
0454 FFFF  FFFF     293   fremstep r4,traps
             **** ERROR   91
0458 FFFF  FFFF     294   fremstep r4,fflags
             **** ERROR   91
045C FFFF  FFFF     295   fremstep r4,user
             **** ERROR   91
0460 FFFF  FFFF     296   fremstep r4,fop1
             **** ERROR   91
0464 FFFF  FFFF     297   fremstep r4,fop2
             **** ERROR   91
0468 FFFF  FFFF     298   fremstep r4,ouflg
             **** ERROR   91
046C FFFF  FFFF     299   fremstep r4,invflg
             **** ERROR   91
0470 FFFF  FFFF     300   fremstep r4,intflg
             **** ERROR   91
0474 FFFF  FFFF     301   fremstep r4,sysflg
             **** ERROR   91
0478 FFFF  FFFF     302   fremstep r4,cmpflg
             **** ERROR   91
047C FFFF  FFFF     303   fremstep r4,inv
             **** ERROR   91
0480 FFFF  FFFF     304   fremstep r4,fov
             **** ERROR   91
0484 FFFF  FFFF     305   fremstep r4,un
             **** ERROR   91
0488 FFFF  FFFF     306   fremstep r4,dz
             **** ERROR   91
048C FFFF  FFFF     307   fremstep r4,inx
             **** ERROR   91
0490 FFFF  FFFF     308   fremstep r4,de
             **** ERROR   91
0494 FFFF  FFFF     309   fremstep r4,nan
             **** ERROR   91
0498 FFFF  FFFF     310   fremstep r4,ix
             **** ERROR   91
049C FFFF  FFFF     311   fremstep r4,inv fov
             **** ERROR   91
04A0 FFFF  FFFF     312   fremstep r4,un dz inx de nan ix
             **** ERROR   91
04A4 FFFF  FFFF     313   fremstep r4,rn
             **** ERROR   91
04A8 FFFF  FFFF     314   fremstep r4,rz
             **** ERROR   91
04AC FFFF  FFFF     315   fremstep r4,rp
             **** ERROR   91
04B0 FFFF  FFFF     316   fremstep r4,rm
             **** ERROR   91
04B4 FFFF  FFFF     317   fremstep r4,aff
             **** ERROR   91
04B8 FFFF  FFFF     318   fremstep r4,proj
             **** ERROR   91
04BC FFFF  FFFF     319   fremstep r4,rn aff
             **** ERROR   91
04C0 FFFF  FFFF     320   fremstep r4,dbl
             **** ERROR   91
04C4 FFFF  FFFF     321   fremstep r4,sgl
             **** ERROR   91
04C8 FFFF  FFFF     322   fremstep r4,flags
             **** ERROR   91
04CC FFFF  FFFF     323   fremstep @r4,f0
             **** ERROR   91
04D0 FFFF  FFFF     324   fremstep @r4,f7
             **** ERROR   91
04D4 FFFF  FFFF     325   fremstep @r4,ff0
             **** ERROR   91
04D8 FFFF  FFFF     326   fremstep @r4,ff6
             **** ERROR   91
04DC FFFF  FFFF     327   fremstep @r4,r4
             **** ERROR   91
04E0 FFFF  FFFF     328   fremstep @r4,rr4
             **** ERROR   91
04E4 FFFF  FFFF     329   fremstep @r4,rh4
             **** ERROR   91
04E8 FFFF  FFFF     330   fremstep @r4,rq4
             **** ERROR   91
04EC FFFF  FFFF     331   fremstep @r4,@r4
             **** ERROR   91
04F0 FFFF  FFFF     332   fremstep @r4,@rr4
             **** ERROR   91
04F4 FFFF  FFFF     333   fremstep @r4,#%4120
             **** ERROR   91
04F8 FFFF  FFFF     334   fremstep @r4,#%41200000
             **** ERROR   91
04FC FFFF  FFFF     335   fremstep @r4,#2
             **** ERROR   91
0500 FFFF  FFFF     336   fremstep @r4,other
             **** ERROR   91
0504 FFFF  FFFF     337   fremstep @r4,other(r4)
             **** ERROR   91
0508 FFFF  FFFF     338   fremstep @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
050C FFFF  FFFF     339   fremstep @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0510 FFFF  FFFF     340   fremstep @r4,|other|
             **** ERROR   91
0514 FFFF  FFFF     341   fremstep @r4,scon
             **** ERROR   91
0518 FFFF  FFFF     342   fremstep @r4,pc1
             **** ERROR   91
051C FFFF  FFFF     343   fremstep @r4,pc2
             **** ERROR   91
0520 FFFF  FFFF     344   fremstep @r4,traps
             **** ERROR   91
0524 FFFF  FFFF     345   fremstep @r4,fflags
             **** ERROR   91
0528 FFFF  FFFF     346   fremstep @r4,user
             **** ERROR   91
052C FFFF  FFFF     347   fremstep @r4,fop1
             **** ERROR   91
0530 FFFF  FFFF     348   fremstep @r4,fop2
             **** ERROR   91
0534 FFFF  FFFF     349   fremstep @r4,ouflg
             **** ERROR   91
0538 FFFF  FFFF     350   fremstep @r4,invflg
             **** ERROR   91
053C FFFF  FFFF     351   fremstep @r4,intflg
             **** ERROR   91
0540 FFFF  FFFF     352   fremstep @r4,sysflg
             **** ERROR   91
0544 FFFF  FFFF     353   fremstep @r4,cmpflg
             **** ERROR   91
0548 FFFF  FFFF     354   fremstep @r4,inv
             **** ERROR   91
054C FFFF  FFFF     355   fremstep @r4,fov
             **** ERROR   91
0550 FFFF  FFFF     356   fremstep @r4,un
             **** ERROR   91
0554 FFFF  FFFF     357   fremstep @r4,dz
             **** ERROR   91
0558 FFFF  FFFF     358   fremstep @r4,inx
             **** ERROR   91
055C FFFF  FFFF     359   fremstep @r4,de
             **** ERROR   91
0560 FFFF  FFFF     360   fremstep @r4,nan
             **** ERROR   91
0564 FFFF  FFFF     361   fremstep @r4,ix
             **** ERROR   91
0568 FFFF  FFFF     362   fremstep @r4,inv fov
             **** ERROR   91
056C FFFF  FFFF     363   fremstep @r4,un dz inx de nan ix
             **** ERROR   91
0570 FFFF  FFFF     364   fremstep @r4,rn
             **** ERROR   91
0574 FFFF  FFFF     365   fremstep @r4,rz
             **** ERROR   91
0578 FFFF  FFFF     366   fremstep @r4,rp
             **** ERROR   91
057C FFFF  FFFF     367   fremstep @r4,rm
             **** ERROR   91
0580 FFFF  FFFF     368   fremstep @r4,aff
             **** ERROR   91
0584 FFFF  FFFF     369   fremstep @r4,proj
             **** ERROR   91
0588 FFFF  FFFF     370   fremstep @r4,rn aff
             **** ERROR   91
058C FFFF  FFFF     371   fremstep @r4,dbl
             **** ERROR   91
0590 FFFF  FFFF     372   fremstep @r4,sgl
             **** ERROR   91
0594 FFFF  FFFF     373   fremstep @r4,flags
             **** ERROR   91
0598 FFFF  FFFF     374   fremstep scon,f0
             **** ERROR   91
059C FFFF  FFFF     375   fremstep scon,r4
             **** ERROR   91
05A0 FFFF  FFFF     376   fremstep scon,@r4
             **** ERROR   91
05A4 FFFF  FFFF     377   fremstep pc1,f0
             **** ERROR   91
05A8 FFFF  FFFF     378   fremstep pc1,r4
             **** ERROR   91
05AC FFFF  FFFF     379   fremstep pc1,@r4
             **** ERROR   91
05B0 FFFF  FFFF     380   fremstep pc2,f0
             **** ERROR   91
05B4 FFFF  FFFF     381   fremstep pc2,r4
             **** ERROR   91
05B8 FFFF  FFFF     382   fremstep pc2,@r4
             **** ERROR   91
05BC FFFF  FFFF     383   fremstep traps,f0
             **** ERROR   91
05C0 FFFF  FFFF     384   fremstep traps,r4
             **** ERROR   91
05C4 FFFF  FFFF     385   fremstep traps,@r4
             **** ERROR   91
05C8 FFFF  FFFF     386   fremstep fflags,f0
             **** ERROR   91
05CC FFFF  FFFF     387   fremstep fflags,r4
             **** ERROR   91
05D0 FFFF  FFFF     388   fremstep fflags,@r4
             **** ERROR   91
05D4 FFFF  FFFF     389   fremstep user,f0
             **** ERROR   91
05D8 FFFF  FFFF     390   fremstep user,r4
             **** ERROR   91
05DC FFFF  FFFF     391   fremstep user,@r4
             **** ERROR   91
05E0 FFFF  FFFF     392   fremstep fop1,f0
             **** ERROR   91
05E4 FFFF  FFFF     393   fremstep fop1,r4
             **** ERROR   91
05E8 FFFF  FFFF     394   fremstep fop1,@r4
             **** ERROR   91
05EC FFFF  FFFF     395   fremstep fop2,f0
             **** ERROR   91
05F0 FFFF  FFFF     396   fremstep fop2,r4
             **** ERROR   91
05F4 FFFF  FFFF     397   fremstep fop2,@r4
             **** ERROR   91
05F8 FFFF  FFFF     398   fremstep ouflg,f0
             **** ERROR   91
05FC FFFF  FFFF     399   fremstep ouflg,r4
             **** ERROR   91
0600 FFFF  FFFF     400   fremstep ouflg,@r4
             **** ERROR   91
0604 FFFF  FFFF     401   fremstep invflg,f0
             **** ERROR   91
0608 FFFF  FFFF     402   fremstep invflg,r4
             **** ERROR   91
060C FFFF  FFFF     403   fremstep invflg,@r4
             **** ERROR   91
0610 FFFF  FFFF     404   fremstep intflg,f0
             **** ERROR   91
0614 FFFF  FFFF     405   fremstep intflg,r4
             **** ERROR   91
0618 FFFF  FFFF     406   fremstep intflg,@r4
             **** ERROR   91
061C FFFF  FFFF     407   fremstep sysflg,f0
             **** ERROR   91
0620 FFFF  FFFF     408   fremstep sysflg,r4
             **** ERROR   91
0624 FFFF  FFFF     409   fremstep sysflg,@r4
             **** ERROR   91
0628 FFFF  FFFF     410   fremstep cmpflg,f0
             **** ERROR   91
062C FFFF  FFFF     411   fremstep cmpflg,r4
             **** ERROR   91
0630 FFFF  FFFF     412   fremstep cmpflg,@r4
             **** ERROR   91
0634 FFFF  FFFF     413   fremstep inv,f0
             **** ERROR   91
0638 FFFF  FFFF     414   fremstep inv,r4
             **** ERROR   91
063C FFFF  FFFF     415   fremstep inv,@r4
             **** ERROR   91
0640 FFFF  FFFF     416   fremstep fov,f0
             **** ERROR   91
0644 FFFF  FFFF     417   fremstep fov,r4
             **** ERROR   91
0648 FFFF  FFFF     418   fremstep fov,@r4
             **** ERROR   91
064C FFFF  FFFF     419   fremstep un,f0
             **** ERROR   91
0650 FFFF  FFFF     420   fremstep un,r4
             **** ERROR   91
0654 FFFF  FFFF     421   fremstep un,@r4
             **** ERROR   91
0658 FFFF  FFFF     422   fremstep dz,f0
             **** ERROR   91
065C FFFF  FFFF     423   fremstep dz,r4
             **** ERROR   91
0660 FFFF  FFFF     424   fremstep dz,@r4
             **** ERROR   91
0664 FFFF  FFFF     425   fremstep inx,f0
             **** ERROR   91
0668 FFFF  FFFF     426   fremstep inx,r4
             **** ERROR   91
066C FFFF  FFFF     427   fremstep inx,@r4
             **** ERROR   91
0670 FFFF  FFFF     428   fremstep de,f0
             **** ERROR   91
0674 FFFF  FFFF     429   fremstep de,r4
             **** ERROR   91
0678 FFFF  FFFF     430   fremstep de,@r4
             **** ERROR   91
067C FFFF  FFFF     431   fremstep nan,f0
             **** ERROR   91
0680 FFFF  FFFF     432   fremstep nan,r4
             **** ERROR   91
0684 FFFF  FFFF     433   fremstep nan,@r4
             **** ERROR   91
0688 FFFF  FFFF     434   fremstep ix,f0
             **** ERROR   91
068C FFFF  FFFF     435   fremstep ix,r4
             **** ERROR   91
0690 FFFF  FFFF     436   fremstep ix,@r4
             **** ERROR   91
0694 FFFF  FFFF     437   fremstep inv fov,f0
             **** ERROR   91
0698 FFFF  FFFF     438   fremstep inv fov,r4
             **** ERROR   91
069C FFFF  FFFF     439   fremstep inv fov,@r4
             **** ERROR   91
06A0 FFFF  FFFF     440   fremstep un dz inx de nan ix,f0
             **** ERROR   91
06A4 FFFF  FFFF     441   fremstep un dz inx de nan ix,r4
             **** ERROR   91
06A8 FFFF  FFFF     442   fremstep un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fremstep rn,f0
             **** ERROR   91
06B0 FFFF  FFFF     444   fremstep rn,r4
             **** ERROR   91
06B4 FFFF  FFFF     445   fremstep rn,@r4
             **** ERROR   91
06B8 FFFF  FFFF     446   fremstep rz,f0
             **** ERROR   91
06BC FFFF  FFFF     447   fremstep rz,r4
             **** ERROR   91
06C0 FFFF  FFFF     448   fremstep rz,@r4
             **** ERROR   91
06C4 FFFF  FFFF     449   fremstep rp,f0
             **** ERROR   91
06C8 FFFF  FFFF     450   fremstep rp,r4
             **** ERROR   91
06CC FFFF  FFFF     451   fremstep rp,@r4
             **** ERROR   91
06D0 FFFF  FFFF     452   fremstep rm,f0
             **** ERROR   91
06D4 FFFF  FFFF     453   fremstep rm,r4
             **** ERROR   91
06D8 FFFF  FFFF     454   fremstep rm,@r4
             **** ERROR   91
06DC FFFF  FFFF     455   fremstep aff,f0
             **** ERROR   91
06E0 FFFF  FFFF     456   fremstep aff,r4
             **** ERROR   91
06E4 FFFF  FFFF     457   fremstep aff,@r4
             **** ERROR   91
06E8 FFFF  FFFF     458   fremstep proj,f0
             **** ERROR   91
06EC FFFF  FFFF     459   fremstep proj,r4
             **** ERROR   91
06F0 FFFF  FFFF     460   fremstep proj,@r4
             **** ERROR   91
06F4 FFFF  FFFF     461   fremstep rn aff,f0
             **** ERROR   91
06F8 FFFF  FFFF     462   fremstep rn aff,r4
             **** ERROR   91
06FC FFFF  FFFF     463   fremstep rn aff,@r4
             **** ERROR   91
0700 FFFF  FFFF     464   fremstep dbl,f0
             **** ERROR   91
0704 FFFF  FFFF     465   fremstep dbl,r4
             **** ERROR   91
0708 FFFF  FFFF     466   fremstep dbl,@r4
             **** ERROR   91
070C FFFF  FFFF     467   fremstep sgl,f0
             **** ERROR   91
0710 FFFF  FFFF     468   fremstep sgl,r4
             **** ERROR   91
0714 FFFF  FFFF     469   fremstep sgl,@r4
             **** ERROR   91
0718 FFFF  FFFF     470   fremstep flags,f0
             **** ERROR   91
071C FFFF  FFFF     471   fremstep flags,r4
             **** ERROR   91
0720 FFFF  FFFF     472   fremstep flags,@r4
             **** ERROR   91
0724 FFFF  FFFF     473   fremstep other,f0
             **** ERROR   91
0728 FFFF  FFFF     474   fremstep other,r4
             **** ERROR   91
072C FFFF  FFFF     475   fremstep other,@r4
             **** ERROR   91
0730 FFFF  FFFF     476   fremstep #2,f0
             **** ERROR   91
0734 FFFF  FFFF     477   fremstep #2,r4
             **** ERROR   91
0738 FFFF  FFFF     478   fremstep #2,@r4
             **** ERROR   91
073C FFFF  FFFF     479   fremstep rr4,f0
             **** ERROR   91
0740 FFFF  FFFF     480   fremstep rr4,r4
             **** ERROR   91
0744 FFFF  FFFF     481   fremstep rr4,@r4
             **** ERROR   91
0748 FFFF  FFFF     482   fremstep rh4,f0
             **** ERROR   91
074C FFFF  FFFF     483   fremstep rh4,r4
             **** ERROR   91
0750 FFFF  FFFF     484   fremstep rh4,@r4
             **** ERROR   91
0754 FFFF  FFFF     485   fremstep other(r4),f0
             **** ERROR   91
0758 FFFF  FFFF     486   fremstep other(r4),r4
             **** ERROR   91
075C FFFF  FFFF     487   fremstep other(r4),@r4
             **** ERROR   91
0760 FFFF  FFFF     488   fremstep r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0764 FFFF  FFFF     489   fremstep r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0768 FFFF  FFFF     490   fremstep r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
076C FFFF  FFFF     491   fremstep r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0770 FFFF  FFFF     492   fremstep r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0774 FFFF  FFFF     493   fremstep r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     494   fremstep f0,f1,f2
             **** ERROR   91
077C FFFF  FFFF     495   fremstep f0,@r4,#2
             **** ERROR   91
0780 FFFF  FFFF     496   fremstep f0,r4,#4
             **** ERROR   91
0784 FFFF  FFFF     497   fremstep @r4,f0,#2
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 498 errors
Assembly complete
