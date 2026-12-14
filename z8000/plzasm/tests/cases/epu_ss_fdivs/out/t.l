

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
0000 FFFF  FFFF      16   fdivs
             **** ERROR   91
0004 FFFF  FFFF      17   fdivs f0
             **** ERROR   91
0008 FFFF  FFFF      18   fdivs f7
             **** ERROR   91
000C FFFF  FFFF      19   fdivs ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fdivs ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fdivs r4
             **** ERROR   91
0018 FFFF  FFFF      22   fdivs rr4
             **** ERROR   91
001C FFFF  FFFF      23   fdivs rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fdivs rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fdivs @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fdivs @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fdivs #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fdivs #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fdivs #2
             **** ERROR   91
0038 FFFF  FFFF      30   fdivs other
             **** ERROR   91
003C FFFF  FFFF      31   fdivs other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fdivs r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fdivs r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fdivs |other|
             **** ERROR   91
004C FFFF  FFFF      35   fdivs scon
             **** ERROR   91
0050 FFFF  FFFF      36   fdivs pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fdivs pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fdivs traps
             **** ERROR   91
005C FFFF  FFFF      39   fdivs fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fdivs user
             **** ERROR   91
0064 FFFF  FFFF      41   fdivs fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fdivs fop2
             **** ERROR   91
006C FFFF  FFFF      43   fdivs ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fdivs invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fdivs intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fdivs sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fdivs cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fdivs inv
             **** ERROR   91
0084 FFFF  FFFF      49   fdivs fov
             **** ERROR   91
0088 FFFF  FFFF      50   fdivs un
             **** ERROR   91
008C FFFF  FFFF      51   fdivs dz
             **** ERROR   91
0090 FFFF  FFFF      52   fdivs inx
             **** ERROR   91
0094 FFFF  FFFF      53   fdivs de
             **** ERROR   91
0098 FFFF  FFFF      54   fdivs nan
             **** ERROR   91
009C FFFF  FFFF      55   fdivs ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fdivs inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fdivs un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fdivs rn
             **** ERROR   91
00AC FFFF  FFFF      59   fdivs rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fdivs rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fdivs rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fdivs aff
             **** ERROR   91
00BC FFFF  FFFF      63   fdivs proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fdivs rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fdivs dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fdivs sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fdivs flags
             **** ERROR   91
00D0 8E04  40A0      68   fdivs f0,f0
00D4 8E04  47A0      69   fdivs f0,f7
00D8 FFFF  FFFF      70   fdivs f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fdivs f0,ff6
             **** ERROR   91
00E0 8F08  44A1      72   fdivs f0,r4
00E4 FFFF  FFFF      73   fdivs f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fdivs f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fdivs f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fdivs f0,@r4
             **** ERROR   91
00F4 0F44  40A1      77   fdivs f0,@rr4
00F8 FFFF  FFFF      78   fdivs f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fdivs f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fdivs f0,#2
             **** ERROR   91
0104 4F04  40A1      81   fdivs f0,other
0108 8100' 0000' 
010C 4F44  40A1      82   fdivs f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fdivs f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fdivs f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  40A1      85   fdivs f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fdivs f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fdivs f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fdivs f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fdivs f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fdivs f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fdivs f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fdivs f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fdivs f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fdivs f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fdivs f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fdivs f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fdivs f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fdivs f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fdivs f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fdivs f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fdivs f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fdivs f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fdivs f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fdivs f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fdivs f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fdivs f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fdivs f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fdivs f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fdivs f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fdivs f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fdivs f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fdivs f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fdivs f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fdivs f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fdivs f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fdivs f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fdivs f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fdivs f0,flags
             **** ERROR   91
01A6 8E74  40A0     119   fdivs f7,f0
01AA 8E74  47A0     120   fdivs f7,f7
01AE FFFF  FFFF     121   fdivs f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fdivs f7,ff6
             **** ERROR   91
01B6 8F78  44A1     123   fdivs f7,r4
01BA FFFF  FFFF     124   fdivs f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fdivs f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fdivs f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fdivs f7,@r4
             **** ERROR   91
01CA 0F44  47A1     128   fdivs f7,@rr4
01CE FFFF  FFFF     129   fdivs f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fdivs f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fdivs f7,#2
             **** ERROR   91
