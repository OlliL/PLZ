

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
0000 FFFF  FFFF      16   fldctl
             **** ERROR   91
0004 FFFF  FFFF      17   fldctl f0
             **** ERROR   91
0008 FFFF  FFFF      18   fldctl f7
             **** ERROR   91
000C FFFF  FFFF      19   fldctl ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fldctl ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fldctl r4
             **** ERROR   91
0018 FFFF  FFFF      22   fldctl rr4
             **** ERROR   91
001C FFFF  FFFF      23   fldctl rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fldctl rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fldctl @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fldctl @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fldctl #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fldctl #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fldctl #2
             **** ERROR   91
0038 FFFF  FFFF      30   fldctl other
             **** ERROR   91
003C FFFF  FFFF      31   fldctl other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fldctl r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fldctl r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fldctl |other|
             **** ERROR   91
004C FFFF  FFFF      35   fldctl scon
             **** ERROR   91
0050 FFFF  FFFF      36   fldctl pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fldctl pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fldctl traps
             **** ERROR   91
005C FFFF  FFFF      39   fldctl fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fldctl user
             **** ERROR   91
0064 FFFF  FFFF      41   fldctl fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fldctl fop2
             **** ERROR   91
006C FFFF  FFFF      43   fldctl ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fldctl invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fldctl intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fldctl sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fldctl cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fldctl inv
             **** ERROR   91
0084 FFFF  FFFF      49   fldctl fov
             **** ERROR   91
0088 FFFF  FFFF      50   fldctl un
             **** ERROR   91
008C FFFF  FFFF      51   fldctl dz
             **** ERROR   91
0090 FFFF  FFFF      52   fldctl inx
             **** ERROR   91
0094 FFFF  FFFF      53   fldctl de
             **** ERROR   91
0098 FFFF  FFFF      54   fldctl nan
             **** ERROR   91
009C FFFF  FFFF      55   fldctl ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fldctl inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fldctl un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fldctl rn
             **** ERROR   91
00AC FFFF  FFFF      59   fldctl rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fldctl rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fldctl rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fldctl aff
             **** ERROR   91
00BC FFFF  FFFF      63   fldctl proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fldctl rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fldctl dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fldctl sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fldctl flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fldctl f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      69   fldctl f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      70   fldctl f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fldctl f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      72   fldctl f0,r4
             **** ERROR   91
00E4 FFFF  FFFF      73   fldctl f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fldctl f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fldctl f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fldctl f0,@r4
             **** ERROR   91
00F4 FFFF  FFFF      77   fldctl f0,@rr4
             **** ERROR   91
00F8 FFFF  FFFF      78   fldctl f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fldctl f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fldctl f0,#2
             **** ERROR   91
0104 FFFF  FFFF      81   fldctl f0,other
             **** ERROR   91
0108 FFFF  FFFF      82   fldctl f0,other(r4)
             **** ERROR   91
010C FFFF  FFFF      83   fldctl f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0110 FFFF  FFFF      84   fldctl f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
0114 FFFF  FFFF      85   fldctl f0,|other|
             **** ERROR   91
0118 FFFF  FFFF      86   fldctl f0,scon
             **** ERROR   91
011C FFFF  FFFF      87   fldctl f0,pc1
             **** ERROR   91
0120 FFFF  FFFF      88   fldctl f0,pc2
             **** ERROR   91
0124 FFFF  FFFF      89   fldctl f0,traps
             **** ERROR   91
0128 FFFF  FFFF      90   fldctl f0,fflags
             **** ERROR   91
012C FFFF  FFFF      91   fldctl f0,user
             **** ERROR   91
0130 FFFF  FFFF      92   fldctl f0,fop1
             **** ERROR   91
0134 FFFF  FFFF      93   fldctl f0,fop2
             **** ERROR   91
0138 FFFF  FFFF      94   fldctl f0,ouflg
             **** ERROR   91
013C FFFF  FFFF      95   fldctl f0,invflg
             **** ERROR   91
0140 FFFF  FFFF      96   fldctl f0,intflg
             **** ERROR   91
0144 FFFF  FFFF      97   fldctl f0,sysflg
             **** ERROR   91
0148 FFFF  FFFF      98   fldctl f0,cmpflg
             **** ERROR   91
014C FFFF  FFFF      99   fldctl f0,inv
             **** ERROR   91
0150 FFFF  FFFF     100   fldctl f0,fov
             **** ERROR   91
0154 FFFF  FFFF     101   fldctl f0,un
             **** ERROR   91
0158 FFFF  FFFF     102   fldctl f0,dz
             **** ERROR   91
015C FFFF  FFFF     103   fldctl f0,inx
             **** ERROR   91
0160 FFFF  FFFF     104   fldctl f0,de
             **** ERROR   91
0164 FFFF  FFFF     105   fldctl f0,nan
             **** ERROR   91
0168 FFFF  FFFF     106   fldctl f0,ix
             **** ERROR   91
