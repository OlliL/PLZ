

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4   KN := -3
                      5 TYPE
                      6   REC RECORD [a b BYTE w WORD l LONG]
                      7 EXTERNAL
                      8   xdat WORD
                      9 GLOBAL
0000                 10   other WORD
                     11 GLOBAL
0000                 12 tproc PROCEDURE
                     13 ENTRY
                     14 back:
0000 FFFF  FFFF      15   fadds
             **** ERROR   91
0004 FFFF  FFFF      16   fadds f0
             **** ERROR   91
0008 FFFF  FFFF      17   fadds f7
             **** ERROR   91
000C FFFF  FFFF      18   fadds ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fadds ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fadds r4
             **** ERROR   91
0018 FFFF  FFFF      21   fadds rr4
             **** ERROR   91
001C FFFF  FFFF      22   fadds rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fadds rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fadds @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fadds @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fadds #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fadds #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fadds #2
             **** ERROR   91
0038 FFFF  FFFF      29   fadds other
             **** ERROR   91
003C FFFF  FFFF      30   fadds other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fadds r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fadds r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fadds |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fadds scon
             **** ERROR   91
0050 FFFF  FFFF      35   fadds pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fadds pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fadds traps
             **** ERROR   91
005C FFFF  FFFF      38   fadds fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fadds user
             **** ERROR   91
0064 FFFF  FFFF      40   fadds fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fadds fop2
             **** ERROR   91
006C FFFF  FFFF      42   fadds ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fadds invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fadds intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fadds sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fadds cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fadds inv
             **** ERROR   91
0084 FFFF  FFFF      48   fadds fov
             **** ERROR   91
0088 FFFF  FFFF      49   fadds un
             **** ERROR   91
008C FFFF  FFFF      50   fadds dz
             **** ERROR   91
0090 FFFF  FFFF      51   fadds inx
             **** ERROR   91
0094 FFFF  FFFF      52   fadds de
             **** ERROR   91
0098 FFFF  FFFF      53   fadds nan
             **** ERROR   91
009C FFFF  FFFF      54   fadds ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fadds inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fadds un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fadds rn
             **** ERROR   91
00AC FFFF  FFFF      58   fadds rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fadds rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fadds rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fadds aff
             **** ERROR   91
00BC FFFF  FFFF      62   fadds proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fadds rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fadds dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fadds sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fadds flags
             **** ERROR   91
00D0 8E04  4080      67   fadds f0,f0
00D4 8E04  4780      68   fadds f0,f7
00D8 FFFF  FFFF      69   fadds f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fadds f0,ff6
             **** ERROR   91
00E0 8F08  4481      71   fadds f0,r4
00E4 FFFF  FFFF      72   fadds f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fadds f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fadds f0,rq4
             **** ERROR   91
00F0 0F44  4081      75   fadds f0,@r4
00F4 FFFF  FFFF      76   fadds f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fadds f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fadds f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fadds f0,#2
             **** ERROR   91
0104 4F04  4081      80   fadds f0,other
0108 0000' 
010A 4F44  4081      81   fadds f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fadds f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fadds f0,r4(r5)
             **** ERROR   91
0118 4F04  4081      84   fadds f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fadds f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fadds f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fadds f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fadds f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fadds f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fadds f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fadds f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fadds f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fadds f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fadds f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fadds f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fadds f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fadds f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fadds f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fadds f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fadds f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fadds f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fadds f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fadds f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fadds f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fadds f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fadds f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fadds f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fadds f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fadds f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fadds f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fadds f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fadds f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fadds f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fadds f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fadds f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fadds f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fadds f0,flags
             **** ERROR   91
01A0 8E74  4080     118   fadds f7,f0
01A4 8E74  4780     119   fadds f7,f7
01A8 FFFF  FFFF     120   fadds f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fadds f7,ff6
             **** ERROR   91
01B0 8F78  4481     122   fadds f7,r4
01B4 FFFF  FFFF     123   fadds f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fadds f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fadds f7,rq4
             **** ERROR   91
01C0 0F44  4781     126   fadds f7,@r4
01C4 FFFF  FFFF     127   fadds f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fadds f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fadds f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fadds f7,#2
             **** ERROR   91
01D4 4F04  4781     131   fadds f7,other
01D8 0000' 
01DA 4F44  4781     132   fadds f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fadds f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fadds f7,r4(r5)
             **** ERROR   91
