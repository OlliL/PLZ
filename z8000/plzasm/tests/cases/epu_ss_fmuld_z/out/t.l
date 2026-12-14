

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
0000 FFFF  FFFF      16   fmuld
             **** ERROR   91
0004 FFFF  FFFF      17   fmuld f0
             **** ERROR   91
0008 FFFF  FFFF      18   fmuld f7
             **** ERROR   91
000C FFFF  FFFF      19   fmuld ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fmuld ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fmuld r4
             **** ERROR   91
0018 FFFF  FFFF      22   fmuld rr4
             **** ERROR   91
001C FFFF  FFFF      23   fmuld rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fmuld rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fmuld @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fmuld @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fmuld #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fmuld #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fmuld #2
             **** ERROR   91
0038 FFFF  FFFF      30   fmuld other
             **** ERROR   91
003C FFFF  FFFF      31   fmuld other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fmuld r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fmuld r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fmuld |other|
             **** ERROR   91
004C FFFF  FFFF      35   fmuld scon
             **** ERROR   91
0050 FFFF  FFFF      36   fmuld pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fmuld pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fmuld traps
             **** ERROR   91
005C FFFF  FFFF      39   fmuld fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fmuld user
             **** ERROR   91
0064 FFFF  FFFF      41   fmuld fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fmuld fop2
             **** ERROR   91
006C FFFF  FFFF      43   fmuld ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fmuld invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fmuld intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fmuld sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fmuld cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fmuld inv
             **** ERROR   91
0084 FFFF  FFFF      49   fmuld fov
             **** ERROR   91
0088 FFFF  FFFF      50   fmuld un
             **** ERROR   91
008C FFFF  FFFF      51   fmuld dz
             **** ERROR   91
0090 FFFF  FFFF      52   fmuld inx
             **** ERROR   91
0094 FFFF  FFFF      53   fmuld de
             **** ERROR   91
0098 FFFF  FFFF      54   fmuld nan
             **** ERROR   91
009C FFFF  FFFF      55   fmuld ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fmuld inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fmuld un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fmuld rn
             **** ERROR   91
00AC FFFF  FFFF      59   fmuld rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fmuld rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fmuld rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fmuld aff
             **** ERROR   91
00BC FFFF  FFFF      63   fmuld proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fmuld rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fmuld dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fmuld sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fmuld flags
             **** ERROR   91
00D0 8E04  40B0      68   fmuld f0,f0
00D4 8E04  47B0      69   fmuld f0,f7
00D8 FFFF  FFFF      70   fmuld f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fmuld f0,ff6
             **** ERROR   91
00E0 8F08  44B3      72   fmuld f0,r4
00E4 FFFF  FFFF      73   fmuld f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fmuld f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fmuld f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fmuld f0,@r4
             **** ERROR   91
00F4 0F44  40B3      77   fmuld f0,@rr4
00F8 FFFF  FFFF      78   fmuld f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fmuld f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fmuld f0,#2
             **** ERROR   91
0104 4F04  40B3      81   fmuld f0,other
0108 8100' 0000' 
010C 4F44  40B3      82   fmuld f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fmuld f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fmuld f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  40B3      85   fmuld f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fmuld f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fmuld f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fmuld f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fmuld f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fmuld f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fmuld f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fmuld f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fmuld f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fmuld f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fmuld f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fmuld f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fmuld f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fmuld f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fmuld f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fmuld f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fmuld f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fmuld f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fmuld f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fmuld f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fmuld f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fmuld f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fmuld f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fmuld f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fmuld f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fmuld f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fmuld f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fmuld f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fmuld f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fmuld f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fmuld f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fmuld f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fmuld f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fmuld f0,flags
             **** ERROR   91
01A6 8E74  40B0     119   fmuld f7,f0
01AA 8E74  47B0     120   fmuld f7,f7
01AE FFFF  FFFF     121   fmuld f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fmuld f7,ff6
             **** ERROR   91
01B6 8F78  44B3     123   fmuld f7,r4
01BA FFFF  FFFF     124   fmuld f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fmuld f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fmuld f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fmuld f7,@r4
             **** ERROR   91
01CA 0F44  47B3     128   fmuld f7,@rr4
01CE FFFF  FFFF     129   fmuld f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fmuld f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fmuld f7,#2
             **** ERROR   91