016C FFFF  FFFF     107   fldctl f0,inv fov
             **** ERROR   91
0170 FFFF  FFFF     108   fldctl f0,un dz inx de nan ix
             **** ERROR   91
0174 FFFF  FFFF     109   fldctl f0,rn
             **** ERROR   91
0178 FFFF  FFFF     110   fldctl f0,rz
             **** ERROR   91
017C FFFF  FFFF     111   fldctl f0,rp
             **** ERROR   91
0180 FFFF  FFFF     112   fldctl f0,rm
             **** ERROR   91
0184 FFFF  FFFF     113   fldctl f0,aff
             **** ERROR   91
0188 FFFF  FFFF     114   fldctl f0,proj
             **** ERROR   91
018C FFFF  FFFF     115   fldctl f0,rn aff
             **** ERROR   91
0190 FFFF  FFFF     116   fldctl f0,dbl
             **** ERROR   91
0194 FFFF  FFFF     117   fldctl f0,sgl
             **** ERROR   91
0198 FFFF  FFFF     118   fldctl f0,flags
             **** ERROR   91
019C FFFF  FFFF     119   fldctl f7,f0
             **** ERROR   91
01A0 FFFF  FFFF     120   fldctl f7,f7
             **** ERROR   91
01A4 FFFF  FFFF     121   fldctl f7,ff0
             **** ERROR   91
01A8 FFFF  FFFF     122   fldctl f7,ff6
             **** ERROR   91
01AC FFFF  FFFF     123   fldctl f7,r4
             **** ERROR   91
01B0 FFFF  FFFF     124   fldctl f7,rr4
             **** ERROR   91
01B4 FFFF  FFFF     125   fldctl f7,rh4
             **** ERROR   91
01B8 FFFF  FFFF     126   fldctl f7,rq4
             **** ERROR   91
01BC FFFF  FFFF     127   fldctl f7,@r4
             **** ERROR   91
01C0 FFFF  FFFF     128   fldctl f7,@rr4
             **** ERROR   91
01C4 FFFF  FFFF     129   fldctl f7,#%4120
             **** ERROR   91
01C8 FFFF  FFFF     130   fldctl f7,#%41200000
             **** ERROR   91
01CC FFFF  FFFF     131   fldctl f7,#2
             **** ERROR   91
01D0 FFFF  FFFF     132   fldctl f7,other
             **** ERROR   91
01D4 FFFF  FFFF     133   fldctl f7,other(r4)
             **** ERROR   91
01D8 FFFF  FFFF     134   fldctl f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01DC FFFF  FFFF     135   fldctl f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01E0 FFFF  FFFF     136   fldctl f7,|other|
             **** ERROR   91
01E4 FFFF  FFFF     137   fldctl f7,scon
             **** ERROR   91
01E8 FFFF  FFFF     138   fldctl f7,pc1
             **** ERROR   91
01EC FFFF  FFFF     139   fldctl f7,pc2
             **** ERROR   91
01F0 FFFF  FFFF     140   fldctl f7,traps
             **** ERROR   91
01F4 FFFF  FFFF     141   fldctl f7,fflags
             **** ERROR   91
01F8 FFFF  FFFF     142   fldctl f7,user
             **** ERROR   91
01FC FFFF  FFFF     143   fldctl f7,fop1
             **** ERROR   91
0200 FFFF  FFFF     144   fldctl f7,fop2
             **** ERROR   91
0204 FFFF  FFFF     145   fldctl f7,ouflg
             **** ERROR   91
0208 FFFF  FFFF     146   fldctl f7,invflg
             **** ERROR   91
020C FFFF  FFFF     147   fldctl f7,intflg
             **** ERROR   91
0210 FFFF  FFFF     148   fldctl f7,sysflg
             **** ERROR   91
0214 FFFF  FFFF     149   fldctl f7,cmpflg
             **** ERROR   91
0218 FFFF  FFFF     150   fldctl f7,inv
             **** ERROR   91
021C FFFF  FFFF     151   fldctl f7,fov
             **** ERROR   91
0220 FFFF  FFFF     152   fldctl f7,un
             **** ERROR   91
0224 FFFF  FFFF     153   fldctl f7,dz
             **** ERROR   91
0228 FFFF  FFFF     154   fldctl f7,inx
             **** ERROR   91
022C FFFF  FFFF     155   fldctl f7,de
             **** ERROR   91
0230 FFFF  FFFF     156   fldctl f7,nan
             **** ERROR   91
0234 FFFF  FFFF     157   fldctl f7,ix
             **** ERROR   91
0238 FFFF  FFFF     158   fldctl f7,inv fov
             **** ERROR   91
023C FFFF  FFFF     159   fldctl f7,un dz inx de nan ix
             **** ERROR   91
0240 FFFF  FFFF     160   fldctl f7,rn
             **** ERROR   91
0244 FFFF  FFFF     161   fldctl f7,rz
             **** ERROR   91
0248 FFFF  FFFF     162   fldctl f7,rp
             **** ERROR   91
