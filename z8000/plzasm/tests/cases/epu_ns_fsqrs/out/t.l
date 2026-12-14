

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
0000 FFFF  FFFF      15   fsqrs
             **** ERROR   91
0004 FFFF  FFFF      16   fsqrs f0
             **** ERROR   91
0008 FFFF  FFFF      17   fsqrs f7
             **** ERROR   91
000C FFFF  FFFF      18   fsqrs ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fsqrs ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fsqrs r4
             **** ERROR   91
0018 FFFF  FFFF      21   fsqrs rr4
             **** ERROR   91
001C FFFF  FFFF      22   fsqrs rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fsqrs rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fsqrs @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fsqrs @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fsqrs #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fsqrs #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fsqrs #2
             **** ERROR   91
0038 FFFF  FFFF      29   fsqrs other
             **** ERROR   91
003C FFFF  FFFF      30   fsqrs other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fsqrs r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fsqrs r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fsqrs |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fsqrs scon
             **** ERROR   91
0050 FFFF  FFFF      35   fsqrs pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fsqrs pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fsqrs traps
             **** ERROR   91
005C FFFF  FFFF      38   fsqrs fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fsqrs user
             **** ERROR   91
0064 FFFF  FFFF      40   fsqrs fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fsqrs fop2
             **** ERROR   91
006C FFFF  FFFF      42   fsqrs ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fsqrs invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fsqrs intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fsqrs sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fsqrs cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fsqrs inv
             **** ERROR   91
0084 FFFF  FFFF      48   fsqrs fov
             **** ERROR   91
0088 FFFF  FFFF      49   fsqrs un
             **** ERROR   91
008C FFFF  FFFF      50   fsqrs dz
             **** ERROR   91
0090 FFFF  FFFF      51   fsqrs inx
             **** ERROR   91
0094 FFFF  FFFF      52   fsqrs de
             **** ERROR   91
0098 FFFF  FFFF      53   fsqrs nan
             **** ERROR   91
009C FFFF  FFFF      54   fsqrs ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fsqrs inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fsqrs un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fsqrs rn
             **** ERROR   91
00AC FFFF  FFFF      58   fsqrs rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fsqrs rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fsqrs rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fsqrs aff
             **** ERROR   91
00BC FFFF  FFFF      62   fsqrs proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fsqrs rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fsqrs dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fsqrs sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fsqrs flags
             **** ERROR   91
00D0 8E04  80C0      67   fsqrs f0,f0
00D4 8E04  87C0      68   fsqrs f0,f7
00D8 FFFF  FFFF      69   fsqrs f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fsqrs f0,ff6
             **** ERROR   91
00E0 8F08  84C1      71   fsqrs f0,r4
00E4 FFFF  FFFF      72   fsqrs f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fsqrs f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fsqrs f0,rq4
             **** ERROR   91
00F0 0F44  80C1      75   fsqrs f0,@r4
00F4 FFFF  FFFF      76   fsqrs f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fsqrs f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fsqrs f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fsqrs f0,#2
             **** ERROR   91
0104 4F04  80C1      80   fsqrs f0,other
0108 0000' 
010A 4F44  80C1      81   fsqrs f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fsqrs f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fsqrs f0,r4(r5)
             **** ERROR   91
0118 4F04  80C1      84   fsqrs f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fsqrs f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fsqrs f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fsqrs f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fsqrs f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fsqrs f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fsqrs f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fsqrs f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fsqrs f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fsqrs f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fsqrs f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fsqrs f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fsqrs f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fsqrs f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fsqrs f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fsqrs f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fsqrs f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fsqrs f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fsqrs f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fsqrs f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fsqrs f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fsqrs f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fsqrs f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fsqrs f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fsqrs f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fsqrs f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fsqrs f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fsqrs f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fsqrs f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fsqrs f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fsqrs f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fsqrs f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fsqrs f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fsqrs f0,flags
             **** ERROR   91
01A0 8E74  80C0     118   fsqrs f7,f0
01A4 8E74  87C0     119   fsqrs f7,f7
01A8 FFFF  FFFF     120   fsqrs f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fsqrs f7,ff6
             **** ERROR   91
01B0 8F78  84C1     122   fsqrs f7,r4
01B4 FFFF  FFFF     123   fsqrs f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fsqrs f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fsqrs f7,rq4
             **** ERROR   91
01C0 0F44  87C1     126   fsqrs f7,@r4
01C4 FFFF  FFFF     127   fsqrs f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fsqrs f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fsqrs f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fsqrs f7,#2
             **** ERROR   91
01D4 4F04  87C1     131   fsqrs f7,other
01D8 0000' 
01DA 4F44  87C1     132   fsqrs f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fsqrs f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fsqrs f7,r4(r5)
             **** ERROR   91
