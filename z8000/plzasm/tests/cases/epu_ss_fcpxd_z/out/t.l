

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
0000 FFFF  FFFF      16   fcpxd
             **** ERROR   91
0004 FFFF  FFFF      17   fcpxd f0
             **** ERROR   91
0008 FFFF  FFFF      18   fcpxd f7
             **** ERROR   91
000C FFFF  FFFF      19   fcpxd ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fcpxd ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fcpxd r4
             **** ERROR   91
0018 FFFF  FFFF      22   fcpxd rr4
             **** ERROR   91
001C FFFF  FFFF      23   fcpxd rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fcpxd rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fcpxd @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fcpxd @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fcpxd #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fcpxd #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fcpxd #2
             **** ERROR   91
0038 FFFF  FFFF      30   fcpxd other
             **** ERROR   91
003C FFFF  FFFF      31   fcpxd other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fcpxd r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fcpxd r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fcpxd |other|
             **** ERROR   91
004C FFFF  FFFF      35   fcpxd scon
             **** ERROR   91
0050 FFFF  FFFF      36   fcpxd pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fcpxd pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fcpxd traps
             **** ERROR   91
005C FFFF  FFFF      39   fcpxd fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fcpxd user
             **** ERROR   91
0064 FFFF  FFFF      41   fcpxd fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fcpxd fop2
             **** ERROR   91
006C FFFF  FFFF      43   fcpxd ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fcpxd invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fcpxd intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fcpxd sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fcpxd cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fcpxd inv
             **** ERROR   91
0084 FFFF  FFFF      49   fcpxd fov
             **** ERROR   91
0088 FFFF  FFFF      50   fcpxd un
             **** ERROR   91
008C FFFF  FFFF      51   fcpxd dz
             **** ERROR   91
0090 FFFF  FFFF      52   fcpxd inx
             **** ERROR   91
0094 FFFF  FFFF      53   fcpxd de
             **** ERROR   91
0098 FFFF  FFFF      54   fcpxd nan
             **** ERROR   91
009C FFFF  FFFF      55   fcpxd ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fcpxd inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fcpxd un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fcpxd rn
             **** ERROR   91
00AC FFFF  FFFF      59   fcpxd rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fcpxd rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fcpxd rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fcpxd aff
             **** ERROR   91
00BC FFFF  FFFF      63   fcpxd proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fcpxd rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fcpxd dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fcpxd sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fcpxd flags
             **** ERROR   91
00D0 8E04  4020      68   fcpxd f0,f0
00D4 8E04  4720      69   fcpxd f0,f7
00D8 FFFF  FFFF      70   fcpxd f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fcpxd f0,ff6
             **** ERROR   91
00E0 8F08  4423      72   fcpxd f0,r4
00E4 FFFF  FFFF      73   fcpxd f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fcpxd f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fcpxd f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fcpxd f0,@r4
             **** ERROR   91
00F4 0F44  4023      77   fcpxd f0,@rr4
00F8 FFFF  FFFF      78   fcpxd f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fcpxd f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fcpxd f0,#2
             **** ERROR   91
0104 4F04  4023      81   fcpxd f0,other
0108 8100' 0000' 
010C 4F44  4023      82   fcpxd f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fcpxd f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fcpxd f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  4023      85   fcpxd f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fcpxd f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fcpxd f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fcpxd f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fcpxd f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fcpxd f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fcpxd f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fcpxd f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fcpxd f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fcpxd f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fcpxd f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fcpxd f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fcpxd f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fcpxd f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fcpxd f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fcpxd f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fcpxd f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fcpxd f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fcpxd f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fcpxd f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fcpxd f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fcpxd f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fcpxd f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fcpxd f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fcpxd f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fcpxd f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fcpxd f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fcpxd f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fcpxd f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fcpxd f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fcpxd f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fcpxd f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fcpxd f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fcpxd f0,flags
             **** ERROR   91
01A6 8E74  4020     119   fcpxd f7,f0
01AA 8E74  4720     120   fcpxd f7,f7
01AE FFFF  FFFF     121   fcpxd f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fcpxd f7,ff6
             **** ERROR   91
01B6 8F78  4423     123   fcpxd f7,r4
01BA FFFF  FFFF     124   fcpxd f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fcpxd f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fcpxd f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fcpxd f7,@r4
             **** ERROR   91
01CA 0F44  4723     128   fcpxd f7,@rr4
01CE FFFF  FFFF     129   fcpxd f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fcpxd f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fcpxd f7,#2
             **** ERROR   91
