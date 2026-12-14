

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
0000 FFFF  FFFF      16   fmuls
             **** ERROR   91
0004 FFFF  FFFF      17   fmuls f0
             **** ERROR   91
0008 FFFF  FFFF      18   fmuls f7
             **** ERROR   91
000C FFFF  FFFF      19   fmuls ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fmuls ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fmuls r4
             **** ERROR   91
0018 FFFF  FFFF      22   fmuls rr4
             **** ERROR   91
001C FFFF  FFFF      23   fmuls rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fmuls rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fmuls @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fmuls @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fmuls #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fmuls #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fmuls #2
             **** ERROR   91
0038 FFFF  FFFF      30   fmuls other
             **** ERROR   91
003C FFFF  FFFF      31   fmuls other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fmuls r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fmuls r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fmuls |other|
             **** ERROR   91
004C FFFF  FFFF      35   fmuls scon
             **** ERROR   91
0050 FFFF  FFFF      36   fmuls pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fmuls pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fmuls traps
             **** ERROR   91
005C FFFF  FFFF      39   fmuls fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fmuls user
             **** ERROR   91
0064 FFFF  FFFF      41   fmuls fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fmuls fop2
             **** ERROR   91
006C FFFF  FFFF      43   fmuls ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fmuls invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fmuls intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fmuls sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fmuls cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fmuls inv
             **** ERROR   91
0084 FFFF  FFFF      49   fmuls fov
             **** ERROR   91
0088 FFFF  FFFF      50   fmuls un
             **** ERROR   91
008C FFFF  FFFF      51   fmuls dz
             **** ERROR   91
0090 FFFF  FFFF      52   fmuls inx
             **** ERROR   91
0094 FFFF  FFFF      53   fmuls de
             **** ERROR   91
0098 FFFF  FFFF      54   fmuls nan
             **** ERROR   91
009C FFFF  FFFF      55   fmuls ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fmuls inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fmuls un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fmuls rn
             **** ERROR   91
00AC FFFF  FFFF      59   fmuls rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fmuls rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fmuls rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fmuls aff
             **** ERROR   91
00BC FFFF  FFFF      63   fmuls proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fmuls rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fmuls dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fmuls sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fmuls flags
             **** ERROR   91
00D0 8E04  40B0      68   fmuls f0,f0
00D4 8E04  47B0      69   fmuls f0,f7
00D8 FFFF  FFFF      70   fmuls f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fmuls f0,ff6
             **** ERROR   91
00E0 8F08  44B1      72   fmuls f0,r4
00E4 FFFF  FFFF      73   fmuls f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fmuls f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fmuls f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fmuls f0,@r4
             **** ERROR   91
00F4 0F44  40B1      77   fmuls f0,@rr4
00F8 FFFF  FFFF      78   fmuls f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fmuls f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fmuls f0,#2
             **** ERROR   91
0104 4F04  40B1      81   fmuls f0,other
0108 8100' 0000' 
010C 4F44  40B1      82   fmuls f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fmuls f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fmuls f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  40B1      85   fmuls f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fmuls f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fmuls f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fmuls f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fmuls f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fmuls f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fmuls f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fmuls f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fmuls f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fmuls f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fmuls f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fmuls f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fmuls f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fmuls f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fmuls f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fmuls f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fmuls f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fmuls f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fmuls f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fmuls f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fmuls f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fmuls f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fmuls f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fmuls f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fmuls f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fmuls f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fmuls f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fmuls f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fmuls f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fmuls f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fmuls f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fmuls f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fmuls f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fmuls f0,flags
             **** ERROR   91
01A6 8E74  40B0     119   fmuls f7,f0
01AA 8E74  47B0     120   fmuls f7,f7
01AE FFFF  FFFF     121   fmuls f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fmuls f7,ff6
             **** ERROR   91
01B6 8F78  44B1     123   fmuls f7,r4
01BA FFFF  FFFF     124   fmuls f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fmuls f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fmuls f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fmuls f7,@r4
             **** ERROR   91
01CA 0F44  47B1     128   fmuls f7,@rr4
01CE FFFF  FFFF     129   fmuls f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fmuls f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fmuls f7,#2
             **** ERROR   91
