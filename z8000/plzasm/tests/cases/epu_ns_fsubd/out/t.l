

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
0000 FFFF  FFFF      15   fsubd
             **** ERROR   91
0004 FFFF  FFFF      16   fsubd f0
             **** ERROR   91
0008 FFFF  FFFF      17   fsubd f7
             **** ERROR   91
000C FFFF  FFFF      18   fsubd ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fsubd ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fsubd r4
             **** ERROR   91
0018 FFFF  FFFF      21   fsubd rr4
             **** ERROR   91
001C FFFF  FFFF      22   fsubd rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fsubd rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fsubd @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fsubd @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fsubd #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fsubd #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fsubd #2
             **** ERROR   91
0038 FFFF  FFFF      29   fsubd other
             **** ERROR   91
003C FFFF  FFFF      30   fsubd other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fsubd r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fsubd r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fsubd |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fsubd scon
             **** ERROR   91
0050 FFFF  FFFF      35   fsubd pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fsubd pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fsubd traps
             **** ERROR   91
005C FFFF  FFFF      38   fsubd fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fsubd user
             **** ERROR   91
0064 FFFF  FFFF      40   fsubd fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fsubd fop2
             **** ERROR   91
006C FFFF  FFFF      42   fsubd ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fsubd invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fsubd intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fsubd sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fsubd cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fsubd inv
             **** ERROR   91
0084 FFFF  FFFF      48   fsubd fov
             **** ERROR   91
0088 FFFF  FFFF      49   fsubd un
             **** ERROR   91
008C FFFF  FFFF      50   fsubd dz
             **** ERROR   91
0090 FFFF  FFFF      51   fsubd inx
             **** ERROR   91
0094 FFFF  FFFF      52   fsubd de
             **** ERROR   91
0098 FFFF  FFFF      53   fsubd nan
             **** ERROR   91
009C FFFF  FFFF      54   fsubd ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fsubd inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fsubd un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fsubd rn
             **** ERROR   91
00AC FFFF  FFFF      58   fsubd rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fsubd rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fsubd rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fsubd aff
             **** ERROR   91
00BC FFFF  FFFF      62   fsubd proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fsubd rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fsubd dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fsubd sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fsubd flags
             **** ERROR   91
00D0 8E04  4090      67   fsubd f0,f0
00D4 8E04  4790      68   fsubd f0,f7
00D8 FFFF  FFFF      69   fsubd f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fsubd f0,ff6
             **** ERROR   91
00E0 8F08  4493      71   fsubd f0,r4
00E4 FFFF  FFFF      72   fsubd f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      73   fsubd f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fsubd f0,rq4
             **** ERROR   91
00F0 0F44  4093      75   fsubd f0,@r4
00F4 FFFF  FFFF      76   fsubd f0,@rr4
             **** ERROR   92
             **** ERROR   91
00F8 FFFF  FFFF      77   fsubd f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fsubd f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fsubd f0,#2
             **** ERROR   91
0104 4F04  4093      80   fsubd f0,other
0108 0000' 
010A 4F44  4093      81   fsubd f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fsubd f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fsubd f0,r4(r5)
             **** ERROR   91
0118 4F04  4093      84   fsubd f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fsubd f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fsubd f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fsubd f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fsubd f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fsubd f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fsubd f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fsubd f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fsubd f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fsubd f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fsubd f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fsubd f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fsubd f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fsubd f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fsubd f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fsubd f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fsubd f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fsubd f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fsubd f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fsubd f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fsubd f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fsubd f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fsubd f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fsubd f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fsubd f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fsubd f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fsubd f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fsubd f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fsubd f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fsubd f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fsubd f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fsubd f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fsubd f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fsubd f0,flags
             **** ERROR   91
01A0 8E74  4090     118   fsubd f7,f0
01A4 8E74  4790     119   fsubd f7,f7
01A8 FFFF  FFFF     120   fsubd f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fsubd f7,ff6
             **** ERROR   91
01B0 8F78  4493     122   fsubd f7,r4
01B4 FFFF  FFFF     123   fsubd f7,rr4
             **** ERROR   91
01B8 FFFF  FFFF     124   fsubd f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fsubd f7,rq4
             **** ERROR   91
