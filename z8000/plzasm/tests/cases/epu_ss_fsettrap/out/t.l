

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
0000 FFFF  FFFF      16   fsettrap
             **** ERROR   91
0004 FFFF  FFFF      17   fsettrap f0
             **** ERROR   91
0008 FFFF  FFFF      18   fsettrap f7
             **** ERROR   91
000C FFFF  FFFF      19   fsettrap ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fsettrap ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fsettrap r4
             **** ERROR   91
0018 FFFF  FFFF      22   fsettrap rr4
             **** ERROR   91
001C FFFF  FFFF      23   fsettrap rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fsettrap rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fsettrap @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fsettrap @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fsettrap #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fsettrap #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fsettrap #2
             **** ERROR   91
0038 FFFF  FFFF      30   fsettrap other
             **** ERROR   91
003C FFFF  FFFF      31   fsettrap other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fsettrap r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fsettrap r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fsettrap |other|
             **** ERROR   91
004C FFFF  FFFF      35   fsettrap scon
             **** ERROR   91
0050 FFFF  FFFF      36   fsettrap pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fsettrap pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fsettrap traps
             **** ERROR   91
005C FFFF  FFFF      39   fsettrap fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fsettrap user
             **** ERROR   91
0064 FFFF  FFFF      41   fsettrap fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fsettrap fop2
             **** ERROR   91
006C FFFF  FFFF      43   fsettrap ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fsettrap invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fsettrap intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fsettrap sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fsettrap cmpflg
             **** ERROR   91
0080 8E24  C031      48   fsettrap inv
0084 8E24  C032      49   fsettrap fov
0088 8E24  C034      50   fsettrap un
008C 8E24  C038      51   fsettrap dz
0090 8E24  C130      52   fsettrap inx
0094 8E24  C230      53   fsettrap de
0098 8E24  C430      54   fsettrap nan
009C 8E24  C830      55   fsettrap ix
00A0 8E24  C033      56   fsettrap inv fov
00A4 8E24  CF3C      57   fsettrap un dz inx de nan ix
00A8 FFFF  FFFF      58   fsettrap rn
             **** ERROR   91
00AC FFFF  FFFF      59   fsettrap rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fsettrap rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fsettrap rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fsettrap aff
             **** ERROR   91
00BC FFFF  FFFF      63   fsettrap proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fsettrap rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fsettrap dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fsettrap sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fsettrap flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fsettrap f0,f0
             **** ERROR   91
             **** ERROR   91
00D4 FFFF  FFFF      69   fsettrap f0,f7
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      70   fsettrap f0,ff0
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      71   fsettrap f0,ff6
             **** ERROR   91
             **** ERROR   91
00E0 FFFF  FFFF      72   fsettrap f0,r4
             **** ERROR   91
             **** ERROR   91
00E4 FFFF  FFFF      73   fsettrap f0,rr4
             **** ERROR   91
             **** ERROR   91
00E8 FFFF  FFFF      74   fsettrap f0,rh4
             **** ERROR   91
             **** ERROR   91
00EC FFFF  FFFF      75   fsettrap f0,rq4
             **** ERROR   91
             **** ERROR   91
00F0 FFFF  FFFF      76   fsettrap f0,@r4
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF      77   fsettrap f0,@rr4
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF      78   fsettrap f0,#%4120
             **** ERROR   91
             **** ERROR   91
00FC FFFF  FFFF      79   fsettrap f0,#%41200000
             **** ERROR   91
             **** ERROR   91
0100 FFFF  FFFF      80   fsettrap f0,#2
             **** ERROR   91
             **** ERROR   91
0104 FFFF  FFFF      81   fsettrap f0,other
             **** ERROR   91
             **** ERROR   91
0108 FFFF  FFFF      82   fsettrap f0,other(r4)
             **** ERROR   91
             **** ERROR   91
