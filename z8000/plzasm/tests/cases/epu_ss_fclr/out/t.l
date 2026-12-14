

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
0000 FFFF  FFFF      16   fclr
             **** ERROR   91
0004 8E04  0000      17   fclr f0
0008 8E74  0000      18   fclr f7
000C FFFF  FFFF      19   fclr ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fclr ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fclr r4
             **** ERROR   91
0018 FFFF  FFFF      22   fclr rr4
             **** ERROR   91
001C FFFF  FFFF      23   fclr rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fclr rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fclr @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fclr @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fclr #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fclr #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fclr #2
             **** ERROR   91
0038 FFFF  FFFF      30   fclr other
             **** ERROR   91
003C FFFF  FFFF      31   fclr other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fclr r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fclr r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fclr |other|
             **** ERROR   91
004C FFFF  FFFF      35   fclr scon
             **** ERROR   91
0050 FFFF  FFFF      36   fclr pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fclr pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fclr traps
             **** ERROR   91
005C FFFF  FFFF      39   fclr fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fclr user
             **** ERROR   91
0064 FFFF  FFFF      41   fclr fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fclr fop2
             **** ERROR   91
006C FFFF  FFFF      43   fclr ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fclr invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fclr intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fclr sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fclr cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fclr inv
             **** ERROR   91
0084 FFFF  FFFF      49   fclr fov
             **** ERROR   91
0088 FFFF  FFFF      50   fclr un
             **** ERROR   91
008C FFFF  FFFF      51   fclr dz
             **** ERROR   91
0090 FFFF  FFFF      52   fclr inx
             **** ERROR   91
0094 FFFF  FFFF      53   fclr de
             **** ERROR   91
0098 FFFF  FFFF      54   fclr nan
             **** ERROR   91
009C FFFF  FFFF      55   fclr ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fclr inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fclr un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fclr rn
             **** ERROR   91
00AC FFFF  FFFF      59   fclr rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fclr rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fclr rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fclr aff
             **** ERROR   91
00BC FFFF  FFFF      63   fclr proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fclr rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fclr dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fclr sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fclr flags
             **** ERROR   91
00D0 8E04  0000      68   fclr f0,f0
             **** ERROR   91
00D4 8E04  0000      69   fclr f0,f7
             **** ERROR   91
00D8 8E04  0000      70   fclr f0,ff0
             **** ERROR   91
00DC 8E04  0000      71   fclr f0,ff6
             **** ERROR   91
00E0 8E04  0000      72   fclr f0,r4
             **** ERROR   91
00E4 8E04  0000      73   fclr f0,rr4
             **** ERROR   91
00E8 8E04  0000      74   fclr f0,rh4
             **** ERROR   91
00EC 8E04  0000      75   fclr f0,rq4
             **** ERROR   91
00F0 8E04  0000      76   fclr f0,@r4
             **** ERROR   91
00F4 8E04  0000      77   fclr f0,@rr4
             **** ERROR   91
00F8 8E04  0000      78   fclr f0,#%4120
             **** ERROR   91
00FC 8E04  0000      79   fclr f0,#%41200000
             **** ERROR   91
0100 8E04  0000      80   fclr f0,#2
             **** ERROR   91
0104 8E04  0000      81   fclr f0,other
             **** ERROR   91
0108 8E04  0000      82   fclr f0,other(r4)
             **** ERROR   91
