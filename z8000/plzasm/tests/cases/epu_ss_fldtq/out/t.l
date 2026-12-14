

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
0000 FFFF  FFFF      16   fldtq
             **** ERROR   91
0004 FFFF  FFFF      17   fldtq f0
             **** ERROR   91
0008 FFFF  FFFF      18   fldtq f7
             **** ERROR   91
000C FFFF  FFFF      19   fldtq ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fldtq ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fldtq r4
             **** ERROR   91
0018 FFFF  FFFF      22   fldtq rr4
             **** ERROR   91
001C FFFF  FFFF      23   fldtq rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fldtq rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fldtq @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fldtq @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fldtq #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fldtq #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fldtq #2
             **** ERROR   91
0038 FFFF  FFFF      30   fldtq other
             **** ERROR   91
003C FFFF  FFFF      31   fldtq other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fldtq r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fldtq r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fldtq |other|
             **** ERROR   91
004C FFFF  FFFF      35   fldtq scon
             **** ERROR   91
0050 FFFF  FFFF      36   fldtq pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fldtq pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fldtq traps
             **** ERROR   91
005C FFFF  FFFF      39   fldtq fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fldtq user
             **** ERROR   91
0064 FFFF  FFFF      41   fldtq fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fldtq fop2
             **** ERROR   91
006C FFFF  FFFF      43   fldtq ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fldtq invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fldtq intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fldtq sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fldtq cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fldtq inv
             **** ERROR   91
0084 FFFF  FFFF      49   fldtq fov
             **** ERROR   91
0088 FFFF  FFFF      50   fldtq un
             **** ERROR   91
008C FFFF  FFFF      51   fldtq dz
             **** ERROR   91
0090 FFFF  FFFF      52   fldtq inx
             **** ERROR   91
0094 FFFF  FFFF      53   fldtq de
             **** ERROR   91
0098 FFFF  FFFF      54   fldtq nan
             **** ERROR   91
009C FFFF  FFFF      55   fldtq ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fldtq inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fldtq un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fldtq rn
             **** ERROR   91
00AC FFFF  FFFF      59   fldtq rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fldtq rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fldtq rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fldtq aff
             **** ERROR   91
00BC FFFF  FFFF      63   fldtq proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fldtq rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fldtq dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fldtq sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fldtq flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fldtq f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      69   fldtq f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      70   fldtq f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fldtq f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      72   fldtq f0,r4
             **** ERROR   91
00E4 FFFF  FFFF      73   fldtq f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fldtq f0,rh4
             **** ERROR   91
00EC 8F08  8443      75   fldtq f0,rq4
00F0 FFFF  FFFF      76   fldtq f0,@r4
             **** ERROR   91
00F4 0F44  8043      77   fldtq f0,@rr4
00F8 FFFF  FFFF      78   fldtq f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fldtq f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fldtq f0,#2
             **** ERROR   91
0104 4F04  8043      81   fldtq f0,other
0108 8100' 0000' 
010C 4F44  8043      82   fldtq f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fldtq f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fldtq f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8043      85   fldtq f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fldtq f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fldtq f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fldtq f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fldtq f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fldtq f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fldtq f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fldtq f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fldtq f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fldtq f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fldtq f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fldtq f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fldtq f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fldtq f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fldtq f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fldtq f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fldtq f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fldtq f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fldtq f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fldtq f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fldtq f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fldtq f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fldtq f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fldtq f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fldtq f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fldtq f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fldtq f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fldtq f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fldtq f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fldtq f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fldtq f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fldtq f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fldtq f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fldtq f0,flags
             **** ERROR   91
01A6 FFFF  FFFF     119   fldtq f7,f0
             **** ERROR   91
01AA FFFF  FFFF     120   fldtq f7,f7
             **** ERROR   91
01AE FFFF  FFFF     121   fldtq f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fldtq f7,ff6
             **** ERROR   91
01B6 FFFF  FFFF     123   fldtq f7,r4
             **** ERROR   91
01BA FFFF  FFFF     124   fldtq f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fldtq f7,rh4
             **** ERROR   91