01DA 4F04  47A1     132   fdivs f7,other
01DE 8100' 0000' 
01E2 4F44  47A1     133   fdivs f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fdivs f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fdivs f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  47A1     136   fdivs f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fdivs f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fdivs f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fdivs f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fdivs f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fdivs f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fdivs f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fdivs f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fdivs f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fdivs f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fdivs f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fdivs f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fdivs f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fdivs f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fdivs f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fdivs f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fdivs f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fdivs f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fdivs f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fdivs f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fdivs f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fdivs f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fdivs f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fdivs f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fdivs f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fdivs f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fdivs f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fdivs f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fdivs f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fdivs f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fdivs f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fdivs f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fdivs f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fdivs f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fdivs ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fdivs ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fdivs ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fdivs ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fdivs ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fdivs ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fdivs ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fdivs ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fdivs ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fdivs ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fdivs ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fdivs ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fdivs ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fdivs ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fdivs ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fdivs ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fdivs ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fdivs ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fdivs ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fdivs ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fdivs ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fdivs ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fdivs ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fdivs ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fdivs ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fdivs ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fdivs ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fdivs ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fdivs ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fdivs ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fdivs ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fdivs ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fdivs ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fdivs ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fdivs ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fdivs ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fdivs ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fdivs ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fdivs ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fdivs ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fdivs ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fdivs ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fdivs ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fdivs ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fdivs ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fdivs ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fdivs ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fdivs ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fdivs ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fdivs ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fdivs ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fdivs ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fdivs ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fdivs ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fdivs ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fdivs ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fdivs ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fdivs ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fdivs ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fdivs ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fdivs ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fdivs ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fdivs ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fdivs ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fdivs ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fdivs ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fdivs ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fdivs ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fdivs ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fdivs ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fdivs ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fdivs ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fdivs ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fdivs ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fdivs ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fdivs ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fdivs ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fdivs ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fdivs ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fdivs ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fdivs ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fdivs ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fdivs ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fdivs ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fdivs ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fdivs ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fdivs ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fdivs ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fdivs ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fdivs ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fdivs ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fdivs ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fdivs ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fdivs ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fdivs ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fdivs ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fdivs ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fdivs ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fdivs ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fdivs ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fdivs ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fdivs ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fdivs r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fdivs r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fdivs r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fdivs r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fdivs r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fdivs r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fdivs r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fdivs r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fdivs r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fdivs r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fdivs r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fdivs r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fdivs r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fdivs r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fdivs r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fdivs r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fdivs r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fdivs r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fdivs r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fdivs r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fdivs r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fdivs r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fdivs r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fdivs r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fdivs r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fdivs r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fdivs r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fdivs r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fdivs r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fdivs r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fdivs r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fdivs r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fdivs r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fdivs r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fdivs r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fdivs r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fdivs r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fdivs r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fdivs r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fdivs r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fdivs r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fdivs r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fdivs r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fdivs r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fdivs r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fdivs r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fdivs r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fdivs r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fdivs r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fdivs r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fdivs r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fdivs @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fdivs @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fdivs @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fdivs @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fdivs @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fdivs @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fdivs @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fdivs @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fdivs @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fdivs @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fdivs @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fdivs @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fdivs @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fdivs @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fdivs @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fdivs @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fdivs @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fdivs @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fdivs @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fdivs @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fdivs @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fdivs @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fdivs @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fdivs @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fdivs @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fdivs @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fdivs @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fdivs @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fdivs @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fdivs @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fdivs @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fdivs @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fdivs @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fdivs @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fdivs @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fdivs @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fdivs @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fdivs @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fdivs @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fdivs @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fdivs @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fdivs @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fdivs @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fdivs @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fdivs @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fdivs @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fdivs @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fdivs @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fdivs @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fdivs @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fdivs @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fdivs scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fdivs scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fdivs scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fdivs pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fdivs pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fdivs pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fdivs pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fdivs pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fdivs pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fdivs traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fdivs traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fdivs traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fdivs fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fdivs fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fdivs fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fdivs user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fdivs user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fdivs user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fdivs fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fdivs fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fdivs fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fdivs fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fdivs fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fdivs fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fdivs ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fdivs ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fdivs ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fdivs invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fdivs invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fdivs invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fdivs intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fdivs intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fdivs intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fdivs sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fdivs sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fdivs sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fdivs cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fdivs cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fdivs cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fdivs inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fdivs inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fdivs inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fdivs fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fdivs fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fdivs fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fdivs un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fdivs un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fdivs un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fdivs dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fdivs dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fdivs dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fdivs inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fdivs inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fdivs inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fdivs de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fdivs de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fdivs de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fdivs nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fdivs nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fdivs nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fdivs ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fdivs ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fdivs ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fdivs inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fdivs inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fdivs inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fdivs un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fdivs un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fdivs un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fdivs rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fdivs rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fdivs rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fdivs rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fdivs rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fdivs rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fdivs rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fdivs rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fdivs rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fdivs rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fdivs rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fdivs rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fdivs aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fdivs aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fdivs aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fdivs proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fdivs proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fdivs proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fdivs rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fdivs rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fdivs rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fdivs dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fdivs dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fdivs dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fdivs sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fdivs sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fdivs sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fdivs flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fdivs flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fdivs flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fdivs other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fdivs other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fdivs other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fdivs #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fdivs #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fdivs #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fdivs rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fdivs rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fdivs rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fdivs rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fdivs rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fdivs rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fdivs other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fdivs other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fdivs other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fdivs r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fdivs r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fdivs r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fdivs r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fdivs r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fdivs r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fdivs f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fdivs f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fdivs f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fdivs @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 01  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