01E8 4F04  4781     135   fadds f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fadds f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fadds f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fadds f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fadds f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fadds f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fadds f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fadds f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fadds f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fadds f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fadds f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fadds f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fadds f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fadds f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fadds f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fadds f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fadds f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fadds f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fadds f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fadds f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fadds f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fadds f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fadds f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fadds f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fadds f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fadds f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fadds f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fadds f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fadds f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fadds f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fadds f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fadds f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fadds f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fadds f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fadds ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fadds ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fadds ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fadds ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fadds ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fadds ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fadds ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fadds ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fadds ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fadds ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fadds ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fadds ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fadds ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fadds ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fadds ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fadds ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fadds ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fadds ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fadds ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fadds ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fadds ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fadds ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fadds ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fadds ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fadds ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fadds ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fadds ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fadds ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fadds ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fadds ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fadds ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fadds ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fadds ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fadds ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fadds ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fadds ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fadds ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fadds ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fadds ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fadds ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fadds ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fadds ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fadds ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fadds ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fadds ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fadds ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fadds ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fadds ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fadds ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fadds ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fadds ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fadds ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fadds ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fadds ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fadds ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fadds ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fadds ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fadds ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fadds ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fadds ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fadds ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fadds ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fadds ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fadds ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fadds ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fadds ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fadds ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fadds ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fadds ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fadds ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fadds ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fadds ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fadds ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fadds ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fadds ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fadds ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fadds ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fadds ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fadds ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fadds ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fadds ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fadds ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fadds ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fadds ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fadds ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fadds ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fadds ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fadds ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fadds ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fadds ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fadds ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fadds ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fadds ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fadds ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fadds ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fadds ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fadds ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fadds ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fadds ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fadds ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fadds ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fadds ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fadds r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fadds r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fadds r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fadds r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fadds r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fadds r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fadds r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fadds r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fadds r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fadds r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fadds r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fadds r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fadds r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fadds r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fadds r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fadds r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fadds r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fadds r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fadds r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fadds r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fadds r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fadds r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fadds r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fadds r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fadds r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fadds r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fadds r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fadds r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fadds r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fadds r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fadds r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fadds r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fadds r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fadds r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fadds r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fadds r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fadds r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fadds r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fadds r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fadds r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fadds r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fadds r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fadds r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fadds r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fadds r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fadds r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fadds r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fadds r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fadds r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fadds r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fadds r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fadds @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fadds @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fadds @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fadds @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fadds @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fadds @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fadds @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fadds @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fadds @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fadds @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fadds @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fadds @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fadds @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fadds @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fadds @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fadds @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fadds @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fadds @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fadds @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fadds @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fadds @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fadds @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fadds @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fadds @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fadds @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fadds @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fadds @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fadds @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fadds @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fadds @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fadds @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fadds @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fadds @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fadds @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fadds @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fadds @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fadds @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fadds @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fadds @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fadds @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fadds @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fadds @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fadds @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fadds @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fadds @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fadds @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fadds @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fadds @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fadds @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fadds @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fadds @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fadds scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fadds scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fadds scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fadds pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fadds pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fadds pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fadds pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fadds pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fadds pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fadds traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fadds traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fadds traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fadds fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fadds fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fadds fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fadds user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fadds user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fadds user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fadds fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fadds fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fadds fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fadds fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fadds fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fadds fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fadds ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fadds ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fadds ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fadds invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fadds invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fadds invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fadds intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fadds intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fadds intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fadds sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fadds sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fadds sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fadds cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fadds cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fadds cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fadds inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fadds inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fadds inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fadds fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fadds fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fadds fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fadds un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fadds un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fadds un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fadds dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fadds dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fadds dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fadds inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fadds inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fadds inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fadds de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fadds de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fadds de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fadds nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fadds nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fadds nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fadds ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fadds ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fadds ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fadds inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fadds inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fadds inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fadds un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fadds un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fadds un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fadds rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fadds rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fadds rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fadds rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fadds rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fadds rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fadds rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fadds rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fadds rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fadds rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fadds rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fadds rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fadds aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fadds aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fadds aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fadds proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fadds proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fadds proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fadds rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fadds rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fadds rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fadds dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fadds dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fadds dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fadds sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fadds sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fadds sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fadds flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fadds flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fadds flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fadds other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fadds other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fadds other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fadds #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fadds #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fadds #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fadds rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fadds rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fadds rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fadds rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fadds rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fadds rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fadds other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fadds other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fadds other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fadds r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fadds r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fadds r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fadds r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fadds r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fadds r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fadds f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fadds f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fadds f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fadds @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 01  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