01C2 8F78  8443     126   fldtq f7,rq4
01C6 FFFF  FFFF     127   fldtq f7,@r4
             **** ERROR   91
01CA 0F44  8743     128   fldtq f7,@rr4
01CE FFFF  FFFF     129   fldtq f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fldtq f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fldtq f7,#2
             **** ERROR   91
01DA 4F04  8743     132   fldtq f7,other
01DE 8100' 0000' 
01E2 4F44  8743     133   fldtq f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fldtq f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fldtq f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8743     136   fldtq f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fldtq f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fldtq f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fldtq f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fldtq f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fldtq f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fldtq f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fldtq f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fldtq f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fldtq f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fldtq f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fldtq f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fldtq f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fldtq f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fldtq f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fldtq f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fldtq f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fldtq f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fldtq f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fldtq f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fldtq f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fldtq f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fldtq f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fldtq f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fldtq f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fldtq f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fldtq f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fldtq f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fldtq f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fldtq f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fldtq f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fldtq f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fldtq f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fldtq f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fldtq ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fldtq ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fldtq ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fldtq ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fldtq ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fldtq ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fldtq ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fldtq ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fldtq ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fldtq ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fldtq ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fldtq ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fldtq ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fldtq ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fldtq ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fldtq ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fldtq ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fldtq ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fldtq ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fldtq ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fldtq ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fldtq ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fldtq ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fldtq ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fldtq ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fldtq ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fldtq ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fldtq ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fldtq ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fldtq ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fldtq ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fldtq ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fldtq ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fldtq ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fldtq ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fldtq ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fldtq ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fldtq ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fldtq ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fldtq ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fldtq ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fldtq ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fldtq ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fldtq ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fldtq ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fldtq ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fldtq ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fldtq ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fldtq ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fldtq ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fldtq ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fldtq ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fldtq ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fldtq ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fldtq ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fldtq ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fldtq ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fldtq ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fldtq ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fldtq ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fldtq ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fldtq ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fldtq ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fldtq ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fldtq ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fldtq ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fldtq ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fldtq ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fldtq ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fldtq ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fldtq ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fldtq ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fldtq ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fldtq ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fldtq ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fldtq ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fldtq ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fldtq ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fldtq ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fldtq ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fldtq ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fldtq ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fldtq ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fldtq ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fldtq ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fldtq ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fldtq ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fldtq ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fldtq ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fldtq ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fldtq ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fldtq ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fldtq ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fldtq ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fldtq ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fldtq ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fldtq ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fldtq ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fldtq ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fldtq ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fldtq ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fldtq ff6,flags
             **** ERROR   91
0414 FFFF  FFFF     272   fldtq r4,f0
             **** ERROR   91
0418 FFFF  FFFF     273   fldtq r4,f7
             **** ERROR   91