024C FFFF  FFFF     163   fldctl f7,rm
             **** ERROR   91
0250 FFFF  FFFF     164   fldctl f7,aff
             **** ERROR   91
0254 FFFF  FFFF     165   fldctl f7,proj
             **** ERROR   91
0258 FFFF  FFFF     166   fldctl f7,rn aff
             **** ERROR   91
025C FFFF  FFFF     167   fldctl f7,dbl
             **** ERROR   91
0260 FFFF  FFFF     168   fldctl f7,sgl
             **** ERROR   91
0264 FFFF  FFFF     169   fldctl f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fldctl ff0,f0
             **** ERROR   91
026C FFFF  FFFF     171   fldctl ff0,f7
             **** ERROR   91
0270 FFFF  FFFF     172   fldctl ff0,ff0
             **** ERROR   91
0274 FFFF  FFFF     173   fldctl ff0,ff6
             **** ERROR   91
0278 FFFF  FFFF     174   fldctl ff0,r4
             **** ERROR   91
027C FFFF  FFFF     175   fldctl ff0,rr4
             **** ERROR   91
0280 FFFF  FFFF     176   fldctl ff0,rh4
             **** ERROR   91
0284 FFFF  FFFF     177   fldctl ff0,rq4
             **** ERROR   91
0288 FFFF  FFFF     178   fldctl ff0,@r4
             **** ERROR   91
028C FFFF  FFFF     179   fldctl ff0,@rr4
             **** ERROR   91
0290 FFFF  FFFF     180   fldctl ff0,#%4120
             **** ERROR   91
0294 FFFF  FFFF     181   fldctl ff0,#%41200000
             **** ERROR   91
0298 FFFF  FFFF     182   fldctl ff0,#2
             **** ERROR   91
029C FFFF  FFFF     183   fldctl ff0,other
             **** ERROR   91
02A0 FFFF  FFFF     184   fldctl ff0,other(r4)
             **** ERROR   91
02A4 FFFF  FFFF     185   fldctl ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02A8 FFFF  FFFF     186   fldctl ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02AC FFFF  FFFF     187   fldctl ff0,|other|
             **** ERROR   91
02B0 FFFF  FFFF     188   fldctl ff0,scon
             **** ERROR   91
02B4 FFFF  FFFF     189   fldctl ff0,pc1
             **** ERROR   91
02B8 FFFF  FFFF     190   fldctl ff0,pc2
             **** ERROR   91
02BC FFFF  FFFF     191   fldctl ff0,traps
             **** ERROR   91
02C0 FFFF  FFFF     192   fldctl ff0,fflags
             **** ERROR   91
02C4 FFFF  FFFF     193   fldctl ff0,user
             **** ERROR   91
02C8 FFFF  FFFF     194   fldctl ff0,fop1
             **** ERROR   91
02CC FFFF  FFFF     195   fldctl ff0,fop2
             **** ERROR   91
02D0 FFFF  FFFF     196   fldctl ff0,ouflg
             **** ERROR   91
02D4 FFFF  FFFF     197   fldctl ff0,invflg
             **** ERROR   91
02D8 FFFF  FFFF     198   fldctl ff0,intflg
             **** ERROR   91
02DC FFFF  FFFF     199   fldctl ff0,sysflg
             **** ERROR   91
02E0 FFFF  FFFF     200   fldctl ff0,cmpflg
             **** ERROR   91
02E4 FFFF  FFFF     201   fldctl ff0,inv
             **** ERROR   91
02E8 FFFF  FFFF     202   fldctl ff0,fov
             **** ERROR   91
02EC FFFF  FFFF     203   fldctl ff0,un
             **** ERROR   91
02F0 FFFF  FFFF     204   fldctl ff0,dz
             **** ERROR   91
02F4 FFFF  FFFF     205   fldctl ff0,inx
             **** ERROR   91
02F8 FFFF  FFFF     206   fldctl ff0,de
             **** ERROR   91
02FC FFFF  FFFF     207   fldctl ff0,nan
             **** ERROR   91
0300 FFFF  FFFF     208   fldctl ff0,ix
             **** ERROR   91
0304 FFFF  FFFF     209   fldctl ff0,inv fov
             **** ERROR   91
0308 FFFF  FFFF     210   fldctl ff0,un dz inx de nan ix
             **** ERROR   91
030C FFFF  FFFF     211   fldctl ff0,rn
             **** ERROR   91
0310 FFFF  FFFF     212   fldctl ff0,rz
             **** ERROR   91
0314 FFFF  FFFF     213   fldctl ff0,rp
             **** ERROR   91
0318 FFFF  FFFF     214   fldctl ff0,rm
             **** ERROR   91
031C FFFF  FFFF     215   fldctl ff0,aff
             **** ERROR   91
0320 FFFF  FFFF     216   fldctl ff0,proj
             **** ERROR   91
0324 FFFF  FFFF     217   fldctl ff0,rn aff
             **** ERROR   91
