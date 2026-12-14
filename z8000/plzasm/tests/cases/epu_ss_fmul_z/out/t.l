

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
0000 FFFF  FFFF      16   fmul
             **** ERROR   91
0004 FFFF  FFFF      17   fmul f0
             **** ERROR   91
0008 FFFF  FFFF      18   fmul f7
             **** ERROR   91
000C FFFF  FFFF      19   fmul ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fmul ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fmul r4
             **** ERROR   91
0018 FFFF  FFFF      22   fmul rr4
             **** ERROR   91
001C FFFF  FFFF      23   fmul rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fmul rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fmul @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fmul @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fmul #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fmul #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fmul #2
             **** ERROR   91
0038 FFFF  FFFF      30   fmul other
             **** ERROR   91
003C FFFF  FFFF      31   fmul other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fmul r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fmul r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fmul |other|
             **** ERROR   91
004C FFFF  FFFF      35   fmul scon
             **** ERROR   91
0050 FFFF  FFFF      36   fmul pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fmul pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fmul traps
             **** ERROR   91
005C FFFF  FFFF      39   fmul fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fmul user
             **** ERROR   91
0064 FFFF  FFFF      41   fmul fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fmul fop2
             **** ERROR   91
006C FFFF  FFFF      43   fmul ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fmul invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fmul intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fmul sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fmul cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fmul inv
             **** ERROR   91
0084 FFFF  FFFF      49   fmul fov
             **** ERROR   91
0088 FFFF  FFFF      50   fmul un
             **** ERROR   91
008C FFFF  FFFF      51   fmul dz
             **** ERROR   91
0090 FFFF  FFFF      52   fmul inx
             **** ERROR   91
0094 FFFF  FFFF      53   fmul de
             **** ERROR   91
0098 FFFF  FFFF      54   fmul nan
             **** ERROR   91
009C FFFF  FFFF      55   fmul ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fmul inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fmul un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fmul rn
             **** ERROR   91
00AC FFFF  FFFF      59   fmul rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fmul rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fmul rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fmul aff
             **** ERROR   91
00BC FFFF  FFFF      63   fmul proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fmul rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fmul dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fmul sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fmul flags
             **** ERROR   91
00D0 8E04  40B0      68   fmul f0,f0
00D4 8E04  47B0      69   fmul f0,f7
00D8 FFFF  FFFF      70   fmul f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fmul f0,ff6
             **** ERROR   91
00E0 8F08  44B4      72   fmul f0,r4
00E4 FFFF  FFFF      73   fmul f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fmul f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fmul f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fmul f0,@r4
             **** ERROR   91
00F4 0F44  40B4      77   fmul f0,@rr4
00F8 FFFF  FFFF      78   fmul f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fmul f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fmul f0,#2
             **** ERROR   91
0104 4F04  40B4      81   fmul f0,other
0108 8100' 0000' 
010C 4F44  40B4      82   fmul f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fmul f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fmul f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  40B4      85   fmul f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fmul f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fmul f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fmul f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fmul f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fmul f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fmul f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fmul f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fmul f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fmul f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fmul f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fmul f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fmul f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fmul f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fmul f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fmul f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fmul f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fmul f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fmul f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fmul f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fmul f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fmul f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fmul f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fmul f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fmul f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fmul f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fmul f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fmul f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fmul f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fmul f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fmul f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fmul f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fmul f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fmul f0,flags
             **** ERROR   91
01A6 8E74  40B0     119   fmul f7,f0
01AA 8E74  47B0     120   fmul f7,f7
01AE FFFF  FFFF     121   fmul f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fmul f7,ff6
             **** ERROR   91
01B6 8F78  44B4     123   fmul f7,r4
01BA FFFF  FFFF     124   fmul f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fmul f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fmul f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fmul f7,@r4
             **** ERROR   91
01CA 0F44  47B4     128   fmul f7,@rr4
01CE FFFF  FFFF     129   fmul f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fmul f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fmul f7,#2
             **** ERROR   91
