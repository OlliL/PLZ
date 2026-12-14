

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
0000 FFFF  FFFF      16   fldiq
             **** ERROR   91
0004 FFFF  FFFF      17   fldiq f0
             **** ERROR   91
0008 FFFF  FFFF      18   fldiq f7
             **** ERROR   91
000C FFFF  FFFF      19   fldiq ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fldiq ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fldiq r4
             **** ERROR   91
0018 FFFF  FFFF      22   fldiq rr4
             **** ERROR   91
001C FFFF  FFFF      23   fldiq rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fldiq rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fldiq @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fldiq @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fldiq #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fldiq #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fldiq #2
             **** ERROR   91
0038 FFFF  FFFF      30   fldiq other
             **** ERROR   91
003C FFFF  FFFF      31   fldiq other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fldiq r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fldiq r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fldiq |other|
             **** ERROR   91
004C FFFF  FFFF      35   fldiq scon
             **** ERROR   91
0050 FFFF  FFFF      36   fldiq pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fldiq pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fldiq traps
             **** ERROR   91
005C FFFF  FFFF      39   fldiq fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fldiq user
             **** ERROR   91
0064 FFFF  FFFF      41   fldiq fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fldiq fop2
             **** ERROR   91
006C FFFF  FFFF      43   fldiq ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fldiq invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fldiq intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fldiq sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fldiq cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fldiq inv
             **** ERROR   91
0084 FFFF  FFFF      49   fldiq fov
             **** ERROR   91
0088 FFFF  FFFF      50   fldiq un
             **** ERROR   91
008C FFFF  FFFF      51   fldiq dz
             **** ERROR   91
0090 FFFF  FFFF      52   fldiq inx
             **** ERROR   91
0094 FFFF  FFFF      53   fldiq de
             **** ERROR   91
0098 FFFF  FFFF      54   fldiq nan
             **** ERROR   91
009C FFFF  FFFF      55   fldiq ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fldiq inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fldiq un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fldiq rn
             **** ERROR   91
00AC FFFF  FFFF      59   fldiq rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fldiq rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fldiq rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fldiq aff
             **** ERROR   91
00BC FFFF  FFFF      63   fldiq proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fldiq rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fldiq dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fldiq sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fldiq flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fldiq f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      69   fldiq f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      70   fldiq f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fldiq f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      72   fldiq f0,r4
             **** ERROR   91
00E4 FFFF  FFFF      73   fldiq f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fldiq f0,rh4
             **** ERROR   91
00EC 8F08  8423      75   fldiq f0,rq4
00F0 FFFF  FFFF      76   fldiq f0,@r4
             **** ERROR   91
00F4 0F44  8023      77   fldiq f0,@rr4
00F8 FFFF  FFFF      78   fldiq f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fldiq f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fldiq f0,#2
             **** ERROR   91
0104 4F04  8023      81   fldiq f0,other
0108 8100' 0000' 
010C 4F44  8023      82   fldiq f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fldiq f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fldiq f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8023      85   fldiq f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fldiq f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fldiq f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fldiq f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fldiq f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fldiq f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fldiq f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fldiq f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fldiq f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fldiq f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fldiq f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fldiq f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fldiq f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fldiq f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fldiq f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fldiq f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fldiq f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fldiq f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fldiq f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fldiq f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fldiq f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fldiq f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fldiq f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fldiq f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fldiq f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fldiq f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fldiq f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fldiq f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fldiq f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fldiq f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fldiq f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fldiq f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fldiq f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fldiq f0,flags
             **** ERROR   91
01A6 FFFF  FFFF     119   fldiq f7,f0
             **** ERROR   91
01AA FFFF  FFFF     120   fldiq f7,f7
             **** ERROR   91
01AE FFFF  FFFF     121   fldiq f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fldiq f7,ff6
             **** ERROR   91
01B6 FFFF  FFFF     123   fldiq f7,r4
             **** ERROR   91
