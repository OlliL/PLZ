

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
0000 FFFF  FFFF      16   fldctlb
             **** ERROR   91
0004 FFFF  FFFF      17   fldctlb f0
             **** ERROR   91
0008 FFFF  FFFF      18   fldctlb f7
             **** ERROR   91
000C FFFF  FFFF      19   fldctlb ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fldctlb ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fldctlb r4
             **** ERROR   91
0018 FFFF  FFFF      22   fldctlb rr4
             **** ERROR   91
001C FFFF  FFFF      23   fldctlb rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fldctlb rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fldctlb @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fldctlb @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fldctlb #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fldctlb #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fldctlb #2
             **** ERROR   91
0038 FFFF  FFFF      30   fldctlb other
             **** ERROR   91
003C FFFF  FFFF      31   fldctlb other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fldctlb r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fldctlb r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fldctlb |other|
             **** ERROR   91
004C FFFF  FFFF      35   fldctlb scon
             **** ERROR   91
0050 FFFF  FFFF      36   fldctlb pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fldctlb pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fldctlb traps
             **** ERROR   91
005C FFFF  FFFF      39   fldctlb fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fldctlb user
             **** ERROR   91
0064 FFFF  FFFF      41   fldctlb fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fldctlb fop2
             **** ERROR   91
006C 8E00  C010      43   fldctlb ouflg
0070 8E10  C010      44   fldctlb invflg
0074 8E20  C010      45   fldctlb intflg
0078 8E30  C010      46   fldctlb sysflg
007C 8E40  C010      47   fldctlb cmpflg
0080 FFFF  FFFF      48   fldctlb inv
             **** ERROR   91
0084 FFFF  FFFF      49   fldctlb fov
             **** ERROR   91
0088 FFFF  FFFF      50   fldctlb un
             **** ERROR   91
008C FFFF  FFFF      51   fldctlb dz
             **** ERROR   91
0090 FFFF  FFFF      52   fldctlb inx
             **** ERROR   91
0094 FFFF  FFFF      53   fldctlb de
             **** ERROR   91
0098 FFFF  FFFF      54   fldctlb nan
             **** ERROR   91
009C FFFF  FFFF      55   fldctlb ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fldctlb inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fldctlb un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fldctlb rn
             **** ERROR   91
00AC FFFF  FFFF      59   fldctlb rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fldctlb rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fldctlb rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fldctlb aff
             **** ERROR   91
00BC FFFF  FFFF      63   fldctlb proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fldctlb rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fldctlb dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fldctlb sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fldctlb flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fldctlb f0,f0
             **** ERROR   91
             **** ERROR   91
00D4 FFFF  FFFF      69   fldctlb f0,f7
             **** ERROR   91
             **** ERROR   91
00D8 FFFF  FFFF      70   fldctlb f0,ff0
             **** ERROR   91
             **** ERROR   91
00DC FFFF  FFFF      71   fldctlb f0,ff6
             **** ERROR   91
             **** ERROR   91
00E0 FFFF  FFFF      72   fldctlb f0,r4
             **** ERROR   91
             **** ERROR   91
00E4 FFFF  FFFF      73   fldctlb f0,rr4
             **** ERROR   91
             **** ERROR   91
00E8 FFFF  FFFF      74   fldctlb f0,rh4
             **** ERROR   91
             **** ERROR   91
00EC FFFF  FFFF      75   fldctlb f0,rq4
             **** ERROR   91
             **** ERROR   91
00F0 FFFF  FFFF      76   fldctlb f0,@r4
             **** ERROR   91
             **** ERROR   91
00F4 FFFF  FFFF      77   fldctlb f0,@rr4
             **** ERROR   91
             **** ERROR   91
00F8 FFFF  FFFF      78   fldctlb f0,#%4120
             **** ERROR   91
             **** ERROR   91
00FC FFFF  FFFF      79   fldctlb f0,#%41200000
             **** ERROR   91
             **** ERROR   91
0100 FFFF  FFFF      80   fldctlb f0,#2
             **** ERROR   91
             **** ERROR   91
0104 FFFF  FFFF      81   fldctlb f0,other
             **** ERROR   91
             **** ERROR   91
0108 FFFF  FFFF      82   fldctlb f0,other(r4)
             **** ERROR   91
             **** ERROR   91