01C0 0F44  4793     126   fsubd f7,@r4
01C4 FFFF  FFFF     127   fsubd f7,@rr4
             **** ERROR   92
             **** ERROR   91
01C8 FFFF  FFFF     128   fsubd f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fsubd f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fsubd f7,#2
             **** ERROR   91
01D4 4F04  4793     131   fsubd f7,other
01D8 0000' 
01DA 4F44  4793     132   fsubd f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fsubd f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fsubd f7,r4(r5)
             **** ERROR   91
01E8 4F04  4793     135   fsubd f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fsubd f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fsubd f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fsubd f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fsubd f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fsubd f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fsubd f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fsubd f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fsubd f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fsubd f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fsubd f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fsubd f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fsubd f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fsubd f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fsubd f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fsubd f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fsubd f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fsubd f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fsubd f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fsubd f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fsubd f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fsubd f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fsubd f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fsubd f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fsubd f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fsubd f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fsubd f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fsubd f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fsubd f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fsubd f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fsubd f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fsubd f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fsubd f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fsubd f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fsubd ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fsubd ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fsubd ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fsubd ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fsubd ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fsubd ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fsubd ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fsubd ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fsubd ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fsubd ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fsubd ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fsubd ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fsubd ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fsubd ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fsubd ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fsubd ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fsubd ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fsubd ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fsubd ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fsubd ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fsubd ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fsubd ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fsubd ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fsubd ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fsubd ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fsubd ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fsubd ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fsubd ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fsubd ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fsubd ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fsubd ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fsubd ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fsubd ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fsubd ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fsubd ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fsubd ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fsubd ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fsubd ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fsubd ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fsubd ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fsubd ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fsubd ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fsubd ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fsubd ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fsubd ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fsubd ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fsubd ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fsubd ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fsubd ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fsubd ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fsubd ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fsubd ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fsubd ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fsubd ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fsubd ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fsubd ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fsubd ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fsubd ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fsubd ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fsubd ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fsubd ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fsubd ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fsubd ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fsubd ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fsubd ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fsubd ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fsubd ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fsubd ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fsubd ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fsubd ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fsubd ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fsubd ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fsubd ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fsubd ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fsubd ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fsubd ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fsubd ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fsubd ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fsubd ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fsubd ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fsubd ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fsubd ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fsubd ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fsubd ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fsubd ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fsubd ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fsubd ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fsubd ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fsubd ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fsubd ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fsubd ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fsubd ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fsubd ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fsubd ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fsubd ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fsubd ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fsubd ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fsubd ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fsubd ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fsubd ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fsubd ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fsubd ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fsubd r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fsubd r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fsubd r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fsubd r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fsubd r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fsubd r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fsubd r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fsubd r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fsubd r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fsubd r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fsubd r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fsubd r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fsubd r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fsubd r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fsubd r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fsubd r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fsubd r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fsubd r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fsubd r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fsubd r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fsubd r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fsubd r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fsubd r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fsubd r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fsubd r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fsubd r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fsubd r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fsubd r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fsubd r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fsubd r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fsubd r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fsubd r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fsubd r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fsubd r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fsubd r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fsubd r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fsubd r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fsubd r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fsubd r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fsubd r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fsubd r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fsubd r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fsubd r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fsubd r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fsubd r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fsubd r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fsubd r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fsubd r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fsubd r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fsubd r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fsubd r4,flags
             **** ERROR   91
04D4 FFFF  FFFF     322   fsubd @r4,f0
             **** ERROR   91
04D8 FFFF  FFFF     323   fsubd @r4,f7
             **** ERROR   91