01E8 4F04  87C1     135   fsqrs f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fsqrs f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fsqrs f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fsqrs f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fsqrs f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fsqrs f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fsqrs f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fsqrs f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fsqrs f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fsqrs f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fsqrs f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fsqrs f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fsqrs f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fsqrs f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fsqrs f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fsqrs f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fsqrs f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fsqrs f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fsqrs f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fsqrs f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fsqrs f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fsqrs f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fsqrs f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fsqrs f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fsqrs f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fsqrs f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fsqrs f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fsqrs f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fsqrs f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fsqrs f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fsqrs f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fsqrs f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fsqrs f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fsqrs f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fsqrs ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fsqrs ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fsqrs ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fsqrs ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fsqrs ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fsqrs ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fsqrs ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fsqrs ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fsqrs ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fsqrs ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fsqrs ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fsqrs ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fsqrs ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fsqrs ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fsqrs ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fsqrs ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fsqrs ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fsqrs ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fsqrs ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fsqrs ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fsqrs ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fsqrs ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fsqrs ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fsqrs ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fsqrs ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fsqrs ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fsqrs ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fsqrs ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fsqrs ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fsqrs ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fsqrs ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fsqrs ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fsqrs ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fsqrs ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fsqrs ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fsqrs ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fsqrs ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fsqrs ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fsqrs ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fsqrs ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fsqrs ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fsqrs ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fsqrs ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fsqrs ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fsqrs ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fsqrs ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fsqrs ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fsqrs ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fsqrs ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fsqrs ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fsqrs ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fsqrs ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fsqrs ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fsqrs ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fsqrs ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fsqrs ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fsqrs ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fsqrs ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fsqrs ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fsqrs ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fsqrs ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fsqrs ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fsqrs ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fsqrs ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fsqrs ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fsqrs ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fsqrs ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fsqrs ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fsqrs ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fsqrs ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fsqrs ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fsqrs ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fsqrs ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fsqrs ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fsqrs ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fsqrs ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fsqrs ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fsqrs ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fsqrs ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fsqrs ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fsqrs ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fsqrs ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fsqrs ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fsqrs ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fsqrs ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fsqrs ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fsqrs ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fsqrs ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fsqrs ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fsqrs ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fsqrs ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fsqrs ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fsqrs ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fsqrs ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fsqrs ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fsqrs ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fsqrs ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fsqrs ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fsqrs ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fsqrs ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fsqrs ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fsqrs ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fsqrs r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fsqrs r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fsqrs r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fsqrs r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fsqrs r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fsqrs r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fsqrs r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fsqrs r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fsqrs r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fsqrs r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fsqrs r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fsqrs r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fsqrs r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fsqrs r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fsqrs r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fsqrs r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fsqrs r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fsqrs r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fsqrs r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fsqrs r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fsqrs r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fsqrs r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fsqrs r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fsqrs r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fsqrs r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fsqrs r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fsqrs r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fsqrs r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fsqrs r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fsqrs r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fsqrs r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fsqrs r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fsqrs r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fsqrs r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fsqrs r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fsqrs r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fsqrs r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fsqrs r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fsqrs r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fsqrs r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fsqrs r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fsqrs r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fsqrs r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fsqrs r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fsqrs r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fsqrs r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fsqrs r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fsqrs r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fsqrs r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fsqrs r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fsqrs r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fsqrs @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fsqrs @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fsqrs @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fsqrs @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fsqrs @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fsqrs @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fsqrs @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fsqrs @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fsqrs @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fsqrs @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fsqrs @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fsqrs @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fsqrs @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fsqrs @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fsqrs @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fsqrs @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fsqrs @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fsqrs @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fsqrs @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fsqrs @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fsqrs @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fsqrs @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fsqrs @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fsqrs @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fsqrs @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fsqrs @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fsqrs @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fsqrs @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fsqrs @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fsqrs @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fsqrs @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fsqrs @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fsqrs @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fsqrs @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fsqrs @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fsqrs @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fsqrs @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fsqrs @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fsqrs @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fsqrs @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fsqrs @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fsqrs @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fsqrs @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fsqrs @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fsqrs @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fsqrs @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fsqrs @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fsqrs @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fsqrs @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fsqrs @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fsqrs @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fsqrs scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fsqrs scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fsqrs scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fsqrs pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fsqrs pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fsqrs pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fsqrs pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fsqrs pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fsqrs pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fsqrs traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fsqrs traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fsqrs traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fsqrs fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fsqrs fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fsqrs fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fsqrs user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fsqrs user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fsqrs user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fsqrs fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fsqrs fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fsqrs fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fsqrs fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fsqrs fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fsqrs fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fsqrs ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fsqrs ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fsqrs ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fsqrs invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fsqrs invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fsqrs invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fsqrs intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fsqrs intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fsqrs intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fsqrs sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fsqrs sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fsqrs sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fsqrs cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fsqrs cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fsqrs cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fsqrs inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fsqrs inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fsqrs inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fsqrs fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fsqrs fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fsqrs fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fsqrs un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fsqrs un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fsqrs un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fsqrs dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fsqrs dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fsqrs dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fsqrs inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fsqrs inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fsqrs inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fsqrs de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fsqrs de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fsqrs de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fsqrs nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fsqrs nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fsqrs nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fsqrs ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fsqrs ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fsqrs ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fsqrs inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fsqrs inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fsqrs inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fsqrs un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fsqrs un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fsqrs un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fsqrs rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fsqrs rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fsqrs rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fsqrs rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fsqrs rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fsqrs rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fsqrs rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fsqrs rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fsqrs rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fsqrs rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fsqrs rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fsqrs rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fsqrs aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fsqrs aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fsqrs aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fsqrs proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fsqrs proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fsqrs proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fsqrs rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fsqrs rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fsqrs rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fsqrs dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fsqrs dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fsqrs dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fsqrs sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fsqrs sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fsqrs sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fsqrs flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fsqrs flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fsqrs flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fsqrs other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fsqrs other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fsqrs other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fsqrs #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fsqrs #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fsqrs #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fsqrs rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fsqrs rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fsqrs rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fsqrs rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fsqrs rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fsqrs rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fsqrs other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fsqrs other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fsqrs other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fsqrs r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fsqrs r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fsqrs r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fsqrs r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fsqrs r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fsqrs r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fsqrs f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fsqrs f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fsqrs f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fsqrs @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 01  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
