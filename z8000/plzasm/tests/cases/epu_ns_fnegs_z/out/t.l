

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
0000 FFFF  FFFF      15   fnegs
             **** ERROR   91
0004 FFFF  FFFF      16   fnegs f0
             **** ERROR   91
0008 FFFF  FFFF      17   fnegs f7
             **** ERROR   91
000C FFFF  FFFF      18   fnegs ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fnegs ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fnegs r4
             **** ERROR   91
0018 FFFF  FFFF      21   fnegs rr4
             **** ERROR   91
001C FFFF  FFFF      22   fnegs rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fnegs rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fnegs @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fnegs @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fnegs #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fnegs #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fnegs #2
             **** ERROR   91
0038 FFFF  FFFF      29   fnegs other
             **** ERROR   91
003C FFFF  FFFF      30   fnegs other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fnegs r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fnegs r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fnegs |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fnegs scon
             **** ERROR   91
0050 FFFF  FFFF      35   fnegs pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fnegs pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fnegs traps
             **** ERROR   91
005C FFFF  FFFF      38   fnegs fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fnegs user
             **** ERROR   91
0064 FFFF  FFFF      40   fnegs fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fnegs fop2
             **** ERROR   91
006C FFFF  FFFF      42   fnegs ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fnegs invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fnegs intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fnegs sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fnegs cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fnegs inv
             **** ERROR   91
0084 FFFF  FFFF      48   fnegs fov
             **** ERROR   91
0088 FFFF  FFFF      49   fnegs un
             **** ERROR   91
008C FFFF  FFFF      50   fnegs dz
             **** ERROR   91
0090 FFFF  FFFF      51   fnegs inx
             **** ERROR   91
0094 FFFF  FFFF      52   fnegs de
             **** ERROR   91
0098 FFFF  FFFF      53   fnegs nan
             **** ERROR   91
009C FFFF  FFFF      54   fnegs ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fnegs inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fnegs un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fnegs rn
             **** ERROR   91
00AC FFFF  FFFF      58   fnegs rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fnegs rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fnegs rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fnegs aff
             **** ERROR   91
00BC FFFF  FFFF      62   fnegs proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fnegs rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fnegs dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fnegs sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fnegs flags
             **** ERROR   91
00D0 8E04  8090      67   fnegs f0,f0
00D4 8E04  8790      68   fnegs f0,f7
00D8 FFFF  FFFF      69   fnegs f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fnegs f0,ff6
             **** ERROR   91
00E0 8F08  8491      71   fnegs f0,r4
00E4 FFFF  FFFF      72   fnegs f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fnegs f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fnegs f0,rq4
             **** ERROR   91
00F0 0F44  8091      75   fnegs f0,@r4
00F4 FFFF  FFFF      76   fnegs f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fnegs f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fnegs f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fnegs f0,#2
             **** ERROR   91
0104 4F04  8091      80   fnegs f0,other
0108 0000' 
010A 4F44  8091      81   fnegs f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fnegs f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fnegs f0,r4(r5)
             **** ERROR   91
0118 4F04  8091      84   fnegs f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fnegs f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fnegs f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fnegs f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fnegs f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fnegs f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fnegs f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fnegs f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fnegs f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fnegs f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fnegs f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fnegs f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fnegs f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fnegs f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fnegs f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fnegs f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fnegs f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fnegs f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fnegs f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fnegs f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fnegs f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fnegs f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fnegs f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fnegs f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fnegs f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fnegs f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fnegs f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fnegs f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fnegs f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fnegs f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fnegs f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fnegs f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fnegs f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fnegs f0,flags
             **** ERROR   91
01A0 8E74  8090     118   fnegs f7,f0
01A4 8E74  8790     119   fnegs f7,f7
01A8 FFFF  FFFF     120   fnegs f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fnegs f7,ff6
             **** ERROR   91
01B0 8F78  8491     122   fnegs f7,r4
01B4 FFFF  FFFF     123   fnegs f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fnegs f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fnegs f7,rq4
             **** ERROR   91
01C0 0F44  8791     126   fnegs f7,@r4
01C4 FFFF  FFFF     127   fnegs f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fnegs f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fnegs f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fnegs f7,#2
             **** ERROR   91
01D4 4F04  8791     131   fnegs f7,other
01D8 0000' 
01DA 4F44  8791     132   fnegs f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fnegs f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fnegs f7,r4(r5)
             **** ERROR   91
