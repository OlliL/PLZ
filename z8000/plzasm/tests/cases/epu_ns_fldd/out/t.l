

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
0000 FFFF  FFFF      15   fldd
             **** ERROR   91
0004 FFFF  FFFF      16   fldd f0
             **** ERROR   91
0008 FFFF  FFFF      17   fldd f7
             **** ERROR   91
000C FFFF  FFFF      18   fldd ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fldd ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fldd r4
             **** ERROR   91
0018 FFFF  FFFF      21   fldd rr4
             **** ERROR   91
001C FFFF  FFFF      22   fldd rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fldd rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fldd @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fldd @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fldd #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fldd #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fldd #2
             **** ERROR   91
0038 FFFF  FFFF      29   fldd other
             **** ERROR   91
003C FFFF  FFFF      30   fldd other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fldd r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fldd r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fldd |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fldd scon
             **** ERROR   91
0050 FFFF  FFFF      35   fldd pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fldd pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fldd traps
             **** ERROR   91
005C FFFF  FFFF      38   fldd fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fldd user
             **** ERROR   91
0064 FFFF  FFFF      40   fldd fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fldd fop2
             **** ERROR   91
006C FFFF  FFFF      42   fldd ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fldd invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fldd intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fldd sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fldd cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fldd inv
             **** ERROR   91
0084 FFFF  FFFF      48   fldd fov
             **** ERROR   91
0088 FFFF  FFFF      49   fldd un
             **** ERROR   91
008C FFFF  FFFF      50   fldd dz
             **** ERROR   91
0090 FFFF  FFFF      51   fldd inx
             **** ERROR   91
0094 FFFF  FFFF      52   fldd de
             **** ERROR   91
0098 FFFF  FFFF      53   fldd nan
             **** ERROR   91
009C FFFF  FFFF      54   fldd ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fldd inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fldd un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fldd rn
             **** ERROR   91
00AC FFFF  FFFF      58   fldd rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fldd rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fldd rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fldd aff
             **** ERROR   91
00BC FFFF  FFFF      62   fldd proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fldd rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fldd dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fldd sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fldd flags
             **** ERROR   91
00D0 8E04  8000      67   fldd f0,f0
00D4 8E04  8700      68   fldd f0,f7
00D8 FFFF  FFFF      69   fldd f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fldd f0,ff6
             **** ERROR   91
00E0 8F08  8403      71   fldd f0,r4
00E4 FFFF  FFFF      72   fldd f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fldd f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fldd f0,rq4
             **** ERROR   91
00F0 0F44  8003      75   fldd f0,@r4
00F4 FFFF  FFFF      76   fldd f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fldd f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fldd f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fldd f0,#2
             **** ERROR   91
0104 4F04  8003      80   fldd f0,other
0108 0000' 
010A 4F44  8003      81   fldd f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fldd f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fldd f0,r4(r5)
             **** ERROR   91
0118 4F04  8003      84   fldd f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fldd f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fldd f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fldd f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fldd f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fldd f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fldd f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fldd f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fldd f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fldd f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fldd f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fldd f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fldd f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fldd f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fldd f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fldd f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fldd f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fldd f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fldd f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fldd f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fldd f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fldd f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fldd f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fldd f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fldd f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fldd f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fldd f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fldd f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fldd f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fldd f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fldd f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fldd f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fldd f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fldd f0,flags
             **** ERROR   91
01A0 8E74  8000     118   fldd f7,f0
01A4 8E74  8700     119   fldd f7,f7
01A8 FFFF  FFFF     120   fldd f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fldd f7,ff6
             **** ERROR   91
01B0 8F78  8403     122   fldd f7,r4
01B4 FFFF  FFFF     123   fldd f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fldd f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fldd f7,rq4
             **** ERROR   91
01C0 0F44  8703     126   fldd f7,@r4
01C4 FFFF  FFFF     127   fldd f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fldd f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fldd f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fldd f7,#2
             **** ERROR   91
01D4 4F04  8703     131   fldd f7,other
01D8 0000' 
01DA 4F44  8703     132   fldd f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fldd f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fldd f7,r4(r5)
             **** ERROR   91
01E8 4F04  8703     135   fldd f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fldd f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fldd f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fldd f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fldd f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fldd f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fldd f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fldd f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fldd f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fldd f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fldd f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fldd f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fldd f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fldd f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fldd f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fldd f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fldd f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fldd f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fldd f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fldd f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fldd f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fldd f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fldd f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fldd f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fldd f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fldd f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fldd f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fldd f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fldd f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fldd f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fldd f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fldd f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fldd f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fldd f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fldd ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fldd ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fldd ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fldd ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fldd ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fldd ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fldd ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fldd ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fldd ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fldd ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fldd ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fldd ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fldd ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fldd ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fldd ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fldd ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fldd ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fldd ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fldd ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fldd ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fldd ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fldd ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fldd ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fldd ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fldd ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fldd ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fldd ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fldd ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fldd ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fldd ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fldd ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fldd ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fldd ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fldd ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fldd ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fldd ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fldd ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fldd ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fldd ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fldd ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fldd ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fldd ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fldd ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fldd ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fldd ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fldd ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fldd ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fldd ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fldd ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fldd ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fldd ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fldd ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fldd ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fldd ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fldd ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fldd ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fldd ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fldd ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fldd ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fldd ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fldd ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fldd ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fldd ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fldd ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fldd ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fldd ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fldd ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fldd ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fldd ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fldd ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fldd ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fldd ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fldd ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fldd ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fldd ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fldd ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fldd ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fldd ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fldd ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fldd ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fldd ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fldd ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fldd ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fldd ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fldd ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fldd ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fldd ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fldd ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fldd ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fldd ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fldd ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fldd ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fldd ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fldd ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fldd ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fldd ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fldd ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fldd ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fldd ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fldd ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fldd ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fldd ff6,flags
             **** ERROR   91
