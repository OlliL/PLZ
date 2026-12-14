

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
0000 FFFF  FFFF      16   fsetmode
             **** ERROR   91
0004 FFFF  FFFF      17   fsetmode f0
             **** ERROR   91
0008 FFFF  FFFF      18   fsetmode f7
             **** ERROR   91
000C FFFF  FFFF      19   fsetmode ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fsetmode ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fsetmode r4
             **** ERROR   91
0018 FFFF  FFFF      22   fsetmode rr4
             **** ERROR   91
001C FFFF  FFFF      23   fsetmode rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fsetmode rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fsetmode @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fsetmode @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fsetmode #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fsetmode #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fsetmode #2
             **** ERROR   91
0038 FFFF  FFFF      30   fsetmode other
             **** ERROR   91
003C FFFF  FFFF      31   fsetmode other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fsetmode r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fsetmode r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fsetmode |other|
             **** ERROR   91
004C FFFF  FFFF      35   fsetmode scon
             **** ERROR   91
0050 FFFF  FFFF      36   fsetmode pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fsetmode pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fsetmode traps
             **** ERROR   91
005C FFFF  FFFF      39   fsetmode fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fsetmode user
             **** ERROR   91
0064 FFFF  FFFF      41   fsetmode fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fsetmode fop2
             **** ERROR   91
006C FFFF  FFFF      43   fsetmode ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fsetmode invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fsetmode intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fsetmode sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fsetmode cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fsetmode inv
             **** ERROR   91
0084 FFFF  FFFF      49   fsetmode fov
             **** ERROR   91
0088 FFFF  FFFF      50   fsetmode un
             **** ERROR   91
008C FFFF  FFFF      51   fsetmode dz
             **** ERROR   91
0090 FFFF  FFFF      52   fsetmode inx
             **** ERROR   91
0094 FFFF  FFFF      53   fsetmode de
             **** ERROR   91
0098 FFFF  FFFF      54   fsetmode nan
             **** ERROR   91
009C FFFF  FFFF      55   fsetmode ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fsetmode inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fsetmode un dz inx de nan ix
             **** ERROR   91
00A8 8E04  C640      58   fsetmode rn
00AC 8E04  C642      59   fsetmode rz
00B0 8E04  C644      60   fsetmode rp
00B4 8E04  C646      61   fsetmode rm
00B8 8E04  C141      62   fsetmode aff
00BC 8E04  C140      63   fsetmode proj
00C0 8E04  C741      64   fsetmode rn aff
00C4 FFFF  FFFF      65   fsetmode dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fsetmode sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fsetmode flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fsetmode f0,f0
             **** ERROR   91
             **** ERROR   91
00D4 FFFF  FFFF      69   fsetmode f0,f7
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      70   fsetmode f0,ff0
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      71   fsetmode f0,ff6
             **** ERROR   91
             **** ERROR   91
00E0 FFFF  FFFF      72   fsetmode f0,r4
             **** ERROR   91
             **** ERROR   91
00E4 FFFF  FFFF      73   fsetmode f0,rr4
             **** ERROR   91
             **** ERROR   91
00E8 FFFF  FFFF      74   fsetmode f0,rh4
             **** ERROR   91
             **** ERROR   91
00EC FFFF  FFFF      75   fsetmode f0,rq4
             **** ERROR   91
             **** ERROR   91
00F0 FFFF  FFFF      76   fsetmode f0,@r4
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF      77   fsetmode f0,@rr4
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF      78   fsetmode f0,#%4120
             **** ERROR   91
             **** ERROR   91
00FC FFFF  FFFF      79   fsetmode f0,#%41200000
             **** ERROR   91
             **** ERROR   91
0100 FFFF  FFFF      80   fsetmode f0,#2
             **** ERROR   91
             **** ERROR   91
0104 FFFF  FFFF      81   fsetmode f0,other
             **** ERROR   91
             **** ERROR   91
0108 FFFF  FFFF      82   fsetmode f0,other(r4)
             **** ERROR   91
             **** ERROR   91
