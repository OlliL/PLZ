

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
0000 FFFF  FFFF      15   fldil
             **** ERROR   91
0004 FFFF  FFFF      16   fldil f0
             **** ERROR   91
0008 FFFF  FFFF      17   fldil f7
             **** ERROR   91
000C FFFF  FFFF      18   fldil ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fldil ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fldil r4
             **** ERROR   91
0018 FFFF  FFFF      21   fldil rr4
             **** ERROR   91
001C FFFF  FFFF      22   fldil rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fldil rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fldil @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fldil @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fldil #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fldil #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fldil #2
             **** ERROR   91
0038 FFFF  FFFF      29   fldil other
             **** ERROR   91
003C FFFF  FFFF      30   fldil other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fldil r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fldil r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fldil |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fldil scon
             **** ERROR   91
0050 FFFF  FFFF      35   fldil pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fldil pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fldil traps
             **** ERROR   91
005C FFFF  FFFF      38   fldil fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fldil user
             **** ERROR   91
0064 FFFF  FFFF      40   fldil fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fldil fop2
             **** ERROR   91
006C FFFF  FFFF      42   fldil ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fldil invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fldil intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fldil sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fldil cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fldil inv
             **** ERROR   91
0084 FFFF  FFFF      48   fldil fov
             **** ERROR   91
0088 FFFF  FFFF      49   fldil un
             **** ERROR   91
008C FFFF  FFFF      50   fldil dz
             **** ERROR   91
0090 FFFF  FFFF      51   fldil inx
             **** ERROR   91
0094 FFFF  FFFF      52   fldil de
             **** ERROR   91
0098 FFFF  FFFF      53   fldil nan
             **** ERROR   91
009C FFFF  FFFF      54   fldil ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fldil inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fldil un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fldil rn
             **** ERROR   91
00AC FFFF  FFFF      58   fldil rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fldil rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fldil rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fldil aff
             **** ERROR   91
00BC FFFF  FFFF      62   fldil proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fldil rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fldil dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fldil sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fldil flags
             **** ERROR   91
00D0 FFFF  FFFF      67   fldil f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      68   fldil f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      69   fldil f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fldil f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      71   fldil f0,r4
             **** ERROR   91
00E4 8F08  8421      72   fldil f0,rr4
00E8 FFFF  FFFF      73   fldil f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fldil f0,rq4
             **** ERROR   91
00F0 0F44  8021      75   fldil f0,@r4
00F4 8F08  8421      76   fldil f0,@rr4
             **** ERROR   92
00F8 FFFF  FFFF      77   fldil f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fldil f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fldil f0,#2
             **** ERROR   91
0104 4F04  8021      80   fldil f0,other
0108 0000' 
010A 4F44  8021      81   fldil f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fldil f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fldil f0,r4(r5)
             **** ERROR   91
0118 4F04  8021      84   fldil f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fldil f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fldil f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fldil f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fldil f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fldil f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fldil f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fldil f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fldil f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fldil f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fldil f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fldil f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fldil f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fldil f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fldil f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fldil f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fldil f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fldil f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fldil f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fldil f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fldil f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fldil f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fldil f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fldil f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fldil f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fldil f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fldil f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fldil f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fldil f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fldil f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fldil f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fldil f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fldil f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fldil f0,flags
             **** ERROR   91
01A0 FFFF  FFFF     118   fldil f7,f0
             **** ERROR   91
01A4 FFFF  FFFF     119   fldil f7,f7
             **** ERROR   91
01A8 FFFF  FFFF     120   fldil f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fldil f7,ff6
             **** ERROR   91
01B0 FFFF  FFFF     122   fldil f7,r4
             **** ERROR   91
01B4 8F78  8421     123   fldil f7,rr4
01B8 FFFF  FFFF     124   fldil f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fldil f7,rq4
             **** ERROR   91
01C0 0F44  8721     126   fldil f7,@r4
01C4 8F78  8421     127   fldil f7,@rr4
             **** ERROR   92
01C8 FFFF  FFFF     128   fldil f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fldil f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fldil f7,#2
             **** ERROR   91
01D4 4F04  8721     131   fldil f7,other
01D8 0000' 
01DA 4F44  8721     132   fldil f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fldil f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fldil f7,r4(r5)
             **** ERROR   91
01E8 4F04  8721     135   fldil f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fldil f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fldil f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fldil f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fldil f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fldil f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fldil f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fldil f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fldil f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fldil f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fldil f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fldil f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fldil f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fldil f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fldil f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fldil f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fldil f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fldil f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fldil f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fldil f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fldil f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fldil f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fldil f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fldil f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fldil f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fldil f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fldil f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fldil f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fldil f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fldil f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fldil f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fldil f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fldil f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fldil f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fldil ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fldil ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fldil ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fldil ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fldil ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fldil ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fldil ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fldil ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fldil ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fldil ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fldil ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fldil ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fldil ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fldil ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fldil ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fldil ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fldil ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fldil ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fldil ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fldil ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fldil ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fldil ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fldil ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fldil ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fldil ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fldil ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fldil ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fldil ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fldil ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fldil ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fldil ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fldil ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fldil ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fldil ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fldil ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fldil ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fldil ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fldil ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fldil ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fldil ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fldil ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fldil ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fldil ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fldil ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fldil ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fldil ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fldil ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fldil ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fldil ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fldil ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fldil ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fldil ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fldil ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fldil ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fldil ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fldil ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fldil ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fldil ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fldil ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fldil ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fldil ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fldil ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fldil ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fldil ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fldil ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fldil ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fldil ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fldil ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fldil ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fldil ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fldil ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fldil ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fldil ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fldil ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fldil ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fldil ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fldil ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fldil ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fldil ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fldil ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fldil ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fldil ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fldil ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fldil ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fldil ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fldil ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fldil ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fldil ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fldil ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fldil ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fldil ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fldil ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fldil ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fldil ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fldil ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fldil ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fldil ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fldil ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fldil ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fldil ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fldil ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fldil ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fldil r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fldil r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fldil r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fldil r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fldil r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fldil r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fldil r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fldil r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fldil r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fldil r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fldil r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fldil r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fldil r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fldil r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fldil r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fldil r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fldil r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fldil r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fldil r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fldil r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fldil r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fldil r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fldil r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fldil r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fldil r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fldil r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fldil r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fldil r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fldil r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fldil r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fldil r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fldil r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fldil r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fldil r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fldil r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fldil r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fldil r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fldil r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fldil r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fldil r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fldil r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fldil r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fldil r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fldil r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fldil r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fldil r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fldil r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fldil r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fldil r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fldil r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fldil r4,flags
             **** ERROR   91
