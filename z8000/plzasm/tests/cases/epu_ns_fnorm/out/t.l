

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
0000 FFFF  FFFF      15   fnorm
             **** ERROR   91
0004 FFFF  FFFF      16   fnorm f0
             **** ERROR   91
0008 FFFF  FFFF      17   fnorm f7
             **** ERROR   91
000C FFFF  FFFF      18   fnorm ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fnorm ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fnorm r4
             **** ERROR   91
0018 FFFF  FFFF      21   fnorm rr4
             **** ERROR   91
001C FFFF  FFFF      22   fnorm rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fnorm rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fnorm @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fnorm @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fnorm #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fnorm #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fnorm #2
             **** ERROR   91
0038 FFFF  FFFF      29   fnorm other
             **** ERROR   91
003C FFFF  FFFF      30   fnorm other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fnorm r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fnorm r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fnorm |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fnorm scon
             **** ERROR   91
0050 FFFF  FFFF      35   fnorm pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fnorm pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fnorm traps
             **** ERROR   91
005C FFFF  FFFF      38   fnorm fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fnorm user
             **** ERROR   91
0064 FFFF  FFFF      40   fnorm fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fnorm fop2
             **** ERROR   91
006C FFFF  FFFF      42   fnorm ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fnorm invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fnorm intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fnorm sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fnorm cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fnorm inv
             **** ERROR   91
0084 FFFF  FFFF      48   fnorm fov
             **** ERROR   91
0088 FFFF  FFFF      49   fnorm un
             **** ERROR   91
008C FFFF  FFFF      50   fnorm dz
             **** ERROR   91
0090 FFFF  FFFF      51   fnorm inx
             **** ERROR   91
0094 FFFF  FFFF      52   fnorm de
             **** ERROR   91
0098 FFFF  FFFF      53   fnorm nan
             **** ERROR   91
009C FFFF  FFFF      54   fnorm ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fnorm inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fnorm un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fnorm rn
             **** ERROR   91
00AC FFFF  FFFF      58   fnorm rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fnorm rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fnorm rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fnorm aff
             **** ERROR   91
00BC FFFF  FFFF      62   fnorm proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fnorm rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fnorm dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fnorm sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fnorm flags
             **** ERROR   91
00D0 8E04  80E0      67   fnorm f0,f0
00D4 8E04  87E0      68   fnorm f0,f7
00D8 FFFF  FFFF      69   fnorm f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fnorm f0,ff6
             **** ERROR   91
00E0 8F08  84E4      71   fnorm f0,r4
00E4 FFFF  FFFF      72   fnorm f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fnorm f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fnorm f0,rq4
             **** ERROR   91
00F0 0F44  80E4      75   fnorm f0,@r4
00F4 FFFF  FFFF      76   fnorm f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fnorm f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fnorm f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fnorm f0,#2
             **** ERROR   91
0104 4F04  80E4      80   fnorm f0,other
0108 0000' 
010A 4F44  80E4      81   fnorm f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fnorm f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fnorm f0,r4(r5)
             **** ERROR   91
0118 4F04  80E4      84   fnorm f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fnorm f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fnorm f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fnorm f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fnorm f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fnorm f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fnorm f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fnorm f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fnorm f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fnorm f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fnorm f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fnorm f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fnorm f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fnorm f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fnorm f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fnorm f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fnorm f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fnorm f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fnorm f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fnorm f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fnorm f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fnorm f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fnorm f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fnorm f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fnorm f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fnorm f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fnorm f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fnorm f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fnorm f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fnorm f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fnorm f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fnorm f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fnorm f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fnorm f0,flags
             **** ERROR   91
01A0 8E74  80E0     118   fnorm f7,f0
01A4 8E74  87E0     119   fnorm f7,f7
01A8 FFFF  FFFF     120   fnorm f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fnorm f7,ff6
             **** ERROR   91
01B0 8F78  84E4     122   fnorm f7,r4
01B4 FFFF  FFFF     123   fnorm f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fnorm f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fnorm f7,rq4
             **** ERROR   91
01C0 0F44  87E4     126   fnorm f7,@r4
01C4 FFFF  FFFF     127   fnorm f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fnorm f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fnorm f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fnorm f7,#2
             **** ERROR   91
01D4 4F04  87E4     131   fnorm f7,other
01D8 0000' 
01DA 4F44  87E4     132   fnorm f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fnorm f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fnorm f7,r4(r5)
             **** ERROR   91