010C FFFF  FFFF      83   fsetmode f0,r4(#2)
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF      84   fsetmode f0,r4(r5)
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF      85   fsetmode f0,|other|
             **** ERROR   91
             **** ERROR   91
0118 FFFF  FFFF      86   fsetmode f0,scon
             **** ERROR   91
             **** ERROR   91
011C FFFF  FFFF      87   fsetmode f0,pc1
             **** ERROR   91
             **** ERROR   91
0120 FFFF  FFFF      88   fsetmode f0,pc2
             **** ERROR   91
             **** ERROR   91
0124 FFFF  FFFF      89   fsetmode f0,traps
             **** ERROR   91
             **** ERROR   91
0128 FFFF  FFFF      90   fsetmode f0,fflags
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF      91   fsetmode f0,user
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF      92   fsetmode f0,fop1
             **** ERROR   91
             **** ERROR   91
0134 FFFF  FFFF      93   fsetmode f0,fop2
             **** ERROR   91
             **** ERROR   91
0138 FFFF  FFFF      94   fsetmode f0,ouflg
             **** ERROR   91
             **** ERROR   91
013C FFFF  FFFF      95   fsetmode f0,invflg
             **** ERROR   91
             **** ERROR   91
0140 FFFF  FFFF      96   fsetmode f0,intflg
             **** ERROR   91
             **** ERROR   91
0144 FFFF  FFFF      97   fsetmode f0,sysflg
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF      98   fsetmode f0,cmpflg
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF      99   fsetmode f0,inv
             **** ERROR   91
             **** ERROR   91
0150 FFFF  FFFF     100   fsetmode f0,fov
             **** ERROR   91
             **** ERROR   91
0154 FFFF  FFFF     101   fsetmode f0,un
             **** ERROR   91
             **** ERROR   91
0158 FFFF  FFFF     102   fsetmode f0,dz
             **** ERROR   91
             **** ERROR   91
015C FFFF  FFFF     103   fsetmode f0,inx
             **** ERROR   91
             **** ERROR   91
0160 FFFF  FFFF     104   fsetmode f0,de
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     105   fsetmode f0,nan
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     106   fsetmode f0,ix
             **** ERROR   91
             **** ERROR   91
016C FFFF  FFFF     107   fsetmode f0,inv fov
             **** ERROR   91
             **** ERROR   91
0170 FFFF  FFFF     108   fsetmode f0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0174 FFFF  FFFF     109   fsetmode f0,rn
             **** ERROR   91
             **** ERROR   91
0178 FFFF  FFFF     110   fsetmode f0,rz
             **** ERROR   91
             **** ERROR   91
017C FFFF  FFFF     111   fsetmode f0,rp
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     112   fsetmode f0,rm
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     113   fsetmode f0,aff
             **** ERROR   91
             **** ERROR   91
0188 FFFF  FFFF     114   fsetmode f0,proj
             **** ERROR   91
             **** ERROR   91
018C FFFF  FFFF     115   fsetmode f0,rn aff
             **** ERROR   91
             **** ERROR   91
0190 FFFF  FFFF     116   fsetmode f0,dbl
             **** ERROR   91
             **** ERROR   91
0194 FFFF  FFFF     117   fsetmode f0,sgl
             **** ERROR   91
             **** ERROR   91
0198 FFFF  FFFF     118   fsetmode f0,flags
             **** ERROR   91
             **** ERROR   91
019C FFFF  FFFF     119   fsetmode f7,f0
             **** ERROR   91
             **** ERROR   91
01A0 FFFF  FFFF     120   fsetmode f7,f7
             **** ERROR   91
             **** ERROR   91
01A4 FFFF  FFFF     121   fsetmode f7,ff0
             **** ERROR   91
             **** ERROR   91
01A8 FFFF  FFFF     122   fsetmode f7,ff6
             **** ERROR   91
             **** ERROR   91
01AC FFFF  FFFF     123   fsetmode f7,r4
             **** ERROR   91
             **** ERROR   91
01B0 FFFF  FFFF     124   fsetmode f7,rr4
             **** ERROR   91
             **** ERROR   91
01B4 FFFF  FFFF     125   fsetmode f7,rh4
             **** ERROR   91
             **** ERROR   91
01B8 FFFF  FFFF     126   fsetmode f7,rq4
             **** ERROR   91
             **** ERROR   91
01BC FFFF  FFFF     127   fsetmode f7,@r4
             **** ERROR   91
             **** ERROR   91
01C0 FFFF  FFFF     128   fsetmode f7,@rr4
             **** ERROR   91
             **** ERROR   91
01C4 FFFF  FFFF     129   fsetmode f7,#%4120
             **** ERROR   91
             **** ERROR   91
01C8 FFFF  FFFF     130   fsetmode f7,#%41200000
             **** ERROR   91
             **** ERROR   91
01CC FFFF  FFFF     131   fsetmode f7,#2
             **** ERROR   91
             **** ERROR   91
01D0 FFFF  FFFF     132   fsetmode f7,other
             **** ERROR   91
             **** ERROR   91
01D4 FFFF  FFFF     133   fsetmode f7,other(r4)
             **** ERROR   91
             **** ERROR   91
01D8 FFFF  FFFF     134   fsetmode f7,r4(#2)
             **** ERROR   91
             **** ERROR   91
01DC FFFF  FFFF     135   fsetmode f7,r4(r5)
             **** ERROR   91
             **** ERROR   91
01E0 FFFF  FFFF     136   fsetmode f7,|other|
             **** ERROR   91
             **** ERROR   91
01E4 FFFF  FFFF     137   fsetmode f7,scon
             **** ERROR   91
             **** ERROR   91
01E8 FFFF  FFFF     138   fsetmode f7,pc1
             **** ERROR   91
             **** ERROR   91
01EC FFFF  FFFF     139   fsetmode f7,pc2
             **** ERROR   91
             **** ERROR   91
01F0 FFFF  FFFF     140   fsetmode f7,traps
             **** ERROR   91
             **** ERROR   91
01F4 FFFF  FFFF     141   fsetmode f7,fflags
             **** ERROR   91
             **** ERROR   91
01F8 FFFF  FFFF     142   fsetmode f7,user
             **** ERROR   91
             **** ERROR   91
01FC FFFF  FFFF     143   fsetmode f7,fop1
             **** ERROR   91
             **** ERROR   91
0200 FFFF  FFFF     144   fsetmode f7,fop2
             **** ERROR   91
             **** ERROR   91
0204 FFFF  FFFF     145   fsetmode f7,ouflg
             **** ERROR   91
             **** ERROR   91
0208 FFFF  FFFF     146   fsetmode f7,invflg
             **** ERROR   91
             **** ERROR   91
020C FFFF  FFFF     147   fsetmode f7,intflg
             **** ERROR   91
             **** ERROR   91
0210 FFFF  FFFF     148   fsetmode f7,sysflg
             **** ERROR   91
             **** ERROR   91
0214 FFFF  FFFF     149   fsetmode f7,cmpflg
             **** ERROR   91
             **** ERROR   91
0218 FFFF  FFFF     150   fsetmode f7,inv
             **** ERROR   91
             **** ERROR   91
021C FFFF  FFFF     151   fsetmode f7,fov
             **** ERROR   91
             **** ERROR   91
0220 FFFF  FFFF     152   fsetmode f7,un
             **** ERROR   91
             **** ERROR   91
0224 FFFF  FFFF     153   fsetmode f7,dz
             **** ERROR   91
             **** ERROR   91
0228 FFFF  FFFF     154   fsetmode f7,inx
             **** ERROR   91
             **** ERROR   91
022C FFFF  FFFF     155   fsetmode f7,de
             **** ERROR   91
             **** ERROR   91
0230 FFFF  FFFF     156   fsetmode f7,nan
             **** ERROR   91
             **** ERROR   91
0234 FFFF  FFFF     157   fsetmode f7,ix
             **** ERROR   91
             **** ERROR   91
0238 FFFF  FFFF     158   fsetmode f7,inv fov
             **** ERROR   91
             **** ERROR   91
023C FFFF  FFFF     159   fsetmode f7,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0240 FFFF  FFFF     160   fsetmode f7,rn
             **** ERROR   91
             **** ERROR   91
0244 FFFF  FFFF     161   fsetmode f7,rz
             **** ERROR   91
             **** ERROR   91
0248 FFFF  FFFF     162   fsetmode f7,rp
             **** ERROR   91
             **** ERROR   91
024C FFFF  FFFF     163   fsetmode f7,rm
             **** ERROR   91
             **** ERROR   91
0250 FFFF  FFFF     164   fsetmode f7,aff
             **** ERROR   91
             **** ERROR   91
0254 FFFF  FFFF     165   fsetmode f7,proj
             **** ERROR   91
             **** ERROR   91
0258 FFFF  FFFF     166   fsetmode f7,rn aff
             **** ERROR   91
             **** ERROR   91
025C FFFF  FFFF     167   fsetmode f7,dbl
             **** ERROR   91
             **** ERROR   91
0260 FFFF  FFFF     168   fsetmode f7,sgl
             **** ERROR   91
             **** ERROR   91
0264 FFFF  FFFF     169   fsetmode f7,flags
             **** ERROR   91
             **** ERROR   91
0268 FFFF  FFFF     170   fsetmode ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fsetmode ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fsetmode ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fsetmode ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fsetmode ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fsetmode ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fsetmode ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fsetmode ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fsetmode ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fsetmode ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fsetmode ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fsetmode ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fsetmode ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fsetmode ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fsetmode ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fsetmode ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fsetmode ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fsetmode ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fsetmode ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fsetmode ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fsetmode ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fsetmode ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fsetmode ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fsetmode ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fsetmode ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fsetmode ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fsetmode ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fsetmode ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fsetmode ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fsetmode ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fsetmode ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fsetmode ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fsetmode ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fsetmode ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fsetmode ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fsetmode ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fsetmode ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fsetmode ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fsetmode ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fsetmode ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fsetmode ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fsetmode ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fsetmode ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fsetmode ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fsetmode ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fsetmode ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fsetmode ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fsetmode ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fsetmode ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fsetmode ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fsetmode ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fsetmode ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fsetmode ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fsetmode ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fsetmode ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fsetmode ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fsetmode ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fsetmode ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fsetmode ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fsetmode ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fsetmode ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fsetmode ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fsetmode ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fsetmode ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fsetmode ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fsetmode ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fsetmode ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fsetmode ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fsetmode ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fsetmode ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fsetmode ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fsetmode ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fsetmode ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fsetmode ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fsetmode ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fsetmode ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fsetmode ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fsetmode ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fsetmode ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fsetmode ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fsetmode ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fsetmode ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fsetmode ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fsetmode ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fsetmode ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fsetmode ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fsetmode ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fsetmode ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fsetmode ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fsetmode ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fsetmode ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fsetmode ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fsetmode ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fsetmode ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fsetmode ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fsetmode ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fsetmode ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fsetmode ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fsetmode ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fsetmode ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fsetmode ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fsetmode ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fsetmode r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fsetmode r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fsetmode r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fsetmode r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fsetmode r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fsetmode r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fsetmode r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fsetmode r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fsetmode r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fsetmode r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fsetmode r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fsetmode r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fsetmode r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fsetmode r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fsetmode r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fsetmode r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fsetmode r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fsetmode r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fsetmode r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fsetmode r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fsetmode r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fsetmode r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fsetmode r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fsetmode r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fsetmode r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fsetmode r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fsetmode r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fsetmode r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fsetmode r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fsetmode r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fsetmode r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fsetmode r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fsetmode r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fsetmode r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fsetmode r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fsetmode r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fsetmode r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fsetmode r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fsetmode r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fsetmode r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fsetmode r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fsetmode r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fsetmode r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fsetmode r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fsetmode r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fsetmode r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fsetmode r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fsetmode r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fsetmode r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fsetmode r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fsetmode r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fsetmode @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fsetmode @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fsetmode @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fsetmode @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fsetmode @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fsetmode @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fsetmode @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fsetmode @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fsetmode @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fsetmode @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fsetmode @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fsetmode @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fsetmode @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fsetmode @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fsetmode @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fsetmode @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fsetmode @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fsetmode @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fsetmode @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fsetmode @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fsetmode @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fsetmode @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fsetmode @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fsetmode @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fsetmode @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fsetmode @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fsetmode @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fsetmode @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fsetmode @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fsetmode @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fsetmode @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fsetmode @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fsetmode @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fsetmode @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fsetmode @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fsetmode @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fsetmode @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fsetmode @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fsetmode @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fsetmode @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fsetmode @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fsetmode @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fsetmode @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fsetmode @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fsetmode @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fsetmode @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fsetmode @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fsetmode @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fsetmode @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fsetmode @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fsetmode @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fsetmode scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fsetmode scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fsetmode scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fsetmode pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fsetmode pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fsetmode pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fsetmode pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fsetmode pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fsetmode pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fsetmode traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fsetmode traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fsetmode traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fsetmode fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fsetmode fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fsetmode fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fsetmode user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fsetmode user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fsetmode user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fsetmode fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fsetmode fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fsetmode fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fsetmode fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fsetmode fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fsetmode fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fsetmode ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fsetmode ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fsetmode ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fsetmode invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fsetmode invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fsetmode invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fsetmode intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fsetmode intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fsetmode intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fsetmode sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fsetmode sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fsetmode sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fsetmode cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fsetmode cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fsetmode cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 FFFF  FFFF     413   fsetmode inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fsetmode inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fsetmode inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fsetmode fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fsetmode fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fsetmode fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fsetmode un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fsetmode un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fsetmode un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fsetmode dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fsetmode dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fsetmode dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fsetmode inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fsetmode inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fsetmode inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fsetmode de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fsetmode de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fsetmode de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fsetmode nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fsetmode nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fsetmode nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fsetmode ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fsetmode ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fsetmode ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fsetmode inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fsetmode inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fsetmode inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fsetmode un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fsetmode un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fsetmode un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC 8E04  C640     443   fsetmode rn,f0
             **** ERROR   91
06B0 8E04  C640     444   fsetmode rn,r4
             **** ERROR   91
06B4 8E04  C640     445   fsetmode rn,@r4
             **** ERROR   91
06B8 8E04  C642     446   fsetmode rz,f0
             **** ERROR   91
06BC 8E04  C642     447   fsetmode rz,r4
             **** ERROR   91
06C0 8E04  C642     448   fsetmode rz,@r4
             **** ERROR   91
06C4 8E04  C644     449   fsetmode rp,f0
             **** ERROR   91
06C8 8E04  C644     450   fsetmode rp,r4
             **** ERROR   91
06CC 8E04  C644     451   fsetmode rp,@r4
             **** ERROR   91
06D0 8E04  C646     452   fsetmode rm,f0
             **** ERROR   91
06D4 8E04  C646     453   fsetmode rm,r4
             **** ERROR   91
06D8 8E04  C646     454   fsetmode rm,@r4
             **** ERROR   91
06DC 8E04  C141     455   fsetmode aff,f0
             **** ERROR   91
06E0 8E04  C141     456   fsetmode aff,r4
             **** ERROR   91
06E4 8E04  C141     457   fsetmode aff,@r4
             **** ERROR   91
06E8 8E04  C140     458   fsetmode proj,f0
             **** ERROR   91
06EC 8E04  C140     459   fsetmode proj,r4
             **** ERROR   91
06F0 8E04  C140     460   fsetmode proj,@r4
             **** ERROR   91
06F4 8E04  C741     461   fsetmode rn aff,f0
             **** ERROR   91
06F8 8E04  C741     462   fsetmode rn aff,r4
             **** ERROR   91
06FC 8E04  C741     463   fsetmode rn aff,@r4
             **** ERROR   91
0700 FFFF  FFFF     464   fsetmode dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fsetmode dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fsetmode dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fsetmode sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fsetmode sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fsetmode sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fsetmode flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fsetmode flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fsetmode flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fsetmode other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fsetmode other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fsetmode other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fsetmode #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fsetmode #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fsetmode #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fsetmode rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fsetmode rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fsetmode rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fsetmode rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fsetmode rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fsetmode rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fsetmode other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fsetmode other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fsetmode other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fsetmode r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fsetmode r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fsetmode r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fsetmode r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fsetmode r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fsetmode r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 FFFF  FFFF     494   fsetmode f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fsetmode f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fsetmode f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fsetmode @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 892 errors
Assembly complete