0328 FFFF  FFFF     218   fldctl ff0,dbl
             **** ERROR   91
032C FFFF  FFFF     219   fldctl ff0,sgl
             **** ERROR   91
0330 FFFF  FFFF     220   fldctl ff0,flags
             **** ERROR   91
0334 FFFF  FFFF     221   fldctl ff6,f0
             **** ERROR   91
0338 FFFF  FFFF     222   fldctl ff6,f7
             **** ERROR   91
033C FFFF  FFFF     223   fldctl ff6,ff0
             **** ERROR   91
0340 FFFF  FFFF     224   fldctl ff6,ff6
             **** ERROR   91
0344 FFFF  FFFF     225   fldctl ff6,r4
             **** ERROR   91
0348 FFFF  FFFF     226   fldctl ff6,rr4
             **** ERROR   91
034C FFFF  FFFF     227   fldctl ff6,rh4
             **** ERROR   91
0350 FFFF  FFFF     228   fldctl ff6,rq4
             **** ERROR   91
0354 FFFF  FFFF     229   fldctl ff6,@r4
             **** ERROR   91
0358 FFFF  FFFF     230   fldctl ff6,@rr4
             **** ERROR   91
035C FFFF  FFFF     231   fldctl ff6,#%4120
             **** ERROR   91
0360 FFFF  FFFF     232   fldctl ff6,#%41200000
             **** ERROR   91
0364 FFFF  FFFF     233   fldctl ff6,#2
             **** ERROR   91
0368 FFFF  FFFF     234   fldctl ff6,other
             **** ERROR   91
036C FFFF  FFFF     235   fldctl ff6,other(r4)
             **** ERROR   91
0370 FFFF  FFFF     236   fldctl ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0374 FFFF  FFFF     237   fldctl ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
0378 FFFF  FFFF     238   fldctl ff6,|other|
             **** ERROR   91
037C FFFF  FFFF     239   fldctl ff6,scon
             **** ERROR   91
0380 FFFF  FFFF     240   fldctl ff6,pc1
             **** ERROR   91
0384 FFFF  FFFF     241   fldctl ff6,pc2
             **** ERROR   91
0388 FFFF  FFFF     242   fldctl ff6,traps
             **** ERROR   91
038C FFFF  FFFF     243   fldctl ff6,fflags
             **** ERROR   91
0390 FFFF  FFFF     244   fldctl ff6,user
             **** ERROR   91
0394 FFFF  FFFF     245   fldctl ff6,fop1
             **** ERROR   91
0398 FFFF  FFFF     246   fldctl ff6,fop2
             **** ERROR   91
039C FFFF  FFFF     247   fldctl ff6,ouflg
             **** ERROR   91
03A0 FFFF  FFFF     248   fldctl ff6,invflg
             **** ERROR   91
03A4 FFFF  FFFF     249   fldctl ff6,intflg
             **** ERROR   91
03A8 FFFF  FFFF     250   fldctl ff6,sysflg
             **** ERROR   91
03AC FFFF  FFFF     251   fldctl ff6,cmpflg
             **** ERROR   91
03B0 FFFF  FFFF     252   fldctl ff6,inv
             **** ERROR   91
03B4 FFFF  FFFF     253   fldctl ff6,fov
             **** ERROR   91
03B8 FFFF  FFFF     254   fldctl ff6,un
             **** ERROR   91
03BC FFFF  FFFF     255   fldctl ff6,dz
             **** ERROR   91
03C0 FFFF  FFFF     256   fldctl ff6,inx
             **** ERROR   91
03C4 FFFF  FFFF     257   fldctl ff6,de
             **** ERROR   91
03C8 FFFF  FFFF     258   fldctl ff6,nan
             **** ERROR   91
03CC FFFF  FFFF     259   fldctl ff6,ix
             **** ERROR   91
03D0 FFFF  FFFF     260   fldctl ff6,inv fov
             **** ERROR   91
03D4 FFFF  FFFF     261   fldctl ff6,un dz inx de nan ix
             **** ERROR   91
03D8 FFFF  FFFF     262   fldctl ff6,rn
             **** ERROR   91
03DC FFFF  FFFF     263   fldctl ff6,rz
             **** ERROR   91
03E0 FFFF  FFFF     264   fldctl ff6,rp
             **** ERROR   91
03E4 FFFF  FFFF     265   fldctl ff6,rm
             **** ERROR   91
03E8 FFFF  FFFF     266   fldctl ff6,aff
             **** ERROR   91
03EC FFFF  FFFF     267   fldctl ff6,proj
             **** ERROR   91
03F0 FFFF  FFFF     268   fldctl ff6,rn aff
             **** ERROR   91
03F4 FFFF  FFFF     269   fldctl ff6,dbl
             **** ERROR   91
03F8 FFFF  FFFF     270   fldctl ff6,sgl
             **** ERROR   91
03FC FFFF  FFFF     271   fldctl ff6,flags
             **** ERROR   91