01E8 4F04  87E4     135   fnorm f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fnorm f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fnorm f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fnorm f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fnorm f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fnorm f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fnorm f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fnorm f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fnorm f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fnorm f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fnorm f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fnorm f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fnorm f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fnorm f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fnorm f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fnorm f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fnorm f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fnorm f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fnorm f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fnorm f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fnorm f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fnorm f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fnorm f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fnorm f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fnorm f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fnorm f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fnorm f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fnorm f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fnorm f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fnorm f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fnorm f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fnorm f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fnorm f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fnorm f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fnorm ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fnorm ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fnorm ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fnorm ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fnorm ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fnorm ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fnorm ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fnorm ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fnorm ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fnorm ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fnorm ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fnorm ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fnorm ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fnorm ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fnorm ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fnorm ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fnorm ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fnorm ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fnorm ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fnorm ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fnorm ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fnorm ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fnorm ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fnorm ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fnorm ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fnorm ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fnorm ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fnorm ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fnorm ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fnorm ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fnorm ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fnorm ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fnorm ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fnorm ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fnorm ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fnorm ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fnorm ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fnorm ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fnorm ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fnorm ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fnorm ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fnorm ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fnorm ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fnorm ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fnorm ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fnorm ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fnorm ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fnorm ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fnorm ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fnorm ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fnorm ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fnorm ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fnorm ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fnorm ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fnorm ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fnorm ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fnorm ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fnorm ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fnorm ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fnorm ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fnorm ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fnorm ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fnorm ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fnorm ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fnorm ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fnorm ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fnorm ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fnorm ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fnorm ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fnorm ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fnorm ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fnorm ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fnorm ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fnorm ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fnorm ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fnorm ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fnorm ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fnorm ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fnorm ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fnorm ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fnorm ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fnorm ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fnorm ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fnorm ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fnorm ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fnorm ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fnorm ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fnorm ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fnorm ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fnorm ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fnorm ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fnorm ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fnorm ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fnorm ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fnorm ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fnorm ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fnorm ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fnorm ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fnorm ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fnorm ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fnorm ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fnorm ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fnorm r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fnorm r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fnorm r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fnorm r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fnorm r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fnorm r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fnorm r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fnorm r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fnorm r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fnorm r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fnorm r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fnorm r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fnorm r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fnorm r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fnorm r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fnorm r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fnorm r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fnorm r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fnorm r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fnorm r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fnorm r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fnorm r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fnorm r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fnorm r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fnorm r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fnorm r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fnorm r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fnorm r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fnorm r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fnorm r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fnorm r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fnorm r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fnorm r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fnorm r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fnorm r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fnorm r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fnorm r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fnorm r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fnorm r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fnorm r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fnorm r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fnorm r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fnorm r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fnorm r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fnorm r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fnorm r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fnorm r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fnorm r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fnorm r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fnorm r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fnorm r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fnorm @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fnorm @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fnorm @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fnorm @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fnorm @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fnorm @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fnorm @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fnorm @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fnorm @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fnorm @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fnorm @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fnorm @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fnorm @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fnorm @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fnorm @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fnorm @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fnorm @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fnorm @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fnorm @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fnorm @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fnorm @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fnorm @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fnorm @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fnorm @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fnorm @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fnorm @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fnorm @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fnorm @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fnorm @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fnorm @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fnorm @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fnorm @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fnorm @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fnorm @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fnorm @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fnorm @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fnorm @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fnorm @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fnorm @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fnorm @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fnorm @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fnorm @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fnorm @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fnorm @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fnorm @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fnorm @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fnorm @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fnorm @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fnorm @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fnorm @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fnorm @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fnorm scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fnorm scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fnorm scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fnorm pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fnorm pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fnorm pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fnorm pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fnorm pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fnorm pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fnorm traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fnorm traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fnorm traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fnorm fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fnorm fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fnorm fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fnorm user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fnorm user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fnorm user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fnorm fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fnorm fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fnorm fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fnorm fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fnorm fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fnorm fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fnorm ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fnorm ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fnorm ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fnorm invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fnorm invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fnorm invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fnorm intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fnorm intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fnorm intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fnorm sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fnorm sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fnorm sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fnorm cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fnorm cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fnorm cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fnorm inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fnorm inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fnorm inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fnorm fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fnorm fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fnorm fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fnorm un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fnorm un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fnorm un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fnorm dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fnorm dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fnorm dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fnorm inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fnorm inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fnorm inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fnorm de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fnorm de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fnorm de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fnorm nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fnorm nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fnorm nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fnorm ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fnorm ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fnorm ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fnorm inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fnorm inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fnorm inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fnorm un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fnorm un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fnorm un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fnorm rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fnorm rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fnorm rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fnorm rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fnorm rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fnorm rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fnorm rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fnorm rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fnorm rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fnorm rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fnorm rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fnorm rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fnorm aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fnorm aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fnorm aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fnorm proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fnorm proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fnorm proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fnorm rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fnorm rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fnorm rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fnorm dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fnorm dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fnorm dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fnorm sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fnorm sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fnorm sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fnorm flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fnorm flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fnorm flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fnorm other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fnorm other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fnorm other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fnorm #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fnorm #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fnorm #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fnorm rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fnorm rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fnorm rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fnorm rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fnorm rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fnorm rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fnorm other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fnorm other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fnorm other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fnorm r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fnorm r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fnorm r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fnorm r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fnorm r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fnorm r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fnorm f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fnorm f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fnorm f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fnorm @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 04  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
