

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
0000 FFFF  FFFF      16   fcpzx
             **** ERROR   91
0004 8E00  0020      17   fcpzx f0
0008 8E70  0020      18   fcpzx f7
000C FFFF  FFFF      19   fcpzx ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fcpzx ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fcpzx r4
             **** ERROR   91
0018 FFFF  FFFF      22   fcpzx rr4
             **** ERROR   91
001C FFFF  FFFF      23   fcpzx rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fcpzx rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fcpzx @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fcpzx @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fcpzx #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fcpzx #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fcpzx #2
             **** ERROR   91
0038 FFFF  FFFF      30   fcpzx other
             **** ERROR   91
003C FFFF  FFFF      31   fcpzx other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fcpzx r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fcpzx r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fcpzx |other|
             **** ERROR   91
004C FFFF  FFFF      35   fcpzx scon
             **** ERROR   91
0050 FFFF  FFFF      36   fcpzx pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fcpzx pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fcpzx traps
             **** ERROR   91
005C FFFF  FFFF      39   fcpzx fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fcpzx user
             **** ERROR   91
0064 FFFF  FFFF      41   fcpzx fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fcpzx fop2
             **** ERROR   91
006C FFFF  FFFF      43   fcpzx ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fcpzx invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fcpzx intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fcpzx sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fcpzx cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fcpzx inv
             **** ERROR   91
0084 FFFF  FFFF      49   fcpzx fov
             **** ERROR   91
0088 FFFF  FFFF      50   fcpzx un
             **** ERROR   91
008C FFFF  FFFF      51   fcpzx dz
             **** ERROR   91
0090 FFFF  FFFF      52   fcpzx inx
             **** ERROR   91
0094 FFFF  FFFF      53   fcpzx de
             **** ERROR   91
0098 FFFF  FFFF      54   fcpzx nan
             **** ERROR   91
009C FFFF  FFFF      55   fcpzx ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fcpzx inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fcpzx un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fcpzx rn
             **** ERROR   91
00AC FFFF  FFFF      59   fcpzx rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fcpzx rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fcpzx rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fcpzx aff
             **** ERROR   91
00BC FFFF  FFFF      63   fcpzx proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fcpzx rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fcpzx dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fcpzx sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fcpzx flags
             **** ERROR   91
00D0 8E00  0020      68   fcpzx f0,f0
             **** ERROR   91
00D4 8E00  0020      69   fcpzx f0,f7
             **** ERROR   91
00D8 8E00  0020      70   fcpzx f0,ff0
             **** ERROR   91
00DC 8E00  0020      71   fcpzx f0,ff6
             **** ERROR   91
00E0 8E00  0020      72   fcpzx f0,r4
             **** ERROR   91
00E4 8E00  0020      73   fcpzx f0,rr4
             **** ERROR   91
00E8 8E00  0020      74   fcpzx f0,rh4
             **** ERROR   91
00EC 8E00  0020      75   fcpzx f0,rq4
             **** ERROR   91
00F0 8E00  0020      76   fcpzx f0,@r4
             **** ERROR   91
00F4 8E00  0020      77   fcpzx f0,@rr4
             **** ERROR   91
00F8 8E00  0020      78   fcpzx f0,#%4120
             **** ERROR   91
00FC 8E00  0020      79   fcpzx f0,#%41200000
             **** ERROR   91
0100 8E00  0020      80   fcpzx f0,#2
             **** ERROR   91
0104 8E00  0020      81   fcpzx f0,other
             **** ERROR   91
0108 8E00  0020      82   fcpzx f0,other(r4)
             **** ERROR   91