01BA FFFF  FFFF     124   fldiq f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fldiq f7,rh4
             **** ERROR   91
01C2 8F78  8423     126   fldiq f7,rq4
01C6 FFFF  FFFF     127   fldiq f7,@r4
             **** ERROR   91
01CA 0F44  8723     128   fldiq f7,@rr4
01CE FFFF  FFFF     129   fldiq f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fldiq f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fldiq f7,#2
             **** ERROR   91
01DA 4F04  8723     132   fldiq f7,other
01DE 8100' 0000' 
01E2 4F44  8723     133   fldiq f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fldiq f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fldiq f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8723     136   fldiq f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fldiq f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fldiq f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fldiq f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fldiq f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fldiq f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fldiq f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fldiq f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fldiq f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fldiq f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fldiq f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fldiq f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fldiq f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fldiq f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fldiq f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fldiq f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fldiq f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fldiq f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fldiq f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fldiq f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fldiq f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fldiq f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fldiq f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fldiq f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fldiq f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fldiq f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fldiq f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fldiq f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fldiq f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fldiq f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fldiq f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fldiq f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fldiq f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fldiq f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fldiq ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fldiq ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fldiq ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fldiq ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fldiq ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fldiq ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fldiq ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fldiq ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fldiq ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fldiq ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fldiq ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fldiq ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fldiq ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fldiq ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fldiq ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fldiq ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fldiq ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fldiq ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fldiq ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fldiq ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fldiq ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fldiq ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fldiq ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fldiq ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fldiq ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fldiq ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fldiq ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fldiq ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fldiq ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fldiq ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fldiq ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fldiq ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fldiq ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fldiq ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fldiq ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fldiq ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fldiq ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fldiq ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fldiq ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fldiq ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fldiq ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fldiq ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fldiq ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fldiq ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fldiq ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fldiq ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fldiq ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fldiq ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fldiq ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fldiq ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fldiq ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fldiq ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fldiq ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fldiq ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fldiq ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fldiq ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fldiq ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fldiq ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fldiq ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fldiq ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fldiq ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fldiq ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fldiq ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fldiq ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fldiq ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fldiq ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fldiq ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fldiq ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fldiq ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fldiq ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fldiq ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fldiq ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fldiq ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fldiq ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fldiq ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fldiq ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fldiq ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fldiq ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fldiq ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fldiq ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fldiq ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fldiq ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fldiq ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fldiq ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fldiq ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fldiq ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fldiq ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fldiq ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fldiq ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fldiq ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fldiq ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fldiq ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fldiq ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fldiq ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fldiq ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fldiq ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fldiq ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fldiq ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fldiq ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fldiq ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fldiq ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fldiq ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fldiq r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fldiq r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fldiq r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fldiq r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fldiq r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fldiq r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fldiq r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fldiq r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fldiq r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fldiq r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fldiq r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fldiq r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fldiq r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fldiq r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fldiq r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fldiq r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fldiq r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fldiq r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fldiq r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fldiq r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fldiq r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fldiq r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fldiq r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fldiq r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fldiq r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fldiq r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fldiq r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fldiq r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fldiq r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fldiq r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fldiq r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fldiq r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fldiq r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fldiq r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fldiq r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fldiq r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fldiq r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fldiq r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fldiq r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fldiq r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fldiq r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fldiq r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fldiq r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fldiq r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fldiq r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fldiq r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fldiq r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fldiq r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fldiq r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fldiq r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fldiq r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fldiq @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fldiq @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fldiq @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fldiq @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fldiq @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fldiq @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fldiq @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fldiq @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fldiq @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fldiq @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fldiq @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fldiq @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fldiq @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fldiq @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fldiq @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fldiq @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fldiq @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fldiq @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fldiq @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fldiq @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fldiq @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fldiq @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fldiq @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fldiq @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fldiq @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fldiq @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fldiq @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fldiq @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fldiq @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fldiq @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fldiq @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fldiq @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fldiq @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fldiq @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fldiq @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fldiq @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fldiq @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fldiq @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fldiq @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fldiq @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fldiq @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fldiq @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fldiq @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fldiq @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fldiq @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fldiq @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fldiq @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fldiq @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fldiq @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fldiq @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fldiq @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fldiq scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fldiq scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fldiq scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fldiq pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fldiq pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fldiq pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fldiq pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fldiq pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fldiq pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fldiq traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fldiq traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fldiq traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fldiq fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fldiq fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fldiq fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fldiq user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fldiq user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fldiq user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fldiq fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fldiq fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fldiq fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fldiq fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fldiq fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fldiq fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fldiq ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fldiq ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fldiq ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fldiq invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fldiq invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fldiq invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fldiq intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fldiq intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fldiq intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fldiq sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fldiq sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fldiq sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fldiq cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fldiq cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fldiq cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fldiq inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fldiq inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fldiq inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fldiq fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fldiq fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fldiq fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fldiq un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fldiq un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fldiq un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fldiq dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fldiq dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fldiq dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fldiq inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fldiq inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fldiq inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fldiq de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fldiq de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fldiq de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fldiq nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fldiq nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fldiq nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fldiq ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fldiq ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fldiq ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fldiq inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fldiq inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fldiq inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fldiq un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fldiq un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fldiq un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fldiq rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fldiq rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fldiq rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fldiq rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fldiq rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fldiq rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fldiq rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fldiq rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fldiq rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fldiq rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fldiq rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fldiq rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fldiq aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fldiq aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fldiq aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fldiq proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fldiq proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fldiq proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fldiq rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fldiq rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fldiq rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fldiq dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fldiq dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fldiq dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fldiq sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fldiq sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fldiq sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fldiq flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fldiq flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fldiq flags,@r4
             **** ERROR   91