04DC FFFF  FFFF     324   fsubd @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fsubd @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fsubd @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fsubd @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fsubd @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fsubd @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fsubd @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fsubd @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fsubd @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fsubd @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fsubd @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fsubd @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fsubd @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fsubd @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fsubd @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fsubd @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fsubd @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fsubd @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fsubd @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fsubd @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fsubd @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fsubd @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fsubd @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fsubd @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fsubd @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fsubd @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fsubd @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fsubd @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fsubd @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fsubd @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fsubd @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fsubd @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fsubd @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fsubd @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fsubd @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fsubd @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fsubd @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fsubd @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fsubd @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fsubd @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fsubd @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fsubd @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fsubd @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fsubd @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fsubd @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fsubd @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fsubd @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fsubd @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fsubd @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fsubd scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fsubd scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fsubd scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fsubd pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fsubd pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fsubd pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fsubd pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fsubd pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fsubd pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fsubd traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fsubd traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fsubd traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fsubd fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fsubd fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fsubd fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fsubd user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fsubd user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fsubd user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fsubd fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fsubd fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fsubd fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fsubd fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fsubd fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fsubd fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fsubd ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fsubd ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fsubd ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fsubd invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fsubd invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fsubd invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fsubd intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fsubd intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fsubd intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fsubd sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fsubd sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fsubd sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fsubd cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fsubd cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fsubd cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fsubd inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fsubd inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fsubd inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fsubd fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fsubd fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fsubd fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fsubd un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fsubd un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fsubd un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fsubd dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fsubd dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fsubd dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fsubd inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fsubd inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fsubd inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fsubd de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fsubd de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fsubd de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fsubd nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fsubd nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fsubd nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fsubd ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fsubd ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fsubd ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fsubd inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fsubd inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fsubd inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fsubd un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fsubd un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fsubd un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fsubd rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fsubd rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fsubd rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fsubd rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fsubd rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fsubd rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fsubd rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fsubd rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fsubd rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fsubd rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fsubd rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fsubd rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fsubd aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fsubd aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fsubd aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fsubd proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fsubd proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fsubd proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fsubd rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fsubd rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fsubd rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fsubd dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fsubd dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fsubd dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fsubd sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fsubd sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fsubd sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fsubd flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fsubd flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fsubd flags,@r4
             **** ERROR   91
072C FFFF  FFFF     472   fsubd other,f0
             **** ERROR   91
0730 FFFF  FFFF     473   fsubd other,r4
             **** ERROR   91
0734 FFFF  FFFF     474   fsubd other,@r4
             **** ERROR   91
0738 FFFF  FFFF     475   fsubd #2,f0
             **** ERROR   91
073C FFFF  FFFF     476   fsubd #2,r4
             **** ERROR   91
0740 FFFF  FFFF     477   fsubd #2,@r4
             **** ERROR   91
0744 FFFF  FFFF     478   fsubd rr4,f0
             **** ERROR   91
0748 FFFF  FFFF     479   fsubd rr4,r4
             **** ERROR   91
074C FFFF  FFFF     480   fsubd rr4,@r4
             **** ERROR   91
0750 FFFF  FFFF     481   fsubd rh4,f0
             **** ERROR   91
0754 FFFF  FFFF     482   fsubd rh4,r4
             **** ERROR   91
0758 FFFF  FFFF     483   fsubd rh4,@r4
             **** ERROR   91
075C FFFF  FFFF     484   fsubd other(r4),f0
             **** ERROR   91
0760 FFFF  FFFF     485   fsubd other(r4),r4
             **** ERROR   91
0764 FFFF  FFFF     486   fsubd other(r4),@r4
             **** ERROR   91
0768 FFFF  FFFF     487   fsubd r4(#2),f0
             **** ERROR   91
076C FFFF  FFFF     488   fsubd r4(#2),r4
             **** ERROR   91
0770 FFFF  FFFF     489   fsubd r4(#2),@r4
             **** ERROR   91
0774 FFFF  FFFF     490   fsubd r4(r5),f0
             **** ERROR   91
0778 FFFF  FFFF     491   fsubd r4(r5),r4
             **** ERROR   91
077C FFFF  FFFF     492   fsubd r4(r5),@r4
             **** ERROR   91
0780 FFFF  FFFF     493   fsubd f0,f1,f2
             **** ERROR   91
0784 FFFF  FFFF     494   fsubd f0,@r4,#2
             **** ERROR   91
0788 FFFF  FFFF     495   fsubd f0,r4,#4
             **** ERROR   91
078C FFFF  FFFF     496   fsubd @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0790 9E08           498   ret
0792 03  
0796                499 END tproc
                    500 END t

 484 errors
Assembly complete