0400 FFFF  FFFF     272   fldctl r4,f0
             **** ERROR   91
0404 FFFF  FFFF     273   fldctl r4,f7
             **** ERROR   91
0408 FFFF  FFFF     274   fldctl r4,ff0
             **** ERROR   91
040C FFFF  FFFF     275   fldctl r4,ff6
             **** ERROR   91
0410 FFFF  FFFF     276   fldctl r4,r4
             **** ERROR   91
0414 FFFF  FFFF     277   fldctl r4,rr4
             **** ERROR   91
0418 FFFF  FFFF     278   fldctl r4,rh4
             **** ERROR   91
041C FFFF  FFFF     279   fldctl r4,rq4
             **** ERROR   91
0420 FFFF  FFFF     280   fldctl r4,@r4
             **** ERROR   91
0424 FFFF  FFFF     281   fldctl r4,@rr4
             **** ERROR   91
0428 FFFF  FFFF     282   fldctl r4,#%4120
             **** ERROR   91
042C FFFF  FFFF     283   fldctl r4,#%41200000
             **** ERROR   91
0430 FFFF  FFFF     284   fldctl r4,#2
             **** ERROR   91
0434 FFFF  FFFF     285   fldctl r4,other
             **** ERROR   91
0438 FFFF  FFFF     286   fldctl r4,other(r4)
             **** ERROR   91
043C FFFF  FFFF     287   fldctl r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0440 FFFF  FFFF     288   fldctl r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0444 FFFF  FFFF     289   fldctl r4,|other|
             **** ERROR   91
0448 FFFF  FFFF     290   fldctl r4,scon
             **** ERROR   91
044C FFFF  FFFF     291   fldctl r4,pc1
             **** ERROR   91
0450 FFFF  FFFF     292   fldctl r4,pc2
             **** ERROR   91
0454 FFFF  FFFF     293   fldctl r4,traps
             **** ERROR   91
0458 FFFF  FFFF     294   fldctl r4,fflags
             **** ERROR   91
045C FFFF  FFFF     295   fldctl r4,user
             **** ERROR   91
0460 FFFF  FFFF     296   fldctl r4,fop1
             **** ERROR   91
0464 FFFF  FFFF     297   fldctl r4,fop2
             **** ERROR   91
0468 FFFF  FFFF     298   fldctl r4,ouflg
             **** ERROR   91
046C FFFF  FFFF     299   fldctl r4,invflg
             **** ERROR   91
0470 FFFF  FFFF     300   fldctl r4,intflg
             **** ERROR   91
0474 FFFF  FFFF     301   fldctl r4,sysflg
             **** ERROR   91
0478 FFFF  FFFF     302   fldctl r4,cmpflg
             **** ERROR   91
047C FFFF  FFFF     303   fldctl r4,inv
             **** ERROR   91
0480 FFFF  FFFF     304   fldctl r4,fov
             **** ERROR   91
0484 FFFF  FFFF     305   fldctl r4,un
             **** ERROR   91
0488 FFFF  FFFF     306   fldctl r4,dz
             **** ERROR   91
048C FFFF  FFFF     307   fldctl r4,inx
             **** ERROR   91
0490 FFFF  FFFF     308   fldctl r4,de
             **** ERROR   91
0494 FFFF  FFFF     309   fldctl r4,nan
             **** ERROR   91
0498 FFFF  FFFF     310   fldctl r4,ix
             **** ERROR   91
049C FFFF  FFFF     311   fldctl r4,inv fov
             **** ERROR   91
04A0 FFFF  FFFF     312   fldctl r4,un dz inx de nan ix
             **** ERROR   91
04A4 FFFF  FFFF     313   fldctl r4,rn
             **** ERROR   91
04A8 FFFF  FFFF     314   fldctl r4,rz
             **** ERROR   91
04AC FFFF  FFFF     315   fldctl r4,rp
             **** ERROR   91
04B0 FFFF  FFFF     316   fldctl r4,rm
             **** ERROR   91
04B4 FFFF  FFFF     317   fldctl r4,aff
             **** ERROR   91
04B8 FFFF  FFFF     318   fldctl r4,proj
             **** ERROR   91
04BC FFFF  FFFF     319   fldctl r4,rn aff
             **** ERROR   91
04C0 FFFF  FFFF     320   fldctl r4,dbl
             **** ERROR   91
04C4 FFFF  FFFF     321   fldctl r4,sgl
             **** ERROR   91
04C8 FFFF  FFFF     322   fldctl r4,flags
             **** ERROR   91
04CC FFFF  FFFF     323   fldctl @r4,f0
             **** ERROR   91
04D0 FFFF  FFFF     324   fldctl @r4,f7
             **** ERROR   91
04D4 FFFF  FFFF     325   fldctl @r4,ff0
             **** ERROR   91
04D8 FFFF  FFFF     326   fldctl @r4,ff6
             **** ERROR   91
04DC FFFF  FFFF     327   fldctl @r4,r4
             **** ERROR   91
