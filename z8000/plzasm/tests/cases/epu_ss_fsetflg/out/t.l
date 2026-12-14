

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
0000 FFFF  FFFF      16   fsetflg
             **** ERROR   91
0004 FFFF  FFFF      17   fsetflg f0
             **** ERROR   91
0008 FFFF  FFFF      18   fsetflg f7
             **** ERROR   91
000C FFFF  FFFF      19   fsetflg ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fsetflg ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fsetflg r4
             **** ERROR   91
0018 FFFF  FFFF      22   fsetflg rr4
             **** ERROR   91
001C FFFF  FFFF      23   fsetflg rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fsetflg rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fsetflg @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fsetflg @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fsetflg #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fsetflg #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fsetflg #2
             **** ERROR   91
0038 FFFF  FFFF      30   fsetflg other
             **** ERROR   91
003C FFFF  FFFF      31   fsetflg other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fsetflg r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fsetflg r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fsetflg |other|
             **** ERROR   91
004C FFFF  FFFF      35   fsetflg scon
             **** ERROR   91
0050 FFFF  FFFF      36   fsetflg pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fsetflg pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fsetflg traps
             **** ERROR   91
005C FFFF  FFFF      39   fsetflg fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fsetflg user
             **** ERROR   91
0064 FFFF  FFFF      41   fsetflg fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fsetflg fop2
             **** ERROR   91
006C FFFF  FFFF      43   fsetflg ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fsetflg invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fsetflg intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fsetflg sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fsetflg cmpflg
             **** ERROR   91
0080 8E04  C031      48   fsetflg inv
0084 8E04  C032      49   fsetflg fov
0088 8E04  C034      50   fsetflg un
008C 8E04  C038      51   fsetflg dz
0090 8E04  C130      52   fsetflg inx
0094 8E04  C230      53   fsetflg de
0098 8E04  C430      54   fsetflg nan
009C 8E04  C830      55   fsetflg ix
00A0 8E04  C033      56   fsetflg inv fov
00A4 8E04  CF3C      57   fsetflg un dz inx de nan ix
00A8 FFFF  FFFF      58   fsetflg rn
             **** ERROR   91
00AC FFFF  FFFF      59   fsetflg rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fsetflg rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fsetflg rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fsetflg aff
             **** ERROR   91
00BC FFFF  FFFF      63   fsetflg proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fsetflg rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fsetflg dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fsetflg sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fsetflg flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fsetflg f0,f0
             **** ERROR   91
             **** ERROR   91
00D4 FFFF  FFFF      69   fsetflg f0,f7
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      70   fsetflg f0,ff0
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      71   fsetflg f0,ff6
             **** ERROR   91
             **** ERROR   91
00E0 FFFF  FFFF      72   fsetflg f0,r4
             **** ERROR   91
             **** ERROR   91
00E4 FFFF  FFFF      73   fsetflg f0,rr4
             **** ERROR   91
             **** ERROR   91
00E8 FFFF  FFFF      74   fsetflg f0,rh4
             **** ERROR   91
             **** ERROR   91
00EC FFFF  FFFF      75   fsetflg f0,rq4
             **** ERROR   91
             **** ERROR   91
00F0 FFFF  FFFF      76   fsetflg f0,@r4
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF      77   fsetflg f0,@rr4
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF      78   fsetflg f0,#%4120
             **** ERROR   91
             **** ERROR   91
00FC FFFF  FFFF      79   fsetflg f0,#%41200000
             **** ERROR   91
             **** ERROR   91
0100 FFFF  FFFF      80   fsetflg f0,#2
             **** ERROR   91
             **** ERROR   91
0104 FFFF  FFFF      81   fsetflg f0,other
             **** ERROR   91
             **** ERROR   91
0108 FFFF  FFFF      82   fsetflg f0,other(r4)
             **** ERROR   91
             **** ERROR   91