0738 4F0C  8023     473   fldiq other,f0
073C 8100' 0000' 
0740 FFFF  FFFF     474   fldiq other,r4
             **** ERROR   91
0744 FFFF  FFFF     475   fldiq other,@r4
             **** ERROR   91
0748 FFFF  FFFF     476   fldiq #2,f0
             **** ERROR   91
074C FFFF  FFFF     477   fldiq #2,r4
             **** ERROR   91
0750 FFFF  FFFF     478   fldiq #2,@r4
             **** ERROR   91
0754 FFFF  FFFF     479   fldiq rr4,f0
             **** ERROR   91
0758 FFFF  FFFF     480   fldiq rr4,r4
             **** ERROR   91
075C FFFF  FFFF     481   fldiq rr4,@r4
             **** ERROR   91
0760 FFFF  FFFF     482   fldiq rh4,f0
             **** ERROR   91
0764 FFFF  FFFF     483   fldiq rh4,r4
             **** ERROR   91
0768 FFFF  FFFF     484   fldiq rh4,@r4
             **** ERROR   91
076C 4F4C  8023     485   fldiq other(r4),f0
0770 8100' 0000' 
0774 FFFF  FFFF     486   fldiq other(r4),r4
             **** ERROR   91
0778 FFFF  FFFF     487   fldiq other(r4),@r4
             **** ERROR   91
077C FFFF  FFFF     488   fldiq r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     489   fldiq r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     490   fldiq r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     491   fldiq r4(r5),f0
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     492   fldiq r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0790 FFFF  FFFF     493   fldiq r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0794 FFFF  FFFF     494   fldiq f0,f1,f2
             **** ERROR   91
0798 FFFF  FFFF     495   fldiq f0,@r4,#2
             **** ERROR   91
079C FFFF  FFFF     496   fldiq f0,r4,#4
             **** ERROR   91
07A0 FFFF  FFFF     497   fldiq @r4,f0,#2
             **** ERROR   91
                    498 fwd:
07A4 9E08           499   ret
07A6 03  
07A6                500 END tproc
                    501 END t

 490 errors
Assembly complete