01DA 4F04  47B3     132   fmuld f7,other
01DE 8100' 0000' 
01E2 4F44  47B3     133   fmuld f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fmuld f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fmuld f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  47B3     136   fmuld f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fmuld f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fmuld f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fmuld f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fmuld f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fmuld f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fmuld f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fmuld f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fmuld f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fmuld f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fmuld f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fmuld f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fmuld f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fmuld f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fmuld f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fmuld f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fmuld f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fmuld f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fmuld f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fmuld f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fmuld f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fmuld f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fmuld f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fmuld f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fmuld f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fmuld f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fmuld f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fmuld f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fmuld f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fmuld f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fmuld f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fmuld f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fmuld f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fmuld f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fmuld ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fmuld ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fmuld ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fmuld ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fmuld ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fmuld ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fmuld ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fmuld ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fmuld ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fmuld ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fmuld ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fmuld ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fmuld ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fmuld ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fmuld ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fmuld ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fmuld ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fmuld ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fmuld ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fmuld ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fmuld ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fmuld ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fmuld ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fmuld ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fmuld ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fmuld ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fmuld ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fmuld ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fmuld ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fmuld ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fmuld ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fmuld ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fmuld ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fmuld ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fmuld ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fmuld ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fmuld ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fmuld ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fmuld ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fmuld ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fmuld ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fmuld ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fmuld ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fmuld ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fmuld ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fmuld ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fmuld ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fmuld ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fmuld ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fmuld ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fmuld ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fmuld ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fmuld ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fmuld ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fmuld ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fmuld ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fmuld ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fmuld ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fmuld ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fmuld ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fmuld ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fmuld ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fmuld ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fmuld ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fmuld ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fmuld ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fmuld ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fmuld ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fmuld ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fmuld ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fmuld ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fmuld ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fmuld ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fmuld ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fmuld ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fmuld ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fmuld ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fmuld ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fmuld ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fmuld ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fmuld ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fmuld ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fmuld ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fmuld ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fmuld ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fmuld ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fmuld ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fmuld ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fmuld ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fmuld ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fmuld ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fmuld ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fmuld ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fmuld ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fmuld ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fmuld ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fmuld ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fmuld ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fmuld ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fmuld ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fmuld ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fmuld ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fmuld r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fmuld r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fmuld r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fmuld r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fmuld r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fmuld r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fmuld r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fmuld r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fmuld r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fmuld r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fmuld r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fmuld r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fmuld r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fmuld r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fmuld r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fmuld r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fmuld r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fmuld r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fmuld r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fmuld r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fmuld r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fmuld r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fmuld r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fmuld r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fmuld r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fmuld r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fmuld r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fmuld r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fmuld r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fmuld r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fmuld r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fmuld r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fmuld r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fmuld r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fmuld r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fmuld r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fmuld r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fmuld r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fmuld r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fmuld r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fmuld r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fmuld r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fmuld r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fmuld r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fmuld r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fmuld r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fmuld r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fmuld r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fmuld r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fmuld r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fmuld r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fmuld @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fmuld @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fmuld @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fmuld @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fmuld @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fmuld @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fmuld @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fmuld @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fmuld @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fmuld @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fmuld @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fmuld @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fmuld @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fmuld @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fmuld @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fmuld @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fmuld @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fmuld @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fmuld @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fmuld @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fmuld @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fmuld @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fmuld @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fmuld @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fmuld @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fmuld @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fmuld @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fmuld @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fmuld @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fmuld @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fmuld @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fmuld @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fmuld @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fmuld @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fmuld @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fmuld @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fmuld @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fmuld @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fmuld @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fmuld @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fmuld @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fmuld @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fmuld @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fmuld @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fmuld @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fmuld @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fmuld @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fmuld @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fmuld @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fmuld @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fmuld @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fmuld scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fmuld scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fmuld scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fmuld pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fmuld pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fmuld pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fmuld pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fmuld pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fmuld pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fmuld traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fmuld traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fmuld traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fmuld fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fmuld fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fmuld fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fmuld user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fmuld user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fmuld user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fmuld fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fmuld fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fmuld fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fmuld fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fmuld fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fmuld fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fmuld ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fmuld ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fmuld ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fmuld invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fmuld invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fmuld invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fmuld intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fmuld intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fmuld intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fmuld sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fmuld sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fmuld sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fmuld cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fmuld cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fmuld cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fmuld inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fmuld inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fmuld inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fmuld fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fmuld fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fmuld fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fmuld un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fmuld un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fmuld un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fmuld dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fmuld dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fmuld dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fmuld inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fmuld inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fmuld inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fmuld de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fmuld de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fmuld de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fmuld nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fmuld nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fmuld nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fmuld ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fmuld ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fmuld ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fmuld inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fmuld inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fmuld inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fmuld un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fmuld un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fmuld un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fmuld rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fmuld rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fmuld rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fmuld rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fmuld rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fmuld rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fmuld rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fmuld rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fmuld rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fmuld rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fmuld rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fmuld rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fmuld aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fmuld aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fmuld aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fmuld proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fmuld proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fmuld proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fmuld rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fmuld rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fmuld rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fmuld dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fmuld dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fmuld dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fmuld sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fmuld sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fmuld sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fmuld flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fmuld flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fmuld flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fmuld other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fmuld other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fmuld other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fmuld #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fmuld #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fmuld #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fmuld rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fmuld rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fmuld rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fmuld rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fmuld rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fmuld rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fmuld other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fmuld other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fmuld other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fmuld r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fmuld r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fmuld r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fmuld r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fmuld r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fmuld r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fmuld f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fmuld f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fmuld f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fmuld @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 03  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