01DA 4F04  47B1     132   fmuls f7,other
01DE 8100' 0000' 
01E2 4F44  47B1     133   fmuls f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fmuls f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fmuls f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  47B1     136   fmuls f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fmuls f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fmuls f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fmuls f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fmuls f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fmuls f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fmuls f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fmuls f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fmuls f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fmuls f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fmuls f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fmuls f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fmuls f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fmuls f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fmuls f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fmuls f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fmuls f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fmuls f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fmuls f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fmuls f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fmuls f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fmuls f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fmuls f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fmuls f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fmuls f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fmuls f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fmuls f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fmuls f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fmuls f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fmuls f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fmuls f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fmuls f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fmuls f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fmuls f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fmuls ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fmuls ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fmuls ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fmuls ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fmuls ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fmuls ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fmuls ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fmuls ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fmuls ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fmuls ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fmuls ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fmuls ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fmuls ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fmuls ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fmuls ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fmuls ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fmuls ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fmuls ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fmuls ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fmuls ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fmuls ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fmuls ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fmuls ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fmuls ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fmuls ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fmuls ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fmuls ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fmuls ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fmuls ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fmuls ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fmuls ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fmuls ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fmuls ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fmuls ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fmuls ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fmuls ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fmuls ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fmuls ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fmuls ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fmuls ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fmuls ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fmuls ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fmuls ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fmuls ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fmuls ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fmuls ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fmuls ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fmuls ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fmuls ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fmuls ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fmuls ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fmuls ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fmuls ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fmuls ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fmuls ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fmuls ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fmuls ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fmuls ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fmuls ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fmuls ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fmuls ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fmuls ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fmuls ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fmuls ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fmuls ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fmuls ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fmuls ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fmuls ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fmuls ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fmuls ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fmuls ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fmuls ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fmuls ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fmuls ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fmuls ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fmuls ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fmuls ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fmuls ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fmuls ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fmuls ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fmuls ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fmuls ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fmuls ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fmuls ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fmuls ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fmuls ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fmuls ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fmuls ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fmuls ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fmuls ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fmuls ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fmuls ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fmuls ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fmuls ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fmuls ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fmuls ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fmuls ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fmuls ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fmuls ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fmuls ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fmuls ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fmuls ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fmuls r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fmuls r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fmuls r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fmuls r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fmuls r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fmuls r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fmuls r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fmuls r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fmuls r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fmuls r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fmuls r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fmuls r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fmuls r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fmuls r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fmuls r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fmuls r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fmuls r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fmuls r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fmuls r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fmuls r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fmuls r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fmuls r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fmuls r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fmuls r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fmuls r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fmuls r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fmuls r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fmuls r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fmuls r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fmuls r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fmuls r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fmuls r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fmuls r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fmuls r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fmuls r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fmuls r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fmuls r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fmuls r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fmuls r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fmuls r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fmuls r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fmuls r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fmuls r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fmuls r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fmuls r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fmuls r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fmuls r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fmuls r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fmuls r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fmuls r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fmuls r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fmuls @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fmuls @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fmuls @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fmuls @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fmuls @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fmuls @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fmuls @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fmuls @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fmuls @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fmuls @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fmuls @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fmuls @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fmuls @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fmuls @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fmuls @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fmuls @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fmuls @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fmuls @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fmuls @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fmuls @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fmuls @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fmuls @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fmuls @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fmuls @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fmuls @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fmuls @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fmuls @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fmuls @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fmuls @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fmuls @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fmuls @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fmuls @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fmuls @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fmuls @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fmuls @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fmuls @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fmuls @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fmuls @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fmuls @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fmuls @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fmuls @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fmuls @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fmuls @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fmuls @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fmuls @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fmuls @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fmuls @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fmuls @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fmuls @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fmuls @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fmuls @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fmuls scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fmuls scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fmuls scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fmuls pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fmuls pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fmuls pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fmuls pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fmuls pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fmuls pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fmuls traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fmuls traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fmuls traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fmuls fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fmuls fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fmuls fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fmuls user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fmuls user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fmuls user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fmuls fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fmuls fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fmuls fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fmuls fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fmuls fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fmuls fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fmuls ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fmuls ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fmuls ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fmuls invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fmuls invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fmuls invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fmuls intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fmuls intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fmuls intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fmuls sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fmuls sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fmuls sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fmuls cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fmuls cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fmuls cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fmuls inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fmuls inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fmuls inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fmuls fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fmuls fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fmuls fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fmuls un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fmuls un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fmuls un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fmuls dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fmuls dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fmuls dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fmuls inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fmuls inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fmuls inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fmuls de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fmuls de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fmuls de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fmuls nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fmuls nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fmuls nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fmuls ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fmuls ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fmuls ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fmuls inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fmuls inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fmuls inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fmuls un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fmuls un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fmuls un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fmuls rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fmuls rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fmuls rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fmuls rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fmuls rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fmuls rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fmuls rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fmuls rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fmuls rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fmuls rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fmuls rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fmuls rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fmuls aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fmuls aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fmuls aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fmuls proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fmuls proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fmuls proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fmuls rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fmuls rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fmuls rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fmuls dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fmuls dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fmuls dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fmuls sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fmuls sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fmuls sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fmuls flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fmuls flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fmuls flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fmuls other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fmuls other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fmuls other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fmuls #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fmuls #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fmuls #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fmuls rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fmuls rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fmuls rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fmuls rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fmuls rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fmuls rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fmuls other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fmuls other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fmuls other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fmuls r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fmuls r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fmuls r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fmuls r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fmuls r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fmuls r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fmuls f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fmuls f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fmuls f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fmuls @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 01  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