041C FFFF  FFFF     274   fldtq r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fldtq r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fldtq r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fldtq r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fldtq r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fldtq r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fldtq r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fldtq r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fldtq r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fldtq r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fldtq r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fldtq r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fldtq r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fldtq r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fldtq r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fldtq r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fldtq r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fldtq r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fldtq r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fldtq r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fldtq r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fldtq r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fldtq r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fldtq r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fldtq r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fldtq r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fldtq r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fldtq r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fldtq r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fldtq r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fldtq r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fldtq r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fldtq r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fldtq r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fldtq r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fldtq r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fldtq r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fldtq r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fldtq r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fldtq r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fldtq r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fldtq r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fldtq r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fldtq r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fldtq r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fldtq r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fldtq r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fldtq r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fldtq r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fldtq @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fldtq @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fldtq @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fldtq @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fldtq @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fldtq @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fldtq @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fldtq @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fldtq @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fldtq @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fldtq @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fldtq @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fldtq @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fldtq @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fldtq @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fldtq @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fldtq @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fldtq @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fldtq @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fldtq @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fldtq @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fldtq @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fldtq @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fldtq @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fldtq @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fldtq @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fldtq @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fldtq @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fldtq @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fldtq @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fldtq @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fldtq @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fldtq @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fldtq @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fldtq @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fldtq @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fldtq @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fldtq @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fldtq @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fldtq @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fldtq @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fldtq @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fldtq @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fldtq @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fldtq @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fldtq @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fldtq @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fldtq @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fldtq @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fldtq @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fldtq @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fldtq scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fldtq scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fldtq scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fldtq pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fldtq pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fldtq pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fldtq pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fldtq pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fldtq pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fldtq traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fldtq traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fldtq traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fldtq fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fldtq fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fldtq fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fldtq user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fldtq user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fldtq user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fldtq fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fldtq fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fldtq fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fldtq fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fldtq fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fldtq fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fldtq ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fldtq ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fldtq ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fldtq invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fldtq invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fldtq invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fldtq intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fldtq intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fldtq intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fldtq sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fldtq sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fldtq sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fldtq cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fldtq cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fldtq cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fldtq inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fldtq inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fldtq inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fldtq fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fldtq fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fldtq fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fldtq un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fldtq un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fldtq un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fldtq dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fldtq dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fldtq dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fldtq inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fldtq inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fldtq inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fldtq de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fldtq de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fldtq de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fldtq nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fldtq nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fldtq nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fldtq ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fldtq ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fldtq ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fldtq inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fldtq inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fldtq inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fldtq un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fldtq un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fldtq un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fldtq rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fldtq rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fldtq rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fldtq rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fldtq rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fldtq rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fldtq rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fldtq rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fldtq rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fldtq rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fldtq rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fldtq rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fldtq aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fldtq aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fldtq aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fldtq proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fldtq proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fldtq proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fldtq rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fldtq rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fldtq rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fldtq dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fldtq dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fldtq dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fldtq sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fldtq sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fldtq sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fldtq flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fldtq flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fldtq flags,@r4
             **** ERROR   91
0738 4F0C  8043     473   fldtq other,f0
073C 8100' 0000' 
0740 FFFF  FFFF     474   fldtq other,r4
             **** ERROR   91
0744 FFFF  FFFF     475   fldtq other,@r4
             **** ERROR   91
0748 FFFF  FFFF     476   fldtq #2,f0
             **** ERROR   91
074C FFFF  FFFF     477   fldtq #2,r4
             **** ERROR   91
0750 FFFF  FFFF     478   fldtq #2,@r4
             **** ERROR   91
0754 FFFF  FFFF     479   fldtq rr4,f0
             **** ERROR   91
0758 FFFF  FFFF     480   fldtq rr4,r4
             **** ERROR   91
075C FFFF  FFFF     481   fldtq rr4,@r4
             **** ERROR   91
0760 FFFF  FFFF     482   fldtq rh4,f0
             **** ERROR   91
0764 FFFF  FFFF     483   fldtq rh4,r4
             **** ERROR   91
0768 FFFF  FFFF     484   fldtq rh4,@r4
             **** ERROR   91
076C 4F4C  8043     485   fldtq other(r4),f0
0770 8100' 0000' 
0774 FFFF  FFFF     486   fldtq other(r4),r4
             **** ERROR   91
0778 FFFF  FFFF     487   fldtq other(r4),@r4
             **** ERROR   91
077C FFFF  FFFF     488   fldtq r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     489   fldtq r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     490   fldtq r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     491   fldtq r4(r5),f0
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     492   fldtq r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0790 FFFF  FFFF     493   fldtq r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0794 FFFF  FFFF     494   fldtq f0,f1,f2
             **** ERROR   91
0798 FFFF  FFFF     495   fldtq f0,@r4,#2
             **** ERROR   91
079C FFFF  FFFF     496   fldtq f0,r4,#4
             **** ERROR   91
07A0 FFFF  FFFF     497   fldtq @r4,f0,#2
             **** ERROR   91
                    498 fwd:
07A4 9E08           499   ret
07A6 03  
07A6                500 END tproc
                    501 END t

 490 errors
Assembly complete
