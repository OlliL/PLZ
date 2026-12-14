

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
0000 FFFF  FFFF      16   fldbcd
             **** ERROR   91
0004 FFFF  FFFF      17   fldbcd f0
             **** ERROR   91
0008 FFFF  FFFF      18   fldbcd f7
             **** ERROR   91
000C FFFF  FFFF      19   fldbcd ff0
             **** ERROR   91
0010 FFFF  FFFF      20   fldbcd ff6
             **** ERROR   91
0014 FFFF  FFFF      21   fldbcd r4
             **** ERROR   91
0018 FFFF  FFFF      22   fldbcd rr4
             **** ERROR   91
001C FFFF  FFFF      23   fldbcd rh4
             **** ERROR   91
0020 FFFF  FFFF      24   fldbcd rq4
             **** ERROR   91
0024 FFFF  FFFF      25   fldbcd @r4
             **** ERROR   91
0028 FFFF  FFFF      26   fldbcd @rr4
             **** ERROR   91
002C FFFF  FFFF      27   fldbcd #%4120
             **** ERROR   91
0030 FFFF  FFFF      28   fldbcd #%41200000
             **** ERROR   91
0034 FFFF  FFFF      29   fldbcd #2
             **** ERROR   91
0038 FFFF  FFFF      30   fldbcd other
             **** ERROR   91
003C FFFF  FFFF      31   fldbcd other(r4)
             **** ERROR   91