01DA 4F04  47B4     132   fmul f7,other
01DE 8100' 0000' 
01E2 4F44  47B4     133   fmul f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fmul f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fmul f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  47B4     136   fmul f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fmul f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fmul f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fmul f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fmul f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fmul f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fmul f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fmul f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fmul f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fmul f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fmul f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fmul f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fmul f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fmul f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fmul f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fmul f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fmul f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fmul f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fmul f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fmul f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fmul f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fmul f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fmul f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fmul f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fmul f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fmul f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fmul f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fmul f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fmul f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fmul f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fmul f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fmul f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fmul f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fmul f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fmul ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fmul ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fmul ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fmul ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fmul ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fmul ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fmul ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fmul ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fmul ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fmul ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fmul ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fmul ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fmul ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fmul ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fmul ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fmul ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fmul ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fmul ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fmul ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fmul ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fmul ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fmul ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fmul ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fmul ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fmul ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fmul ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fmul ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fmul ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fmul ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fmul ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fmul ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fmul ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fmul ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fmul ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fmul ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fmul ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fmul ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fmul ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fmul ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fmul ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fmul ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fmul ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fmul ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fmul ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fmul ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fmul ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fmul ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fmul ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fmul ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fmul ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fmul ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fmul ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fmul ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fmul ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fmul ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fmul ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fmul ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fmul ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fmul ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fmul ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fmul ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fmul ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fmul ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fmul ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fmul ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fmul ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fmul ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fmul ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fmul ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fmul ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fmul ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fmul ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fmul ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fmul ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fmul ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fmul ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fmul ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fmul ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fmul ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fmul ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fmul ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fmul ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fmul ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fmul ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fmul ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fmul ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fmul ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fmul ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fmul ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fmul ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fmul ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fmul ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fmul ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fmul ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fmul ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fmul ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fmul ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fmul ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fmul ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fmul ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fmul ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fmul ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fmul r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fmul r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fmul r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fmul r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fmul r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fmul r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fmul r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fmul r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fmul r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fmul r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fmul r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fmul r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fmul r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fmul r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fmul r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fmul r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fmul r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fmul r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fmul r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fmul r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fmul r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fmul r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fmul r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fmul r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fmul r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fmul r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fmul r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fmul r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fmul r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fmul r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fmul r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fmul r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fmul r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fmul r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fmul r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fmul r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fmul r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fmul r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fmul r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fmul r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fmul r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fmul r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fmul r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fmul r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fmul r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fmul r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fmul r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fmul r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fmul r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fmul r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fmul r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fmul @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fmul @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fmul @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fmul @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fmul @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fmul @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fmul @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fmul @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fmul @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fmul @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fmul @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fmul @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fmul @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fmul @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fmul @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fmul @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fmul @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fmul @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fmul @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fmul @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fmul @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fmul @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fmul @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fmul @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fmul @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fmul @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fmul @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fmul @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fmul @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fmul @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fmul @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fmul @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fmul @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fmul @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fmul @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fmul @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fmul @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fmul @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fmul @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fmul @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fmul @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fmul @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fmul @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fmul @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fmul @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fmul @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fmul @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fmul @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fmul @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fmul @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fmul @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fmul scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fmul scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fmul scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fmul pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fmul pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fmul pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fmul pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fmul pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fmul pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fmul traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fmul traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fmul traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fmul fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fmul fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fmul fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fmul user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fmul user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fmul user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fmul fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fmul fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fmul fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fmul fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fmul fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fmul fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fmul ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fmul ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fmul ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fmul invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fmul invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fmul invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fmul intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fmul intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fmul intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fmul sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fmul sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fmul sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fmul cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fmul cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fmul cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fmul inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fmul inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fmul inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fmul fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fmul fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fmul fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fmul un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fmul un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fmul un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fmul dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fmul dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fmul dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fmul inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fmul inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fmul inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fmul de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fmul de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fmul de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fmul nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fmul nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fmul nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fmul ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fmul ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fmul ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fmul inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fmul inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fmul inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fmul un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fmul un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fmul un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fmul rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fmul rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fmul rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fmul rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fmul rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fmul rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fmul rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fmul rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fmul rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fmul rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fmul rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fmul rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fmul aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fmul aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fmul aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fmul proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fmul proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fmul proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fmul rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fmul rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fmul rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fmul dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fmul dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fmul dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fmul sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fmul sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fmul sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fmul flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fmul flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fmul flags,@r4
             **** ERROR   91
0738 FFFF  FFFF     473   fmul other,f0
             **** ERROR   91
073C FFFF  FFFF     474   fmul other,r4
             **** ERROR   91
0740 FFFF  FFFF     475   fmul other,@r4
             **** ERROR   91
0744 FFFF  FFFF     476   fmul #2,f0
             **** ERROR   91
0748 FFFF  FFFF     477   fmul #2,r4
             **** ERROR   91
074C FFFF  FFFF     478   fmul #2,@r4
             **** ERROR   91
0750 FFFF  FFFF     479   fmul rr4,f0
             **** ERROR   91
0754 FFFF  FFFF     480   fmul rr4,r4
             **** ERROR   91
0758 FFFF  FFFF     481   fmul rr4,@r4
             **** ERROR   91
075C FFFF  FFFF     482   fmul rh4,f0
             **** ERROR   91
0760 FFFF  FFFF     483   fmul rh4,r4
             **** ERROR   91
0764 FFFF  FFFF     484   fmul rh4,@r4
             **** ERROR   91
0768 FFFF  FFFF     485   fmul other(r4),f0
             **** ERROR   91
076C FFFF  FFFF     486   fmul other(r4),r4
             **** ERROR   91
0770 FFFF  FFFF     487   fmul other(r4),@r4
             **** ERROR   91
0774 FFFF  FFFF     488   fmul r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0778 FFFF  FFFF     489   fmul r4(#2),r4
             **** ERROR   92
             **** ERROR   91
077C FFFF  FFFF     490   fmul r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     491   fmul r4(r5),f0
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     492   fmul r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     493   fmul r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     494   fmul f0,f1,f2
             **** ERROR   91
0790 FFFF  FFFF     495   fmul f0,@r4,#2
             **** ERROR   91
0794 FFFF  FFFF     496   fmul f0,r4,#4
             **** ERROR   91
0798 FFFF  FFFF     497   fmul @r4,f0,#2
             **** ERROR   91
                    498 fwd:
079C 9E08           499   ret
079E 04  
079E                500 END tproc
                    501 END t

 488 errors
Assembly complete