010C FFFF  FFFF      83   fsetflg f0,r4(#2)
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF      84   fsetflg f0,r4(r5)
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF      85   fsetflg f0,|other|
             **** ERROR   91
             **** ERROR   91
0118 FFFF  FFFF      86   fsetflg f0,scon
             **** ERROR   91
             **** ERROR   91
011C FFFF  FFFF      87   fsetflg f0,pc1
             **** ERROR   91
             **** ERROR   91
0120 FFFF  FFFF      88   fsetflg f0,pc2
             **** ERROR   91
             **** ERROR   91
0124 FFFF  FFFF      89   fsetflg f0,traps
             **** ERROR   91
             **** ERROR   91
0128 FFFF  FFFF      90   fsetflg f0,fflags
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF      91   fsetflg f0,user
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF      92   fsetflg f0,fop1
             **** ERROR   91
             **** ERROR   91
0134 FFFF  FFFF      93   fsetflg f0,fop2
             **** ERROR   91
             **** ERROR   91
0138 FFFF  FFFF      94   fsetflg f0,ouflg
             **** ERROR   91
             **** ERROR   91
013C FFFF  FFFF      95   fsetflg f0,invflg
             **** ERROR   91
             **** ERROR   91
0140 FFFF  FFFF      96   fsetflg f0,intflg
             **** ERROR   91
             **** ERROR   91
0144 FFFF  FFFF      97   fsetflg f0,sysflg
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF      98   fsetflg f0,cmpflg
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF      99   fsetflg f0,inv
             **** ERROR   91
             **** ERROR   91
0150 FFFF  FFFF     100   fsetflg f0,fov
             **** ERROR   91
             **** ERROR   91
0154 FFFF  FFFF     101   fsetflg f0,un
             **** ERROR   91
             **** ERROR   91
0158 FFFF  FFFF     102   fsetflg f0,dz
             **** ERROR   91
             **** ERROR   91
015C FFFF  FFFF     103   fsetflg f0,inx
             **** ERROR   91
             **** ERROR   91
0160 FFFF  FFFF     104   fsetflg f0,de
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     105   fsetflg f0,nan
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     106   fsetflg f0,ix
             **** ERROR   91
             **** ERROR   91
016C FFFF  FFFF     107   fsetflg f0,inv fov
             **** ERROR   91
             **** ERROR   91
0170 FFFF  FFFF     108   fsetflg f0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0174 FFFF  FFFF     109   fsetflg f0,rn
             **** ERROR   91
             **** ERROR   91
0178 FFFF  FFFF     110   fsetflg f0,rz
             **** ERROR   91
             **** ERROR   91
017C FFFF  FFFF     111   fsetflg f0,rp
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     112   fsetflg f0,rm
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     113   fsetflg f0,aff
             **** ERROR   91
             **** ERROR   91
0188 FFFF  FFFF     114   fsetflg f0,proj
             **** ERROR   91
             **** ERROR   91
018C FFFF  FFFF     115   fsetflg f0,rn aff
             **** ERROR   91
             **** ERROR   91
0190 FFFF  FFFF     116   fsetflg f0,dbl
             **** ERROR   91
             **** ERROR   91
0194 FFFF  FFFF     117   fsetflg f0,sgl
             **** ERROR   91
             **** ERROR   91
0198 FFFF  FFFF     118   fsetflg f0,flags
             **** ERROR   91
             **** ERROR   91
019C FFFF  FFFF     119   fsetflg f7,f0
             **** ERROR   91
             **** ERROR   91
01A0 FFFF  FFFF     120   fsetflg f7,f7
             **** ERROR   91
             **** ERROR   91
01A4 FFFF  FFFF     121   fsetflg f7,ff0
             **** ERROR   91
             **** ERROR   91
01A8 FFFF  FFFF     122   fsetflg f7,ff6
             **** ERROR   91
             **** ERROR   91
01AC FFFF  FFFF     123   fsetflg f7,r4
             **** ERROR   91
             **** ERROR   91
01B0 FFFF  FFFF     124   fsetflg f7,rr4
             **** ERROR   91
             **** ERROR   91
01B4 FFFF  FFFF     125   fsetflg f7,rh4
             **** ERROR   91
             **** ERROR   91
01B8 FFFF  FFFF     126   fsetflg f7,rq4
             **** ERROR   91
             **** ERROR   91
01BC FFFF  FFFF     127   fsetflg f7,@r4
             **** ERROR   91
             **** ERROR   91
01C0 FFFF  FFFF     128   fsetflg f7,@rr4
             **** ERROR   91
             **** ERROR   91
01C4 FFFF  FFFF     129   fsetflg f7,#%4120
             **** ERROR   91
             **** ERROR   91
01C8 FFFF  FFFF     130   fsetflg f7,#%41200000
             **** ERROR   91
             **** ERROR   91
01CC FFFF  FFFF     131   fsetflg f7,#2
             **** ERROR   91
             **** ERROR   91
01D0 FFFF  FFFF     132   fsetflg f7,other
             **** ERROR   91
             **** ERROR   91
01D4 FFFF  FFFF     133   fsetflg f7,other(r4)
             **** ERROR   91
             **** ERROR   91
01D8 FFFF  FFFF     134   fsetflg f7,r4(#2)
             **** ERROR   91
             **** ERROR   91
01DC FFFF  FFFF     135   fsetflg f7,r4(r5)
             **** ERROR   91
             **** ERROR   91
01E0 FFFF  FFFF     136   fsetflg f7,|other|
             **** ERROR   91
             **** ERROR   91
01E4 FFFF  FFFF     137   fsetflg f7,scon
             **** ERROR   91
             **** ERROR   91
01E8 FFFF  FFFF     138   fsetflg f7,pc1
             **** ERROR   91
             **** ERROR   91
01EC FFFF  FFFF     139   fsetflg f7,pc2
             **** ERROR   91
             **** ERROR   91
01F0 FFFF  FFFF     140   fsetflg f7,traps
             **** ERROR   91
             **** ERROR   91
01F4 FFFF  FFFF     141   fsetflg f7,fflags
             **** ERROR   91
             **** ERROR   91
01F8 FFFF  FFFF     142   fsetflg f7,user
             **** ERROR   91
             **** ERROR   91
01FC FFFF  FFFF     143   fsetflg f7,fop1
             **** ERROR   91
             **** ERROR   91
0200 FFFF  FFFF     144   fsetflg f7,fop2
             **** ERROR   91
             **** ERROR   91
0204 FFFF  FFFF     145   fsetflg f7,ouflg
             **** ERROR   91
             **** ERROR   91
0208 FFFF  FFFF     146   fsetflg f7,invflg
             **** ERROR   91
             **** ERROR   91
020C FFFF  FFFF     147   fsetflg f7,intflg
             **** ERROR   91
             **** ERROR   91
0210 FFFF  FFFF     148   fsetflg f7,sysflg
             **** ERROR   91
             **** ERROR   91
0214 FFFF  FFFF     149   fsetflg f7,cmpflg
             **** ERROR   91
             **** ERROR   91
0218 FFFF  FFFF     150   fsetflg f7,inv
             **** ERROR   91
             **** ERROR   91
021C FFFF  FFFF     151   fsetflg f7,fov
             **** ERROR   91
             **** ERROR   91
0220 FFFF  FFFF     152   fsetflg f7,un
             **** ERROR   91
             **** ERROR   91
0224 FFFF  FFFF     153   fsetflg f7,dz
             **** ERROR   91
             **** ERROR   91
0228 FFFF  FFFF     154   fsetflg f7,inx
             **** ERROR   91
             **** ERROR   91
022C FFFF  FFFF     155   fsetflg f7,de
             **** ERROR   91
             **** ERROR   91
0230 FFFF  FFFF     156   fsetflg f7,nan
             **** ERROR   91
             **** ERROR   91
0234 FFFF  FFFF     157   fsetflg f7,ix
             **** ERROR   91
             **** ERROR   91
0238 FFFF  FFFF     158   fsetflg f7,inv fov
             **** ERROR   91
             **** ERROR   91
023C FFFF  FFFF     159   fsetflg f7,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0240 FFFF  FFFF     160   fsetflg f7,rn
             **** ERROR   91
             **** ERROR   91
0244 FFFF  FFFF     161   fsetflg f7,rz
             **** ERROR   91
             **** ERROR   91
0248 FFFF  FFFF     162   fsetflg f7,rp
             **** ERROR   91
             **** ERROR   91
024C FFFF  FFFF     163   fsetflg f7,rm
             **** ERROR   91
             **** ERROR   91
0250 FFFF  FFFF     164   fsetflg f7,aff
             **** ERROR   91
             **** ERROR   91
0254 FFFF  FFFF     165   fsetflg f7,proj
             **** ERROR   91
             **** ERROR   91
0258 FFFF  FFFF     166   fsetflg f7,rn aff
             **** ERROR   91
             **** ERROR   91
025C FFFF  FFFF     167   fsetflg f7,dbl
             **** ERROR   91
             **** ERROR   91
0260 FFFF  FFFF     168   fsetflg f7,sgl
             **** ERROR   91
             **** ERROR   91
0264 FFFF  FFFF     169   fsetflg f7,flags
             **** ERROR   91
             **** ERROR   91
0268 FFFF  FFFF     170   fsetflg ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fsetflg ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fsetflg ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fsetflg ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fsetflg ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fsetflg ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fsetflg ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fsetflg ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fsetflg ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fsetflg ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fsetflg ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fsetflg ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fsetflg ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fsetflg ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fsetflg ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fsetflg ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fsetflg ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fsetflg ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fsetflg ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fsetflg ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fsetflg ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fsetflg ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fsetflg ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fsetflg ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fsetflg ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fsetflg ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fsetflg ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fsetflg ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fsetflg ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fsetflg ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fsetflg ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fsetflg ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fsetflg ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fsetflg ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fsetflg ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fsetflg ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fsetflg ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fsetflg ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fsetflg ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fsetflg ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fsetflg ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fsetflg ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fsetflg ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fsetflg ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fsetflg ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fsetflg ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fsetflg ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fsetflg ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fsetflg ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fsetflg ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fsetflg ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fsetflg ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fsetflg ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fsetflg ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fsetflg ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fsetflg ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fsetflg ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fsetflg ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fsetflg ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fsetflg ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fsetflg ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fsetflg ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fsetflg ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fsetflg ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fsetflg ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fsetflg ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fsetflg ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fsetflg ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fsetflg ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fsetflg ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fsetflg ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fsetflg ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fsetflg ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fsetflg ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fsetflg ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fsetflg ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fsetflg ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fsetflg ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fsetflg ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fsetflg ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fsetflg ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fsetflg ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fsetflg ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fsetflg ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fsetflg ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fsetflg ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fsetflg ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fsetflg ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fsetflg ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fsetflg ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fsetflg ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fsetflg ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fsetflg ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fsetflg ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fsetflg ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fsetflg ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fsetflg ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fsetflg ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fsetflg ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fsetflg ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fsetflg ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fsetflg ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fsetflg r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fsetflg r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fsetflg r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fsetflg r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fsetflg r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fsetflg r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fsetflg r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fsetflg r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fsetflg r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fsetflg r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fsetflg r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fsetflg r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fsetflg r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fsetflg r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fsetflg r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fsetflg r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fsetflg r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fsetflg r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fsetflg r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fsetflg r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fsetflg r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fsetflg r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fsetflg r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fsetflg r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fsetflg r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fsetflg r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fsetflg r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fsetflg r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fsetflg r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fsetflg r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fsetflg r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fsetflg r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fsetflg r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fsetflg r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fsetflg r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fsetflg r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fsetflg r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fsetflg r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fsetflg r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fsetflg r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fsetflg r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fsetflg r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fsetflg r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fsetflg r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fsetflg r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fsetflg r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fsetflg r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fsetflg r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fsetflg r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fsetflg r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fsetflg r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fsetflg @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fsetflg @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fsetflg @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fsetflg @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fsetflg @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fsetflg @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fsetflg @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fsetflg @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fsetflg @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fsetflg @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fsetflg @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fsetflg @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fsetflg @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fsetflg @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fsetflg @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fsetflg @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fsetflg @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fsetflg @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fsetflg @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fsetflg @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fsetflg @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fsetflg @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fsetflg @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fsetflg @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fsetflg @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fsetflg @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fsetflg @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fsetflg @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fsetflg @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fsetflg @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fsetflg @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fsetflg @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fsetflg @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fsetflg @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fsetflg @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fsetflg @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fsetflg @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fsetflg @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fsetflg @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fsetflg @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fsetflg @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fsetflg @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fsetflg @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fsetflg @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fsetflg @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fsetflg @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fsetflg @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fsetflg @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fsetflg @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fsetflg @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fsetflg @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fsetflg scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fsetflg scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fsetflg scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fsetflg pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fsetflg pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fsetflg pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fsetflg pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fsetflg pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fsetflg pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fsetflg traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fsetflg traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fsetflg traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fsetflg fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fsetflg fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fsetflg fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fsetflg user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fsetflg user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fsetflg user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fsetflg fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fsetflg fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fsetflg fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fsetflg fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fsetflg fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fsetflg fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fsetflg ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fsetflg ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fsetflg ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fsetflg invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fsetflg invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fsetflg invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fsetflg intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fsetflg intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fsetflg intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fsetflg sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fsetflg sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fsetflg sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fsetflg cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fsetflg cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fsetflg cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 8E04  C031     413   fsetflg inv,f0
             **** ERROR   91
0638 8E04  C031     414   fsetflg inv,r4
             **** ERROR   91
063C 8E04  C031     415   fsetflg inv,@r4
             **** ERROR   91
0640 8E04  C032     416   fsetflg fov,f0
             **** ERROR   91
0644 8E04  C032     417   fsetflg fov,r4
             **** ERROR   91
0648 8E04  C032     418   fsetflg fov,@r4
             **** ERROR   91
064C 8E04  C034     419   fsetflg un,f0
             **** ERROR   91
0650 8E04  C034     420   fsetflg un,r4
             **** ERROR   91
0654 8E04  C034     421   fsetflg un,@r4
             **** ERROR   91
0658 8E04  C038     422   fsetflg dz,f0
             **** ERROR   91
065C 8E04  C038     423   fsetflg dz,r4
             **** ERROR   91
0660 8E04  C038     424   fsetflg dz,@r4
             **** ERROR   91
0664 8E04  C130     425   fsetflg inx,f0
             **** ERROR   91
0668 8E04  C130     426   fsetflg inx,r4
             **** ERROR   91
066C 8E04  C130     427   fsetflg inx,@r4
             **** ERROR   91
0670 8E04  C230     428   fsetflg de,f0
             **** ERROR   91
0674 8E04  C230     429   fsetflg de,r4
             **** ERROR   91
0678 8E04  C230     430   fsetflg de,@r4
             **** ERROR   91
067C 8E04  C430     431   fsetflg nan,f0
             **** ERROR   91
0680 8E04  C430     432   fsetflg nan,r4
             **** ERROR   91
0684 8E04  C430     433   fsetflg nan,@r4
             **** ERROR   91
0688 8E04  C830     434   fsetflg ix,f0
             **** ERROR   91
068C 8E04  C830     435   fsetflg ix,r4
             **** ERROR   91
0690 8E04  C830     436   fsetflg ix,@r4
             **** ERROR   91
0694 8E04  C033     437   fsetflg inv fov,f0
             **** ERROR   91
0698 8E04  C033     438   fsetflg inv fov,r4
             **** ERROR   91
069C 8E04  C033     439   fsetflg inv fov,@r4
             **** ERROR   91
06A0 8E04  CF3C     440   fsetflg un dz inx de nan ix,f0
             **** ERROR   91
06A4 8E04  CF3C     441   fsetflg un dz inx de nan ix,r4
             **** ERROR   91
06A8 8E04  CF3C     442   fsetflg un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fsetflg rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fsetflg rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fsetflg rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fsetflg rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fsetflg rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fsetflg rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fsetflg rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fsetflg rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fsetflg rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fsetflg rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fsetflg rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fsetflg rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fsetflg aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fsetflg aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fsetflg aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fsetflg proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fsetflg proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fsetflg proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fsetflg rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fsetflg rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fsetflg rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fsetflg dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fsetflg dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fsetflg dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fsetflg sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fsetflg sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fsetflg sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fsetflg flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fsetflg flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fsetflg flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fsetflg other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fsetflg other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fsetflg other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fsetflg #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fsetflg #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fsetflg #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fsetflg rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fsetflg rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fsetflg rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fsetflg rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fsetflg rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fsetflg rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fsetflg other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fsetflg other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fsetflg other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fsetflg r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fsetflg r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fsetflg r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fsetflg r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fsetflg r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fsetflg r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 FFFF  FFFF     494   fsetflg f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fsetflg f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fsetflg f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fsetflg @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 880 errors
Assembly complete