01DA 4F04  4723     132   fcpxd f7,other
01DE 8100' 0000' 
01E2 4F44  4723     133   fcpxd f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fcpxd f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fcpxd f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  4723     136   fcpxd f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fcpxd f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fcpxd f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fcpxd f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fcpxd f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fcpxd f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fcpxd f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fcpxd f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fcpxd f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fcpxd f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fcpxd f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fcpxd f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fcpxd f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fcpxd f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fcpxd f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fcpxd f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fcpxd f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fcpxd f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fcpxd f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fcpxd f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fcpxd f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fcpxd f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fcpxd f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fcpxd f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fcpxd f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fcpxd f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fcpxd f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fcpxd f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fcpxd f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fcpxd f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fcpxd f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fcpxd f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fcpxd f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fcpxd f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fcpxd ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fcpxd ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fcpxd ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fcpxd ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fcpxd ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fcpxd ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fcpxd ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fcpxd ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fcpxd ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fcpxd ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fcpxd ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fcpxd ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fcpxd ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fcpxd ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fcpxd ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fcpxd ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fcpxd ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fcpxd ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fcpxd ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fcpxd ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fcpxd ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fcpxd ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fcpxd ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fcpxd ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fcpxd ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fcpxd ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fcpxd ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fcpxd ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fcpxd ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fcpxd ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fcpxd ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fcpxd ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fcpxd ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fcpxd ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fcpxd ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fcpxd ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fcpxd ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fcpxd ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fcpxd ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fcpxd ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fcpxd ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fcpxd ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fcpxd ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fcpxd ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fcpxd ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fcpxd ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fcpxd ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fcpxd ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fcpxd ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fcpxd ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fcpxd ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fcpxd ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fcpxd ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fcpxd ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fcpxd ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fcpxd ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fcpxd ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fcpxd ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fcpxd ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fcpxd ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fcpxd ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fcpxd ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fcpxd ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fcpxd ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fcpxd ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fcpxd ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fcpxd ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fcpxd ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fcpxd ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fcpxd ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fcpxd ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fcpxd ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fcpxd ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fcpxd ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fcpxd ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fcpxd ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fcpxd ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fcpxd ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fcpxd ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fcpxd ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fcpxd ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fcpxd ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fcpxd ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fcpxd ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fcpxd ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fcpxd ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fcpxd ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fcpxd ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fcpxd ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fcpxd ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fcpxd ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fcpxd ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fcpxd ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fcpxd ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fcpxd ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fcpxd ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fcpxd ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fcpxd ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fcpxd ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fcpxd ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fcpxd ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fcpxd ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fcpxd r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fcpxd r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fcpxd r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fcpxd r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fcpxd r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fcpxd r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fcpxd r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fcpxd r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fcpxd r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fcpxd r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fcpxd r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fcpxd r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fcpxd r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fcpxd r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fcpxd r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fcpxd r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fcpxd r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fcpxd r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fcpxd r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fcpxd r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fcpxd r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fcpxd r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fcpxd r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fcpxd r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fcpxd r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fcpxd r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fcpxd r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fcpxd r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fcpxd r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fcpxd r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fcpxd r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fcpxd r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fcpxd r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fcpxd r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fcpxd r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fcpxd r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fcpxd r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fcpxd r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fcpxd r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fcpxd r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fcpxd r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fcpxd r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fcpxd r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fcpxd r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fcpxd r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fcpxd r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fcpxd r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fcpxd r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fcpxd r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fcpxd r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fcpxd r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fcpxd @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fcpxd @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fcpxd @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fcpxd @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fcpxd @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fcpxd @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fcpxd @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fcpxd @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fcpxd @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fcpxd @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fcpxd @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fcpxd @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fcpxd @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fcpxd @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fcpxd @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fcpxd @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fcpxd @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fcpxd @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fcpxd @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fcpxd @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fcpxd @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fcpxd @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fcpxd @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fcpxd @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fcpxd @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fcpxd @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fcpxd @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fcpxd @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fcpxd @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fcpxd @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fcpxd @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fcpxd @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fcpxd @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fcpxd @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fcpxd @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fcpxd @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fcpxd @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fcpxd @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fcpxd @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fcpxd @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fcpxd @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fcpxd @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fcpxd @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fcpxd @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fcpxd @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fcpxd @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fcpxd @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fcpxd @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fcpxd @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fcpxd @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fcpxd @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fcpxd scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fcpxd scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fcpxd scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fcpxd pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fcpxd pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fcpxd pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fcpxd pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fcpxd pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fcpxd pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fcpxd traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fcpxd traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fcpxd traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fcpxd fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fcpxd fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fcpxd fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fcpxd user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fcpxd user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fcpxd user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fcpxd fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fcpxd fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fcpxd fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fcpxd fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fcpxd fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fcpxd fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fcpxd ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fcpxd ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fcpxd ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fcpxd invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fcpxd invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fcpxd invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fcpxd intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fcpxd intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fcpxd intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fcpxd sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fcpxd sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fcpxd sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fcpxd cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fcpxd cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fcpxd cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fcpxd inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fcpxd inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fcpxd inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fcpxd fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fcpxd fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fcpxd fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fcpxd un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fcpxd un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fcpxd un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fcpxd dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fcpxd dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fcpxd dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fcpxd inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fcpxd inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fcpxd inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fcpxd de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fcpxd de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fcpxd de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fcpxd nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fcpxd nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fcpxd nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fcpxd ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fcpxd ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fcpxd ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fcpxd inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fcpxd inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fcpxd inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fcpxd un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fcpxd un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fcpxd un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fcpxd rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fcpxd rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fcpxd rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fcpxd rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fcpxd rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fcpxd rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fcpxd rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fcpxd rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fcpxd rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fcpxd rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fcpxd rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fcpxd rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fcpxd aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fcpxd aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fcpxd aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fcpxd proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fcpxd proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fcpxd proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fcpxd rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fcpxd rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fcpxd rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fcpxd dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fcpxd dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fcpxd dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fcpxd sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fcpxd sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fcpxd sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fcpxd flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fcpxd flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fcpxd flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fcpxd other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fcpxd other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fcpxd other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fcpxd #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fcpxd #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fcpxd #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fcpxd rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fcpxd rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fcpxd rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fcpxd rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fcpxd rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fcpxd rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fcpxd other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fcpxd other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fcpxd other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fcpxd r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fcpxd r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fcpxd r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fcpxd r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fcpxd r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fcpxd r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C 8E04  4120     494   fcpxd f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fcpxd f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0794 8F08  4423     496   fcpxd f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fcpxd @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 03  
079E                500 END tproc
                    501 END t

 490 errors
Assembly complete
