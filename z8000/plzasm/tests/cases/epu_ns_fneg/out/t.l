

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
0000 FFFF  FFFF      15   fneg
             **** ERROR   91
0004 FFFF  FFFF      16   fneg f0
             **** ERROR   91
0008 FFFF  FFFF      17   fneg f7
             **** ERROR   91
000C FFFF  FFFF      18   fneg ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fneg ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fneg r4
             **** ERROR   91
0018 FFFF  FFFF      21   fneg rr4
             **** ERROR   91
001C FFFF  FFFF      22   fneg rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fneg rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fneg @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fneg @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fneg #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fneg #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fneg #2
             **** ERROR   91
0038 FFFF  FFFF      29   fneg other
             **** ERROR   91
003C FFFF  FFFF      30   fneg other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fneg r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fneg r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fneg |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fneg scon
             **** ERROR   91
0050 FFFF  FFFF      35   fneg pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fneg pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fneg traps
             **** ERROR   91
005C FFFF  FFFF      38   fneg fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fneg user
             **** ERROR   91
0064 FFFF  FFFF      40   fneg fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fneg fop2
             **** ERROR   91
006C FFFF  FFFF      42   fneg ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fneg invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fneg intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fneg sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fneg cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fneg inv
             **** ERROR   91
0084 FFFF  FFFF      48   fneg fov
             **** ERROR   91
0088 FFFF  FFFF      49   fneg un
             **** ERROR   91
008C FFFF  FFFF      50   fneg dz
             **** ERROR   91
0090 FFFF  FFFF      51   fneg inx
             **** ERROR   91
0094 FFFF  FFFF      52   fneg de
             **** ERROR   91
0098 FFFF  FFFF      53   fneg nan
             **** ERROR   91
009C FFFF  FFFF      54   fneg ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fneg inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fneg un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fneg rn
             **** ERROR   91
00AC FFFF  FFFF      58   fneg rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fneg rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fneg rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fneg aff
             **** ERROR   91
00BC FFFF  FFFF      62   fneg proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fneg rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fneg dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fneg sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fneg flags
             **** ERROR   91
00D0 8E04  8090      67   fneg f0,f0
00D4 8E04  8790      68   fneg f0,f7
00D8 FFFF  FFFF      69   fneg f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fneg f0,ff6
             **** ERROR   91
00E0 8F08  8494      71   fneg f0,r4
00E4 FFFF  FFFF      72   fneg f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fneg f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fneg f0,rq4
             **** ERROR   91
00F0 0F44  8094      75   fneg f0,@r4
00F4 FFFF  FFFF      76   fneg f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fneg f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fneg f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fneg f0,#2
             **** ERROR   91
0104 4F04  8094      80   fneg f0,other
0108 0000' 
010A 4F44  8094      81   fneg f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fneg f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fneg f0,r4(r5)
             **** ERROR   91
0118 4F04  8094      84   fneg f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fneg f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fneg f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fneg f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fneg f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fneg f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fneg f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fneg f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fneg f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fneg f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fneg f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fneg f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fneg f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fneg f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fneg f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fneg f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fneg f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fneg f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fneg f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fneg f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fneg f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fneg f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fneg f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fneg f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fneg f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fneg f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fneg f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fneg f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fneg f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fneg f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fneg f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fneg f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fneg f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fneg f0,flags
             **** ERROR   91
01A0 8E74  8090     118   fneg f7,f0
01A4 8E74  8790     119   fneg f7,f7
01A8 FFFF  FFFF     120   fneg f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fneg f7,ff6
             **** ERROR   91
01B0 8F78  8494     122   fneg f7,r4
01B4 FFFF  FFFF     123   fneg f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fneg f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fneg f7,rq4
             **** ERROR   91
01C0 0F44  8794     126   fneg f7,@r4
01C4 FFFF  FFFF     127   fneg f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fneg f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fneg f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fneg f7,#2
             **** ERROR   91
01D4 4F04  8794     131   fneg f7,other
01D8 0000' 
01DA 4F44  8794     132   fneg f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fneg f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fneg f7,r4(r5)
             **** ERROR   91