0408 8F00  8403     271   fldd r4,f0
040C 8F70  8403     272   fldd r4,f7
0410 FFFF  FFFF     273   fldd r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fldd r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fldd r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fldd r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fldd r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fldd r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fldd r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fldd r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fldd r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fldd r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fldd r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fldd r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fldd r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fldd r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fldd r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fldd r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fldd r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fldd r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fldd r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fldd r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fldd r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fldd r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fldd r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fldd r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fldd r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fldd r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fldd r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fldd r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fldd r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fldd r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fldd r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fldd r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fldd r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fldd r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fldd r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fldd r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fldd r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fldd r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fldd r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fldd r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fldd r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fldd r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fldd r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fldd r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fldd r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fldd r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fldd r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fldd r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fldd r4,flags
             **** ERROR   91
04D4 0F4C  8003     322   fldd @r4,f0
04D8 0F4C  8703     323   fldd @r4,f7
04DC FFFF  FFFF     324   fldd @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fldd @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fldd @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fldd @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fldd @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fldd @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fldd @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fldd @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fldd @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fldd @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fldd @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fldd @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fldd @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fldd @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fldd @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fldd @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fldd @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fldd @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fldd @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fldd @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fldd @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fldd @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fldd @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fldd @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fldd @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fldd @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fldd @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fldd @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fldd @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fldd @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fldd @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fldd @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fldd @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fldd @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fldd @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fldd @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fldd @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fldd @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fldd @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fldd @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fldd @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fldd @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fldd @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fldd @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fldd @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fldd @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fldd @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fldd @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fldd @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fldd scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fldd scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fldd scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fldd pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fldd pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fldd pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fldd pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fldd pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fldd pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fldd traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fldd traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fldd traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fldd fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fldd fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fldd fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fldd user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fldd user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fldd user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fldd fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fldd fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fldd fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fldd fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fldd fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fldd fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fldd ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fldd ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fldd ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fldd invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fldd invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fldd invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fldd intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fldd intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fldd intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fldd sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fldd sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fldd sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fldd cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fldd cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fldd cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fldd inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fldd inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fldd inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fldd fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fldd fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fldd fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fldd un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fldd un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fldd un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fldd dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fldd dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fldd dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fldd inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fldd inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fldd inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fldd de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fldd de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fldd de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fldd nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fldd nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fldd nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fldd ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fldd ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fldd ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fldd inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fldd inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fldd inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fldd un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fldd un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fldd un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fldd rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fldd rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fldd rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fldd rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fldd rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fldd rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fldd rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fldd rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fldd rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fldd rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fldd rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fldd rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fldd aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fldd aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fldd aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fldd proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fldd proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fldd proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fldd rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fldd rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fldd rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fldd dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fldd dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fldd dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fldd sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fldd sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fldd sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fldd flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fldd flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fldd flags,@r4
             **** ERROR   91
072C 4F0C  8003     472   fldd other,f0
0730 0000' 
0732 FFFF  FFFF     473   fldd other,r4
             **** ERROR   91
0736 FFFF  FFFF     474   fldd other,@r4
             **** ERROR   91
073A FFFF  FFFF     475   fldd #2,f0
             **** ERROR   91
073E FFFF  FFFF     476   fldd #2,r4
             **** ERROR   91
0742 FFFF  FFFF     477   fldd #2,@r4
             **** ERROR   91
0746 FFFF  FFFF     478   fldd rr4,f0
             **** ERROR   91
074A FFFF  FFFF     479   fldd rr4,r4
             **** ERROR   91
074E FFFF  FFFF     480   fldd rr4,@r4
             **** ERROR   91
0752 FFFF  FFFF     481   fldd rh4,f0
             **** ERROR   91
0756 FFFF  FFFF     482   fldd rh4,r4
             **** ERROR   91
075A FFFF  FFFF     483   fldd rh4,@r4
             **** ERROR   91
075E 4F4C  8003     484   fldd other(r4),f0
0762 0000' 
0764 FFFF  FFFF     485   fldd other(r4),r4
             **** ERROR   91
0768 FFFF  FFFF     486   fldd other(r4),@r4
             **** ERROR   91
076C FFFF  FFFF     487   fldd r4(#2),f0
             **** ERROR   91
0770 FFFF  FFFF     488   fldd r4(#2),r4
             **** ERROR   91
0774 FFFF  FFFF     489   fldd r4(#2),@r4
             **** ERROR   91
0778 FFFF  FFFF     490   fldd r4(r5),f0
             **** ERROR   91
077C FFFF  FFFF     491   fldd r4(r5),r4
             **** ERROR   91
0780 FFFF  FFFF     492   fldd r4(r5),@r4
             **** ERROR   91
0784 FFFF  FFFF     493   fldd f0,f1,f2
             **** ERROR   91
0788 FFFF  FFFF     494   fldd f0,@r4,#2
             **** ERROR   91
078C FFFF  FFFF     495   fldd f0,r4,#4
             **** ERROR   91
0790 FFFF  FFFF     496   fldd @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0794 9E08           498   ret
0796 03  
079A                499 END tproc
                    500 END t

 478 errors
Assembly complete