04E0 FFFF  FFFF     328   fldctl @r4,rr4
             **** ERROR   91
04E4 FFFF  FFFF     329   fldctl @r4,rh4
             **** ERROR   91
04E8 FFFF  FFFF     330   fldctl @r4,rq4
             **** ERROR   91
04EC FFFF  FFFF     331   fldctl @r4,@r4
             **** ERROR   91
04F0 FFFF  FFFF     332   fldctl @r4,@rr4
             **** ERROR   91
04F4 FFFF  FFFF     333   fldctl @r4,#%4120
             **** ERROR   91
04F8 FFFF  FFFF     334   fldctl @r4,#%41200000
             **** ERROR   91
04FC FFFF  FFFF     335   fldctl @r4,#2
             **** ERROR   91
0500 FFFF  FFFF     336   fldctl @r4,other
             **** ERROR   91
0504 FFFF  FFFF     337   fldctl @r4,other(r4)
             **** ERROR   91
0508 FFFF  FFFF     338   fldctl @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
050C FFFF  FFFF     339   fldctl @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0510 FFFF  FFFF     340   fldctl @r4,|other|
             **** ERROR   91
0514 FFFF  FFFF     341   fldctl @r4,scon
             **** ERROR   91
0518 FFFF  FFFF     342   fldctl @r4,pc1
             **** ERROR   91
051C FFFF  FFFF     343   fldctl @r4,pc2
             **** ERROR   91
0520 FFFF  FFFF     344   fldctl @r4,traps
             **** ERROR   91
0524 FFFF  FFFF     345   fldctl @r4,fflags
             **** ERROR   91
0528 FFFF  FFFF     346   fldctl @r4,user
             **** ERROR   91
052C FFFF  FFFF     347   fldctl @r4,fop1
             **** ERROR   91
0530 FFFF  FFFF     348   fldctl @r4,fop2
             **** ERROR   91
0534 FFFF  FFFF     349   fldctl @r4,ouflg
             **** ERROR   91
0538 FFFF  FFFF     350   fldctl @r4,invflg
             **** ERROR   91
053C FFFF  FFFF     351   fldctl @r4,intflg
             **** ERROR   91
0540 FFFF  FFFF     352   fldctl @r4,sysflg
             **** ERROR   91
0544 FFFF  FFFF     353   fldctl @r4,cmpflg
             **** ERROR   91
0548 FFFF  FFFF     354   fldctl @r4,inv
             **** ERROR   91
054C FFFF  FFFF     355   fldctl @r4,fov
             **** ERROR   91
0550 FFFF  FFFF     356   fldctl @r4,un
             **** ERROR   91
0554 FFFF  FFFF     357   fldctl @r4,dz
             **** ERROR   91
0558 FFFF  FFFF     358   fldctl @r4,inx
             **** ERROR   91
055C FFFF  FFFF     359   fldctl @r4,de
             **** ERROR   91
0560 FFFF  FFFF     360   fldctl @r4,nan
             **** ERROR   91
0564 FFFF  FFFF     361   fldctl @r4,ix
             **** ERROR   91
0568 FFFF  FFFF     362   fldctl @r4,inv fov
             **** ERROR   91
056C FFFF  FFFF     363   fldctl @r4,un dz inx de nan ix
             **** ERROR   91
0570 FFFF  FFFF     364   fldctl @r4,rn
             **** ERROR   91
0574 FFFF  FFFF     365   fldctl @r4,rz
             **** ERROR   91
0578 FFFF  FFFF     366   fldctl @r4,rp
             **** ERROR   91
057C FFFF  FFFF     367   fldctl @r4,rm
             **** ERROR   91
0580 FFFF  FFFF     368   fldctl @r4,aff
             **** ERROR   91
0584 FFFF  FFFF     369   fldctl @r4,proj
             **** ERROR   91
0588 FFFF  FFFF     370   fldctl @r4,rn aff
             **** ERROR   91
058C FFFF  FFFF     371   fldctl @r4,dbl
             **** ERROR   91
0590 FFFF  FFFF     372   fldctl @r4,sgl
             **** ERROR   91
0594 FFFF  FFFF     373   fldctl @r4,flags
             **** ERROR   91
0598 FFFF  FFFF     374   fldctl scon,f0
             **** ERROR   91
059C FFFF  FFFF     375   fldctl scon,r4
             **** ERROR   91
05A0 FFFF  FFFF     376   fldctl scon,@r4
             **** ERROR   91
05A4 FFFF  FFFF     377   fldctl pc1,f0
             **** ERROR   91
05A8 FFFF  FFFF     378   fldctl pc1,r4
             **** ERROR   91
05AC FFFF  FFFF     379   fldctl pc1,@r4
             **** ERROR   91
05B0 FFFF  FFFF     380   fldctl pc2,f0
             **** ERROR   91
05B4 FFFF  FFFF     381   fldctl pc2,r4
             **** ERROR   91
05B8 FFFF  FFFF     382   fldctl pc2,@r4
             **** ERROR   91