010C FFFF  FFFF      83   fsettrap f0,r4(#2)
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF      84   fsettrap f0,r4(r5)
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF      85   fsettrap f0,|other|
             **** ERROR   91
             **** ERROR   91
0118 FFFF  FFFF      86   fsettrap f0,scon
             **** ERROR   91
             **** ERROR   91
011C FFFF  FFFF      87   fsettrap f0,pc1
             **** ERROR   91
             **** ERROR   91
0120 FFFF  FFFF      88   fsettrap f0,pc2
             **** ERROR   91
             **** ERROR   91
0124 FFFF  FFFF      89   fsettrap f0,traps
             **** ERROR   91
             **** ERROR   91
0128 FFFF  FFFF      90   fsettrap f0,fflags
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF      91   fsettrap f0,user
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF      92   fsettrap f0,fop1
             **** ERROR   91
             **** ERROR   91
0134 FFFF  FFFF      93   fsettrap f0,fop2
             **** ERROR   91
             **** ERROR   91
0138 FFFF  FFFF      94   fsettrap f0,ouflg
             **** ERROR   91
             **** ERROR   91
013C FFFF  FFFF      95   fsettrap f0,invflg
             **** ERROR   91
             **** ERROR   91
0140 FFFF  FFFF      96   fsettrap f0,intflg
             **** ERROR   91
             **** ERROR   91
0144 FFFF  FFFF      97   fsettrap f0,sysflg
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF      98   fsettrap f0,cmpflg
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF      99   fsettrap f0,inv
             **** ERROR   91
             **** ERROR   91
0150 FFFF  FFFF     100   fsettrap f0,fov
             **** ERROR   91
             **** ERROR   91
0154 FFFF  FFFF     101   fsettrap f0,un
             **** ERROR   91
             **** ERROR   91
0158 FFFF  FFFF     102   fsettrap f0,dz
             **** ERROR   91
             **** ERROR   91
015C FFFF  FFFF     103   fsettrap f0,inx
             **** ERROR   91
             **** ERROR   91
0160 FFFF  FFFF     104   fsettrap f0,de
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     105   fsettrap f0,nan
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     106   fsettrap f0,ix
             **** ERROR   91
             **** ERROR   91
016C FFFF  FFFF     107   fsettrap f0,inv fov
             **** ERROR   91
             **** ERROR   91
0170 FFFF  FFFF     108   fsettrap f0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0174 FFFF  FFFF     109   fsettrap f0,rn
             **** ERROR   91
             **** ERROR   91
0178 FFFF  FFFF     110   fsettrap f0,rz
             **** ERROR   91
             **** ERROR   91
017C FFFF  FFFF     111   fsettrap f0,rp
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     112   fsettrap f0,rm
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     113   fsettrap f0,aff
             **** ERROR   91
             **** ERROR   91
0188 FFFF  FFFF     114   fsettrap f0,proj
             **** ERROR   91
             **** ERROR   91
018C FFFF  FFFF     115   fsettrap f0,rn aff
             **** ERROR   91
             **** ERROR   91
0190 FFFF  FFFF     116   fsettrap f0,dbl
             **** ERROR   91
             **** ERROR   91
0194 FFFF  FFFF     117   fsettrap f0,sgl
             **** ERROR   91
             **** ERROR   91
0198 FFFF  FFFF     118   fsettrap f0,flags
             **** ERROR   91
             **** ERROR   91
019C FFFF  FFFF     119   fsettrap f7,f0
             **** ERROR   91
             **** ERROR   91
01A0 FFFF  FFFF     120   fsettrap f7,f7
             **** ERROR   91
             **** ERROR   91
01A4 FFFF  FFFF     121   fsettrap f7,ff0
             **** ERROR   91
             **** ERROR   91
01A8 FFFF  FFFF     122   fsettrap f7,ff6
             **** ERROR   91
             **** ERROR   91
01AC FFFF  FFFF     123   fsettrap f7,r4
             **** ERROR   91
             **** ERROR   91
01B0 FFFF  FFFF     124   fsettrap f7,rr4
             **** ERROR   91
             **** ERROR   91
01B4 FFFF  FFFF     125   fsettrap f7,rh4
             **** ERROR   91
             **** ERROR   91
01B8 FFFF  FFFF     126   fsettrap f7,rq4
             **** ERROR   91
             **** ERROR   91
01BC FFFF  FFFF     127   fsettrap f7,@r4
             **** ERROR   91
             **** ERROR   91
01C0 FFFF  FFFF     128   fsettrap f7,@rr4
             **** ERROR   91
             **** ERROR   91
01C4 FFFF  FFFF     129   fsettrap f7,#%4120
             **** ERROR   91
             **** ERROR   91
01C8 FFFF  FFFF     130   fsettrap f7,#%41200000
             **** ERROR   91
             **** ERROR   91
01CC FFFF  FFFF     131   fsettrap f7,#2
             **** ERROR   91
             **** ERROR   91
01D0 FFFF  FFFF     132   fsettrap f7,other
             **** ERROR   91
             **** ERROR   91
01D4 FFFF  FFFF     133   fsettrap f7,other(r4)
             **** ERROR   91
             **** ERROR   91
01D8 FFFF  FFFF     134   fsettrap f7,r4(#2)
             **** ERROR   91
             **** ERROR   91
01DC FFFF  FFFF     135   fsettrap f7,r4(r5)
             **** ERROR   91
             **** ERROR   91
01E0 FFFF  FFFF     136   fsettrap f7,|other|
             **** ERROR   91
             **** ERROR   91
01E4 FFFF  FFFF     137   fsettrap f7,scon
             **** ERROR   91
             **** ERROR   91
01E8 FFFF  FFFF     138   fsettrap f7,pc1
             **** ERROR   91
             **** ERROR   91
01EC FFFF  FFFF     139   fsettrap f7,pc2
             **** ERROR   91
             **** ERROR   91
01F0 FFFF  FFFF     140   fsettrap f7,traps
             **** ERROR   91
             **** ERROR   91
01F4 FFFF  FFFF     141   fsettrap f7,fflags
             **** ERROR   91
             **** ERROR   91
01F8 FFFF  FFFF     142   fsettrap f7,user
             **** ERROR   91
             **** ERROR   91
01FC FFFF  FFFF     143   fsettrap f7,fop1
             **** ERROR   91
             **** ERROR   91
0200 FFFF  FFFF     144   fsettrap f7,fop2
             **** ERROR   91
             **** ERROR   91
0204 FFFF  FFFF     145   fsettrap f7,ouflg
             **** ERROR   91
             **** ERROR   91
0208 FFFF  FFFF     146   fsettrap f7,invflg
             **** ERROR   91
             **** ERROR   91
020C FFFF  FFFF     147   fsettrap f7,intflg
             **** ERROR   91
             **** ERROR   91
0210 FFFF  FFFF     148   fsettrap f7,sysflg
             **** ERROR   91
             **** ERROR   91
0214 FFFF  FFFF     149   fsettrap f7,cmpflg
             **** ERROR   91
             **** ERROR   91
0218 FFFF  FFFF     150   fsettrap f7,inv
             **** ERROR   91
             **** ERROR   91
021C FFFF  FFFF     151   fsettrap f7,fov
             **** ERROR   91
             **** ERROR   91
0220 FFFF  FFFF     152   fsettrap f7,un
             **** ERROR   91
             **** ERROR   91
0224 FFFF  FFFF     153   fsettrap f7,dz
             **** ERROR   91
             **** ERROR   91
0228 FFFF  FFFF     154   fsettrap f7,inx
             **** ERROR   91
             **** ERROR   91
022C FFFF  FFFF     155   fsettrap f7,de
             **** ERROR   91
             **** ERROR   91
0230 FFFF  FFFF     156   fsettrap f7,nan
             **** ERROR   91
             **** ERROR   91
0234 FFFF  FFFF     157   fsettrap f7,ix
             **** ERROR   91
             **** ERROR   91
0238 FFFF  FFFF     158   fsettrap f7,inv fov
             **** ERROR   91
             **** ERROR   91
023C FFFF  FFFF     159   fsettrap f7,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0240 FFFF  FFFF     160   fsettrap f7,rn
             **** ERROR   91
             **** ERROR   91
0244 FFFF  FFFF     161   fsettrap f7,rz
             **** ERROR   91
             **** ERROR   91
0248 FFFF  FFFF     162   fsettrap f7,rp
             **** ERROR   91
             **** ERROR   91
024C FFFF  FFFF     163   fsettrap f7,rm
             **** ERROR   91
             **** ERROR   91
0250 FFFF  FFFF     164   fsettrap f7,aff
             **** ERROR   91
             **** ERROR   91
0254 FFFF  FFFF     165   fsettrap f7,proj
             **** ERROR   91
             **** ERROR   91
0258 FFFF  FFFF     166   fsettrap f7,rn aff
             **** ERROR   91
             **** ERROR   91
025C FFFF  FFFF     167   fsettrap f7,dbl
             **** ERROR   91
             **** ERROR   91
0260 FFFF  FFFF     168   fsettrap f7,sgl
             **** ERROR   91
             **** ERROR   91
0264 FFFF  FFFF     169   fsettrap f7,flags
             **** ERROR   91
             **** ERROR   91
0268 FFFF  FFFF     170   fsettrap ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fsettrap ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fsettrap ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fsettrap ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fsettrap ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fsettrap ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fsettrap ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fsettrap ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fsettrap ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fsettrap ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fsettrap ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fsettrap ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fsettrap ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fsettrap ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fsettrap ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fsettrap ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fsettrap ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fsettrap ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fsettrap ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fsettrap ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fsettrap ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fsettrap ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fsettrap ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fsettrap ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fsettrap ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fsettrap ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fsettrap ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fsettrap ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fsettrap ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fsettrap ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fsettrap ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fsettrap ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fsettrap ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fsettrap ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fsettrap ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fsettrap ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fsettrap ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fsettrap ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fsettrap ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fsettrap ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fsettrap ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fsettrap ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fsettrap ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fsettrap ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fsettrap ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fsettrap ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fsettrap ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fsettrap ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fsettrap ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fsettrap ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fsettrap ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fsettrap ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fsettrap ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fsettrap ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fsettrap ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fsettrap ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fsettrap ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fsettrap ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fsettrap ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fsettrap ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fsettrap ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fsettrap ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fsettrap ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fsettrap ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fsettrap ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fsettrap ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fsettrap ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fsettrap ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fsettrap ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fsettrap ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fsettrap ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fsettrap ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fsettrap ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fsettrap ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fsettrap ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fsettrap ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fsettrap ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fsettrap ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fsettrap ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fsettrap ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fsettrap ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fsettrap ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fsettrap ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fsettrap ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fsettrap ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fsettrap ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fsettrap ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fsettrap ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fsettrap ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fsettrap ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fsettrap ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fsettrap ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fsettrap ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fsettrap ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fsettrap ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fsettrap ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fsettrap ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fsettrap ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fsettrap ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fsettrap ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fsettrap ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fsettrap ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fsettrap r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fsettrap r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fsettrap r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fsettrap r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fsettrap r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fsettrap r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fsettrap r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fsettrap r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fsettrap r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fsettrap r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fsettrap r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fsettrap r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fsettrap r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fsettrap r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fsettrap r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fsettrap r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fsettrap r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fsettrap r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fsettrap r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fsettrap r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fsettrap r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fsettrap r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fsettrap r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fsettrap r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fsettrap r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fsettrap r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fsettrap r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fsettrap r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fsettrap r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fsettrap r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fsettrap r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fsettrap r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fsettrap r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fsettrap r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fsettrap r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fsettrap r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fsettrap r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fsettrap r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fsettrap r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fsettrap r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fsettrap r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fsettrap r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fsettrap r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fsettrap r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fsettrap r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fsettrap r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fsettrap r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fsettrap r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fsettrap r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fsettrap r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fsettrap r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fsettrap @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fsettrap @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fsettrap @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fsettrap @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fsettrap @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fsettrap @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fsettrap @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fsettrap @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fsettrap @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fsettrap @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fsettrap @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fsettrap @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fsettrap @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fsettrap @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fsettrap @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fsettrap @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fsettrap @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fsettrap @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fsettrap @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fsettrap @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fsettrap @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fsettrap @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fsettrap @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fsettrap @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fsettrap @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fsettrap @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fsettrap @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fsettrap @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fsettrap @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fsettrap @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fsettrap @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fsettrap @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fsettrap @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fsettrap @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fsettrap @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fsettrap @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fsettrap @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fsettrap @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fsettrap @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fsettrap @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fsettrap @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fsettrap @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fsettrap @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fsettrap @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fsettrap @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fsettrap @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fsettrap @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fsettrap @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fsettrap @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fsettrap @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fsettrap @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fsettrap scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fsettrap scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fsettrap scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fsettrap pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fsettrap pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fsettrap pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fsettrap pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fsettrap pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fsettrap pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fsettrap traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fsettrap traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fsettrap traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fsettrap fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fsettrap fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fsettrap fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fsettrap user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fsettrap user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fsettrap user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fsettrap fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fsettrap fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fsettrap fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fsettrap fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fsettrap fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fsettrap fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 FFFF  FFFF     398   fsettrap ouflg,f0
             **** ERROR   91
             **** ERROR   91
05FC FFFF  FFFF     399   fsettrap ouflg,r4
             **** ERROR   91
             **** ERROR   91
0600 FFFF  FFFF     400   fsettrap ouflg,@r4
             **** ERROR   91
             **** ERROR   91
0604 FFFF  FFFF     401   fsettrap invflg,f0
             **** ERROR   91
             **** ERROR   91
0608 FFFF  FFFF     402   fsettrap invflg,r4
             **** ERROR   91
             **** ERROR   91
060C FFFF  FFFF     403   fsettrap invflg,@r4
             **** ERROR   91
             **** ERROR   91
0610 FFFF  FFFF     404   fsettrap intflg,f0
             **** ERROR   91
             **** ERROR   91
0614 FFFF  FFFF     405   fsettrap intflg,r4
             **** ERROR   91
             **** ERROR   91
0618 FFFF  FFFF     406   fsettrap intflg,@r4
             **** ERROR   91
             **** ERROR   91
061C FFFF  FFFF     407   fsettrap sysflg,f0
             **** ERROR   91
             **** ERROR   91
0620 FFFF  FFFF     408   fsettrap sysflg,r4
             **** ERROR   91
             **** ERROR   91
0624 FFFF  FFFF     409   fsettrap sysflg,@r4
             **** ERROR   91
             **** ERROR   91
0628 FFFF  FFFF     410   fsettrap cmpflg,f0
             **** ERROR   91
             **** ERROR   91
062C FFFF  FFFF     411   fsettrap cmpflg,r4
             **** ERROR   91
             **** ERROR   91
0630 FFFF  FFFF     412   fsettrap cmpflg,@r4
             **** ERROR   91
             **** ERROR   91
0634 8E24  C031     413   fsettrap inv,f0
             **** ERROR   91
0638 8E24  C031     414   fsettrap inv,r4
             **** ERROR   91
063C 8E24  C031     415   fsettrap inv,@r4
             **** ERROR   91
0640 8E24  C032     416   fsettrap fov,f0
             **** ERROR   91
0644 8E24  C032     417   fsettrap fov,r4
             **** ERROR   91
0648 8E24  C032     418   fsettrap fov,@r4
             **** ERROR   91
064C 8E24  C034     419   fsettrap un,f0
             **** ERROR   91
0650 8E24  C034     420   fsettrap un,r4
             **** ERROR   91
0654 8E24  C034     421   fsettrap un,@r4
             **** ERROR   91
0658 8E24  C038     422   fsettrap dz,f0
             **** ERROR   91
065C 8E24  C038     423   fsettrap dz,r4
             **** ERROR   91
0660 8E24  C038     424   fsettrap dz,@r4
             **** ERROR   91
0664 8E24  C130     425   fsettrap inx,f0
             **** ERROR   91
0668 8E24  C130     426   fsettrap inx,r4
             **** ERROR   91
066C 8E24  C130     427   fsettrap inx,@r4
             **** ERROR   91
0670 8E24  C230     428   fsettrap de,f0
             **** ERROR   91
0674 8E24  C230     429   fsettrap de,r4
             **** ERROR   91
0678 8E24  C230     430   fsettrap de,@r4
             **** ERROR   91
067C 8E24  C430     431   fsettrap nan,f0
             **** ERROR   91
0680 8E24  C430     432   fsettrap nan,r4
             **** ERROR   91
0684 8E24  C430     433   fsettrap nan,@r4
             **** ERROR   91
0688 8E24  C830     434   fsettrap ix,f0
             **** ERROR   91
068C 8E24  C830     435   fsettrap ix,r4
             **** ERROR   91
0690 8E24  C830     436   fsettrap ix,@r4
             **** ERROR   91
0694 8E24  C033     437   fsettrap inv fov,f0
             **** ERROR   91
0698 8E24  C033     438   fsettrap inv fov,r4
             **** ERROR   91
069C 8E24  C033     439   fsettrap inv fov,@r4
             **** ERROR   91
06A0 8E24  CF3C     440   fsettrap un dz inx de nan ix,f0
             **** ERROR   91
06A4 8E24  CF3C     441   fsettrap un dz inx de nan ix,r4
             **** ERROR   91
06A8 8E24  CF3C     442   fsettrap un dz inx de nan ix,@r4
             **** ERROR   91
06AC FFFF  FFFF     443   fsettrap rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fsettrap rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fsettrap rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fsettrap rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fsettrap rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fsettrap rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fsettrap rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fsettrap rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fsettrap rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fsettrap rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fsettrap rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fsettrap rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fsettrap aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fsettrap aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fsettrap aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fsettrap proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fsettrap proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fsettrap proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fsettrap rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fsettrap rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fsettrap rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fsettrap dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fsettrap dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fsettrap dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fsettrap sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fsettrap sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fsettrap sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fsettrap flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fsettrap flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fsettrap flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fsettrap other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fsettrap other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fsettrap other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fsettrap #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fsettrap #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fsettrap #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fsettrap rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fsettrap rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fsettrap rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fsettrap rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fsettrap rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fsettrap rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fsettrap other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fsettrap other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fsettrap other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fsettrap r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fsettrap r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fsettrap r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fsettrap r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fsettrap r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fsettrap r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 FFFF  FFFF     494   fsettrap f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fsettrap f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fsettrap f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fsettrap @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 880 errors
Assembly complete