04D4 0F4C  8021     322   fldil @r4,f0
04D8 0F4C  8721     323   fldil @r4,f7
04DC FFFF  FFFF     324   fldil @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fldil @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fldil @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fldil @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fldil @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fldil @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fldil @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fldil @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fldil @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fldil @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fldil @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fldil @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fldil @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fldil @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fldil @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fldil @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fldil @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fldil @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fldil @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fldil @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fldil @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fldil @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fldil @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fldil @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fldil @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fldil @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fldil @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fldil @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fldil @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fldil @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fldil @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fldil @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fldil @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fldil @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fldil @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fldil @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fldil @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fldil @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fldil @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fldil @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fldil @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fldil @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fldil @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fldil @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fldil @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fldil @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fldil @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fldil @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fldil @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fldil scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fldil scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fldil scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fldil pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fldil pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fldil pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fldil pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fldil pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fldil pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fldil traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fldil traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fldil traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fldil fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fldil fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fldil fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fldil user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fldil user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fldil user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fldil fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fldil fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fldil fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fldil fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fldil fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fldil fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fldil ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fldil ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fldil ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fldil invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fldil invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fldil invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fldil intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fldil intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fldil intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fldil sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fldil sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fldil sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fldil cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fldil cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fldil cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fldil inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fldil inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fldil inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fldil fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fldil fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fldil fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fldil un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fldil un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fldil un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fldil dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fldil dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fldil dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fldil inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fldil inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fldil inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fldil de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fldil de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fldil de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fldil nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fldil nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fldil nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fldil ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fldil ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fldil ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fldil inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fldil inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fldil inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fldil un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fldil un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fldil un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fldil rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fldil rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fldil rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fldil rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fldil rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fldil rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fldil rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fldil rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fldil rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fldil rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fldil rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fldil rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fldil aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fldil aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fldil aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fldil proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fldil proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fldil proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fldil rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fldil rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fldil rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fldil dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fldil dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fldil dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fldil sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fldil sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fldil sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fldil flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fldil flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fldil flags,@r4
             **** ERROR   91
072C 4F0C  8021     472   fldil other,f0
0730 0000' 
0732 FFFF  FFFF     473   fldil other,r4
             **** ERROR   91
0736 FFFF  FFFF     474   fldil other,@r4
             **** ERROR   91
073A FFFF  FFFF     475   fldil #2,f0
             **** ERROR   91
073E FFFF  FFFF     476   fldil #2,r4
             **** ERROR   91
0742 FFFF  FFFF     477   fldil #2,@r4
             **** ERROR   91
0746 8F00  8421     478   fldil rr4,f0
074A FFFF  FFFF     479   fldil rr4,r4
             **** ERROR   91
074E FFFF  FFFF     480   fldil rr4,@r4
             **** ERROR   91
0752 FFFF  FFFF     481   fldil rh4,f0
             **** ERROR   91
0756 FFFF  FFFF     482   fldil rh4,r4
             **** ERROR   91
075A FFFF  FFFF     483   fldil rh4,@r4
             **** ERROR   91
075E 4F4C  8021     484   fldil other(r4),f0
0762 0000' 
0764 FFFF  FFFF     485   fldil other(r4),r4
             **** ERROR   91
0768 FFFF  FFFF     486   fldil other(r4),@r4
             **** ERROR   91
076C FFFF  FFFF     487   fldil r4(#2),f0
             **** ERROR   91
0770 FFFF  FFFF     488   fldil r4(#2),r4
             **** ERROR   91
0774 FFFF  FFFF     489   fldil r4(#2),@r4
             **** ERROR   91
0778 FFFF  FFFF     490   fldil r4(r5),f0
             **** ERROR   91
077C FFFF  FFFF     491   fldil r4(r5),r4
             **** ERROR   91
0780 FFFF  FFFF     492   fldil r4(r5),@r4
             **** ERROR   91
0784 FFFF  FFFF     493   fldil f0,f1,f2
             **** ERROR   91
0788 FFFF  FFFF     494   fldil f0,@r4,#2
             **** ERROR   91
078C FFFF  FFFF     495   fldil f0,r4,#4
             **** ERROR   91
0790 FFFF  FFFF     496   fldil @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0794 9E08           498   ret
0796 01  
079A                499 END tproc
                    500 END t

 481 errors
Assembly complete