0040 FFFF  FFFF      32   fldbcd r4(#2)
             **** ERROR   92
             **** ERROR   91
0044 FFFF  FFFF      33   fldbcd r4(r5)
             **** ERROR   92
             **** ERROR   91
0048 FFFF  FFFF      34   fldbcd |other|
             **** ERROR   91
004C FFFF  FFFF      35   fldbcd scon
             **** ERROR   91
0050 FFFF  FFFF      36   fldbcd pc1
             **** ERROR   91
0054 FFFF  FFFF      37   fldbcd pc2
             **** ERROR   91
0058 FFFF  FFFF      38   fldbcd traps
             **** ERROR   91
005C FFFF  FFFF      39   fldbcd fflags
             **** ERROR   91
0060 FFFF  FFFF      40   fldbcd user
             **** ERROR   91
0064 FFFF  FFFF      41   fldbcd fop1
             **** ERROR   91
0068 FFFF  FFFF      42   fldbcd fop2
             **** ERROR   91
006C FFFF  FFFF      43   fldbcd ouflg
             **** ERROR   91
0070 FFFF  FFFF      44   fldbcd invflg
             **** ERROR   91
0074 FFFF  FFFF      45   fldbcd intflg
             **** ERROR   91
0078 FFFF  FFFF      46   fldbcd sysflg
             **** ERROR   91
007C FFFF  FFFF      47   fldbcd cmpflg
             **** ERROR   91
0080 FFFF  FFFF      48   fldbcd inv
             **** ERROR   91
0084 FFFF  FFFF      49   fldbcd fov
             **** ERROR   91
0088 FFFF  FFFF      50   fldbcd un
             **** ERROR   91
008C FFFF  FFFF      51   fldbcd dz
             **** ERROR   91
0090 FFFF  FFFF      52   fldbcd inx
             **** ERROR   91
0094 FFFF  FFFF      53   fldbcd de
             **** ERROR   91
0098 FFFF  FFFF      54   fldbcd nan
             **** ERROR   91
009C FFFF  FFFF      55   fldbcd ix
             **** ERROR   91
00A0 FFFF  FFFF      56   fldbcd inv fov
             **** ERROR   91
00A4 FFFF  FFFF      57   fldbcd un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      58   fldbcd rn
             **** ERROR   91
00AC FFFF  FFFF      59   fldbcd rz
             **** ERROR   91
00B0 FFFF  FFFF      60   fldbcd rp
             **** ERROR   91
00B4 FFFF  FFFF      61   fldbcd rm
             **** ERROR   91
00B8 FFFF  FFFF      62   fldbcd aff
             **** ERROR   91
00BC FFFF  FFFF      63   fldbcd proj
             **** ERROR   91
00C0 FFFF  FFFF      64   fldbcd rn aff
             **** ERROR   91
00C4 FFFF  FFFF      65   fldbcd dbl
             **** ERROR   91
00C8 FFFF  FFFF      66   fldbcd sgl
             **** ERROR   91
00CC FFFF  FFFF      67   fldbcd flags
             **** ERROR   91
00D0 FFFF  FFFF      68   fldbcd f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      69   fldbcd f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      70   fldbcd f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      71   fldbcd f0,ff6
             **** ERROR   91
00E0 8F08  8414      72   fldbcd f0,r4
00E4 FFFF  FFFF      73   fldbcd f0,rr4
             **** ERROR   91
00E8 FFFF  FFFF      74   fldbcd f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      75   fldbcd f0,rq4
             **** ERROR   91
00F0 FFFF  FFFF      76   fldbcd f0,@r4
             **** ERROR   91
00F4 0F44  8014      77   fldbcd f0,@rr4
00F8 FFFF  FFFF      78   fldbcd f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      79   fldbcd f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      80   fldbcd f0,#2
             **** ERROR   91
0104 4F04  8014      81   fldbcd f0,other
0108 8100' 0000' 
010C 4F44  8014      82   fldbcd f0,other(r4)
0110 8100' 0000' 
0114 FFFF  FFFF      83   fldbcd f0,r4(#2)
             **** ERROR   92
             **** ERROR   91
0118 FFFF  FFFF      84   fldbcd f0,r4(r5)
             **** ERROR   92
             **** ERROR   91
011C 4F04  8014      85   fldbcd f0,|other|
0120 01' 00' 
0122 FFFF  FFFF      86   fldbcd f0,scon
             **** ERROR   91
0126 FFFF  FFFF      87   fldbcd f0,pc1
             **** ERROR   91
012A FFFF  FFFF      88   fldbcd f0,pc2
             **** ERROR   91
012E FFFF  FFFF      89   fldbcd f0,traps
             **** ERROR   91
0132 FFFF  FFFF      90   fldbcd f0,fflags
             **** ERROR   91
0136 FFFF  FFFF      91   fldbcd f0,user
             **** ERROR   91
013A FFFF  FFFF      92   fldbcd f0,fop1
             **** ERROR   91
013E FFFF  FFFF      93   fldbcd f0,fop2
             **** ERROR   91
0142 FFFF  FFFF      94   fldbcd f0,ouflg
             **** ERROR   91
0146 FFFF  FFFF      95   fldbcd f0,invflg
             **** ERROR   91
014A FFFF  FFFF      96   fldbcd f0,intflg
             **** ERROR   91
014E FFFF  FFFF      97   fldbcd f0,sysflg
             **** ERROR   91
0152 FFFF  FFFF      98   fldbcd f0,cmpflg
             **** ERROR   91
0156 FFFF  FFFF      99   fldbcd f0,inv
             **** ERROR   91
015A FFFF  FFFF     100   fldbcd f0,fov
             **** ERROR   91
015E FFFF  FFFF     101   fldbcd f0,un
             **** ERROR   91
0162 FFFF  FFFF     102   fldbcd f0,dz
             **** ERROR   91
0166 FFFF  FFFF     103   fldbcd f0,inx
             **** ERROR   91
016A FFFF  FFFF     104   fldbcd f0,de
             **** ERROR   91
016E FFFF  FFFF     105   fldbcd f0,nan
             **** ERROR   91
0172 FFFF  FFFF     106   fldbcd f0,ix
             **** ERROR   91
0176 FFFF  FFFF     107   fldbcd f0,inv fov
             **** ERROR   91
017A FFFF  FFFF     108   fldbcd f0,un dz inx de nan ix
             **** ERROR   91
017E FFFF  FFFF     109   fldbcd f0,rn
             **** ERROR   91
0182 FFFF  FFFF     110   fldbcd f0,rz
             **** ERROR   91
0186 FFFF  FFFF     111   fldbcd f0,rp
             **** ERROR   91
018A FFFF  FFFF     112   fldbcd f0,rm
             **** ERROR   91
018E FFFF  FFFF     113   fldbcd f0,aff
             **** ERROR   91
0192 FFFF  FFFF     114   fldbcd f0,proj
             **** ERROR   91
0196 FFFF  FFFF     115   fldbcd f0,rn aff
             **** ERROR   91
019A FFFF  FFFF     116   fldbcd f0,dbl
             **** ERROR   91
019E FFFF  FFFF     117   fldbcd f0,sgl
             **** ERROR   91
01A2 FFFF  FFFF     118   fldbcd f0,flags
             **** ERROR   91
01A6 FFFF  FFFF     119   fldbcd f7,f0
             **** ERROR   91
01AA FFFF  FFFF     120   fldbcd f7,f7
             **** ERROR   91
01AE FFFF  FFFF     121   fldbcd f7,ff0
             **** ERROR   91
01B2 FFFF  FFFF     122   fldbcd f7,ff6
             **** ERROR   91
01B6 8F78  8414     123   fldbcd f7,r4
01BA FFFF  FFFF     124   fldbcd f7,rr4
             **** ERROR   91
01BE FFFF  FFFF     125   fldbcd f7,rh4
             **** ERROR   91
01C2 FFFF  FFFF     126   fldbcd f7,rq4
             **** ERROR   91
01C6 FFFF  FFFF     127   fldbcd f7,@r4
             **** ERROR   91
01CA 0F44  8714     128   fldbcd f7,@rr4
01CE FFFF  FFFF     129   fldbcd f7,#%4120
             **** ERROR   91
01D2 FFFF  FFFF     130   fldbcd f7,#%41200000
             **** ERROR   91
01D6 FFFF  FFFF     131   fldbcd f7,#2
             **** ERROR   91
01DA 4F04  8714     132   fldbcd f7,other
01DE 8100' 0000' 
01E2 4F44  8714     133   fldbcd f7,other(r4)
01E6 8100' 0000' 
01EA FFFF  FFFF     134   fldbcd f7,r4(#2)
             **** ERROR   92
             **** ERROR   91
01EE FFFF  FFFF     135   fldbcd f7,r4(r5)
             **** ERROR   92
             **** ERROR   91
01F2 4F04  8714     136   fldbcd f7,|other|
01F6 01' 00' 
01F8 FFFF  FFFF     137   fldbcd f7,scon
             **** ERROR   91
01FC FFFF  FFFF     138   fldbcd f7,pc1
             **** ERROR   91
0200 FFFF  FFFF     139   fldbcd f7,pc2
             **** ERROR   91
0204 FFFF  FFFF     140   fldbcd f7,traps
             **** ERROR   91
0208 FFFF  FFFF     141   fldbcd f7,fflags
             **** ERROR   91
020C FFFF  FFFF     142   fldbcd f7,user
             **** ERROR   91
0210 FFFF  FFFF     143   fldbcd f7,fop1
             **** ERROR   91
0214 FFFF  FFFF     144   fldbcd f7,fop2
             **** ERROR   91
0218 FFFF  FFFF     145   fldbcd f7,ouflg
             **** ERROR   91
021C FFFF  FFFF     146   fldbcd f7,invflg
             **** ERROR   91
0220 FFFF  FFFF     147   fldbcd f7,intflg
             **** ERROR   91
0224 FFFF  FFFF     148   fldbcd f7,sysflg
             **** ERROR   91
0228 FFFF  FFFF     149   fldbcd f7,cmpflg
             **** ERROR   91
022C FFFF  FFFF     150   fldbcd f7,inv
             **** ERROR   91
0230 FFFF  FFFF     151   fldbcd f7,fov
             **** ERROR   91
0234 FFFF  FFFF     152   fldbcd f7,un
             **** ERROR   91
0238 FFFF  FFFF     153   fldbcd f7,dz
             **** ERROR   91
023C FFFF  FFFF     154   fldbcd f7,inx
             **** ERROR   91
0240 FFFF  FFFF     155   fldbcd f7,de
             **** ERROR   91
0244 FFFF  FFFF     156   fldbcd f7,nan
             **** ERROR   91
0248 FFFF  FFFF     157   fldbcd f7,ix
             **** ERROR   91
024C FFFF  FFFF     158   fldbcd f7,inv fov
             **** ERROR   91
0250 FFFF  FFFF     159   fldbcd f7,un dz inx de nan ix
             **** ERROR   91
0254 FFFF  FFFF     160   fldbcd f7,rn
             **** ERROR   91
0258 FFFF  FFFF     161   fldbcd f7,rz
             **** ERROR   91
025C FFFF  FFFF     162   fldbcd f7,rp
             **** ERROR   91
0260 FFFF  FFFF     163   fldbcd f7,rm
             **** ERROR   91
0264 FFFF  FFFF     164   fldbcd f7,aff
             **** ERROR   91
0268 FFFF  FFFF     165   fldbcd f7,proj
             **** ERROR   91
026C FFFF  FFFF     166   fldbcd f7,rn aff
             **** ERROR   91
0270 FFFF  FFFF     167   fldbcd f7,dbl
             **** ERROR   91
0274 FFFF  FFFF     168   fldbcd f7,sgl
             **** ERROR   91
0278 FFFF  FFFF     169   fldbcd f7,flags
             **** ERROR   91
027C FFFF  FFFF     170   fldbcd ff0,f0
             **** ERROR   91
0280 FFFF  FFFF     171   fldbcd ff0,f7
             **** ERROR   91
0284 FFFF  FFFF     172   fldbcd ff0,ff0
             **** ERROR   91
0288 FFFF  FFFF     173   fldbcd ff0,ff6
             **** ERROR   91
028C FFFF  FFFF     174   fldbcd ff0,r4
             **** ERROR   91
0290 FFFF  FFFF     175   fldbcd ff0,rr4
             **** ERROR   91
0294 FFFF  FFFF     176   fldbcd ff0,rh4
             **** ERROR   91
0298 FFFF  FFFF     177   fldbcd ff0,rq4
             **** ERROR   91
029C FFFF  FFFF     178   fldbcd ff0,@r4
             **** ERROR   91
02A0 FFFF  FFFF     179   fldbcd ff0,@rr4
             **** ERROR   91
02A4 FFFF  FFFF     180   fldbcd ff0,#%4120
             **** ERROR   91
02A8 FFFF  FFFF     181   fldbcd ff0,#%41200000
             **** ERROR   91
02AC FFFF  FFFF     182   fldbcd ff0,#2
             **** ERROR   91
02B0 FFFF  FFFF     183   fldbcd ff0,other
             **** ERROR   91
02B4 FFFF  FFFF     184   fldbcd ff0,other(r4)
             **** ERROR   91
02B8 FFFF  FFFF     185   fldbcd ff0,r4(#2)
             **** ERROR   92
             **** ERROR   91
02BC FFFF  FFFF     186   fldbcd ff0,r4(r5)
             **** ERROR   92
             **** ERROR   91
02C0 FFFF  FFFF     187   fldbcd ff0,|other|
             **** ERROR   91
02C4 FFFF  FFFF     188   fldbcd ff0,scon
             **** ERROR   91
02C8 FFFF  FFFF     189   fldbcd ff0,pc1
             **** ERROR   91
02CC FFFF  FFFF     190   fldbcd ff0,pc2
             **** ERROR   91
02D0 FFFF  FFFF     191   fldbcd ff0,traps
             **** ERROR   91
02D4 FFFF  FFFF     192   fldbcd ff0,fflags
             **** ERROR   91
02D8 FFFF  FFFF     193   fldbcd ff0,user
             **** ERROR   91
02DC FFFF  FFFF     194   fldbcd ff0,fop1
             **** ERROR   91
02E0 FFFF  FFFF     195   fldbcd ff0,fop2
             **** ERROR   91
02E4 FFFF  FFFF     196   fldbcd ff0,ouflg
             **** ERROR   91
02E8 FFFF  FFFF     197   fldbcd ff0,invflg
             **** ERROR   91
02EC FFFF  FFFF     198   fldbcd ff0,intflg
             **** ERROR   91
02F0 FFFF  FFFF     199   fldbcd ff0,sysflg
             **** ERROR   91
02F4 FFFF  FFFF     200   fldbcd ff0,cmpflg
             **** ERROR   91
02F8 FFFF  FFFF     201   fldbcd ff0,inv
             **** ERROR   91
02FC FFFF  FFFF     202   fldbcd ff0,fov
             **** ERROR   91
0300 FFFF  FFFF     203   fldbcd ff0,un
             **** ERROR   91
0304 FFFF  FFFF     204   fldbcd ff0,dz
             **** ERROR   91
0308 FFFF  FFFF     205   fldbcd ff0,inx
             **** ERROR   91
030C FFFF  FFFF     206   fldbcd ff0,de
             **** ERROR   91
0310 FFFF  FFFF     207   fldbcd ff0,nan
             **** ERROR   91
0314 FFFF  FFFF     208   fldbcd ff0,ix
             **** ERROR   91
0318 FFFF  FFFF     209   fldbcd ff0,inv fov
             **** ERROR   91
031C FFFF  FFFF     210   fldbcd ff0,un dz inx de nan ix
             **** ERROR   91
0320 FFFF  FFFF     211   fldbcd ff0,rn
             **** ERROR   91
0324 FFFF  FFFF     212   fldbcd ff0,rz
             **** ERROR   91
0328 FFFF  FFFF     213   fldbcd ff0,rp
             **** ERROR   91
032C FFFF  FFFF     214   fldbcd ff0,rm
             **** ERROR   91
0330 FFFF  FFFF     215   fldbcd ff0,aff
             **** ERROR   91
0334 FFFF  FFFF     216   fldbcd ff0,proj
             **** ERROR   91
0338 FFFF  FFFF     217   fldbcd ff0,rn aff
             **** ERROR   91
033C FFFF  FFFF     218   fldbcd ff0,dbl
             **** ERROR   91
0340 FFFF  FFFF     219   fldbcd ff0,sgl
             **** ERROR   91
0344 FFFF  FFFF     220   fldbcd ff0,flags
             **** ERROR   91
0348 FFFF  FFFF     221   fldbcd ff6,f0
             **** ERROR   91
034C FFFF  FFFF     222   fldbcd ff6,f7
             **** ERROR   91
0350 FFFF  FFFF     223   fldbcd ff6,ff0
             **** ERROR   91
0354 FFFF  FFFF     224   fldbcd ff6,ff6
             **** ERROR   91
0358 FFFF  FFFF     225   fldbcd ff6,r4
             **** ERROR   91
035C FFFF  FFFF     226   fldbcd ff6,rr4
             **** ERROR   91
0360 FFFF  FFFF     227   fldbcd ff6,rh4
             **** ERROR   91
0364 FFFF  FFFF     228   fldbcd ff6,rq4
             **** ERROR   91
0368 FFFF  FFFF     229   fldbcd ff6,@r4
             **** ERROR   91
036C FFFF  FFFF     230   fldbcd ff6,@rr4
             **** ERROR   91
0370 FFFF  FFFF     231   fldbcd ff6,#%4120
             **** ERROR   91
0374 FFFF  FFFF     232   fldbcd ff6,#%41200000
             **** ERROR   91
0378 FFFF  FFFF     233   fldbcd ff6,#2
             **** ERROR   91
037C FFFF  FFFF     234   fldbcd ff6,other
             **** ERROR   91
0380 FFFF  FFFF     235   fldbcd ff6,other(r4)
             **** ERROR   91
0384 FFFF  FFFF     236   fldbcd ff6,r4(#2)
             **** ERROR   92
             **** ERROR   91
0388 FFFF  FFFF     237   fldbcd ff6,r4(r5)
             **** ERROR   92
             **** ERROR   91
038C FFFF  FFFF     238   fldbcd ff6,|other|
             **** ERROR   91
0390 FFFF  FFFF     239   fldbcd ff6,scon
             **** ERROR   91
0394 FFFF  FFFF     240   fldbcd ff6,pc1
             **** ERROR   91
0398 FFFF  FFFF     241   fldbcd ff6,pc2
             **** ERROR   91
039C FFFF  FFFF     242   fldbcd ff6,traps
             **** ERROR   91
03A0 FFFF  FFFF     243   fldbcd ff6,fflags
             **** ERROR   91
03A4 FFFF  FFFF     244   fldbcd ff6,user
             **** ERROR   91
03A8 FFFF  FFFF     245   fldbcd ff6,fop1
             **** ERROR   91
03AC FFFF  FFFF     246   fldbcd ff6,fop2
             **** ERROR   91
03B0 FFFF  FFFF     247   fldbcd ff6,ouflg
             **** ERROR   91
03B4 FFFF  FFFF     248   fldbcd ff6,invflg
             **** ERROR   91
03B8 FFFF  FFFF     249   fldbcd ff6,intflg
             **** ERROR   91
03BC FFFF  FFFF     250   fldbcd ff6,sysflg
             **** ERROR   91
03C0 FFFF  FFFF     251   fldbcd ff6,cmpflg
             **** ERROR   91
03C4 FFFF  FFFF     252   fldbcd ff6,inv
             **** ERROR   91
03C8 FFFF  FFFF     253   fldbcd ff6,fov
             **** ERROR   91
03CC FFFF  FFFF     254   fldbcd ff6,un
             **** ERROR   91
03D0 FFFF  FFFF     255   fldbcd ff6,dz
             **** ERROR   91
03D4 FFFF  FFFF     256   fldbcd ff6,inx
             **** ERROR   91
03D8 FFFF  FFFF     257   fldbcd ff6,de
             **** ERROR   91
03DC FFFF  FFFF     258   fldbcd ff6,nan
             **** ERROR   91
03E0 FFFF  FFFF     259   fldbcd ff6,ix
             **** ERROR   91
03E4 FFFF  FFFF     260   fldbcd ff6,inv fov
             **** ERROR   91
03E8 FFFF  FFFF     261   fldbcd ff6,un dz inx de nan ix
             **** ERROR   91
03EC FFFF  FFFF     262   fldbcd ff6,rn
             **** ERROR   91
03F0 FFFF  FFFF     263   fldbcd ff6,rz
             **** ERROR   91
03F4 FFFF  FFFF     264   fldbcd ff6,rp
             **** ERROR   91
03F8 FFFF  FFFF     265   fldbcd ff6,rm
             **** ERROR   91
03FC FFFF  FFFF     266   fldbcd ff6,aff
             **** ERROR   91
0400 FFFF  FFFF     267   fldbcd ff6,proj
             **** ERROR   91
0404 FFFF  FFFF     268   fldbcd ff6,rn aff
             **** ERROR   91
0408 FFFF  FFFF     269   fldbcd ff6,dbl
             **** ERROR   91
040C FFFF  FFFF     270   fldbcd ff6,sgl
             **** ERROR   91
0410 FFFF  FFFF     271   fldbcd ff6,flags
             **** ERROR   91
0414 8F00  8414     272   fldbcd r4,f0
0418 8F70  8414     273   fldbcd r4,f7
041C FFFF  FFFF     274   fldbcd r4,ff0
             **** ERROR   91
0420 FFFF  FFFF     275   fldbcd r4,ff6
             **** ERROR   91
0424 FFFF  FFFF     276   fldbcd r4,r4
             **** ERROR   91
0428 FFFF  FFFF     277   fldbcd r4,rr4
             **** ERROR   91
042C FFFF  FFFF     278   fldbcd r4,rh4
             **** ERROR   91
0430 FFFF  FFFF     279   fldbcd r4,rq4
             **** ERROR   91
0434 FFFF  FFFF     280   fldbcd r4,@r4
             **** ERROR   91
0438 FFFF  FFFF     281   fldbcd r4,@rr4
             **** ERROR   91
043C FFFF  FFFF     282   fldbcd r4,#%4120
             **** ERROR   91
0440 FFFF  FFFF     283   fldbcd r4,#%41200000
             **** ERROR   91
0444 FFFF  FFFF     284   fldbcd r4,#2
             **** ERROR   91
0448 FFFF  FFFF     285   fldbcd r4,other
             **** ERROR   91
044C FFFF  FFFF     286   fldbcd r4,other(r4)
             **** ERROR   91
0450 FFFF  FFFF     287   fldbcd r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0454 FFFF  FFFF     288   fldbcd r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0458 FFFF  FFFF     289   fldbcd r4,|other|
             **** ERROR   91
045C FFFF  FFFF     290   fldbcd r4,scon
             **** ERROR   91
0460 FFFF  FFFF     291   fldbcd r4,pc1
             **** ERROR   91
0464 FFFF  FFFF     292   fldbcd r4,pc2
             **** ERROR   91
0468 FFFF  FFFF     293   fldbcd r4,traps
             **** ERROR   91
046C FFFF  FFFF     294   fldbcd r4,fflags
             **** ERROR   91
0470 FFFF  FFFF     295   fldbcd r4,user
             **** ERROR   91
0474 FFFF  FFFF     296   fldbcd r4,fop1
             **** ERROR   91
0478 FFFF  FFFF     297   fldbcd r4,fop2
             **** ERROR   91
047C FFFF  FFFF     298   fldbcd r4,ouflg
             **** ERROR   91
0480 FFFF  FFFF     299   fldbcd r4,invflg
             **** ERROR   91
0484 FFFF  FFFF     300   fldbcd r4,intflg
             **** ERROR   91
0488 FFFF  FFFF     301   fldbcd r4,sysflg
             **** ERROR   91
048C FFFF  FFFF     302   fldbcd r4,cmpflg
             **** ERROR   91
0490 FFFF  FFFF     303   fldbcd r4,inv
             **** ERROR   91
0494 FFFF  FFFF     304   fldbcd r4,fov
             **** ERROR   91
0498 FFFF  FFFF     305   fldbcd r4,un
             **** ERROR   91
049C FFFF  FFFF     306   fldbcd r4,dz
             **** ERROR   91
04A0 FFFF  FFFF     307   fldbcd r4,inx
             **** ERROR   91
04A4 FFFF  FFFF     308   fldbcd r4,de
             **** ERROR   91
04A8 FFFF  FFFF     309   fldbcd r4,nan
             **** ERROR   91
04AC FFFF  FFFF     310   fldbcd r4,ix
             **** ERROR   91
04B0 FFFF  FFFF     311   fldbcd r4,inv fov
             **** ERROR   91
04B4 FFFF  FFFF     312   fldbcd r4,un dz inx de nan ix
             **** ERROR   91
04B8 FFFF  FFFF     313   fldbcd r4,rn
             **** ERROR   91
04BC FFFF  FFFF     314   fldbcd r4,rz
             **** ERROR   91
04C0 FFFF  FFFF     315   fldbcd r4,rp
             **** ERROR   91
04C4 FFFF  FFFF     316   fldbcd r4,rm
             **** ERROR   91
04C8 FFFF  FFFF     317   fldbcd r4,aff
             **** ERROR   91
04CC FFFF  FFFF     318   fldbcd r4,proj
             **** ERROR   91
04D0 FFFF  FFFF     319   fldbcd r4,rn aff
             **** ERROR   91
04D4 FFFF  FFFF     320   fldbcd r4,dbl
             **** ERROR   91
04D8 FFFF  FFFF     321   fldbcd r4,sgl
             **** ERROR   91
04DC FFFF  FFFF     322   fldbcd r4,flags
             **** ERROR   91
04E0 FFFF  FFFF     323   fldbcd @r4,f0
             **** ERROR   91
04E4 FFFF  FFFF     324   fldbcd @r4,f7
             **** ERROR   91
04E8 FFFF  FFFF     325   fldbcd @r4,ff0
             **** ERROR   91
04EC FFFF  FFFF     326   fldbcd @r4,ff6
             **** ERROR   91
04F0 FFFF  FFFF     327   fldbcd @r4,r4
             **** ERROR   91
04F4 FFFF  FFFF     328   fldbcd @r4,rr4
             **** ERROR   91
04F8 FFFF  FFFF     329   fldbcd @r4,rh4
             **** ERROR   91
04FC FFFF  FFFF     330   fldbcd @r4,rq4
             **** ERROR   91
0500 FFFF  FFFF     331   fldbcd @r4,@r4
             **** ERROR   91
0504 FFFF  FFFF     332   fldbcd @r4,@rr4
             **** ERROR   91
0508 FFFF  FFFF     333   fldbcd @r4,#%4120
             **** ERROR   91
050C FFFF  FFFF     334   fldbcd @r4,#%41200000
             **** ERROR   91
0510 FFFF  FFFF     335   fldbcd @r4,#2
             **** ERROR   91
0514 FFFF  FFFF     336   fldbcd @r4,other
             **** ERROR   91
0518 FFFF  FFFF     337   fldbcd @r4,other(r4)
             **** ERROR   91
051C FFFF  FFFF     338   fldbcd @r4,r4(#2)
             **** ERROR   92
             **** ERROR   91
0520 FFFF  FFFF     339   fldbcd @r4,r4(r5)
             **** ERROR   92
             **** ERROR   91
0524 FFFF  FFFF     340   fldbcd @r4,|other|
             **** ERROR   91
0528 FFFF  FFFF     341   fldbcd @r4,scon
             **** ERROR   91
052C FFFF  FFFF     342   fldbcd @r4,pc1
             **** ERROR   91
0530 FFFF  FFFF     343   fldbcd @r4,pc2
             **** ERROR   91
0534 FFFF  FFFF     344   fldbcd @r4,traps
             **** ERROR   91
0538 FFFF  FFFF     345   fldbcd @r4,fflags
             **** ERROR   91
053C FFFF  FFFF     346   fldbcd @r4,user
             **** ERROR   91
0540 FFFF  FFFF     347   fldbcd @r4,fop1
             **** ERROR   91
0544 FFFF  FFFF     348   fldbcd @r4,fop2
             **** ERROR   91
0548 FFFF  FFFF     349   fldbcd @r4,ouflg
             **** ERROR   91
054C FFFF  FFFF     350   fldbcd @r4,invflg
             **** ERROR   91
0550 FFFF  FFFF     351   fldbcd @r4,intflg
             **** ERROR   91
0554 FFFF  FFFF     352   fldbcd @r4,sysflg
             **** ERROR   91
0558 FFFF  FFFF     353   fldbcd @r4,cmpflg
             **** ERROR   91
055C FFFF  FFFF     354   fldbcd @r4,inv
             **** ERROR   91
0560 FFFF  FFFF     355   fldbcd @r4,fov
             **** ERROR   91
0564 FFFF  FFFF     356   fldbcd @r4,un
             **** ERROR   91
0568 FFFF  FFFF     357   fldbcd @r4,dz
             **** ERROR   91
056C FFFF  FFFF     358   fldbcd @r4,inx
             **** ERROR   91
0570 FFFF  FFFF     359   fldbcd @r4,de
             **** ERROR   91
0574 FFFF  FFFF     360   fldbcd @r4,nan
             **** ERROR   91
0578 FFFF  FFFF     361   fldbcd @r4,ix
             **** ERROR   91
057C FFFF  FFFF     362   fldbcd @r4,inv fov
             **** ERROR   91
0580 FFFF  FFFF     363   fldbcd @r4,un dz inx de nan ix
             **** ERROR   91
0584 FFFF  FFFF     364   fldbcd @r4,rn
             **** ERROR   91
0588 FFFF  FFFF     365   fldbcd @r4,rz
             **** ERROR   91
058C FFFF  FFFF     366   fldbcd @r4,rp
             **** ERROR   91
0590 FFFF  FFFF     367   fldbcd @r4,rm
             **** ERROR   91
0594 FFFF  FFFF     368   fldbcd @r4,aff
             **** ERROR   91
0598 FFFF  FFFF     369   fldbcd @r4,proj
             **** ERROR   91
059C FFFF  FFFF     370   fldbcd @r4,rn aff
             **** ERROR   91
05A0 FFFF  FFFF     371   fldbcd @r4,dbl
             **** ERROR   91
05A4 FFFF  FFFF     372   fldbcd @r4,sgl
             **** ERROR   91
05A8 FFFF  FFFF     373   fldbcd @r4,flags
             **** ERROR   91
05AC FFFF  FFFF     374   fldbcd scon,f0
             **** ERROR   91
05B0 FFFF  FFFF     375   fldbcd scon,r4
             **** ERROR   91
05B4 FFFF  FFFF     376   fldbcd scon,@r4
             **** ERROR   91
05B8 FFFF  FFFF     377   fldbcd pc1,f0
             **** ERROR   91
05BC FFFF  FFFF     378   fldbcd pc1,r4
             **** ERROR   91
05C0 FFFF  FFFF     379   fldbcd pc1,@r4
             **** ERROR   91
05C4 FFFF  FFFF     380   fldbcd pc2,f0
             **** ERROR   91
05C8 FFFF  FFFF     381   fldbcd pc2,r4
             **** ERROR   91
05CC FFFF  FFFF     382   fldbcd pc2,@r4
             **** ERROR   91
05D0 FFFF  FFFF     383   fldbcd traps,f0
             **** ERROR   91
05D4 FFFF  FFFF     384   fldbcd traps,r4
             **** ERROR   91
05D8 FFFF  FFFF     385   fldbcd traps,@r4
             **** ERROR   91
05DC FFFF  FFFF     386   fldbcd fflags,f0
             **** ERROR   91
05E0 FFFF  FFFF     387   fldbcd fflags,r4
             **** ERROR   91
05E4 FFFF  FFFF     388   fldbcd fflags,@r4
             **** ERROR   91
05E8 FFFF  FFFF     389   fldbcd user,f0
             **** ERROR   91
05EC FFFF  FFFF     390   fldbcd user,r4
             **** ERROR   91
05F0 FFFF  FFFF     391   fldbcd user,@r4
             **** ERROR   91
05F4 FFFF  FFFF     392   fldbcd fop1,f0
             **** ERROR   91
05F8 FFFF  FFFF     393   fldbcd fop1,r4
             **** ERROR   91
05FC FFFF  FFFF     394   fldbcd fop1,@r4
             **** ERROR   91
0600 FFFF  FFFF     395   fldbcd fop2,f0
             **** ERROR   91
0604 FFFF  FFFF     396   fldbcd fop2,r4
             **** ERROR   91
0608 FFFF  FFFF     397   fldbcd fop2,@r4
             **** ERROR   91
060C FFFF  FFFF     398   fldbcd ouflg,f0
             **** ERROR   91
0610 FFFF  FFFF     399   fldbcd ouflg,r4
             **** ERROR   91
0614 FFFF  FFFF     400   fldbcd ouflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     401   fldbcd invflg,f0
             **** ERROR   91
061C FFFF  FFFF     402   fldbcd invflg,r4
             **** ERROR   91
0620 FFFF  FFFF     403   fldbcd invflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     404   fldbcd intflg,f0
             **** ERROR   91
0628 FFFF  FFFF     405   fldbcd intflg,r4
             **** ERROR   91
062C FFFF  FFFF     406   fldbcd intflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     407   fldbcd sysflg,f0
             **** ERROR   91
0634 FFFF  FFFF     408   fldbcd sysflg,r4
             **** ERROR   91
0638 FFFF  FFFF     409   fldbcd sysflg,@r4
             **** ERROR   91
063C FFFF  FFFF     410   fldbcd cmpflg,f0
             **** ERROR   91
0640 FFFF  FFFF     411   fldbcd cmpflg,r4
             **** ERROR   91
0644 FFFF  FFFF     412   fldbcd cmpflg,@r4
             **** ERROR   91
0648 FFFF  FFFF     413   fldbcd inv,f0
             **** ERROR   91
064C FFFF  FFFF     414   fldbcd inv,r4
             **** ERROR   91
0650 FFFF  FFFF     415   fldbcd inv,@r4
             **** ERROR   91
0654 FFFF  FFFF     416   fldbcd fov,f0
             **** ERROR   91
0658 FFFF  FFFF     417   fldbcd fov,r4
             **** ERROR   91
065C FFFF  FFFF     418   fldbcd fov,@r4
             **** ERROR   91
0660 FFFF  FFFF     419   fldbcd un,f0
             **** ERROR   91
0664 FFFF  FFFF     420   fldbcd un,r4
             **** ERROR   91
0668 FFFF  FFFF     421   fldbcd un,@r4
             **** ERROR   91
066C FFFF  FFFF     422   fldbcd dz,f0
             **** ERROR   91
0670 FFFF  FFFF     423   fldbcd dz,r4
             **** ERROR   91
0674 FFFF  FFFF     424   fldbcd dz,@r4
             **** ERROR   91
0678 FFFF  FFFF     425   fldbcd inx,f0
             **** ERROR   91
067C FFFF  FFFF     426   fldbcd inx,r4
             **** ERROR   91
0680 FFFF  FFFF     427   fldbcd inx,@r4
             **** ERROR   91
0684 FFFF  FFFF     428   fldbcd de,f0
             **** ERROR   91
0688 FFFF  FFFF     429   fldbcd de,r4
             **** ERROR   91
068C FFFF  FFFF     430   fldbcd de,@r4
             **** ERROR   91
0690 FFFF  FFFF     431   fldbcd nan,f0
             **** ERROR   91
0694 FFFF  FFFF     432   fldbcd nan,r4
             **** ERROR   91
0698 FFFF  FFFF     433   fldbcd nan,@r4
             **** ERROR   91
069C FFFF  FFFF     434   fldbcd ix,f0
             **** ERROR   91
06A0 FFFF  FFFF     435   fldbcd ix,r4
             **** ERROR   91
06A4 FFFF  FFFF     436   fldbcd ix,@r4
             **** ERROR   91
06A8 FFFF  FFFF     437   fldbcd inv fov,f0
             **** ERROR   91
06AC FFFF  FFFF     438   fldbcd inv fov,r4
             **** ERROR   91
06B0 FFFF  FFFF     439   fldbcd inv fov,@r4
             **** ERROR   91
06B4 FFFF  FFFF     440   fldbcd un dz inx de nan ix,f0
             **** ERROR   91
06B8 FFFF  FFFF     441   fldbcd un dz inx de nan ix,r4
             **** ERROR   91
06BC FFFF  FFFF     442   fldbcd un dz inx de nan ix,@r4
             **** ERROR   91
06C0 FFFF  FFFF     443   fldbcd rn,f0
             **** ERROR   91
06C4 FFFF  FFFF     444   fldbcd rn,r4
             **** ERROR   91
06C8 FFFF  FFFF     445   fldbcd rn,@r4
             **** ERROR   91
06CC FFFF  FFFF     446   fldbcd rz,f0
             **** ERROR   91
06D0 FFFF  FFFF     447   fldbcd rz,r4
             **** ERROR   91
06D4 FFFF  FFFF     448   fldbcd rz,@r4
             **** ERROR   91
06D8 FFFF  FFFF     449   fldbcd rp,f0
             **** ERROR   91
06DC FFFF  FFFF     450   fldbcd rp,r4
             **** ERROR   91
06E0 FFFF  FFFF     451   fldbcd rp,@r4
             **** ERROR   91
06E4 FFFF  FFFF     452   fldbcd rm,f0
             **** ERROR   91
06E8 FFFF  FFFF     453   fldbcd rm,r4
             **** ERROR   91
06EC FFFF  FFFF     454   fldbcd rm,@r4
             **** ERROR   91
06F0 FFFF  FFFF     455   fldbcd aff,f0
             **** ERROR   91
06F4 FFFF  FFFF     456   fldbcd aff,r4
             **** ERROR   91
06F8 FFFF  FFFF     457   fldbcd aff,@r4
             **** ERROR   91
06FC FFFF  FFFF     458   fldbcd proj,f0
             **** ERROR   91
0700 FFFF  FFFF     459   fldbcd proj,r4
             **** ERROR   91
0704 FFFF  FFFF     460   fldbcd proj,@r4
             **** ERROR   91
0708 FFFF  FFFF     461   fldbcd rn aff,f0
             **** ERROR   91
070C FFFF  FFFF     462   fldbcd rn aff,r4
             **** ERROR   91
0710 FFFF  FFFF     463   fldbcd rn aff,@r4
             **** ERROR   91
0714 FFFF  FFFF     464   fldbcd dbl,f0
             **** ERROR   91
0718 FFFF  FFFF     465   fldbcd dbl,r4
             **** ERROR   91
071C FFFF  FFFF     466   fldbcd dbl,@r4
             **** ERROR   91
0720 FFFF  FFFF     467   fldbcd sgl,f0
             **** ERROR   91
0724 FFFF  FFFF     468   fldbcd sgl,r4
             **** ERROR   91
0728 FFFF  FFFF     469   fldbcd sgl,@r4
             **** ERROR   91
072C FFFF  FFFF     470   fldbcd flags,f0
             **** ERROR   91
0730 FFFF  FFFF     471   fldbcd flags,r4
             **** ERROR   91
0734 FFFF  FFFF     472   fldbcd flags,@r4
             **** ERROR   91
0738 4F0C  8014     473   fldbcd other,f0
073C 8100' 0000' 
0740 FFFF  FFFF     474   fldbcd other,r4
             **** ERROR   91
0744 FFFF  FFFF     475   fldbcd other,@r4
             **** ERROR   91
0748 FFFF  FFFF     476   fldbcd #2,f0
             **** ERROR   91
074C FFFF  FFFF     477   fldbcd #2,r4
             **** ERROR   91
0750 FFFF  FFFF     478   fldbcd #2,@r4
             **** ERROR   91
0754 FFFF  FFFF     479   fldbcd rr4,f0
             **** ERROR   91
0758 FFFF  FFFF     480   fldbcd rr4,r4
             **** ERROR   91
075C FFFF  FFFF     481   fldbcd rr4,@r4
             **** ERROR   91
0760 FFFF  FFFF     482   fldbcd rh4,f0
             **** ERROR   91
0764 FFFF  FFFF     483   fldbcd rh4,r4
             **** ERROR   91
0768 FFFF  FFFF     484   fldbcd rh4,@r4
             **** ERROR   91
076C 4F4C  8014     485   fldbcd other(r4),f0
0770 8100' 0000' 
0774 FFFF  FFFF     486   fldbcd other(r4),r4
             **** ERROR   91
0778 FFFF  FFFF     487   fldbcd other(r4),@r4
             **** ERROR   91
077C FFFF  FFFF     488   fldbcd r4(#2),f0
             **** ERROR   92
             **** ERROR   91
0780 FFFF  FFFF     489   fldbcd r4(#2),r4
             **** ERROR   92
             **** ERROR   91
0784 FFFF  FFFF     490   fldbcd r4(#2),@r4
             **** ERROR   92
             **** ERROR   91
0788 FFFF  FFFF     491   fldbcd r4(r5),f0
             **** ERROR   92
             **** ERROR   91
078C FFFF  FFFF     492   fldbcd r4(r5),r4
             **** ERROR   92
             **** ERROR   91
0790 FFFF  FFFF     493   fldbcd r4(r5),@r4
             **** ERROR   92
             **** ERROR   91
0794 FFFF  FFFF     494   fldbcd f0,f1,f2
             **** ERROR   91
0798 FFFF  FFFF     495   fldbcd f0,@r4,#2
             **** ERROR   91
079C FFFF  FFFF     496   fldbcd f0,r4,#4
             **** ERROR   91
07A0 FFFF  FFFF     497   fldbcd @r4,f0,#2
             **** ERROR   91
                    498 fwd:
07A4 9E08           499   ret
07A6 04  
07A6                500 END tproc
                    501 END t

 488 errors
Assembly complete