05BC FFFF  FFFF     383   fldctl traps,f0
             **** ERROR   91
05C0 FFFF  FFFF     384   fldctl traps,r4
             **** ERROR   91
05C4 FFFF  FFFF     385   fldctl traps,@r4
             **** ERROR   91
05C8 FFFF  FFFF     386   fldctl fflags,f0
             **** ERROR   91
05CC FFFF  FFFF     387   fldctl fflags,r4
             **** ERROR   91
05D0 FFFF  FFFF     388   fldctl fflags,@r4
             **** ERROR   91
05D4 FFFF  FFFF     389   fldctl user,f0
             **** ERROR   91
05D8 FFFF  FFFF     390   fldctl user,r4
             **** ERROR   91
05DC FFFF  FFFF     391   fldctl user,@r4
             **** ERROR   91
05E0 FFFF  FFFF     392   fldctl fop1,f0
             **** ERROR   91
05E4 FFFF  FFFF     393   fldctl fop1,r4
             **** ERROR   91
05E8 FFFF  FFFF     394   fldctl fop1,@r4
             **** ERROR   91
05EC FFFF  FFFF     395   fldctl fop2,f0
             **** ERROR   91
05F0 FFFF  FFFF     396   fldctl fop2,r4
             **** ERROR   91
05F4 FFFF  FFFF     397   fldctl fop2,@r4
             **** ERROR   91
05F8 FFFF  FFFF     398   fldctl ouflg,f0
             **** ERROR   91
05FC FFFF  FFFF     399   fldctl ouflg,r4
             **** ERROR   91
0600 FFFF  FFFF     400   fldctl ouflg,@r4
             **** ERROR   91
0604 FFFF  FFFF     401   fldctl invflg,f0
             **** ERROR   91
0608 FFFF  FFFF     402   fldctl invflg,r4
             **** ERROR   91
060C FFFF  FFFF     403   fldctl invflg,@r4
             **** ERROR   91
0610 FFFF  FFFF     404   fldctl intflg,f0
             **** ERROR   91
0614 FFFF  FFFF     405   fldctl intflg,r4
             **** ERROR   91
0618 FFFF  FFFF     406   fldctl intflg,@r4
             **** ERROR   91
061C FFFF  FFFF     407   fldctl sysflg,f0
             **** ERROR   91
0620 FFFF  FFFF     408   fldctl sysflg,r4
             **** ERROR   91
0624 FFFF  FFFF     409   fldctl sysflg,@r4
             **** ERROR   91
0628 FFFF  FFFF     410   fldctl cmpflg,f0
             **** ERROR   91
062C FFFF  FFFF     411   fldctl cmpflg,r4
             **** ERROR   91
0630 FFFF  FFFF     412   fldctl cmpflg,@r4
             **** ERROR   91
0634 FFFF  FFFF     413   fldctl inv,f0
             **** ERROR   91
0638 FFFF  FFFF     414   fldctl inv,r4
             **** ERROR   91
063C FFFF  FFFF     415   fldctl inv,@r4
             **** ERROR   91
0640 FFFF  FFFF     416   fldctl fov,f0
             **** ERROR   91
0644 FFFF  FFFF     417   fldctl fov,r4
             **** ERROR   91
0648 FFFF  FFFF     418   fldctl fov,@r4
             **** ERROR   91
064C FFFF  FFFF     419   fldctl un,f0
             **** ERROR   91
0650 FFFF  FFFF     420   fldctl un,r4
             **** ERROR   91
0654 FFFF  FFFF     421   fldctl un,@r4
             **** ERROR   91
0658 FFFF  FFFF     422   fldctl dz,f0
             **** ERROR   91
065C FFFF  FFFF     423   fldctl dz,r4
             **** ERROR   91
0660 FFFF  FFFF     424   fldctl dz,@r4
             **** ERROR   91
0664 FFFF  FFFF     425   fldctl inx,f0
             **** ERROR   91
0668 FFFF  FFFF     426   fldctl inx,r4
             **** ERROR   91
066C FFFF  FFFF     427   fldctl inx,@r4
             **** ERROR   91
0670 FFFF  FFFF     428   fldctl de,f0
             **** ERROR   91
0674 FFFF  FFFF     429   fldctl de,r4
             **** ERROR   91
0678 FFFF  FFFF     430   fldctl de,@r4
             **** ERROR   91
067C FFFF  FFFF     431   fldctl nan,f0
             **** ERROR   91
0680 FFFF  FFFF     432   fldctl nan,r4
             **** ERROR   91
0684 FFFF  FFFF     433   fldctl nan,@r4
             **** ERROR   91
0688 FFFF  FFFF     434   fldctl ix,f0
             **** ERROR   91
068C FFFF  FFFF     435   fldctl ix,r4
             **** ERROR   91
0690 FFFF  FFFF     436   fldctl ix,@r4
             **** ERROR   91
0694 FFFF  FFFF     437   fldctl inv fov,f0
             **** ERROR   91