01E8 4F04  8791     135   fnegs f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fnegs f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fnegs f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fnegs f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fnegs f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fnegs f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fnegs f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fnegs f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fnegs f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fnegs f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fnegs f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fnegs f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fnegs f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fnegs f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fnegs f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fnegs f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fnegs f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fnegs f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fnegs f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fnegs f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fnegs f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fnegs f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fnegs f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fnegs f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fnegs f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fnegs f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fnegs f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fnegs f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fnegs f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fnegs f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fnegs f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fnegs f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fnegs f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fnegs f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fnegs ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fnegs ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fnegs ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fnegs ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fnegs ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fnegs ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fnegs ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fnegs ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fnegs ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fnegs ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fnegs ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fnegs ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fnegs ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fnegs ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fnegs ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fnegs ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fnegs ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fnegs ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fnegs ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fnegs ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fnegs ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fnegs ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fnegs ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fnegs ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fnegs ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fnegs ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fnegs ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fnegs ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fnegs ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fnegs ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fnegs ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fnegs ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fnegs ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fnegs ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fnegs ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fnegs ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fnegs ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fnegs ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fnegs ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fnegs ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fnegs ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fnegs ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fnegs ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fnegs ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fnegs ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fnegs ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fnegs ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fnegs ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fnegs ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fnegs ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fnegs ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fnegs ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fnegs ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fnegs ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fnegs ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fnegs ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fnegs ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fnegs ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fnegs ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fnegs ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fnegs ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fnegs ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fnegs ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fnegs ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fnegs ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fnegs ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fnegs ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fnegs ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fnegs ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fnegs ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fnegs ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fnegs ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fnegs ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fnegs ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fnegs ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fnegs ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fnegs ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fnegs ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fnegs ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fnegs ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fnegs ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fnegs ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fnegs ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fnegs ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fnegs ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fnegs ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fnegs ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fnegs ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fnegs ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fnegs ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fnegs ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fnegs ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fnegs ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fnegs ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fnegs ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fnegs ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fnegs ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fnegs ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fnegs ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fnegs ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fnegs ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fnegs ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fnegs r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fnegs r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fnegs r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fnegs r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fnegs r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fnegs r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fnegs r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fnegs r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fnegs r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fnegs r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fnegs r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fnegs r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fnegs r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fnegs r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fnegs r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fnegs r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fnegs r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fnegs r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fnegs r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fnegs r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fnegs r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fnegs r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fnegs r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fnegs r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fnegs r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fnegs r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fnegs r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fnegs r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fnegs r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fnegs r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fnegs r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fnegs r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fnegs r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fnegs r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fnegs r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fnegs r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fnegs r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fnegs r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fnegs r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fnegs r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fnegs r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fnegs r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fnegs r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fnegs r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fnegs r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fnegs r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fnegs r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fnegs r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fnegs r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fnegs r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fnegs r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fnegs @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fnegs @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fnegs @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fnegs @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fnegs @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fnegs @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fnegs @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fnegs @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fnegs @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fnegs @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fnegs @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fnegs @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fnegs @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fnegs @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fnegs @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fnegs @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fnegs @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fnegs @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fnegs @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fnegs @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fnegs @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fnegs @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fnegs @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fnegs @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fnegs @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fnegs @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fnegs @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fnegs @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fnegs @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fnegs @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fnegs @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fnegs @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fnegs @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fnegs @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fnegs @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fnegs @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fnegs @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fnegs @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fnegs @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fnegs @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fnegs @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fnegs @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fnegs @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fnegs @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fnegs @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fnegs @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fnegs @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fnegs @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fnegs @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fnegs @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fnegs @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fnegs scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fnegs scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fnegs scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fnegs pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fnegs pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fnegs pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fnegs pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fnegs pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fnegs pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fnegs traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fnegs traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fnegs traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fnegs fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fnegs fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fnegs fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fnegs user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fnegs user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fnegs user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fnegs fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fnegs fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fnegs fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fnegs fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fnegs fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fnegs fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fnegs ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fnegs ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fnegs ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fnegs invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fnegs invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fnegs invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fnegs intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fnegs intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fnegs intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fnegs sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fnegs sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fnegs sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fnegs cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fnegs cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fnegs cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fnegs inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fnegs inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fnegs inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fnegs fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fnegs fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fnegs fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fnegs un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fnegs un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fnegs un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fnegs dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fnegs dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fnegs dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fnegs inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fnegs inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fnegs inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fnegs de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fnegs de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fnegs de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fnegs nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fnegs nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fnegs nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fnegs ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fnegs ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fnegs ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fnegs inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fnegs inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fnegs inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fnegs un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fnegs un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fnegs un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fnegs rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fnegs rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fnegs rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fnegs rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fnegs rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fnegs rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fnegs rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fnegs rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fnegs rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fnegs rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fnegs rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fnegs rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fnegs aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fnegs aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fnegs aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fnegs proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fnegs proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fnegs proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fnegs rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fnegs rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fnegs rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fnegs dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fnegs dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fnegs dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fnegs sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fnegs sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fnegs sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fnegs flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fnegs flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fnegs flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fnegs other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fnegs other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fnegs other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fnegs #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fnegs #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fnegs #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fnegs rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fnegs rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fnegs rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fnegs rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fnegs rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fnegs rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fnegs other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fnegs other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fnegs other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fnegs r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fnegs r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fnegs r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fnegs r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fnegs r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fnegs r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fnegs f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fnegs f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fnegs f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fnegs @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 01  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