010C 8E04  0000      83   fclr f0,r4(#2)
             **** ERROR   91
0110 8E04  0000      84   fclr f0,r4(r5)
             **** ERROR   91
0114 8E04  0000      85   fclr f0,|other|
             **** ERROR   91
0118 8E04  0000      86   fclr f0,scon
             **** ERROR   91
011C 8E04  0000      87   fclr f0,pc1
             **** ERROR   91
0120 8E04  0000      88   fclr f0,pc2
             **** ERROR   91
0124 8E04  0000      89   fclr f0,traps
             **** ERROR   91
0128 8E04  0000      90   fclr f0,fflags
             **** ERROR   91
012C 8E04  0000      91   fclr f0,user
             **** ERROR   91
0130 8E04  0000      92   fclr f0,fop1
             **** ERROR   91
0134 8E04  0000      93   fclr f0,fop2
             **** ERROR   91
0138 8E04  0000      94   fclr f0,ouflg
             **** ERROR   91
013C 8E04  0000      95   fclr f0,invflg
             **** ERROR   91
0140 8E04  0000      96   fclr f0,intflg
             **** ERROR   91
0144 8E04  0000      97   fclr f0,sysflg
             **** ERROR   91
0148 8E04  0000      98   fclr f0,cmpflg
             **** ERROR   91
014C 8E04  0000      99   fclr f0,inv
             **** ERROR   91
0150 8E04  0000     100   fclr f0,fov
             **** ERROR   91
0154 8E04  0000     101   fclr f0,un
             **** ERROR   91
0158 8E04  0000     102   fclr f0,dz
             **** ERROR   91
015C 8E04  0000     103   fclr f0,inx
             **** ERROR   91
0160 8E04  0000     104   fclr f0,de
             **** ERROR   91
0164 8E04  0000     105   fclr f0,nan
             **** ERROR   91
0168 8E04  0000     106   fclr f0,ix
             **** ERROR   91
016C 8E04  0000     107   fclr f0,inv fov
             **** ERROR   91
0170 8E04  0000     108   fclr f0,un dz inx de nan ix
             **** ERROR   91
0174 8E04  0000     109   fclr f0,rn
             **** ERROR   91
0178 8E04  0000     110   fclr f0,rz
             **** ERROR   91
017C 8E04  0000     111   fclr f0,rp
             **** ERROR   91
0180 8E04  0000     112   fclr f0,rm
             **** ERROR   91
0184 8E04  0000     113   fclr f0,aff
             **** ERROR   91
0188 8E04  0000     114   fclr f0,proj
             **** ERROR   91
018C 8E04  0000     115   fclr f0,rn aff
             **** ERROR   91
0190 8E04  0000     116   fclr f0,dbl
             **** ERROR   91
0194 8E04  0000     117   fclr f0,sgl
             **** ERROR   91
0198 8E04  0000     118   fclr f0,flags
             **** ERROR   91
019C 8E74  0000     119   fclr f7,f0
             **** ERROR   91
01A0 8E74  0000     120   fclr f7,f7
             **** ERROR   91
01A4 8E74  0000     121   fclr f7,ff0
             **** ERROR   91
01A8 8E74  0000     122   fclr f7,ff6
             **** ERROR   91
01AC 8E74  0000     123   fclr f7,r4
             **** ERROR   91
01B0 8E74  0000     124   fclr f7,rr4
             **** ERROR   91
01B4 8E74  0000     125   fclr f7,rh4
             **** ERROR   91
01B8 8E74  0000     126   fclr f7,rq4
             **** ERROR   91
01BC 8E74  0000     127   fclr f7,@r4
             **** ERROR   91
01C0 8E74  0000     128   fclr f7,@rr4
             **** ERROR   91
01C4 8E74  0000     129   fclr f7,#%4120
             **** ERROR   91
01C8 8E74  0000     130   fclr f7,#%41200000
             **** ERROR   91
01CC 8E74  0000     131   fclr f7,#2
             **** ERROR   91
01D0 8E74  0000     132   fclr f7,other
             **** ERROR   91
01D4 8E74  0000     133   fclr f7,other(r4)
             **** ERROR   91
01D8 8E74  0000     134   fclr f7,r4(#2)
             **** ERROR   91
01DC 8E74  0000     135   fclr f7,r4(r5)
             **** ERROR   91
01E0 8E74  0000     136   fclr f7,|other|
             **** ERROR   91
01E4 8E74  0000     137   fclr f7,scon
             **** ERROR   91
01E8 8E74  0000     138   fclr f7,pc1
             **** ERROR   91
01EC 8E74  0000     139   fclr f7,pc2
             **** ERROR   91
01F0 8E74  0000     140   fclr f7,traps
             **** ERROR   91
01F4 8E74  0000     141   fclr f7,fflags
             **** ERROR   91
01F8 8E74  0000     142   fclr f7,user
             **** ERROR   91
01FC 8E74  0000     143   fclr f7,fop1
             **** ERROR   91
0200 8E74  0000     144   fclr f7,fop2
             **** ERROR   91
0204 8E74  0000     145   fclr f7,ouflg
             **** ERROR   91
0208 8E74  0000     146   fclr f7,invflg
             **** ERROR   91
020C 8E74  0000     147   fclr f7,intflg
             **** ERROR   91
0210 8E74  0000     148   fclr f7,sysflg
             **** ERROR   91
0214 8E74  0000     149   fclr f7,cmpflg
             **** ERROR   91
0218 8E74  0000     150   fclr f7,inv
             **** ERROR   91
021C 8E74  0000     151   fclr f7,fov
             **** ERROR   91
0220 8E74  0000     152   fclr f7,un
             **** ERROR   91
0224 8E74  0000     153   fclr f7,dz
             **** ERROR   91
0228 8E74  0000     154   fclr f7,inx
             **** ERROR   91
022C 8E74  0000     155   fclr f7,de
             **** ERROR   91
0230 8E74  0000     156   fclr f7,nan
             **** ERROR   91
0234 8E74  0000     157   fclr f7,ix
             **** ERROR   91
0238 8E74  0000     158   fclr f7,inv fov
             **** ERROR   91
023C 8E74  0000     159   fclr f7,un dz inx de nan ix
             **** ERROR   91
0240 8E74  0000     160   fclr f7,rn
             **** ERROR   91
0244 8E74  0000     161   fclr f7,rz
             **** ERROR   91
0248 8E74  0000     162   fclr f7,rp
             **** ERROR   91
024C 8E74  0000     163   fclr f7,rm
             **** ERROR   91
0250 8E74  0000     164   fclr f7,aff
             **** ERROR   91
0254 8E74  0000     165   fclr f7,proj
             **** ERROR   91
0258 8E74  0000     166   fclr f7,rn aff
             **** ERROR   91
025C 8E74  0000     167   fclr f7,dbl
             **** ERROR   91
0260 8E74  0000     168   fclr f7,sgl
             **** ERROR   91
0264 8E74  0000     169   fclr f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fclr ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fclr ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fclr ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fclr ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fclr ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fclr ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fclr ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fclr ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fclr ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fclr ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fclr ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fclr ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fclr ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fclr ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fclr ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fclr ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fclr ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fclr ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fclr ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fclr ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fclr ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fclr ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fclr ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fclr ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fclr ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fclr ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fclr ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fclr ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fclr ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fclr ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fclr ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fclr ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fclr ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fclr ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fclr ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fclr ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fclr ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fclr ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fclr ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fclr ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fclr ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fclr ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fclr ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fclr ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fclr ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fclr ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fclr ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fclr ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fclr ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fclr ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fclr ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fclr ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fclr ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fclr ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fclr ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fclr ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fclr ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fclr ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fclr ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fclr ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fclr ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fclr ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fclr ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fclr ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fclr ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fclr ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fclr ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fclr ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fclr ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fclr ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fclr ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fclr ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fclr ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fclr ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fclr ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fclr ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fclr ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fclr ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fclr ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fclr ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fclr ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fclr ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fclr ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fclr ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fclr ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fclr ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fclr ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fclr ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fclr ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fclr ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fclr ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fclr ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fclr ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fclr ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fclr ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fclr ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fclr ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fclr ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fclr ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fclr ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fclr ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fclr ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fclr r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fclr r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fclr r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fclr r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fclr r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fclr r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fclr r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fclr r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fclr r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fclr r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fclr r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fclr r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fclr r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fclr r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fclr r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fclr r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fclr r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fclr r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fclr r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fclr r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fclr r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fclr r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fclr r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fclr r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fclr r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fclr r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fclr r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fclr r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fclr r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fclr r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fclr r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fclr r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fclr r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fclr r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fclr r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fclr r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fclr r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fclr r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fclr r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fclr r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fclr r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fclr r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fclr r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fclr r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fclr r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fclr r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fclr r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fclr r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fclr r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fclr r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fclr r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fclr @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fclr @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fclr @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fclr @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fclr @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fclr @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fclr @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fclr @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fclr @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fclr @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fclr @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fclr @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fclr @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fclr @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fclr @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fclr @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fclr @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fclr @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fclr @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fclr @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fclr @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fclr @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fclr @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fclr @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fclr @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fclr @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fclr @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fclr @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fclr @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fclr @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fclr @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fclr @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fclr @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fclr @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fclr @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fclr @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fclr @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fclr @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fclr @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fclr @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fclr @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fclr @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fclr @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fclr @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fclr @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fclr @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fclr @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fclr @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fclr @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fclr @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fclr @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fclr scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fclr scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fclr scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fclr pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fclr pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fclr pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fclr pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fclr pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fclr pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fclr traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fclr traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fclr traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fclr fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fclr fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fclr fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fclr user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fclr user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fclr user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fclr fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fclr fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fclr fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fclr fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fclr fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fclr fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fclr ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fclr ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fclr ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fclr invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fclr invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fclr invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fclr intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fclr intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fclr intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fclr sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fclr sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fclr sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fclr cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fclr cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fclr cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 FFFF  FFFF     413   fclr inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fclr inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fclr inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fclr fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fclr fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fclr fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fclr un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fclr un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fclr un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fclr dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fclr dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fclr dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fclr inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fclr inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fclr inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fclr de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fclr de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fclr de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fclr nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fclr nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fclr nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fclr ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fclr ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fclr ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fclr inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fclr inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fclr inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fclr un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fclr un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fclr un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC FFFF  FFFF     443   fclr rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fclr rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fclr rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fclr rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fclr rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fclr rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fclr rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fclr rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fclr rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fclr rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fclr rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fclr rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fclr aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fclr aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fclr aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fclr proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fclr proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fclr proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fclr rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fclr rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fclr rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fclr dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fclr dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fclr dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fclr sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fclr sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fclr sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fclr flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fclr flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fclr flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fclr other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fclr other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fclr other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fclr #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fclr #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fclr #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fclr rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fclr rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fclr rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fclr rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fclr rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fclr rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fclr other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fclr other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fclr other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fclr r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fclr r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fclr r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fclr r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fclr r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fclr r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 8E04  0000     494   fclr f0,f1,f2
             **** ERROR   91
077C 8E04  0000     495   fclr f0,@r4,#2
             **** ERROR   91
0780 8E04  0000     496   fclr f0,r4,#4
             **** ERROR   91
0784 FFFF  FFFF     497   fclr @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 813 errors
Assembly complete