010C FFFF  FFFF      83   fldctlb f0,r4(#2)
             **** ERROR   91
             **** ERROR   91
0110 FFFF  FFFF      84   fldctlb f0,r4(r5)
             **** ERROR   91
             **** ERROR   91
0114 FFFF  FFFF      85   fldctlb f0,|other|
             **** ERROR   91
             **** ERROR   91
0118 FFFF  FFFF      86   fldctlb f0,scon
             **** ERROR   91
             **** ERROR   91
011C FFFF  FFFF      87   fldctlb f0,pc1
             **** ERROR   91
             **** ERROR   91
0120 FFFF  FFFF      88   fldctlb f0,pc2
             **** ERROR   91
             **** ERROR   91
0124 FFFF  FFFF      89   fldctlb f0,traps
             **** ERROR   91
             **** ERROR   91
0128 FFFF  FFFF      90   fldctlb f0,fflags
             **** ERROR   91
             **** ERROR   91
012C FFFF  FFFF      91   fldctlb f0,user
             **** ERROR   91
             **** ERROR   91
0130 FFFF  FFFF      92   fldctlb f0,fop1
             **** ERROR   91
             **** ERROR   91
0134 FFFF  FFFF      93   fldctlb f0,fop2
             **** ERROR   91
             **** ERROR   91
0138 FFFF  FFFF      94   fldctlb f0,ouflg
             **** ERROR   91
             **** ERROR   91
013C FFFF  FFFF      95   fldctlb f0,invflg
             **** ERROR   91
             **** ERROR   91
0140 FFFF  FFFF      96   fldctlb f0,intflg
             **** ERROR   91
             **** ERROR   91
0144 FFFF  FFFF      97   fldctlb f0,sysflg
             **** ERROR   91
             **** ERROR   91
0148 FFFF  FFFF      98   fldctlb f0,cmpflg
             **** ERROR   91
             **** ERROR   91
014C FFFF  FFFF      99   fldctlb f0,inv
             **** ERROR   91
             **** ERROR   91
0150 FFFF  FFFF     100   fldctlb f0,fov
             **** ERROR   91
             **** ERROR   91
0154 FFFF  FFFF     101   fldctlb f0,un
             **** ERROR   91
             **** ERROR   91
0158 FFFF  FFFF     102   fldctlb f0,dz
             **** ERROR   91
             **** ERROR   91
015C FFFF  FFFF     103   fldctlb f0,inx
             **** ERROR   91
             **** ERROR   91
0160 FFFF  FFFF     104   fldctlb f0,de
             **** ERROR   91
             **** ERROR   91
0164 FFFF  FFFF     105   fldctlb f0,nan
             **** ERROR   91
             **** ERROR   91
0168 FFFF  FFFF     106   fldctlb f0,ix
             **** ERROR   91
             **** ERROR   91
016C FFFF  FFFF     107   fldctlb f0,inv fov
             **** ERROR   91
             **** ERROR   91
0170 FFFF  FFFF     108   fldctlb f0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0174 FFFF  FFFF     109   fldctlb f0,rn
             **** ERROR   91
             **** ERROR   91
0178 FFFF  FFFF     110   fldctlb f0,rz
             **** ERROR   91
             **** ERROR   91
017C FFFF  FFFF     111   fldctlb f0,rp
             **** ERROR   91
             **** ERROR   91
0180 FFFF  FFFF     112   fldctlb f0,rm
             **** ERROR   91
             **** ERROR   91
0184 FFFF  FFFF     113   fldctlb f0,aff
             **** ERROR   91
             **** ERROR   91
0188 FFFF  FFFF     114   fldctlb f0,proj
             **** ERROR   91
             **** ERROR   91
018C FFFF  FFFF     115   fldctlb f0,rn aff
             **** ERROR   91
             **** ERROR   91
0190 FFFF  FFFF     116   fldctlb f0,dbl
             **** ERROR   91
             **** ERROR   91
0194 FFFF  FFFF     117   fldctlb f0,sgl
             **** ERROR   91
             **** ERROR   91
0198 FFFF  FFFF     118   fldctlb f0,flags
             **** ERROR   91
             **** ERROR   91
019C FFFF  FFFF     119   fldctlb f7,f0
             **** ERROR   91
             **** ERROR   91
01A0 FFFF  FFFF     120   fldctlb f7,f7
             **** ERROR   91
             **** ERROR   91
01A4 FFFF  FFFF     121   fldctlb f7,ff0
             **** ERROR   91
             **** ERROR   91
01A8 FFFF  FFFF     122   fldctlb f7,ff6
             **** ERROR   91
             **** ERROR   91
01AC FFFF  FFFF     123   fldctlb f7,r4
             **** ERROR   91
             **** ERROR   91
01B0 FFFF  FFFF     124   fldctlb f7,rr4
             **** ERROR   91
             **** ERROR   91
01B4 FFFF  FFFF     125   fldctlb f7,rh4
             **** ERROR   91
             **** ERROR   91
01B8 FFFF  FFFF     126   fldctlb f7,rq4
             **** ERROR   91
             **** ERROR   91
01BC FFFF  FFFF     127   fldctlb f7,@r4
             **** ERROR   91
             **** ERROR   91
01C0 FFFF  FFFF     128   fldctlb f7,@rr4
             **** ERROR   91
             **** ERROR   91
01C4 FFFF  FFFF     129   fldctlb f7,#%4120
             **** ERROR   91
             **** ERROR   91
01C8 FFFF  FFFF     130   fldctlb f7,#%41200000
             **** ERROR   91
             **** ERROR   91
01CC FFFF  FFFF     131   fldctlb f7,#2
             **** ERROR   91
             **** ERROR   91
01D0 FFFF  FFFF     132   fldctlb f7,other
             **** ERROR   91
             **** ERROR   91
01D4 FFFF  FFFF     133   fldctlb f7,other(r4)
             **** ERROR   91
             **** ERROR   91
01D8 FFFF  FFFF     134   fldctlb f7,r4(#2)
             **** ERROR   91
             **** ERROR   91
01DC FFFF  FFFF     135   fldctlb f7,r4(r5)
             **** ERROR   91
             **** ERROR   91
01E0 FFFF  FFFF     136   fldctlb f7,|other|
             **** ERROR   91
             **** ERROR   91
01E4 FFFF  FFFF     137   fldctlb f7,scon
             **** ERROR   91
             **** ERROR   91
01E8 FFFF  FFFF     138   fldctlb f7,pc1
             **** ERROR   91
             **** ERROR   91
01EC FFFF  FFFF     139   fldctlb f7,pc2
             **** ERROR   91
             **** ERROR   91
01F0 FFFF  FFFF     140   fldctlb f7,traps
             **** ERROR   91
             **** ERROR   91
01F4 FFFF  FFFF     141   fldctlb f7,fflags
             **** ERROR   91
             **** ERROR   91
01F8 FFFF  FFFF     142   fldctlb f7,user
             **** ERROR   91
             **** ERROR   91
01FC FFFF  FFFF     143   fldctlb f7,fop1
             **** ERROR   91
             **** ERROR   91
0200 FFFF  FFFF     144   fldctlb f7,fop2
             **** ERROR   91
             **** ERROR   91
0204 FFFF  FFFF     145   fldctlb f7,ouflg
             **** ERROR   91
             **** ERROR   91
0208 FFFF  FFFF     146   fldctlb f7,invflg
             **** ERROR   91
             **** ERROR   91
020C FFFF  FFFF     147   fldctlb f7,intflg
             **** ERROR   91
             **** ERROR   91
0210 FFFF  FFFF     148   fldctlb f7,sysflg
             **** ERROR   91
             **** ERROR   91
0214 FFFF  FFFF     149   fldctlb f7,cmpflg
             **** ERROR   91
             **** ERROR   91
0218 FFFF  FFFF     150   fldctlb f7,inv
             **** ERROR   91
             **** ERROR   91
021C FFFF  FFFF     151   fldctlb f7,fov
             **** ERROR   91
             **** ERROR   91
0220 FFFF  FFFF     152   fldctlb f7,un
             **** ERROR   91
             **** ERROR   91
0224 FFFF  FFFF     153   fldctlb f7,dz
             **** ERROR   91
             **** ERROR   91
0228 FFFF  FFFF     154   fldctlb f7,inx
             **** ERROR   91
             **** ERROR   91
022C FFFF  FFFF     155   fldctlb f7,de
             **** ERROR   91
             **** ERROR   91
0230 FFFF  FFFF     156   fldctlb f7,nan
             **** ERROR   91
             **** ERROR   91
0234 FFFF  FFFF     157   fldctlb f7,ix
             **** ERROR   91
             **** ERROR   91
0238 FFFF  FFFF     158   fldctlb f7,inv fov
             **** ERROR   91
             **** ERROR   91
023C FFFF  FFFF     159   fldctlb f7,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0240 FFFF  FFFF     160   fldctlb f7,rn
             **** ERROR   91
             **** ERROR   91
0244 FFFF  FFFF     161   fldctlb f7,rz
             **** ERROR   91
             **** ERROR   91
0248 FFFF  FFFF     162   fldctlb f7,rp
             **** ERROR   91
             **** ERROR   91
024C FFFF  FFFF     163   fldctlb f7,rm
             **** ERROR   91
             **** ERROR   91
0250 FFFF  FFFF     164   fldctlb f7,aff
             **** ERROR   91
             **** ERROR   91
0254 FFFF  FFFF     165   fldctlb f7,proj
             **** ERROR   91
             **** ERROR   91
0258 FFFF  FFFF     166   fldctlb f7,rn aff
             **** ERROR   91
             **** ERROR   91
025C FFFF  FFFF     167   fldctlb f7,dbl
             **** ERROR   91
             **** ERROR   91
0260 FFFF  FFFF     168   fldctlb f7,sgl
             **** ERROR   91
             **** ERROR   91
0264 FFFF  FFFF     169   fldctlb f7,flags
             **** ERROR   91
             **** ERROR   91
0268 FFFF  FFFF     170   fldctlb ff0,f0
             **** ERROR   91
             **** ERROR   91
026C FFFF  FFFF     171   fldctlb ff0,f7
             **** ERROR   91
             **** ERROR   91
0270 FFFF  FFFF     172   fldctlb ff0,ff0
             **** ERROR   91
             **** ERROR   91
0274 FFFF  FFFF     173   fldctlb ff0,ff6
             **** ERROR   91
             **** ERROR   91
0278 FFFF  FFFF     174   fldctlb ff0,r4
             **** ERROR   91
             **** ERROR   91
027C FFFF  FFFF     175   fldctlb ff0,rr4
             **** ERROR   91
             **** ERROR   91
0280 FFFF  FFFF     176   fldctlb ff0,rh4
             **** ERROR   91
             **** ERROR   91
0284 FFFF  FFFF     177   fldctlb ff0,rq4
             **** ERROR   91
             **** ERROR   91
0288 FFFF  FFFF     178   fldctlb ff0,@r4
             **** ERROR   91
             **** ERROR   91
028C FFFF  FFFF     179   fldctlb ff0,@rr4
             **** ERROR   91
             **** ERROR   91
0290 FFFF  FFFF     180   fldctlb ff0,#%4120
             **** ERROR   91
             **** ERROR   91
0294 FFFF  FFFF     181   fldctlb ff0,#%41200000
             **** ERROR   91
             **** ERROR   91
0298 FFFF  FFFF     182   fldctlb ff0,#2
             **** ERROR   91
             **** ERROR   91
029C FFFF  FFFF     183   fldctlb ff0,other
             **** ERROR   91
             **** ERROR   91
02A0 FFFF  FFFF     184   fldctlb ff0,other(r4)
             **** ERROR   91
             **** ERROR   91
02A4 FFFF  FFFF     185   fldctlb ff0,r4(#2)
             **** ERROR   91
             **** ERROR   91
02A8 FFFF  FFFF     186   fldctlb ff0,r4(r5)
             **** ERROR   91
             **** ERROR   91
02AC FFFF  FFFF     187   fldctlb ff0,|other|
             **** ERROR   91
             **** ERROR   91
02B0 FFFF  FFFF     188   fldctlb ff0,scon
             **** ERROR   91
             **** ERROR   91
02B4 FFFF  FFFF     189   fldctlb ff0,pc1
             **** ERROR   91
             **** ERROR   91
02B8 FFFF  FFFF     190   fldctlb ff0,pc2
             **** ERROR   91
             **** ERROR   91
02BC FFFF  FFFF     191   fldctlb ff0,traps
             **** ERROR   91
             **** ERROR   91
02C0 FFFF  FFFF     192   fldctlb ff0,fflags
             **** ERROR   91
             **** ERROR   91
02C4 FFFF  FFFF     193   fldctlb ff0,user
             **** ERROR   91
             **** ERROR   91
02C8 FFFF  FFFF     194   fldctlb ff0,fop1
             **** ERROR   91
             **** ERROR   91
02CC FFFF  FFFF     195   fldctlb ff0,fop2
             **** ERROR   91
             **** ERROR   91
02D0 FFFF  FFFF     196   fldctlb ff0,ouflg
             **** ERROR   91
             **** ERROR   91
02D4 FFFF  FFFF     197   fldctlb ff0,invflg
             **** ERROR   91
             **** ERROR   91
02D8 FFFF  FFFF     198   fldctlb ff0,intflg
             **** ERROR   91
             **** ERROR   91
02DC FFFF  FFFF     199   fldctlb ff0,sysflg
             **** ERROR   91
             **** ERROR   91
02E0 FFFF  FFFF     200   fldctlb ff0,cmpflg
             **** ERROR   91
             **** ERROR   91
02E4 FFFF  FFFF     201   fldctlb ff0,inv
             **** ERROR   91
             **** ERROR   91
02E8 FFFF  FFFF     202   fldctlb ff0,fov
             **** ERROR   91
             **** ERROR   91
02EC FFFF  FFFF     203   fldctlb ff0,un
             **** ERROR   91
             **** ERROR   91
02F0 FFFF  FFFF     204   fldctlb ff0,dz
             **** ERROR   91
             **** ERROR   91
02F4 FFFF  FFFF     205   fldctlb ff0,inx
             **** ERROR   91
             **** ERROR   91
02F8 FFFF  FFFF     206   fldctlb ff0,de
             **** ERROR   91
             **** ERROR   91
02FC FFFF  FFFF     207   fldctlb ff0,nan
             **** ERROR   91
             **** ERROR   91
0300 FFFF  FFFF     208   fldctlb ff0,ix
             **** ERROR   91
             **** ERROR   91
0304 FFFF  FFFF     209   fldctlb ff0,inv fov
             **** ERROR   91
             **** ERROR   91
0308 FFFF  FFFF     210   fldctlb ff0,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
030C FFFF  FFFF     211   fldctlb ff0,rn
             **** ERROR   91
             **** ERROR   91
0310 FFFF  FFFF     212   fldctlb ff0,rz
             **** ERROR   91
             **** ERROR   91
0314 FFFF  FFFF     213   fldctlb ff0,rp
             **** ERROR   91
             **** ERROR   91
0318 FFFF  FFFF     214   fldctlb ff0,rm
             **** ERROR   91
             **** ERROR   91
031C FFFF  FFFF     215   fldctlb ff0,aff
             **** ERROR   91
             **** ERROR   91
0320 FFFF  FFFF     216   fldctlb ff0,proj
             **** ERROR   91
             **** ERROR   91
0324 FFFF  FFFF     217   fldctlb ff0,rn aff
             **** ERROR   91
             **** ERROR   91
0328 FFFF  FFFF     218   fldctlb ff0,dbl
             **** ERROR   91
             **** ERROR   91
032C FFFF  FFFF     219   fldctlb ff0,sgl
             **** ERROR   91
             **** ERROR   91
0330 FFFF  FFFF     220   fldctlb ff0,flags
             **** ERROR   91
             **** ERROR   91
0334 FFFF  FFFF     221   fldctlb ff6,f0
             **** ERROR   91
             **** ERROR   91
0338 FFFF  FFFF     222   fldctlb ff6,f7
             **** ERROR   91
             **** ERROR   91
033C FFFF  FFFF     223   fldctlb ff6,ff0
             **** ERROR   91
             **** ERROR   91
0340 FFFF  FFFF     224   fldctlb ff6,ff6
             **** ERROR   91
             **** ERROR   91
0344 FFFF  FFFF     225   fldctlb ff6,r4
             **** ERROR   91
             **** ERROR   91
0348 FFFF  FFFF     226   fldctlb ff6,rr4
             **** ERROR   91
             **** ERROR   91
034C FFFF  FFFF     227   fldctlb ff6,rh4
             **** ERROR   91
             **** ERROR   91
0350 FFFF  FFFF     228   fldctlb ff6,rq4
             **** ERROR   91
             **** ERROR   91
0354 FFFF  FFFF     229   fldctlb ff6,@r4
             **** ERROR   91
             **** ERROR   91
0358 FFFF  FFFF     230   fldctlb ff6,@rr4
             **** ERROR   91
             **** ERROR   91
035C FFFF  FFFF     231   fldctlb ff6,#%4120
             **** ERROR   91
             **** ERROR   91
0360 FFFF  FFFF     232   fldctlb ff6,#%41200000
             **** ERROR   91
             **** ERROR   91
0364 FFFF  FFFF     233   fldctlb ff6,#2
             **** ERROR   91
             **** ERROR   91
0368 FFFF  FFFF     234   fldctlb ff6,other
             **** ERROR   91
             **** ERROR   91
036C FFFF  FFFF     235   fldctlb ff6,other(r4)
             **** ERROR   91
             **** ERROR   91
0370 FFFF  FFFF     236   fldctlb ff6,r4(#2)
             **** ERROR   91
             **** ERROR   91
0374 FFFF  FFFF     237   fldctlb ff6,r4(r5)
             **** ERROR   91
             **** ERROR   91
0378 FFFF  FFFF     238   fldctlb ff6,|other|
             **** ERROR   91
             **** ERROR   91
037C FFFF  FFFF     239   fldctlb ff6,scon
             **** ERROR   91
             **** ERROR   91
0380 FFFF  FFFF     240   fldctlb ff6,pc1
             **** ERROR   91
             **** ERROR   91
0384 FFFF  FFFF     241   fldctlb ff6,pc2
             **** ERROR   91
             **** ERROR   91
0388 FFFF  FFFF     242   fldctlb ff6,traps
             **** ERROR   91
             **** ERROR   91
038C FFFF  FFFF     243   fldctlb ff6,fflags
             **** ERROR   91
             **** ERROR   91
0390 FFFF  FFFF     244   fldctlb ff6,user
             **** ERROR   91
             **** ERROR   91
0394 FFFF  FFFF     245   fldctlb ff6,fop1
             **** ERROR   91
             **** ERROR   91
0398 FFFF  FFFF     246   fldctlb ff6,fop2
             **** ERROR   91
             **** ERROR   91
039C FFFF  FFFF     247   fldctlb ff6,ouflg
             **** ERROR   91
             **** ERROR   91
03A0 FFFF  FFFF     248   fldctlb ff6,invflg
             **** ERROR   91
             **** ERROR   91
03A4 FFFF  FFFF     249   fldctlb ff6,intflg
             **** ERROR   91
             **** ERROR   91
03A8 FFFF  FFFF     250   fldctlb ff6,sysflg
             **** ERROR   91
             **** ERROR   91
03AC FFFF  FFFF     251   fldctlb ff6,cmpflg
             **** ERROR   91
             **** ERROR   91
03B0 FFFF  FFFF     252   fldctlb ff6,inv
             **** ERROR   91
             **** ERROR   91
03B4 FFFF  FFFF     253   fldctlb ff6,fov
             **** ERROR   91
             **** ERROR   91
03B8 FFFF  FFFF     254   fldctlb ff6,un
             **** ERROR   91
             **** ERROR   91
03BC FFFF  FFFF     255   fldctlb ff6,dz
             **** ERROR   91
             **** ERROR   91
03C0 FFFF  FFFF     256   fldctlb ff6,inx
             **** ERROR   91
             **** ERROR   91
03C4 FFFF  FFFF     257   fldctlb ff6,de
             **** ERROR   91
             **** ERROR   91
03C8 FFFF  FFFF     258   fldctlb ff6,nan
             **** ERROR   91
             **** ERROR   91
03CC FFFF  FFFF     259   fldctlb ff6,ix
             **** ERROR   91
             **** ERROR   91
03D0 FFFF  FFFF     260   fldctlb ff6,inv fov
             **** ERROR   91
             **** ERROR   91
03D4 FFFF  FFFF     261   fldctlb ff6,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
03D8 FFFF  FFFF     262   fldctlb ff6,rn
             **** ERROR   91
             **** ERROR   91
03DC FFFF  FFFF     263   fldctlb ff6,rz
             **** ERROR   91
             **** ERROR   91
03E0 FFFF  FFFF     264   fldctlb ff6,rp
             **** ERROR   91
             **** ERROR   91
03E4 FFFF  FFFF     265   fldctlb ff6,rm
             **** ERROR   91
             **** ERROR   91
03E8 FFFF  FFFF     266   fldctlb ff6,aff
             **** ERROR   91
             **** ERROR   91
03EC FFFF  FFFF     267   fldctlb ff6,proj
             **** ERROR   91
             **** ERROR   91
03F0 FFFF  FFFF     268   fldctlb ff6,rn aff
             **** ERROR   91
             **** ERROR   91
03F4 FFFF  FFFF     269   fldctlb ff6,dbl
             **** ERROR   91
             **** ERROR   91
03F8 FFFF  FFFF     270   fldctlb ff6,sgl
             **** ERROR   91
             **** ERROR   91
03FC FFFF  FFFF     271   fldctlb ff6,flags
             **** ERROR   91
             **** ERROR   91
0400 FFFF  FFFF     272   fldctlb r4,f0
             **** ERROR   91
             **** ERROR   91
0404 FFFF  FFFF     273   fldctlb r4,f7
             **** ERROR   91
             **** ERROR   91
0408 FFFF  FFFF     274   fldctlb r4,ff0
             **** ERROR   91
             **** ERROR   91
040C FFFF  FFFF     275   fldctlb r4,ff6
             **** ERROR   91
             **** ERROR   91
0410 FFFF  FFFF     276   fldctlb r4,r4
             **** ERROR   91
             **** ERROR   91
0414 FFFF  FFFF     277   fldctlb r4,rr4
             **** ERROR   91
             **** ERROR   91
0418 FFFF  FFFF     278   fldctlb r4,rh4
             **** ERROR   91
             **** ERROR   91
041C FFFF  FFFF     279   fldctlb r4,rq4
             **** ERROR   91
             **** ERROR   91
0420 FFFF  FFFF     280   fldctlb r4,@r4
             **** ERROR   91
             **** ERROR   91
0424 FFFF  FFFF     281   fldctlb r4,@rr4
             **** ERROR   91
             **** ERROR   91
0428 FFFF  FFFF     282   fldctlb r4,#%4120
             **** ERROR   91
             **** ERROR   91
042C FFFF  FFFF     283   fldctlb r4,#%41200000
             **** ERROR   91
             **** ERROR   91
0430 FFFF  FFFF     284   fldctlb r4,#2
             **** ERROR   91
             **** ERROR   91
0434 FFFF  FFFF     285   fldctlb r4,other
             **** ERROR   91
             **** ERROR   91
0438 FFFF  FFFF     286   fldctlb r4,other(r4)
             **** ERROR   91
             **** ERROR   91
043C FFFF  FFFF     287   fldctlb r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
0440 FFFF  FFFF     288   fldctlb r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0444 FFFF  FFFF     289   fldctlb r4,|other|
             **** ERROR   91
             **** ERROR   91
0448 FFFF  FFFF     290   fldctlb r4,scon
             **** ERROR   91
             **** ERROR   91
044C FFFF  FFFF     291   fldctlb r4,pc1
             **** ERROR   91
             **** ERROR   91
0450 FFFF  FFFF     292   fldctlb r4,pc2
             **** ERROR   91
             **** ERROR   91
0454 FFFF  FFFF     293   fldctlb r4,traps
             **** ERROR   91
             **** ERROR   91
0458 FFFF  FFFF     294   fldctlb r4,fflags
             **** ERROR   91
             **** ERROR   91
045C FFFF  FFFF     295   fldctlb r4,user
             **** ERROR   91
             **** ERROR   91
0460 FFFF  FFFF     296   fldctlb r4,fop1
             **** ERROR   91
             **** ERROR   91
0464 FFFF  FFFF     297   fldctlb r4,fop2
             **** ERROR   91
             **** ERROR   91
0468 FFFF  FFFF     298   fldctlb r4,ouflg
             **** ERROR   91
             **** ERROR   91
046C FFFF  FFFF     299   fldctlb r4,invflg
             **** ERROR   91
             **** ERROR   91
0470 FFFF  FFFF     300   fldctlb r4,intflg
             **** ERROR   91
             **** ERROR   91
0474 FFFF  FFFF     301   fldctlb r4,sysflg
             **** ERROR   91
             **** ERROR   91
0478 FFFF  FFFF     302   fldctlb r4,cmpflg
             **** ERROR   91
             **** ERROR   91
047C FFFF  FFFF     303   fldctlb r4,inv
             **** ERROR   91
             **** ERROR   91
0480 FFFF  FFFF     304   fldctlb r4,fov
             **** ERROR   91
             **** ERROR   91
0484 FFFF  FFFF     305   fldctlb r4,un
             **** ERROR   91
             **** ERROR   91
0488 FFFF  FFFF     306   fldctlb r4,dz
             **** ERROR   91
             **** ERROR   91
048C FFFF  FFFF     307   fldctlb r4,inx
             **** ERROR   91
             **** ERROR   91
0490 FFFF  FFFF     308   fldctlb r4,de
             **** ERROR   91
             **** ERROR   91
0494 FFFF  FFFF     309   fldctlb r4,nan
             **** ERROR   91
             **** ERROR   91
0498 FFFF  FFFF     310   fldctlb r4,ix
             **** ERROR   91
             **** ERROR   91
049C FFFF  FFFF     311   fldctlb r4,inv fov
             **** ERROR   91
             **** ERROR   91
04A0 FFFF  FFFF     312   fldctlb r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
04A4 FFFF  FFFF     313   fldctlb r4,rn
             **** ERROR   91
             **** ERROR   91
04A8 FFFF  FFFF     314   fldctlb r4,rz
             **** ERROR   91
             **** ERROR   91
04AC FFFF  FFFF     315   fldctlb r4,rp
             **** ERROR   91
             **** ERROR   91
04B0 FFFF  FFFF     316   fldctlb r4,rm
             **** ERROR   91
             **** ERROR   91
04B4 FFFF  FFFF     317   fldctlb r4,aff
             **** ERROR   91
             **** ERROR   91
04B8 FFFF  FFFF     318   fldctlb r4,proj
             **** ERROR   91
             **** ERROR   91
04BC FFFF  FFFF     319   fldctlb r4,rn aff
             **** ERROR   91
             **** ERROR   91
04C0 FFFF  FFFF     320   fldctlb r4,dbl
             **** ERROR   91
             **** ERROR   91
04C4 FFFF  FFFF     321   fldctlb r4,sgl
             **** ERROR   91
             **** ERROR   91
04C8 FFFF  FFFF     322   fldctlb r4,flags
             **** ERROR   91
             **** ERROR   91
04CC FFFF  FFFF     323   fldctlb @r4,f0
             **** ERROR   91
             **** ERROR   91
04D0 FFFF  FFFF     324   fldctlb @r4,f7
             **** ERROR   91
             **** ERROR   91
04D4 FFFF  FFFF     325   fldctlb @r4,ff0
             **** ERROR   91
             **** ERROR   91
04D8 FFFF  FFFF     326   fldctlb @r4,ff6
             **** ERROR   91
             **** ERROR   91
04DC FFFF  FFFF     327   fldctlb @r4,r4
             **** ERROR   91
             **** ERROR   91
04E0 FFFF  FFFF     328   fldctlb @r4,rr4
             **** ERROR   91
             **** ERROR   91
04E4 FFFF  FFFF     329   fldctlb @r4,rh4
             **** ERROR   91
             **** ERROR   91
04E8 FFFF  FFFF     330   fldctlb @r4,rq4
             **** ERROR   91
             **** ERROR   91
04EC FFFF  FFFF     331   fldctlb @r4,@r4
             **** ERROR   91
             **** ERROR   91
04F0 FFFF  FFFF     332   fldctlb @r4,@rr4
             **** ERROR   91
             **** ERROR   91
04F4 FFFF  FFFF     333   fldctlb @r4,#%4120
             **** ERROR   91
             **** ERROR   91
04F8 FFFF  FFFF     334   fldctlb @r4,#%41200000
             **** ERROR   91
             **** ERROR   91
04FC FFFF  FFFF     335   fldctlb @r4,#2
             **** ERROR   91
             **** ERROR   91
0500 FFFF  FFFF     336   fldctlb @r4,other
             **** ERROR   91
             **** ERROR   91
0504 FFFF  FFFF     337   fldctlb @r4,other(r4)
             **** ERROR   91
             **** ERROR   91
0508 FFFF  FFFF     338   fldctlb @r4,r4(#2)
             **** ERROR   91
             **** ERROR   91
050C FFFF  FFFF     339   fldctlb @r4,r4(r5)
             **** ERROR   91
             **** ERROR   91
0510 FFFF  FFFF     340   fldctlb @r4,|other|
             **** ERROR   91
             **** ERROR   91
0514 FFFF  FFFF     341   fldctlb @r4,scon
             **** ERROR   91
             **** ERROR   91
0518 FFFF  FFFF     342   fldctlb @r4,pc1
             **** ERROR   91
             **** ERROR   91
051C FFFF  FFFF     343   fldctlb @r4,pc2
             **** ERROR   91
             **** ERROR   91
0520 FFFF  FFFF     344   fldctlb @r4,traps
             **** ERROR   91
             **** ERROR   91
0524 FFFF  FFFF     345   fldctlb @r4,fflags
             **** ERROR   91
             **** ERROR   91
0528 FFFF  FFFF     346   fldctlb @r4,user
             **** ERROR   91
             **** ERROR   91
052C FFFF  FFFF     347   fldctlb @r4,fop1
             **** ERROR   91
             **** ERROR   91
0530 FFFF  FFFF     348   fldctlb @r4,fop2
             **** ERROR   91
             **** ERROR   91
0534 FFFF  FFFF     349   fldctlb @r4,ouflg
             **** ERROR   91
             **** ERROR   91
0538 FFFF  FFFF     350   fldctlb @r4,invflg
             **** ERROR   91
             **** ERROR   91
053C FFFF  FFFF     351   fldctlb @r4,intflg
             **** ERROR   91
             **** ERROR   91
0540 FFFF  FFFF     352   fldctlb @r4,sysflg
             **** ERROR   91
             **** ERROR   91
0544 FFFF  FFFF     353   fldctlb @r4,cmpflg
             **** ERROR   91
             **** ERROR   91
0548 FFFF  FFFF     354   fldctlb @r4,inv
             **** ERROR   91
             **** ERROR   91
054C FFFF  FFFF     355   fldctlb @r4,fov
             **** ERROR   91
             **** ERROR   91
0550 FFFF  FFFF     356   fldctlb @r4,un
             **** ERROR   91
             **** ERROR   91
0554 FFFF  FFFF     357   fldctlb @r4,dz
             **** ERROR   91
             **** ERROR   91
0558 FFFF  FFFF     358   fldctlb @r4,inx
             **** ERROR   91
             **** ERROR   91
055C FFFF  FFFF     359   fldctlb @r4,de
             **** ERROR   91
             **** ERROR   91
0560 FFFF  FFFF     360   fldctlb @r4,nan
             **** ERROR   91
             **** ERROR   91
0564 FFFF  FFFF     361   fldctlb @r4,ix
             **** ERROR   91
             **** ERROR   91
0568 FFFF  FFFF     362   fldctlb @r4,inv fov
             **** ERROR   91
             **** ERROR   91
056C FFFF  FFFF     363   fldctlb @r4,un dz inx de nan ix
             **** ERROR   91
             **** ERROR   91
0570 FFFF  FFFF     364   fldctlb @r4,rn
             **** ERROR   91
             **** ERROR   91
0574 FFFF  FFFF     365   fldctlb @r4,rz
             **** ERROR   91
             **** ERROR   91
0578 FFFF  FFFF     366   fldctlb @r4,rp
             **** ERROR   91
             **** ERROR   91
057C FFFF  FFFF     367   fldctlb @r4,rm
             **** ERROR   91
             **** ERROR   91
0580 FFFF  FFFF     368   fldctlb @r4,aff
             **** ERROR   91
             **** ERROR   91
0584 FFFF  FFFF     369   fldctlb @r4,proj
             **** ERROR   91
             **** ERROR   91
0588 FFFF  FFFF     370   fldctlb @r4,rn aff
             **** ERROR   91
             **** ERROR   91
058C FFFF  FFFF     371   fldctlb @r4,dbl
             **** ERROR   91
             **** ERROR   91
0590 FFFF  FFFF     372   fldctlb @r4,sgl
             **** ERROR   91
             **** ERROR   91
0594 FFFF  FFFF     373   fldctlb @r4,flags
             **** ERROR   91
             **** ERROR   91
0598 FFFF  FFFF     374   fldctlb scon,f0
             **** ERROR   91
             **** ERROR   91
059C FFFF  FFFF     375   fldctlb scon,r4
             **** ERROR   91
             **** ERROR   91
05A0 FFFF  FFFF     376   fldctlb scon,@r4
             **** ERROR   91
             **** ERROR   91
05A4 FFFF  FFFF     377   fldctlb pc1,f0
             **** ERROR   91
             **** ERROR   91
05A8 FFFF  FFFF     378   fldctlb pc1,r4
             **** ERROR   91
             **** ERROR   91
05AC FFFF  FFFF     379   fldctlb pc1,@r4
             **** ERROR   91
             **** ERROR   91
05B0 FFFF  FFFF     380   fldctlb pc2,f0
             **** ERROR   91
             **** ERROR   91
05B4 FFFF  FFFF     381   fldctlb pc2,r4
             **** ERROR   91
             **** ERROR   91
05B8 FFFF  FFFF     382   fldctlb pc2,@r4
             **** ERROR   91
             **** ERROR   91
05BC FFFF  FFFF     383   fldctlb traps,f0
             **** ERROR   91
             **** ERROR   91
05C0 FFFF  FFFF     384   fldctlb traps,r4
             **** ERROR   91
             **** ERROR   91
05C4 FFFF  FFFF     385   fldctlb traps,@r4
             **** ERROR   91
             **** ERROR   91
05C8 FFFF  FFFF     386   fldctlb fflags,f0
             **** ERROR   91
             **** ERROR   91
05CC FFFF  FFFF     387   fldctlb fflags,r4
             **** ERROR   91
             **** ERROR   91
05D0 FFFF  FFFF     388   fldctlb fflags,@r4
             **** ERROR   91
             **** ERROR   91
05D4 FFFF  FFFF     389   fldctlb user,f0
             **** ERROR   91
             **** ERROR   91
05D8 FFFF  FFFF     390   fldctlb user,r4
             **** ERROR   91
             **** ERROR   91
05DC FFFF  FFFF     391   fldctlb user,@r4
             **** ERROR   91
             **** ERROR   91
05E0 FFFF  FFFF     392   fldctlb fop1,f0
             **** ERROR   91
             **** ERROR   91
05E4 FFFF  FFFF     393   fldctlb fop1,r4
             **** ERROR   91
             **** ERROR   91
05E8 FFFF  FFFF     394   fldctlb fop1,@r4
             **** ERROR   91
             **** ERROR   91
05EC FFFF  FFFF     395   fldctlb fop2,f0
             **** ERROR   91
             **** ERROR   91
05F0 FFFF  FFFF     396   fldctlb fop2,r4
             **** ERROR   91
             **** ERROR   91
05F4 FFFF  FFFF     397   fldctlb fop2,@r4
             **** ERROR   91
             **** ERROR   91
05F8 8E00  C010     398   fldctlb ouflg,f0
             **** ERROR   91
05FC 8E00  C010     399   fldctlb ouflg,r4
             **** ERROR   91
0600 8E00  C010     400   fldctlb ouflg,@r4
             **** ERROR   91
0604 8E10  C010     401   fldctlb invflg,f0
             **** ERROR   91
0608 8E10  C010     402   fldctlb invflg,r4
             **** ERROR   91
060C 8E10  C010     403   fldctlb invflg,@r4
             **** ERROR   91
0610 8E20  C010     404   fldctlb intflg,f0
             **** ERROR   91
0614 8E20  C010     405   fldctlb intflg,r4
             **** ERROR   91
0618 8E20  C010     406   fldctlb intflg,@r4
             **** ERROR   91
061C 8E30  C010     407   fldctlb sysflg,f0
             **** ERROR   91
0620 8E30  C010     408   fldctlb sysflg,r4
             **** ERROR   91
0624 8E30  C010     409   fldctlb sysflg,@r4
             **** ERROR   91
0628 8E40  C010     410   fldctlb cmpflg,f0
             **** ERROR   91
062C 8E40  C010     411   fldctlb cmpflg,r4
             **** ERROR   91
0630 8E40  C010     412   fldctlb cmpflg,@r4
             **** ERROR   91
0634 FFFF  FFFF     413   fldctlb inv,f0
             **** ERROR   91
             **** ERROR   91
0638 FFFF  FFFF     414   fldctlb inv,r4
             **** ERROR   91
             **** ERROR   91
063C FFFF  FFFF     415   fldctlb inv,@r4
             **** ERROR   91
             **** ERROR   91
0640 FFFF  FFFF     416   fldctlb fov,f0
             **** ERROR   91
             **** ERROR   91
0644 FFFF  FFFF     417   fldctlb fov,r4
             **** ERROR   91
             **** ERROR   91
0648 FFFF  FFFF     418   fldctlb fov,@r4
             **** ERROR   91
             **** ERROR   91
064C FFFF  FFFF     419   fldctlb un,f0
             **** ERROR   91
             **** ERROR   91
0650 FFFF  FFFF     420   fldctlb un,r4
             **** ERROR   91
             **** ERROR   91
0654 FFFF  FFFF     421   fldctlb un,@r4
             **** ERROR   91
             **** ERROR   91
0658 FFFF  FFFF     422   fldctlb dz,f0
             **** ERROR   91
             **** ERROR   91
065C FFFF  FFFF     423   fldctlb dz,r4
             **** ERROR   91
             **** ERROR   91
0660 FFFF  FFFF     424   fldctlb dz,@r4
             **** ERROR   91
             **** ERROR   91
0664 FFFF  FFFF     425   fldctlb inx,f0
             **** ERROR   91
             **** ERROR   91
0668 FFFF  FFFF     426   fldctlb inx,r4
             **** ERROR   91
             **** ERROR   91
066C FFFF  FFFF     427   fldctlb inx,@r4
             **** ERROR   91
             **** ERROR   91
0670 FFFF  FFFF     428   fldctlb de,f0
             **** ERROR   91
             **** ERROR   91
0674 FFFF  FFFF     429   fldctlb de,r4
             **** ERROR   91
             **** ERROR   91
0678 FFFF  FFFF     430   fldctlb de,@r4
             **** ERROR   91
             **** ERROR   91
067C FFFF  FFFF     431   fldctlb nan,f0
             **** ERROR   91
             **** ERROR   91
0680 FFFF  FFFF     432   fldctlb nan,r4
             **** ERROR   91
             **** ERROR   91
0684 FFFF  FFFF     433   fldctlb nan,@r4
             **** ERROR   91
             **** ERROR   91
0688 FFFF  FFFF     434   fldctlb ix,f0
             **** ERROR   91
             **** ERROR   91
068C FFFF  FFFF     435   fldctlb ix,r4
             **** ERROR   91
             **** ERROR   91
0690 FFFF  FFFF     436   fldctlb ix,@r4
             **** ERROR   91
             **** ERROR   91
0694 FFFF  FFFF     437   fldctlb inv fov,f0
             **** ERROR   91
             **** ERROR   91
0698 FFFF  FFFF     438   fldctlb inv fov,r4
             **** ERROR   91
             **** ERROR   91
069C FFFF  FFFF     439   fldctlb inv fov,@r4
             **** ERROR   91
             **** ERROR   91
06A0 FFFF  FFFF     440   fldctlb un dz inx de nan ix,f0
             **** ERROR   91
             **** ERROR   91
06A4 FFFF  FFFF     441   fldctlb un dz inx de nan ix,r4
             **** ERROR   91
             **** ERROR   91
06A8 FFFF  FFFF     442   fldctlb un dz inx de nan ix,@r4
             **** ERROR   91
             **** ERROR   91
06AC FFFF  FFFF     443   fldctlb rn,f0
             **** ERROR   91
             **** ERROR   91
06B0 FFFF  FFFF     444   fldctlb rn,r4
             **** ERROR   91
             **** ERROR   91
06B4 FFFF  FFFF     445   fldctlb rn,@r4
             **** ERROR   91
             **** ERROR   91
06B8 FFFF  FFFF     446   fldctlb rz,f0
             **** ERROR   91
             **** ERROR   91
06BC FFFF  FFFF     447   fldctlb rz,r4
             **** ERROR   91
             **** ERROR   91
06C0 FFFF  FFFF     448   fldctlb rz,@r4
             **** ERROR   91
             **** ERROR   91
06C4 FFFF  FFFF     449   fldctlb rp,f0
             **** ERROR   91
             **** ERROR   91
06C8 FFFF  FFFF     450   fldctlb rp,r4
             **** ERROR   91
             **** ERROR   91
06CC FFFF  FFFF     451   fldctlb rp,@r4
             **** ERROR   91
             **** ERROR   91
06D0 FFFF  FFFF     452   fldctlb rm,f0
             **** ERROR   91
             **** ERROR   91
06D4 FFFF  FFFF     453   fldctlb rm,r4
             **** ERROR   91
             **** ERROR   91
06D8 FFFF  FFFF     454   fldctlb rm,@r4
             **** ERROR   91
             **** ERROR   91
06DC FFFF  FFFF     455   fldctlb aff,f0
             **** ERROR   91
             **** ERROR   91
06E0 FFFF  FFFF     456   fldctlb aff,r4
             **** ERROR   91
             **** ERROR   91
06E4 FFFF  FFFF     457   fldctlb aff,@r4
             **** ERROR   91
             **** ERROR   91
06E8 FFFF  FFFF     458   fldctlb proj,f0
             **** ERROR   91
             **** ERROR   91
06EC FFFF  FFFF     459   fldctlb proj,r4
             **** ERROR   91
             **** ERROR   91
06F0 FFFF  FFFF     460   fldctlb proj,@r4
             **** ERROR   91
             **** ERROR   91
06F4 FFFF  FFFF     461   fldctlb rn aff,f0
             **** ERROR   91
             **** ERROR   91
06F8 FFFF  FFFF     462   fldctlb rn aff,r4
             **** ERROR   91
             **** ERROR   91
06FC FFFF  FFFF     463   fldctlb rn aff,@r4
             **** ERROR   91
             **** ERROR   91
0700 FFFF  FFFF     464   fldctlb dbl,f0
             **** ERROR   91
             **** ERROR   91
0704 FFFF  FFFF     465   fldctlb dbl,r4
             **** ERROR   91
             **** ERROR   91
0708 FFFF  FFFF     466   fldctlb dbl,@r4
             **** ERROR   91
             **** ERROR   91
070C FFFF  FFFF     467   fldctlb sgl,f0
             **** ERROR   91
             **** ERROR   91
0710 FFFF  FFFF     468   fldctlb sgl,r4
             **** ERROR   91
             **** ERROR   91
0714 FFFF  FFFF     469   fldctlb sgl,@r4
             **** ERROR   91
             **** ERROR   91
0718 FFFF  FFFF     470   fldctlb flags,f0
             **** ERROR   91
             **** ERROR   91
071C FFFF  FFFF     471   fldctlb flags,r4
             **** ERROR   91
             **** ERROR   91
0720 FFFF  FFFF     472   fldctlb flags,@r4
             **** ERROR   91
             **** ERROR   91
0724 FFFF  FFFF     473   fldctlb other,f0
             **** ERROR   91
             **** ERROR   91
0728 FFFF  FFFF     474   fldctlb other,r4
             **** ERROR   91
             **** ERROR   91
072C FFFF  FFFF     475   fldctlb other,@r4
             **** ERROR   91
             **** ERROR   91
0730 FFFF  FFFF     476   fldctlb #2,f0
             **** ERROR   91
             **** ERROR   91
0734 FFFF  FFFF     477   fldctlb #2,r4
             **** ERROR   91
             **** ERROR   91
0738 FFFF  FFFF     478   fldctlb #2,@r4
             **** ERROR   91
             **** ERROR   91
073C FFFF  FFFF     479   fldctlb rr4,f0
             **** ERROR   91
             **** ERROR   91
0740 FFFF  FFFF     480   fldctlb rr4,r4
             **** ERROR   91
             **** ERROR   91
0744 FFFF  FFFF     481   fldctlb rr4,@r4
             **** ERROR   91
             **** ERROR   91
0748 FFFF  FFFF     482   fldctlb rh4,f0
             **** ERROR   91
             **** ERROR   91
074C FFFF  FFFF     483   fldctlb rh4,r4
             **** ERROR   91
             **** ERROR   91
0750 FFFF  FFFF     484   fldctlb rh4,@r4
             **** ERROR   91
             **** ERROR   91
0754 FFFF  FFFF     485   fldctlb other(r4),f0
             **** ERROR   91
             **** ERROR   91
0758 FFFF  FFFF     486   fldctlb other(r4),r4
             **** ERROR   91
             **** ERROR   91
075C FFFF  FFFF     487   fldctlb other(r4),@r4
             **** ERROR   91
             **** ERROR   91
0760 FFFF  FFFF     488   fldctlb r4(#2),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0764 FFFF  FFFF     489   fldctlb r4(#2),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0768 FFFF  FFFF     490   fldctlb r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
076C FFFF  FFFF     491   fldctlb r4(r5),f0
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0770 FFFF  FFFF     492   fldctlb r4(r5),r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0774 FFFF  FFFF     493   fldctlb r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
             **** ERROR   91
0778 FFFF  FFFF     494   fldctlb f0,f1,f2
             **** ERROR   91
             **** ERROR   91
077C FFFF  FFFF     495   fldctlb f0,@r4,#2
             **** ERROR   91
             **** ERROR   91
0780 FFFF  FFFF     496   fldctlb f0,r4,#4
             **** ERROR   91
             **** ERROR   91
0784 FFFF  FFFF     497   fldctlb @r4,f0,#2
             **** ERROR   91
             **** ERROR   91
                    498 fwd:
0788 9E08           499   ret
078A 00  
078A                500 END tproc
                    501 END t

 900 errors
Assembly complete