010C 8E00  0020      83   fcpzx f0,r4(#2)
             **** ERROR   91
0110 8E00  0020      84   fcpzx f0,r4(r5)
             **** ERROR   91
0114 8E00  0020      85   fcpzx f0,|other|
             **** ERROR   91
0118 8E00  0020      86   fcpzx f0,scon
             **** ERROR   91
011C 8E00  0020      87   fcpzx f0,pc1
             **** ERROR   91
0120 8E00  0020      88   fcpzx f0,pc2
             **** ERROR   91
0124 8E00  0020      89   fcpzx f0,traps
             **** ERROR   91
0128 8E00  0020      90   fcpzx f0,fflags
             **** ERROR   91
012C 8E00  0020      91   fcpzx f0,user
             **** ERROR   91
0130 8E00  0020      92   fcpzx f0,fop1
             **** ERROR   91
0134 8E00  0020      93   fcpzx f0,fop2
             **** ERROR   91
0138 8E00  0020      94   fcpzx f0,ouflg
             **** ERROR   91
013C 8E00  0020      95   fcpzx f0,invflg
             **** ERROR   91
0140 8E00  0020      96   fcpzx f0,intflg
             **** ERROR   91
0144 8E00  0020      97   fcpzx f0,sysflg
             **** ERROR   91
0148 8E00  0020      98   fcpzx f0,cmpflg
             **** ERROR   91
014C 8E00  0020      99   fcpzx f0,inv
             **** ERROR   91
0150 8E00  0020     100   fcpzx f0,fov
             **** ERROR   91
0154 8E00  0020     101   fcpzx f0,un
             **** ERROR   91
0158 8E00  0020     102   fcpzx f0,dz
             **** ERROR   91
015C 8E00  0020     103   fcpzx f0,inx
             **** ERROR   91
0160 8E00  0020     104   fcpzx f0,de
             **** ERROR   91
0164 8E00  0020     105   fcpzx f0,nan
             **** ERROR   91
0168 8E00  0020     106   fcpzx f0,ix
             **** ERROR   91
016C 8E00  0020     107   fcpzx f0,inv fov
             **** ERROR   91
0170 8E00  0020     108   fcpzx f0,un dz inx de nan ix
             **** ERROR   91
0174 8E00  0020     109   fcpzx f0,rn
             **** ERROR   91
0178 8E00  0020     110   fcpzx f0,rz
             **** ERROR   91
017C 8E00  0020     111   fcpzx f0,rp
             **** ERROR   91
0180 8E00  0020     112   fcpzx f0,rm
             **** ERROR   91
0184 8E00  0020     113   fcpzx f0,aff
             **** ERROR   91
0188 8E00  0020     114   fcpzx f0,proj
             **** ERROR   91
018C 8E00  0020     115   fcpzx f0,rn aff
             **** ERROR   91
0190 8E00  0020     116   fcpzx f0,dbl
             **** ERROR   91
0194 8E00  0020     117   fcpzx f0,sgl
             **** ERROR   91
0198 8E00  0020     118   fcpzx f0,flags
             **** ERROR   91
019C 8E70  0020     119   fcpzx f7,f0
             **** ERROR   91
01A0 8E70  0020     120   fcpzx f7,f7
             **** ERROR   91
01A4 8E70  0020     121   fcpzx f7,ff0
             **** ERROR   91
01A8 8E70  0020     122   fcpzx f7,ff6
             **** ERROR   91
01AC 8E70  0020     123   fcpzx f7,r4
             **** ERROR   91
01B0 8E70  0020     124   fcpzx f7,rr4
             **** ERROR   91
01B4 8E70  0020     125   fcpzx f7,rh4
             **** ERROR   91
01B8 8E70  0020     126   fcpzx f7,rq4
             **** ERROR   91
01BC 8E70  0020     127   fcpzx f7,@r4
             **** ERROR   91
01C0 8E70  0020     128   fcpzx f7,@rr4
             **** ERROR   91
01C4 8E70  0020     129   fcpzx f7,#%4120
             **** ERROR   91
01C8 8E70  0020     130   fcpzx f7,#%41200000
             **** ERROR   91
01CC 8E70  0020     131   fcpzx f7,#2
             **** ERROR   91
01D0 8E70  0020     132   fcpzx f7,other
             **** ERROR   91
01D4 8E70  0020     133   fcpzx f7,other(r4)
             **** ERROR   91
01D8 8E70  0020     134   fcpzx f7,r4(#2)
             **** ERROR   91
01DC 8E70  0020     135   fcpzx f7,r4(r5)
             **** ERROR   91
01E0 8E70  0020     136   fcpzx f7,|other|
             **** ERROR   91
01E4 8E70  0020     137   fcpzx f7,scon
             **** ERROR   91
01E8 8E70  0020     138   fcpzx f7,pc1
             **** ERROR   91
01EC 8E70  0020     139   fcpzx f7,pc2
             **** ERROR   91
01F0 8E70  0020     140   fcpzx f7,traps
             **** ERROR   91
01F4 8E70  0020     141   fcpzx f7,fflags
             **** ERROR   91
01F8 8E70  0020     142   fcpzx f7,user
             **** ERROR   91
01FC 8E70  0020     143   fcpzx f7,fop1
             **** ERROR   91
0200 8E70  0020     144   fcpzx f7,fop2
             **** ERROR   91
0204 8E70  0020     145   fcpzx f7,ouflg
             **** ERROR   91
0208 8E70  0020     146   fcpzx f7,invflg
             **** ERROR   91
020C 8E70  0020     147   fcpzx f7,intflg
             **** ERROR   91
0210 8E70  0020     148   fcpzx f7,sysflg
             **** ERROR   91
0214 8E70  0020     149   fcpzx f7,cmpflg
             **** ERROR   91
0218 8E70  0020     150   fcpzx f7,inv
             **** ERROR   91
021C 8E70  0020     151   fcpzx f7,fov
             **** ERROR   91
0220 8E70  0020     152   fcpzx f7,un
             **** ERROR   91
0224 8E70  0020     153   fcpzx f7,dz
             **** ERROR   91
0228 8E70  0020     154   fcpzx f7,inx
             **** ERROR   91
022C 8E70  0020     155   fcpzx f7,de
             **** ERROR   91
0230 8E70  0020     156   fcpzx f7,nan
             **** ERROR   91
0234 8E70  0020     157   fcpzx f7,ix
             **** ERROR   91
0238 8E70  0020     158   fcpzx f7,inv fov
             **** ERROR   91
023C 8E70  0020     159   fcpzx f7,un dz inx de nan ix
             **** ERROR   91
0240 8E70  0020     160   fcpzx f7,rn
             **** ERROR   91
0244 8E70  0020     161   fcpzx f7,rz
             **** ERROR   91
0248 8E70  0020     162   fcpzx f7,rp
             **** ERROR   91
024C 8E70  0020     163   fcpzx f7,rm
             **** ERROR   91
0250 8E70  0020     164   fcpzx f7,aff
             **** ERROR   91
0254 8E70  0020     165   fcpzx f7,proj
             **** ERROR   91
0258 8E70  0020     166   fcpzx f7,rn aff
             **** ERROR   91
025C 8E70  0020     167   fcpzx f7,dbl
             **** ERROR   91
0260 8E70  0020     168   fcpzx f7,sgl
             **** ERROR   91
0264 8E70  0020     169   fcpzx f7,flags
             **** ERROR   91
0268 FFFF  FFFF     170   fcpzx ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fcpzx ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fcpzx ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fcpzx ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fcpzx ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fcpzx ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fcpzx ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fcpzx ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fcpzx ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fcpzx ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fcpzx ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fcpzx ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fcpzx ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fcpzx ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fcpzx ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fcpzx ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fcpzx ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fcpzx ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fcpzx ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fcpzx ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fcpzx ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fcpzx ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fcpzx ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fcpzx ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fcpzx ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fcpzx ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fcpzx ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fcpzx ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fcpzx ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fcpzx ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fcpzx ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fcpzx ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fcpzx ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fcpzx ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fcpzx ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fcpzx ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fcpzx ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fcpzx ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fcpzx ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fcpzx ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fcpzx ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fcpzx ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fcpzx ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fcpzx ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fcpzx ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fcpzx ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fcpzx ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fcpzx ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fcpzx ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fcpzx ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fcpzx ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fcpzx ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fcpzx ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fcpzx ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fcpzx ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fcpzx ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fcpzx ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fcpzx ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fcpzx ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fcpzx ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fcpzx ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fcpzx ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fcpzx ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fcpzx ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fcpzx ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fcpzx ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fcpzx ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fcpzx ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fcpzx ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fcpzx ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fcpzx ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fcpzx ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fcpzx ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fcpzx ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fcpzx ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fcpzx ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fcpzx ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fcpzx ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fcpzx ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fcpzx ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fcpzx ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fcpzx ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fcpzx ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fcpzx ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fcpzx ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fcpzx ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fcpzx ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fcpzx ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fcpzx ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fcpzx ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fcpzx ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fcpzx ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fcpzx ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fcpzx ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fcpzx ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fcpzx ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fcpzx ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fcpzx ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fcpzx ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fcpzx ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fcpzx ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fcpzx ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fcpzx r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fcpzx r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fcpzx r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fcpzx r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fcpzx r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fcpzx r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fcpzx r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fcpzx r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fcpzx r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fcpzx r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fcpzx r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fcpzx r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fcpzx r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fcpzx r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fcpzx r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fcpzx r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fcpzx r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fcpzx r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fcpzx r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fcpzx r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fcpzx r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fcpzx r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fcpzx r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fcpzx r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fcpzx r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fcpzx r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fcpzx r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fcpzx r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fcpzx r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fcpzx r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fcpzx r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fcpzx r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fcpzx r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fcpzx r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fcpzx r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fcpzx r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fcpzx r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fcpzx r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fcpzx r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fcpzx r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fcpzx r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fcpzx r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fcpzx r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fcpzx r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fcpzx r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fcpzx r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fcpzx r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fcpzx r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fcpzx r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fcpzx r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fcpzx r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fcpzx @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fcpzx @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fcpzx @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fcpzx @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fcpzx @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fcpzx @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fcpzx @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fcpzx @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fcpzx @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fcpzx @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fcpzx @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fcpzx @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fcpzx @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fcpzx @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fcpzx @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fcpzx @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fcpzx @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fcpzx @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fcpzx @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fcpzx @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fcpzx @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fcpzx @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fcpzx @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fcpzx @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fcpzx @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fcpzx @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fcpzx @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fcpzx @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fcpzx @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fcpzx @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fcpzx @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fcpzx @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fcpzx @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fcpzx @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fcpzx @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fcpzx @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fcpzx @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fcpzx @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fcpzx @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fcpzx @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fcpzx @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fcpzx @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fcpzx @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fcpzx @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fcpzx @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fcpzx @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fcpzx @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fcpzx @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fcpzx @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fcpzx @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fcpzx @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fcpzx scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fcpzx scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fcpzx scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fcpzx pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fcpzx pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fcpzx pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fcpzx pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fcpzx pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fcpzx pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fcpzx traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fcpzx traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fcpzx traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fcpzx fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fcpzx fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fcpzx fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fcpzx user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fcpzx user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fcpzx user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fcpzx fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fcpzx fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fcpzx fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fcpzx fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fcpzx fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fcpzx fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fcpzx ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fcpzx ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fcpzx ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fcpzx invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fcpzx invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fcpzx invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fcpzx intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fcpzx intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fcpzx intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fcpzx sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fcpzx sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fcpzx sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fcpzx cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fcpzx cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fcpzx cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 FFFF  FFFF     413   fcpzx inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fcpzx inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fcpzx inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fcpzx fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fcpzx fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fcpzx fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fcpzx un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fcpzx un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fcpzx un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fcpzx dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fcpzx dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fcpzx dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fcpzx inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fcpzx inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fcpzx inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fcpzx de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fcpzx de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fcpzx de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fcpzx nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fcpzx nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fcpzx nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fcpzx ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fcpzx ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fcpzx ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fcpzx inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fcpzx inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fcpzx inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fcpzx un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fcpzx un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fcpzx un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC FFFF  FFFF     443   fcpzx rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fcpzx rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fcpzx rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fcpzx rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fcpzx rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fcpzx rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fcpzx rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fcpzx rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fcpzx rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fcpzx rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fcpzx rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fcpzx rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fcpzx aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fcpzx aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fcpzx aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fcpzx proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fcpzx proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fcpzx proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fcpzx rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fcpzx rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fcpzx rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fcpzx dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fcpzx dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fcpzx dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fcpzx sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fcpzx sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fcpzx sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fcpzx flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fcpzx flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fcpzx flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fcpzx other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fcpzx other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fcpzx other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fcpzx #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fcpzx #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fcpzx #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fcpzx rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fcpzx rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fcpzx rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fcpzx rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fcpzx rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fcpzx rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fcpzx other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fcpzx other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fcpzx other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fcpzx r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fcpzx r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fcpzx r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fcpzx r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fcpzx r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fcpzx r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 8E00  0020     494   fcpzx f0,f1,f2
             **** ERROR   91
077C 8E00  0020     495   fcpzx f0,@r4,#2
             **** ERROR   91
0780 8E00  0020     496   fcpzx f0,r4,#4
             **** ERROR   91
0784 FFFF  FFFF     497   fcpzx @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 813 errors
Assembly complete
