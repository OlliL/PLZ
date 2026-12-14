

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
0000 FFFF  FFFF      16   fresflg
             **** ERROR   91
0004 FFFF  FFFF      17   fresflg f0
             **** ERROR   91
0008 FFFF  FFFF      18   fresflg f7
             **** ERROR   91
000C FFFF  FFFF      19   fresflg ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fresflg ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fresflg r4
             **** ERROR   91
0018 FFFF  FFFF      22   fresflg rr4
             **** ERROR   91
001C FFFF  FFFF      23   fresflg rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fresflg rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fresflg @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fresflg @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fresflg #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fresflg #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fresflg #2
             **** ERROR   91
0038 FFFF  FFFF      30   fresflg other
             **** ERROR   91
003C FFFF  FFFF      31   fresflg other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fresflg r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fresflg r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fresflg |other|
             **** ERROR   91
004C FFFF  FFFF      35   fresflg scon
             **** ERROR   91
0050 FFFF  FFFF      36   fresflg pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fresflg pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fresflg traps
             **** ERROR   91
005C FFFF  FFFF      39   fresflg fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fresflg user
             **** ERROR   91
0064 FFFF  FFFF      41   fresflg fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fresflg fop2
             **** ERROR   91
006C FFFF  FFFF      43   fresflg ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fresflg invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fresflg intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fresflg sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fresflg cmpflg
             **** ERROR   91
0080 8E04  C021      48   fresflg inv
0084 8E04  C022      49   fresflg fov
0088 8E04  C024      50   fresflg un
008C 8E04  C028      51   fresflg dz
0090 8E04  C120      52   fresflg inx
0094 8E04  C220      53   fresflg de
0098 8E04  C420      54   fresflg nan
009C 8E04  C820      55   fresflg ix
00A0 8E04  C023      56   fresflg inv fov
00A4 8E04  CF2C      57   fresflg un dz inx de nan ix
00A8 FFFF  FFFF      58   fresflg rn
             **** ERROR   91
00AC FFFF  FFFF      59   fresflg rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fresflg rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fresflg rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fresflg aff
             **** ERROR   91
00BC FFFF  FFFF      63   fresflg proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fresflg rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fresflg dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fresflg sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fresflg flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fresflg f0,f0
             **** ERROR   91
             **** ERROR   91
00D4 FFFF  FFFF      69   fresflg f0,f7
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      70   fresflg f0,ff0
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      71   fresflg f0,ff6
             **** ERROR   91
             **** ERROR   91
00E0 FFFF  FFFF      72   fresflg f0,r4
             **** ERROR   91
             **** ERROR   91
00E4 FFFF  FFFF      73   fresflg f0,rr4
             **** ERROR   91
             **** ERROR   91
00E8 FFFF  FFFF      74   fresflg f0,rh4
             **** ERROR   91
             **** ERROR   91
00EC FFFF  FFFF      75   fresflg f0,rq4
             **** ERROR   91
             **** ERROR   91
00F0 FFFF  FFFF      76   fresflg f0,@r4
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF      77   fresflg f0,@rr4
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF      78   fresflg f0,#%4120
             **** ERROR   91
             **** ERROR   91
00FC FFFF  FFFF      79   fresflg f0,#%41200000
             **** ERROR   91
             **** ERROR   91
0100 FFFF  FFFF      80   fresflg f0,#2
             **** ERROR   91
             **** ERROR   91
0104 FFFF  FFFF      81   fresflg f0,other
             **** ERROR   91
             **** ERROR   91
0108 FFFF  FFFF      82   fresflg f0,other(r4)
             **** ERROR   91
             **** ERROR   91