01E8 4F04  8794     135   fneg f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fneg f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fneg f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fneg f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fneg f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fneg f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fneg f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fneg f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fneg f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fneg f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fneg f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fneg f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fneg f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fneg f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fneg f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fneg f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fneg f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fneg f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fneg f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fneg f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fneg f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fneg f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fneg f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fneg f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fneg f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fneg f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fneg f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fneg f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fneg f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fneg f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fneg f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fneg f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fneg f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fneg f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fneg ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fneg ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fneg ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fneg ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fneg ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fneg ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fneg ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fneg ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fneg ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fneg ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fneg ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fneg ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fneg ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fneg ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fneg ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fneg ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fneg ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fneg ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fneg ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fneg ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fneg ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fneg ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fneg ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fneg ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fneg ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fneg ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fneg ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fneg ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fneg ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fneg ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fneg ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fneg ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fneg ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fneg ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fneg ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fneg ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fneg ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fneg ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fneg ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fneg ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fneg ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fneg ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fneg ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fneg ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fneg ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fneg ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fneg ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fneg ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fneg ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fneg ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fneg ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fneg ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fneg ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fneg ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fneg ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fneg ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fneg ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fneg ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fneg ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fneg ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fneg ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fneg ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fneg ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fneg ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fneg ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fneg ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fneg ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fneg ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fneg ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fneg ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fneg ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fneg ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fneg ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fneg ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fneg ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fneg ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fneg ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fneg ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fneg ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fneg ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fneg ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fneg ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fneg ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fneg ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fneg ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fneg ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fneg ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fneg ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fneg ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fneg ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fneg ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fneg ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fneg ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fneg ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fneg ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fneg ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fneg ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fneg ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fneg ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fneg ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fneg ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fneg ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fneg r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fneg r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fneg r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fneg r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fneg r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fneg r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fneg r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fneg r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fneg r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fneg r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fneg r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fneg r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fneg r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fneg r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fneg r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fneg r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fneg r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fneg r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fneg r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fneg r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fneg r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fneg r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fneg r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fneg r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fneg r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fneg r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fneg r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fneg r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fneg r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fneg r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fneg r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fneg r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fneg r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fneg r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fneg r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fneg r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fneg r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fneg r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fneg r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fneg r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fneg r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fneg r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fneg r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fneg r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fneg r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fneg r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fneg r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fneg r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fneg r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fneg r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fneg r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fneg @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fneg @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fneg @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fneg @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fneg @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fneg @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fneg @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fneg @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fneg @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fneg @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fneg @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fneg @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fneg @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fneg @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fneg @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fneg @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fneg @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fneg @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fneg @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fneg @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fneg @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fneg @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fneg @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fneg @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fneg @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fneg @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fneg @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fneg @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fneg @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fneg @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fneg @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fneg @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fneg @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fneg @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fneg @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fneg @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fneg @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fneg @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fneg @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fneg @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fneg @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fneg @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fneg @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fneg @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fneg @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fneg @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fneg @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fneg @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fneg @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fneg @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fneg @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fneg scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fneg scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fneg scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fneg pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fneg pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fneg pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fneg pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fneg pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fneg pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fneg traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fneg traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fneg traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fneg fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fneg fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fneg fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fneg user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fneg user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fneg user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fneg fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fneg fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fneg fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fneg fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fneg fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fneg fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fneg ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fneg ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fneg ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fneg invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fneg invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fneg invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fneg intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fneg intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fneg intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fneg sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fneg sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fneg sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fneg cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fneg cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fneg cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fneg inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fneg inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fneg inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fneg fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fneg fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fneg fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fneg un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fneg un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fneg un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fneg dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fneg dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fneg dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fneg inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fneg inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fneg inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fneg de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fneg de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fneg de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fneg nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fneg nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fneg nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fneg ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fneg ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fneg ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fneg inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fneg inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fneg inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fneg un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fneg un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fneg un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fneg rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fneg rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fneg rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fneg rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fneg rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fneg rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fneg rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fneg rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fneg rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fneg rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fneg rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fneg rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fneg aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fneg aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fneg aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fneg proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fneg proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fneg proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fneg rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fneg rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fneg rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fneg dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fneg dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fneg dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fneg sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fneg sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fneg sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fneg flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fneg flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fneg flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fneg other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fneg other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fneg other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fneg #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fneg #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fneg #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fneg rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fneg rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fneg rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fneg rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fneg rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fneg rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fneg other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fneg other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fneg other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fneg r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fneg r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fneg r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fneg r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fneg r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fneg r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fneg f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fneg f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fneg f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fneg @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 04  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