0698 FFFF  FFFF     438   fldctl inv fov,r4
             **** ERROR   91
069C FFFF  FFFF     439   fldctl inv fov,@r4
             **** ERROR   91
06A0 FFFF  FFFF     440   fldctl un dz inx de nan ix,f0
             **** ERROR   91
06A4 FFFF  FFFF     441   fldctl un dz inx de nan ix,r4
             **** ERROR   91
06A8 FFFF  FFFF     442   fldctl un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fldctl rn,f0
             **** ERROR   91
06B0 FFFF  FFFF     444   fldctl rn,r4
             **** ERROR   91
06B4 FFFF  FFFF     445   fldctl rn,@r4
             **** ERROR   91
06B8 FFFF  FFFF     446   fldctl rz,f0
             **** ERROR   91
06BC FFFF  FFFF     447   fldctl rz,r4
             **** ERROR   91
06C0 FFFF  FFFF     448   fldctl rz,@r4
             **** ERROR   91
06C4 FFFF  FFFF     449   fldctl rp,f0
             **** ERROR   91
06C8 FFFF  FFFF     450   fldctl rp,r4
             **** ERROR   91
06CC FFFF  FFFF     451   fldctl rp,@r4
             **** ERROR   91
06D0 FFFF  FFFF     452   fldctl rm,f0
             **** ERROR   91
06D4 FFFF  FFFF     453   fldctl rm,r4
             **** ERROR   91
06D8 FFFF  FFFF     454   fldctl rm,@r4
             **** ERROR   91
06DC FFFF  FFFF     455   fldctl aff,f0
             **** ERROR   91
06E0 FFFF  FFFF     456   fldctl aff,r4
             **** ERROR   91
06E4 FFFF  FFFF     457   fldctl aff,@r4
             **** ERROR   91
06E8 FFFF  FFFF     458   fldctl proj,f0
             **** ERROR   91
06EC FFFF  FFFF     459   fldctl proj,r4
             **** ERROR   91
06F0 FFFF  FFFF     460   fldctl proj,@r4
             **** ERROR   91
06F4 FFFF  FFFF     461   fldctl rn aff,f0
             **** ERROR   91
06F8 FFFF  FFFF     462   fldctl rn aff,r4
             **** ERROR   91
06FC FFFF  FFFF     463   fldctl rn aff,@r4
             **** ERROR   91
0700 FFFF  FFFF     464   fldctl dbl,f0
             **** ERROR   91
0704 FFFF  FFFF     465   fldctl dbl,r4
             **** ERROR   91
0708 FFFF  FFFF     466   fldctl dbl,@r4
             **** ERROR   91
070C FFFF  FFFF     467   fldctl sgl,f0
             **** ERROR   91
0710 FFFF  FFFF     468   fldctl sgl,r4
             **** ERROR   91
0714 FFFF  FFFF     469   fldctl sgl,@r4
             **** ERROR   91
0718 FFFF  FFFF     470   fldctl flags,f0
             **** ERROR   91
071C FFFF  FFFF     471   fldctl flags,r4
             **** ERROR   91
0720 FFFF  FFFF     472   fldctl flags,@r4
             **** ERROR   91
0724 FFFF  FFFF     473   fldctl other,f0
             **** ERROR   91
0728 FFFF  FFFF     474   fldctl other,r4
             **** ERROR   91
072C FFFF  FFFF     475   fldctl other,@r4
             **** ERROR   91
0730 FFFF  FFFF     476   fldctl #2,f0
             **** ERROR   91
0734 FFFF  FFFF     477   fldctl #2,r4
             **** ERROR   91
0738 FFFF  FFFF     478   fldctl #2,@r4
             **** ERROR   91
073C FFFF  FFFF     479   fldctl rr4,f0
             **** ERROR   91
0740 FFFF  FFFF     480   fldctl rr4,r4
             **** ERROR   91
0744 FFFF  FFFF     481   fldctl rr4,@r4
             **** ERROR   91
0748 FFFF  FFFF     482   fldctl rh4,f0
             **** ERROR   91
074C FFFF  FFFF     483   fldctl rh4,r4
             **** ERROR   91
0750 FFFF  FFFF     484   fldctl rh4,@r4
             **** ERROR   91
0754 FFFF  FFFF     485   fldctl other(r4),f0
             **** ERROR   91
0758 FFFF  FFFF     486   fldctl other(r4),r4
             **** ERROR   91
075C FFFF  FFFF     487   fldctl other(r4),@r4
             **** ERROR   91
0760 FFFF  FFFF     488   fldctl r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0764 FFFF  FFFF     489   fldctl r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0768 FFFF  FFFF     490   fldctl r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
076C FFFF  FFFF     491   fldctl r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0770 FFFF  FFFF     492   fldctl r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0774 FFFF  FFFF     493   fldctl r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     494   fldctl f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fldctl f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fldctl f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fldctl @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 01  
078A                500 END tproc
                    501 END t

 506 errors
Assembly complete