010C FFFF  FFFF      83   fresflg f0,r4(#2)
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF      84   fresflg f0,r4(r5)
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF      85   fresflg f0,|other|
             **** ERROR   91
             **** ERROR   91
0118 FFFF  FFFF      86   fresflg f0,scon
             **** ERROR   91
             **** ERROR   91
011C FFFF  FFFF      87   fresflg f0,pc1
             **** ERROR   91
             **** ERROR   91
0120 FFFF  FFFF      88   fresflg f0,pc2
             **** ERROR   91
             **** ERROR   91
0124 FFFF  FFFF      89   fresflg f0,traps
             **** ERROR   91
             **** ERROR   91
0128 FFFF  FFFF      90   fresflg f0,fflags
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF      91   fresflg f0,user
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF      92   fresflg f0,fop1
             **** ERROR   91
             **** ERROR   91
0134 FFFF  FFFF      93   fresflg f0,fop2
             **** ERROR   91
             **** ERROR   91
0138 FFFF  FFFF      94   fresflg f0,ouflg
             **** ERROR   91
             **** ERROR   91
013C FFFF  FFFF      95   fresflg f0,invflg
             **** ERROR   91
             **** ERROR   91
0140 FFFF  FFFF      96   fresflg f0,intflg
             **** ERROR   91
             **** ERROR   91
0144 FFFF  FFFF      97   fresflg f0,sysflg
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF      98   fresflg f0,cmpflg
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF      99   fresflg f0,inv
             **** ERROR   91
             **** ERROR   91
0150 FFFF  FFFF     100   fresflg f0,fov
             **** ERROR   91
             **** ERROR   91
0154 FFFF  FFFF     101   fresflg f0,un
             **** ERROR   91
             **** ERROR   91
0158 FFFF  FFFF     102   fresflg f0,dz
             **** ERROR   91
             **** ERROR   91
015C FFFF  FFFF     103   fresflg f0,inx
             **** ERROR   91
             **** ERROR   91
0160 FFFF  FFFF     104   fresflg f0,de
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     105   fresflg f0,nan
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     106   fresflg f0,ix
             **** ERROR   91
             **** ERROR   91
016C FFFF  FFFF     107   fresflg f0,inv fov
             **** ERROR   91
             **** ERROR   91
0170 FFFF  FFFF     108   fresflg f0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0174 FFFF  FFFF     109   fresflg f0,rn
             **** ERROR   91
             **** ERROR   91
0178 FFFF  FFFF     110   fresflg f0,rz
             **** ERROR   91
             **** ERROR   91
017C FFFF  FFFF     111   fresflg f0,rp
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     112   fresflg f0,rm
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     113   fresflg f0,aff
             **** ERROR   91
             **** ERROR   91
0188 FFFF  FFFF     114   fresflg f0,proj
             **** ERROR   91
             **** ERROR   91
018C FFFF  FFFF     115   fresflg f0,rn aff
             **** ERROR   91
             **** ERROR   91
0190 FFFF  FFFF     116   fresflg f0,dbl
             **** ERROR   91
             **** ERROR   91
0194 FFFF  FFFF     117   fresflg f0,sgl
             **** ERROR   91
             **** ERROR   91
0198 FFFF  FFFF     118   fresflg f0,flags
             **** ERROR   91
             **** ERROR   91
019C FFFF  FFFF     119   fresflg f7,f0
             **** ERROR   91
             **** ERROR   91
01A0 FFFF  FFFF     120   fresflg f7,f7
             **** ERROR   91
             **** ERROR   91
01A4 FFFF  FFFF     121   fresflg f7,ff0
             **** ERROR   91
             **** ERROR   91
01A8 FFFF  FFFF     122   fresflg f7,ff6
             **** ERROR   91
             **** ERROR   91
01AC FFFF  FFFF     123   fresflg f7,r4
             **** ERROR   91
             **** ERROR   91
01B0 FFFF  FFFF     124   fresflg f7,rr4
             **** ERROR   91
             **** ERROR   91
01B4 FFFF  FFFF     125   fresflg f7,rh4
             **** ERROR   91
             **** ERROR   91
01B8 FFFF  FFFF     126   fresflg f7,rq4
             **** ERROR   91
             **** ERROR   91
01BC FFFF  FFFF     127   fresflg f7,@r4
             **** ERROR   91
             **** ERROR   91
01C0 FFFF  FFFF     128   fresflg f7,@rr4
             **** ERROR   91
             **** ERROR   91
01C4 FFFF  FFFF     129   fresflg f7,#%4120
             **** ERROR   91
             **** ERROR   91
01C8 FFFF  FFFF     130   fresflg f7,#%41200000
             **** ERROR   91
             **** ERROR   91
01CC FFFF  FFFF     131   fresflg f7,#2
             **** ERROR   91
             **** ERROR   91
01D0 FFFF  FFFF     132   fresflg f7,other
             **** ERROR   91
             **** ERROR   91
01D4 FFFF  FFFF     133   fresflg f7,other(r4)
             **** ERROR   91
             **** ERROR   91
01D8 FFFF  FFFF     134   fresflg f7,r4(#2)
             **** ERROR   91
             **** ERROR   91
01DC FFFF  FFFF     135   fresflg f7,r4(r5)
             **** ERROR   91
             **** ERROR   91
01E0 FFFF  FFFF     136   fresflg f7,|other|
             **** ERROR   91
             **** ERROR   91
01E4 FFFF  FFFF     137   fresflg f7,scon
             **** ERROR   91
             **** ERROR   91
01E8 FFFF  FFFF     138   fresflg f7,pc1
             **** ERROR   91
             **** ERROR   91
01EC FFFF  FFFF     139   fresflg f7,pc2
             **** ERROR   91
             **** ERROR   91
01F0 FFFF  FFFF     140   fresflg f7,traps
             **** ERROR   91
             **** ERROR   91
01F4 FFFF  FFFF     141   fresflg f7,fflags
             **** ERROR   91
             **** ERROR   91
01F8 FFFF  FFFF     142   fresflg f7,user
             **** ERROR   91
             **** ERROR   91
01FC FFFF  FFFF     143   fresflg f7,fop1
             **** ERROR   91
             **** ERROR   91
0200 FFFF  FFFF     144   fresflg f7,fop2
             **** ERROR   91
             **** ERROR   91
0204 FFFF  FFFF     145   fresflg f7,ouflg
             **** ERROR   91
             **** ERROR   91
0208 FFFF  FFFF     146   fresflg f7,invflg
             **** ERROR   91
             **** ERROR   91
020C FFFF  FFFF     147   fresflg f7,intflg
             **** ERROR   91
             **** ERROR   91
0210 FFFF  FFFF     148   fresflg f7,sysflg
             **** ERROR   91
             **** ERROR   91
0214 FFFF  FFFF     149   fresflg f7,cmpflg
             **** ERROR   91
             **** ERROR   91
0218 FFFF  FFFF     150   fresflg f7,inv
             **** ERROR   91
             **** ERROR   91
021C FFFF  FFFF     151   fresflg f7,fov
             **** ERROR   91
             **** ERROR   91
0220 FFFF  FFFF     152   fresflg f7,un
             **** ERROR   91
             **** ERROR   91
0224 FFFF  FFFF     153   fresflg f7,dz
             **** ERROR   91
             **** ERROR   91
0228 FFFF  FFFF     154   fresflg f7,inx
             **** ERROR   91
             **** ERROR   91
022C FFFF  FFFF     155   fresflg f7,de
             **** ERROR   91
             **** ERROR   91
0230 FFFF  FFFF     156   fresflg f7,nan
             **** ERROR   91
             **** ERROR   91
0234 FFFF  FFFF     157   fresflg f7,ix
             **** ERROR   91
             **** ERROR   91
0238 FFFF  FFFF     158   fresflg f7,inv fov
             **** ERROR   91
             **** ERROR   91
023C FFFF  FFFF     159   fresflg f7,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0240 FFFF  FFFF     160   fresflg f7,rn
             **** ERROR   91
             **** ERROR   91
0244 FFFF  FFFF     161   fresflg f7,rz
             **** ERROR   91
             **** ERROR   91
0248 FFFF  FFFF     162   fresflg f7,rp
             **** ERROR   91
             **** ERROR   91
024C FFFF  FFFF     163   fresflg f7,rm
             **** ERROR   91
             **** ERROR   91
0250 FFFF  FFFF     164   fresflg f7,aff
             **** ERROR   91
             **** ERROR   91
0254 FFFF  FFFF     165   fresflg f7,proj
             **** ERROR   91
             **** ERROR   91
0258 FFFF  FFFF     166   fresflg f7,rn aff
             **** ERROR   91
             **** ERROR   91
025C FFFF  FFFF     167   fresflg f7,dbl
             **** ERROR   91
             **** ERROR   91
0260 FFFF  FFFF     168   fresflg f7,sgl
             **** ERROR   91
             **** ERROR   91
0264 FFFF  FFFF     169   fresflg f7,flags
             **** ERROR   91
             **** ERROR   91
0268 FFFF  FFFF     170   fresflg ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fresflg ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fresflg ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fresflg ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fresflg ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fresflg ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fresflg ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fresflg ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fresflg ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fresflg ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fresflg ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fresflg ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fresflg ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fresflg ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fresflg ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fresflg ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fresflg ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fresflg ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fresflg ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fresflg ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fresflg ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fresflg ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fresflg ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fresflg ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fresflg ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fresflg ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fresflg ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fresflg ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fresflg ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fresflg ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fresflg ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fresflg ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fresflg ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fresflg ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fresflg ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fresflg ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fresflg ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fresflg ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fresflg ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fresflg ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fresflg ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fresflg ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fresflg ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fresflg ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fresflg ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fresflg ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fresflg ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fresflg ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fresflg ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fresflg ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fresflg ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fresflg ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fresflg ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fresflg ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fresflg ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fresflg ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fresflg ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fresflg ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fresflg ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fresflg ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fresflg ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fresflg ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fresflg ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fresflg ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fresflg ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fresflg ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fresflg ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fresflg ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fresflg ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fresflg ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fresflg ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fresflg ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fresflg ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fresflg ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fresflg ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fresflg ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fresflg ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fresflg ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fresflg ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fresflg ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fresflg ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fresflg ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fresflg ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fresflg ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fresflg ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fresflg ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fresflg ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fresflg ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fresflg ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fresflg ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fresflg ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fresflg ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fresflg ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fresflg ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fresflg ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fresflg ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fresflg ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fresflg ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fresflg ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fresflg ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fresflg ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fresflg ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fresflg r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fresflg r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fresflg r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fresflg r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fresflg r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fresflg r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fresflg r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fresflg r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fresflg r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fresflg r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fresflg r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fresflg r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fresflg r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fresflg r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fresflg r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fresflg r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fresflg r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fresflg r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fresflg r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fresflg r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fresflg r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fresflg r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fresflg r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fresflg r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fresflg r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fresflg r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fresflg r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fresflg r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fresflg r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fresflg r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fresflg r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fresflg r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fresflg r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fresflg r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fresflg r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fresflg r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fresflg r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fresflg r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fresflg r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fresflg r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fresflg r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fresflg r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fresflg r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fresflg r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fresflg r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fresflg r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fresflg r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fresflg r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fresflg r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fresflg r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fresflg r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fresflg @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fresflg @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fresflg @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fresflg @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fresflg @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fresflg @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fresflg @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fresflg @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fresflg @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fresflg @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fresflg @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fresflg @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fresflg @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fresflg @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fresflg @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fresflg @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fresflg @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fresflg @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fresflg @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fresflg @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fresflg @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fresflg @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fresflg @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fresflg @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fresflg @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fresflg @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fresflg @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fresflg @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fresflg @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fresflg @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fresflg @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fresflg @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fresflg @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fresflg @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fresflg @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fresflg @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fresflg @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fresflg @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fresflg @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fresflg @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fresflg @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fresflg @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fresflg @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fresflg @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fresflg @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fresflg @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fresflg @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fresflg @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fresflg @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fresflg @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fresflg @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fresflg scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fresflg scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fresflg scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fresflg pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fresflg pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fresflg pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fresflg pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fresflg pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fresflg pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fresflg traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fresflg traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fresflg traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fresflg fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fresflg fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fresflg fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fresflg user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fresflg user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fresflg user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fresflg fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fresflg fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fresflg fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fresflg fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fresflg fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fresflg fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fresflg ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fresflg ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fresflg ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fresflg invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fresflg invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fresflg invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fresflg intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fresflg intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fresflg intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fresflg sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fresflg sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fresflg sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fresflg cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fresflg cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fresflg cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 8E04  C021     413   fresflg inv,f0
             **** ERROR   91
0638 8E04  C021     414   fresflg inv,r4
             **** ERROR   91
063C 8E04  C021     415   fresflg inv,@r4
             **** ERROR   91
0640 8E04  C022     416   fresflg fov,f0
             **** ERROR   91
0644 8E04  C022     417   fresflg fov,r4
             **** ERROR   91
0648 8E04  C022     418   fresflg fov,@r4
             **** ERROR   91
064C 8E04  C024     419   fresflg un,f0
             **** ERROR   91
0650 8E04  C024     420   fresflg un,r4
             **** ERROR   91
0654 8E04  C024     421   fresflg un,@r4
             **** ERROR   91
0658 8E04  C028     422   fresflg dz,f0
             **** ERROR   91
065C 8E04  C028     423   fresflg dz,r4
             **** ERROR   91
0660 8E04  C028     424   fresflg dz,@r4
             **** ERROR   91
0664 8E04  C120     425   fresflg inx,f0
             **** ERROR   91
0668 8E04  C120     426   fresflg inx,r4
             **** ERROR   91
066C 8E04  C120     427   fresflg inx,@r4
             **** ERROR   91
0670 8E04  C220     428   fresflg de,f0
             **** ERROR   91
0674 8E04  C220     429   fresflg de,r4
             **** ERROR   91
0678 8E04  C220     430   fresflg de,@r4
             **** ERROR   91
067C 8E04  C420     431   fresflg nan,f0
             **** ERROR   91
0680 8E04  C420     432   fresflg nan,r4
             **** ERROR   91
0684 8E04  C420     433   fresflg nan,@r4
             **** ERROR   91
0688 8E04  C820     434   fresflg ix,f0
             **** ERROR   91
068C 8E04  C820     435   fresflg ix,r4
             **** ERROR   91
0690 8E04  C820     436   fresflg ix,@r4
             **** ERROR   91
0694 8E04  C023     437   fresflg inv fov,f0
             **** ERROR   91
0698 8E04  C023     438   fresflg inv fov,r4
             **** ERROR   91
069C 8E04  C023     439   fresflg inv fov,@r4
             **** ERROR   91
06A0 8E04  CF2C     440   fresflg un dz inx de nan ix,f0
             **** ERROR   91
06A4 8E04  CF2C     441   fresflg un dz inx de nan ix,r4
             **** ERROR   91
06A8 8E04  CF2C     442   fresflg un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fresflg rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fresflg rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fresflg rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fresflg rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fresflg rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fresflg rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fresflg rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fresflg rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fresflg rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fresflg rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fresflg rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fresflg rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fresflg aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fresflg aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fresflg aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fresflg proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fresflg proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fresflg proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fresflg rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fresflg rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fresflg rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fresflg dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fresflg dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fresflg dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fresflg sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fresflg sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fresflg sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fresflg flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fresflg flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fresflg flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fresflg other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fresflg other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fresflg other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fresflg #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fresflg #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fresflg #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fresflg rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fresflg rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fresflg rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fresflg rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fresflg rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fresflg rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fresflg other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fresflg other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fresflg other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fresflg r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fresflg r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fresflg r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fresflg r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fresflg r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fresflg r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 FFFF  FFFF     494   fresflg f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fresflg f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fresflg f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fresflg @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 880 errors
Assembly complete
