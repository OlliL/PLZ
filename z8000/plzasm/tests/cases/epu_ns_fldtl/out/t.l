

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
0000 FFFF  FFFF      15   fldtl
             **** ERROR   91
0004 FFFF  FFFF      16   fldtl f0
             **** ERROR   91
0008 FFFF  FFFF      17   fldtl f7
             **** ERROR   91
000C FFFF  FFFF      18   fldtl ff0
             **** ERROR   91
0010 FFFF  FFFF      19   fldtl ff6
             **** ERROR   91
0014 FFFF  FFFF      20   fldtl r4
             **** ERROR   91
0018 FFFF  FFFF      21   fldtl rr4
             **** ERROR   91
001C FFFF  FFFF      22   fldtl rh4
             **** ERROR   91
0020 FFFF  FFFF      23   fldtl rq4
             **** ERROR   91
0024 FFFF  FFFF      24   fldtl @r4
             **** ERROR   91
0028 FFFF  FFFF      25   fldtl @rr4
             **** ERROR   92
             **** ERROR   91
002C FFFF  FFFF      26   fldtl #%4120
             **** ERROR   91
0030 FFFF  FFFF      27   fldtl #%41200000
             **** ERROR   91
0034 FFFF  FFFF      28   fldtl #2
             **** ERROR   91
0038 FFFF  FFFF      29   fldtl other
             **** ERROR   91
003C FFFF  FFFF      30   fldtl other(r4)
             **** ERROR   91
0040 FFFF  FFFF      31   fldtl r4(#2)
             **** ERROR   91
0044 FFFF  FFFF      32   fldtl r4(r5)
             **** ERROR   91
0048 FFFF  FFFF      33   fldtl |other|
             **** ERROR  170
             **** ERROR   91
004C FFFF  FFFF      34   fldtl scon
             **** ERROR   91
0050 FFFF  FFFF      35   fldtl pc1
             **** ERROR   91
0054 FFFF  FFFF      36   fldtl pc2
             **** ERROR   91
0058 FFFF  FFFF      37   fldtl traps
             **** ERROR   91
005C FFFF  FFFF      38   fldtl fflags
             **** ERROR   91
0060 FFFF  FFFF      39   fldtl user
             **** ERROR   91
0064 FFFF  FFFF      40   fldtl fop1
             **** ERROR   91
0068 FFFF  FFFF      41   fldtl fop2
             **** ERROR   91
006C FFFF  FFFF      42   fldtl ouflg
             **** ERROR   91
0070 FFFF  FFFF      43   fldtl invflg
             **** ERROR   91
0074 FFFF  FFFF      44   fldtl intflg
             **** ERROR   91
0078 FFFF  FFFF      45   fldtl sysflg
             **** ERROR   91
007C FFFF  FFFF      46   fldtl cmpflg
             **** ERROR   91
0080 FFFF  FFFF      47   fldtl inv
             **** ERROR   91
0084 FFFF  FFFF      48   fldtl fov
             **** ERROR   91
0088 FFFF  FFFF      49   fldtl un
             **** ERROR   91
008C FFFF  FFFF      50   fldtl dz
             **** ERROR   91
0090 FFFF  FFFF      51   fldtl inx
             **** ERROR   91
0094 FFFF  FFFF      52   fldtl de
             **** ERROR   91
0098 FFFF  FFFF      53   fldtl nan
             **** ERROR   91
009C FFFF  FFFF      54   fldtl ix
             **** ERROR   91
00A0 FFFF  FFFF      55   fldtl inv fov
             **** ERROR   91
00A4 FFFF  FFFF      56   fldtl un dz inx de nan ix
             **** ERROR   91
00A8 FFFF  FFFF      57   fldtl rn
             **** ERROR   91
00AC FFFF  FFFF      58   fldtl rz
             **** ERROR   91
00B0 FFFF  FFFF      59   fldtl rp
             **** ERROR   91
00B4 FFFF  FFFF      60   fldtl rm
             **** ERROR   91
00B8 FFFF  FFFF      61   fldtl aff
             **** ERROR   91
00BC FFFF  FFFF      62   fldtl proj
             **** ERROR   91
00C0 FFFF  FFFF      63   fldtl rn aff
             **** ERROR   91
00C4 FFFF  FFFF      64   fldtl dbl
             **** ERROR   91
00C8 FFFF  FFFF      65   fldtl sgl
             **** ERROR   91
00CC FFFF  FFFF      66   fldtl flags
             **** ERROR   91
00D0 FFFF  FFFF      67   fldtl f0,f0
             **** ERROR   91
00D4 FFFF  FFFF      68   fldtl f0,f7
             **** ERROR   91
00D8 FFFF  FFFF      69   fldtl f0,ff0
             **** ERROR   91
00DC FFFF  FFFF      70   fldtl f0,ff6
             **** ERROR   91
00E0 FFFF  FFFF      71   fldtl f0,r4
             **** ERROR   91
00E4 8F08  8441      72   fldtl f0,rr4
00E8 FFFF  FFFF      73   fldtl f0,rh4
             **** ERROR   91
00EC FFFF  FFFF      74   fldtl f0,rq4
             **** ERROR   91
00F0 0F44  8041      75   fldtl f0,@r4
00F4 8F08  8441      76   fldtl f0,@rr4
             **** ERROR   92
00F8 FFFF  FFFF      77   fldtl f0,#%4120
             **** ERROR   91
00FC FFFF  FFFF      78   fldtl f0,#%41200000
             **** ERROR   91
0100 FFFF  FFFF      79   fldtl f0,#2
             **** ERROR   91
0104 4F04  8041      80   fldtl f0,other
0108 0000' 
010A 4F44  8041      81   fldtl f0,other(r4)
010E 0000' 
0110 FFFF  FFFF      82   fldtl f0,r4(#2)
             **** ERROR   91
0114 FFFF  FFFF      83   fldtl f0,r4(r5)
             **** ERROR   91
0118 4F04  8041      84   fldtl f0,|other|
             **** ERROR  170
             **** ERROR   92
011C FFFF  FFFF      85   fldtl f0,scon
             **** ERROR   91
0120 FFFF  FFFF      86   fldtl f0,pc1
             **** ERROR   91
0124 FFFF  FFFF      87   fldtl f0,pc2
             **** ERROR   91
0128 FFFF  FFFF      88   fldtl f0,traps
             **** ERROR   91
012C FFFF  FFFF      89   fldtl f0,fflags
             **** ERROR   91
0130 FFFF  FFFF      90   fldtl f0,user
             **** ERROR   91
0134 FFFF  FFFF      91   fldtl f0,fop1
             **** ERROR   91
0138 FFFF  FFFF      92   fldtl f0,fop2
             **** ERROR   91
013C FFFF  FFFF      93   fldtl f0,ouflg
             **** ERROR   91
0140 FFFF  FFFF      94   fldtl f0,invflg
             **** ERROR   91
0144 FFFF  FFFF      95   fldtl f0,intflg
             **** ERROR   91
0148 FFFF  FFFF      96   fldtl f0,sysflg
             **** ERROR   91
014C FFFF  FFFF      97   fldtl f0,cmpflg
             **** ERROR   91
0150 FFFF  FFFF      98   fldtl f0,inv
             **** ERROR   91
0154 FFFF  FFFF      99   fldtl f0,fov
             **** ERROR   91
0158 FFFF  FFFF     100   fldtl f0,un
             **** ERROR   91
015C FFFF  FFFF     101   fldtl f0,dz
             **** ERROR   91
0160 FFFF  FFFF     102   fldtl f0,inx
             **** ERROR   91
0164 FFFF  FFFF     103   fldtl f0,de
             **** ERROR   91
0168 FFFF  FFFF     104   fldtl f0,nan
             **** ERROR   91
016C FFFF  FFFF     105   fldtl f0,ix
             **** ERROR   91
0170 FFFF  FFFF     106   fldtl f0,inv fov
             **** ERROR   91
0174 FFFF  FFFF     107   fldtl f0,un dz inx de nan ix
             **** ERROR   91
0178 FFFF  FFFF     108   fldtl f0,rn
             **** ERROR   91
017C FFFF  FFFF     109   fldtl f0,rz
             **** ERROR   91
0180 FFFF  FFFF     110   fldtl f0,rp
             **** ERROR   91
0184 FFFF  FFFF     111   fldtl f0,rm
             **** ERROR   91
0188 FFFF  FFFF     112   fldtl f0,aff
             **** ERROR   91
018C FFFF  FFFF     113   fldtl f0,proj
             **** ERROR   91
0190 FFFF  FFFF     114   fldtl f0,rn aff
             **** ERROR   91
0194 FFFF  FFFF     115   fldtl f0,dbl
             **** ERROR   91
0198 FFFF  FFFF     116   fldtl f0,sgl
             **** ERROR   91
019C FFFF  FFFF     117   fldtl f0,flags
             **** ERROR   91
01A0 FFFF  FFFF     118   fldtl f7,f0
             **** ERROR   91
01A4 FFFF  FFFF     119   fldtl f7,f7
             **** ERROR   91
01A8 FFFF  FFFF     120   fldtl f7,ff0
             **** ERROR   91
01AC FFFF  FFFF     121   fldtl f7,ff6
             **** ERROR   91
01B0 FFFF  FFFF     122   fldtl f7,r4
             **** ERROR   91
01B4 8F78  8441     123   fldtl f7,rr4
01B8 FFFF  FFFF     124   fldtl f7,rh4
             **** ERROR   91
01BC FFFF  FFFF     125   fldtl f7,rq4
             **** ERROR   91
01C0 0F44  8741     126   fldtl f7,@r4
01C4 8F78  8441     127   fldtl f7,@rr4
             **** ERROR   92
01C8 FFFF  FFFF     128   fldtl f7,#%4120
             **** ERROR   91
01CC FFFF  FFFF     129   fldtl f7,#%41200000
             **** ERROR   91
01D0 FFFF  FFFF     130   fldtl f7,#2
             **** ERROR   91
01D4 4F04  8741     131   fldtl f7,other
01D8 0000' 
01DA 4F44  8741     132   fldtl f7,other(r4)
01DE 0000' 
01E0 FFFF  FFFF     133   fldtl f7,r4(#2)
             **** ERROR   91
01E4 FFFF  FFFF     134   fldtl f7,r4(r5)
             **** ERROR   91
01E8 4F04  8741     135   fldtl f7,|other|
             **** ERROR  170
             **** ERROR   92
01EC FFFF  FFFF     136   fldtl f7,scon
             **** ERROR   91
01F0 FFFF  FFFF     137   fldtl f7,pc1
             **** ERROR   91
01F4 FFFF  FFFF     138   fldtl f7,pc2
             **** ERROR   91
01F8 FFFF  FFFF     139   fldtl f7,traps
             **** ERROR   91
01FC FFFF  FFFF     140   fldtl f7,fflags
             **** ERROR   91
0200 FFFF  FFFF     141   fldtl f7,user
             **** ERROR   91
0204 FFFF  FFFF     142   fldtl f7,fop1
             **** ERROR   91
0208 FFFF  FFFF     143   fldtl f7,fop2
             **** ERROR   91
020C FFFF  FFFF     144   fldtl f7,ouflg
             **** ERROR   91
0210 FFFF  FFFF     145   fldtl f7,invflg
             **** ERROR   91
0214 FFFF  FFFF     146   fldtl f7,intflg
             **** ERROR   91
0218 FFFF  FFFF     147   fldtl f7,sysflg
             **** ERROR   91
021C FFFF  FFFF     148   fldtl f7,cmpflg
             **** ERROR   91
0220 FFFF  FFFF     149   fldtl f7,inv
             **** ERROR   91
0224 FFFF  FFFF     150   fldtl f7,fov
             **** ERROR   91
0228 FFFF  FFFF     151   fldtl f7,un
             **** ERROR   91
022C FFFF  FFFF     152   fldtl f7,dz
             **** ERROR   91
0230 FFFF  FFFF     153   fldtl f7,inx
             **** ERROR   91
0234 FFFF  FFFF     154   fldtl f7,de
             **** ERROR   91
0238 FFFF  FFFF     155   fldtl f7,nan
             **** ERROR   91
023C FFFF  FFFF     156   fldtl f7,ix
             **** ERROR   91
0240 FFFF  FFFF     157   fldtl f7,inv fov
             **** ERROR   91
0244 FFFF  FFFF     158   fldtl f7,un dz inx de nan ix
             **** ERROR   91
0248 FFFF  FFFF     159   fldtl f7,rn
             **** ERROR   91
024C FFFF  FFFF     160   fldtl f7,rz
             **** ERROR   91
0250 FFFF  FFFF     161   fldtl f7,rp
             **** ERROR   91
0254 FFFF  FFFF     162   fldtl f7,rm
             **** ERROR   91
0258 FFFF  FFFF     163   fldtl f7,aff
             **** ERROR   91
025C FFFF  FFFF     164   fldtl f7,proj
             **** ERROR   91
0260 FFFF  FFFF     165   fldtl f7,rn aff
             **** ERROR   91
0264 FFFF  FFFF     166   fldtl f7,dbl
             **** ERROR   91
0268 FFFF  FFFF     167   fldtl f7,sgl
             **** ERROR   91
026C FFFF  FFFF     168   fldtl f7,flags
             **** ERROR   91
0270 FFFF  FFFF     169   fldtl ff0,f0
             **** ERROR   91
0274 FFFF  FFFF     170   fldtl ff0,f7
             **** ERROR   91
0278 FFFF  FFFF     171   fldtl ff0,ff0
             **** ERROR   91
027C FFFF  FFFF     172   fldtl ff0,ff6
             **** ERROR   91
0280 FFFF  FFFF     173   fldtl ff0,r4
             **** ERROR   91
0284 FFFF  FFFF     174   fldtl ff0,rr4
             **** ERROR   91
0288 FFFF  FFFF     175   fldtl ff0,rh4
             **** ERROR   91
028C FFFF  FFFF     176   fldtl ff0,rq4
             **** ERROR   91
0290 FFFF  FFFF     177   fldtl ff0,@r4
             **** ERROR   91
0294 FFFF  FFFF     178   fldtl ff0,@rr4
             **** ERROR   92
             **** ERROR   91
0298 FFFF  FFFF     179   fldtl ff0,#%4120
             **** ERROR   91
029C FFFF  FFFF     180   fldtl ff0,#%41200000
             **** ERROR   91
02A0 FFFF  FFFF     181   fldtl ff0,#2
             **** ERROR   91
02A4 FFFF  FFFF     182   fldtl ff0,other
             **** ERROR   91
02A8 FFFF  FFFF     183   fldtl ff0,other(r4)
             **** ERROR   91
02AC FFFF  FFFF     184   fldtl ff0,r4(#2)
             **** ERROR   91
02B0 FFFF  FFFF     185   fldtl ff0,r4(r5)
             **** ERROR   91
02B4 FFFF  FFFF     186   fldtl ff0,|other|
             **** ERROR  170
             **** ERROR   91
02B8 FFFF  FFFF     187   fldtl ff0,scon
             **** ERROR   91
02BC FFFF  FFFF     188   fldtl ff0,pc1
             **** ERROR   91
02C0 FFFF  FFFF     189   fldtl ff0,pc2
             **** ERROR   91
02C4 FFFF  FFFF     190   fldtl ff0,traps
             **** ERROR   91
02C8 FFFF  FFFF     191   fldtl ff0,fflags
             **** ERROR   91
02CC FFFF  FFFF     192   fldtl ff0,user
             **** ERROR   91
02D0 FFFF  FFFF     193   fldtl ff0,fop1
             **** ERROR   91
02D4 FFFF  FFFF     194   fldtl ff0,fop2
             **** ERROR   91
02D8 FFFF  FFFF     195   fldtl ff0,ouflg
             **** ERROR   91
02DC FFFF  FFFF     196   fldtl ff0,invflg
             **** ERROR   91
02E0 FFFF  FFFF     197   fldtl ff0,intflg
             **** ERROR   91
02E4 FFFF  FFFF     198   fldtl ff0,sysflg
             **** ERROR   91
02E8 FFFF  FFFF     199   fldtl ff0,cmpflg
             **** ERROR   91
02EC FFFF  FFFF     200   fldtl ff0,inv
             **** ERROR   91
02F0 FFFF  FFFF     201   fldtl ff0,fov
             **** ERROR   91
02F4 FFFF  FFFF     202   fldtl ff0,un
             **** ERROR   91
02F8 FFFF  FFFF     203   fldtl ff0,dz
             **** ERROR   91
02FC FFFF  FFFF     204   fldtl ff0,inx
             **** ERROR   91
0300 FFFF  FFFF     205   fldtl ff0,de
             **** ERROR   91
0304 FFFF  FFFF     206   fldtl ff0,nan
             **** ERROR   91
0308 FFFF  FFFF     207   fldtl ff0,ix
             **** ERROR   91
030C FFFF  FFFF     208   fldtl ff0,inv fov
             **** ERROR   91
0310 FFFF  FFFF     209   fldtl ff0,un dz inx de nan ix
             **** ERROR   91
0314 FFFF  FFFF     210   fldtl ff0,rn
             **** ERROR   91
0318 FFFF  FFFF     211   fldtl ff0,rz
             **** ERROR   91
031C FFFF  FFFF     212   fldtl ff0,rp
             **** ERROR   91
0320 FFFF  FFFF     213   fldtl ff0,rm
             **** ERROR   91
0324 FFFF  FFFF     214   fldtl ff0,aff
             **** ERROR   91
0328 FFFF  FFFF     215   fldtl ff0,proj
             **** ERROR   91
032C FFFF  FFFF     216   fldtl ff0,rn aff
             **** ERROR   91
0330 FFFF  FFFF     217   fldtl ff0,dbl
             **** ERROR   91
0334 FFFF  FFFF     218   fldtl ff0,sgl
             **** ERROR   91
0338 FFFF  FFFF     219   fldtl ff0,flags
             **** ERROR   91
033C FFFF  FFFF     220   fldtl ff6,f0
             **** ERROR   91
0340 FFFF  FFFF     221   fldtl ff6,f7
             **** ERROR   91
0344 FFFF  FFFF     222   fldtl ff6,ff0
             **** ERROR   91
0348 FFFF  FFFF     223   fldtl ff6,ff6
             **** ERROR   91
034C FFFF  FFFF     224   fldtl ff6,r4
             **** ERROR   91
0350 FFFF  FFFF     225   fldtl ff6,rr4
             **** ERROR   91
0354 FFFF  FFFF     226   fldtl ff6,rh4
             **** ERROR   91
0358 FFFF  FFFF     227   fldtl ff6,rq4
             **** ERROR   91
035C FFFF  FFFF     228   fldtl ff6,@r4
             **** ERROR   91
0360 FFFF  FFFF     229   fldtl ff6,@rr4
             **** ERROR   92
             **** ERROR   91
0364 FFFF  FFFF     230   fldtl ff6,#%4120
             **** ERROR   91
0368 FFFF  FFFF     231   fldtl ff6,#%41200000
             **** ERROR   91
036C FFFF  FFFF     232   fldtl ff6,#2
             **** ERROR   91
0370 FFFF  FFFF     233   fldtl ff6,other
             **** ERROR   91
0374 FFFF  FFFF     234   fldtl ff6,other(r4)
             **** ERROR   91
0378 FFFF  FFFF     235   fldtl ff6,r4(#2)
             **** ERROR   91
037C FFFF  FFFF     236   fldtl ff6,r4(r5)
             **** ERROR   91
0380 FFFF  FFFF     237   fldtl ff6,|other|
             **** ERROR  170
             **** ERROR   91
0384 FFFF  FFFF     238   fldtl ff6,scon
             **** ERROR   91
0388 FFFF  FFFF     239   fldtl ff6,pc1
             **** ERROR   91
038C FFFF  FFFF     240   fldtl ff6,pc2
             **** ERROR   91
0390 FFFF  FFFF     241   fldtl ff6,traps
             **** ERROR   91
0394 FFFF  FFFF     242   fldtl ff6,fflags
             **** ERROR   91
0398 FFFF  FFFF     243   fldtl ff6,user
             **** ERROR   91
039C FFFF  FFFF     244   fldtl ff6,fop1
             **** ERROR   91
03A0 FFFF  FFFF     245   fldtl ff6,fop2
             **** ERROR   91
03A4 FFFF  FFFF     246   fldtl ff6,ouflg
             **** ERROR   91
03A8 FFFF  FFFF     247   fldtl ff6,invflg
             **** ERROR   91
03AC FFFF  FFFF     248   fldtl ff6,intflg
             **** ERROR   91
03B0 FFFF  FFFF     249   fldtl ff6,sysflg
             **** ERROR   91
03B4 FFFF  FFFF     250   fldtl ff6,cmpflg
             **** ERROR   91
03B8 FFFF  FFFF     251   fldtl ff6,inv
             **** ERROR   91
03BC FFFF  FFFF     252   fldtl ff6,fov
             **** ERROR   91
03C0 FFFF  FFFF     253   fldtl ff6,un
             **** ERROR   91
03C4 FFFF  FFFF     254   fldtl ff6,dz
             **** ERROR   91
03C8 FFFF  FFFF     255   fldtl ff6,inx
             **** ERROR   91
03CC FFFF  FFFF     256   fldtl ff6,de
             **** ERROR   91
03D0 FFFF  FFFF     257   fldtl ff6,nan
             **** ERROR   91
03D4 FFFF  FFFF     258   fldtl ff6,ix
             **** ERROR   91
03D8 FFFF  FFFF     259   fldtl ff6,inv fov
             **** ERROR   91
03DC FFFF  FFFF     260   fldtl ff6,un dz inx de nan ix
             **** ERROR   91
03E0 FFFF  FFFF     261   fldtl ff6,rn
             **** ERROR   91
03E4 FFFF  FFFF     262   fldtl ff6,rz
             **** ERROR   91
03E8 FFFF  FFFF     263   fldtl ff6,rp
             **** ERROR   91
03EC FFFF  FFFF     264   fldtl ff6,rm
             **** ERROR   91
03F0 FFFF  FFFF     265   fldtl ff6,aff
             **** ERROR   91
03F4 FFFF  FFFF     266   fldtl ff6,proj
             **** ERROR   91
03F8 FFFF  FFFF     267   fldtl ff6,rn aff
             **** ERROR   91
03FC FFFF  FFFF     268   fldtl ff6,dbl
             **** ERROR   91
0400 FFFF  FFFF     269   fldtl ff6,sgl
             **** ERROR   91
0404 FFFF  FFFF     270   fldtl ff6,flags
             **** ERROR   91
0408 FFFF  FFFF     271   fldtl r4,f0
             **** ERROR   91
040C FFFF  FFFF     272   fldtl r4,f7
             **** ERROR   91
0410 FFFF  FFFF     273   fldtl r4,ff0
             **** ERROR   91
0414 FFFF  FFFF     274   fldtl r4,ff6
             **** ERROR   91
0418 FFFF  FFFF     275   fldtl r4,r4
             **** ERROR   91
041C FFFF  FFFF     276   fldtl r4,rr4
             **** ERROR   91
0420 FFFF  FFFF     277   fldtl r4,rh4
             **** ERROR   91
0424 FFFF  FFFF     278   fldtl r4,rq4
             **** ERROR   91
0428 FFFF  FFFF     279   fldtl r4,@r4
             **** ERROR   91
042C FFFF  FFFF     280   fldtl r4,@rr4
             **** ERROR   92
             **** ERROR   91
0430 FFFF  FFFF     281   fldtl r4,#%4120
             **** ERROR   91
0434 FFFF  FFFF     282   fldtl r4,#%41200000
             **** ERROR   91
0438 FFFF  FFFF     283   fldtl r4,#2
             **** ERROR   91
043C FFFF  FFFF     284   fldtl r4,other
             **** ERROR   91
0440 FFFF  FFFF     285   fldtl r4,other(r4)
             **** ERROR   91
0444 FFFF  FFFF     286   fldtl r4,r4(#2)
             **** ERROR   91
0448 FFFF  FFFF     287   fldtl r4,r4(r5)
             **** ERROR   91
044C FFFF  FFFF     288   fldtl r4,|other|
             **** ERROR  170
             **** ERROR   91
0450 FFFF  FFFF     289   fldtl r4,scon
             **** ERROR   91
0454 FFFF  FFFF     290   fldtl r4,pc1
             **** ERROR   91
0458 FFFF  FFFF     291   fldtl r4,pc2
             **** ERROR   91
045C FFFF  FFFF     292   fldtl r4,traps
             **** ERROR   91
0460 FFFF  FFFF     293   fldtl r4,fflags
             **** ERROR   91
0464 FFFF  FFFF     294   fldtl r4,user
             **** ERROR   91
0468 FFFF  FFFF     295   fldtl r4,fop1
             **** ERROR   91
046C FFFF  FFFF     296   fldtl r4,fop2
             **** ERROR   91
0470 FFFF  FFFF     297   fldtl r4,ouflg
             **** ERROR   91
0474 FFFF  FFFF     298   fldtl r4,invflg
             **** ERROR   91
0478 FFFF  FFFF     299   fldtl r4,intflg
             **** ERROR   91
047C FFFF  FFFF     300   fldtl r4,sysflg
             **** ERROR   91
0480 FFFF  FFFF     301   fldtl r4,cmpflg
             **** ERROR   91
0484 FFFF  FFFF     302   fldtl r4,inv
             **** ERROR   91
0488 FFFF  FFFF     303   fldtl r4,fov
             **** ERROR   91
048C FFFF  FFFF     304   fldtl r4,un
             **** ERROR   91
0490 FFFF  FFFF     305   fldtl r4,dz
             **** ERROR   91
0494 FFFF  FFFF     306   fldtl r4,inx
             **** ERROR   91
0498 FFFF  FFFF     307   fldtl r4,de
             **** ERROR   91
049C FFFF  FFFF     308   fldtl r4,nan
             **** ERROR   91
04A0 FFFF  FFFF     309   fldtl r4,ix
             **** ERROR   91
04A4 FFFF  FFFF     310   fldtl r4,inv fov
             **** ERROR   91
04A8 FFFF  FFFF     311   fldtl r4,un dz inx de nan ix
             **** ERROR   91
04AC FFFF  FFFF     312   fldtl r4,rn
             **** ERROR   91
04B0 FFFF  FFFF     313   fldtl r4,rz
             **** ERROR   91
04B4 FFFF  FFFF     314   fldtl r4,rp
             **** ERROR   91
04B8 FFFF  FFFF     315   fldtl r4,rm
             **** ERROR   91
04BC FFFF  FFFF     316   fldtl r4,aff
             **** ERROR   91
04C0 FFFF  FFFF     317   fldtl r4,proj
             **** ERROR   91
04C4 FFFF  FFFF     318   fldtl r4,rn aff
             **** ERROR   91
04C8 FFFF  FFFF     319   fldtl r4,dbl
             **** ERROR   91
04CC FFFF  FFFF     320   fldtl r4,sgl
             **** ERROR   91
04D0 FFFF  FFFF     321   fldtl r4,flags
             **** ERROR   91
04D4 0F4C  8041     322   fldtl @r4,f0
04D8 0F4C  8741     323   fldtl @r4,f7
04DC FFFF  FFFF     324   fldtl @r4,ff0
             **** ERROR   91
04E0 FFFF  FFFF     325   fldtl @r4,ff6
             **** ERROR   91
04E4 FFFF  FFFF     326   fldtl @r4,r4
             **** ERROR   91
04E8 FFFF  FFFF     327   fldtl @r4,rr4
             **** ERROR   91
04EC FFFF  FFFF     328   fldtl @r4,rh4
             **** ERROR   91
04F0 FFFF  FFFF     329   fldtl @r4,rq4
             **** ERROR   91
04F4 FFFF  FFFF     330   fldtl @r4,@r4
             **** ERROR   91
04F8 FFFF  FFFF     331   fldtl @r4,@rr4
             **** ERROR   92
             **** ERROR   91
04FC FFFF  FFFF     332   fldtl @r4,#%4120
             **** ERROR   91
0500 FFFF  FFFF     333   fldtl @r4,#%41200000
             **** ERROR   91
0504 FFFF  FFFF     334   fldtl @r4,#2
             **** ERROR   91
0508 FFFF  FFFF     335   fldtl @r4,other
             **** ERROR   91
050C FFFF  FFFF     336   fldtl @r4,other(r4)
             **** ERROR   91
0510 FFFF  FFFF     337   fldtl @r4,r4(#2)
             **** ERROR   91
0514 FFFF  FFFF     338   fldtl @r4,r4(r5)
             **** ERROR   91
0518 FFFF  FFFF     339   fldtl @r4,|other|
             **** ERROR  170
             **** ERROR   91
051C FFFF  FFFF     340   fldtl @r4,scon
             **** ERROR   91
0520 FFFF  FFFF     341   fldtl @r4,pc1
             **** ERROR   91
0524 FFFF  FFFF     342   fldtl @r4,pc2
             **** ERROR   91
0528 FFFF  FFFF     343   fldtl @r4,traps
             **** ERROR   91
052C FFFF  FFFF     344   fldtl @r4,fflags
             **** ERROR   91
0530 FFFF  FFFF     345   fldtl @r4,user
             **** ERROR   91
0534 FFFF  FFFF     346   fldtl @r4,fop1
             **** ERROR   91
0538 FFFF  FFFF     347   fldtl @r4,fop2
             **** ERROR   91
053C FFFF  FFFF     348   fldtl @r4,ouflg
             **** ERROR   91
0540 FFFF  FFFF     349   fldtl @r4,invflg
             **** ERROR   91
0544 FFFF  FFFF     350   fldtl @r4,intflg
             **** ERROR   91
0548 FFFF  FFFF     351   fldtl @r4,sysflg
             **** ERROR   91
054C FFFF  FFFF     352   fldtl @r4,cmpflg
             **** ERROR   91
0550 FFFF  FFFF     353   fldtl @r4,inv
             **** ERROR   91
0554 FFFF  FFFF     354   fldtl @r4,fov
             **** ERROR   91
0558 FFFF  FFFF     355   fldtl @r4,un
             **** ERROR   91
055C FFFF  FFFF     356   fldtl @r4,dz
             **** ERROR   91
0560 FFFF  FFFF     357   fldtl @r4,inx
             **** ERROR   91
0564 FFFF  FFFF     358   fldtl @r4,de
             **** ERROR   91
0568 FFFF  FFFF     359   fldtl @r4,nan
             **** ERROR   91
056C FFFF  FFFF     360   fldtl @r4,ix
             **** ERROR   91
0570 FFFF  FFFF     361   fldtl @r4,inv fov
             **** ERROR   91
0574 FFFF  FFFF     362   fldtl @r4,un dz inx de nan ix
             **** ERROR   91
0578 FFFF  FFFF     363   fldtl @r4,rn
             **** ERROR   91
057C FFFF  FFFF     364   fldtl @r4,rz
             **** ERROR   91
0580 FFFF  FFFF     365   fldtl @r4,rp
             **** ERROR   91
0584 FFFF  FFFF     366   fldtl @r4,rm
             **** ERROR   91
0588 FFFF  FFFF     367   fldtl @r4,aff
             **** ERROR   91
058C FFFF  FFFF     368   fldtl @r4,proj
             **** ERROR   91
0590 FFFF  FFFF     369   fldtl @r4,rn aff
             **** ERROR   91
0594 FFFF  FFFF     370   fldtl @r4,dbl
             **** ERROR   91
0598 FFFF  FFFF     371   fldtl @r4,sgl
             **** ERROR   91
059C FFFF  FFFF     372   fldtl @r4,flags
             **** ERROR   91
05A0 FFFF  FFFF     373   fldtl scon,f0
             **** ERROR   91
05A4 FFFF  FFFF     374   fldtl scon,r4
             **** ERROR   91
05A8 FFFF  FFFF     375   fldtl scon,@r4
             **** ERROR   91
05AC FFFF  FFFF     376   fldtl pc1,f0
             **** ERROR   91
05B0 FFFF  FFFF     377   fldtl pc1,r4
             **** ERROR   91
05B4 FFFF  FFFF     378   fldtl pc1,@r4
             **** ERROR   91
05B8 FFFF  FFFF     379   fldtl pc2,f0
             **** ERROR   91
05BC FFFF  FFFF     380   fldtl pc2,r4
             **** ERROR   91
05C0 FFFF  FFFF     381   fldtl pc2,@r4
             **** ERROR   91
05C4 FFFF  FFFF     382   fldtl traps,f0
             **** ERROR   91
05C8 FFFF  FFFF     383   fldtl traps,r4
             **** ERROR   91
05CC FFFF  FFFF     384   fldtl traps,@r4
             **** ERROR   91
05D0 FFFF  FFFF     385   fldtl fflags,f0
             **** ERROR   91
05D4 FFFF  FFFF     386   fldtl fflags,r4
             **** ERROR   91
05D8 FFFF  FFFF     387   fldtl fflags,@r4
             **** ERROR   91
05DC FFFF  FFFF     388   fldtl user,f0
             **** ERROR   91
05E0 FFFF  FFFF     389   fldtl user,r4
             **** ERROR   91
05E4 FFFF  FFFF     390   fldtl user,@r4
             **** ERROR   91
05E8 FFFF  FFFF     391   fldtl fop1,f0
             **** ERROR   91
05EC FFFF  FFFF     392   fldtl fop1,r4
             **** ERROR   91
05F0 FFFF  FFFF     393   fldtl fop1,@r4
             **** ERROR   91
05F4 FFFF  FFFF     394   fldtl fop2,f0
             **** ERROR   91
05F8 FFFF  FFFF     395   fldtl fop2,r4
             **** ERROR   91
05FC FFFF  FFFF     396   fldtl fop2,@r4
             **** ERROR   91
0600 FFFF  FFFF     397   fldtl ouflg,f0
             **** ERROR   91
0604 FFFF  FFFF     398   fldtl ouflg,r4
             **** ERROR   91
0608 FFFF  FFFF     399   fldtl ouflg,@r4
             **** ERROR   91
060C FFFF  FFFF     400   fldtl invflg,f0
             **** ERROR   91
0610 FFFF  FFFF     401   fldtl invflg,r4
             **** ERROR   91
0614 FFFF  FFFF     402   fldtl invflg,@r4
             **** ERROR   91
0618 FFFF  FFFF     403   fldtl intflg,f0
             **** ERROR   91
061C FFFF  FFFF     404   fldtl intflg,r4
             **** ERROR   91
0620 FFFF  FFFF     405   fldtl intflg,@r4
             **** ERROR   91
0624 FFFF  FFFF     406   fldtl sysflg,f0
             **** ERROR   91
0628 FFFF  FFFF     407   fldtl sysflg,r4
             **** ERROR   91
062C FFFF  FFFF     408   fldtl sysflg,@r4
             **** ERROR   91
0630 FFFF  FFFF     409   fldtl cmpflg,f0
             **** ERROR   91
0634 FFFF  FFFF     410   fldtl cmpflg,r4
             **** ERROR   91
0638 FFFF  FFFF     411   fldtl cmpflg,@r4
             **** ERROR   91
063C FFFF  FFFF     412   fldtl inv,f0
             **** ERROR   91
0640 FFFF  FFFF     413   fldtl inv,r4
             **** ERROR   91
0644 FFFF  FFFF     414   fldtl inv,@r4
             **** ERROR   91
0648 FFFF  FFFF     415   fldtl fov,f0
             **** ERROR   91
064C FFFF  FFFF     416   fldtl fov,r4
             **** ERROR   91
0650 FFFF  FFFF     417   fldtl fov,@r4
             **** ERROR   91
0654 FFFF  FFFF     418   fldtl un,f0
             **** ERROR   91
0658 FFFF  FFFF     419   fldtl un,r4
             **** ERROR   91
065C FFFF  FFFF     420   fldtl un,@r4
             **** ERROR   91
0660 FFFF  FFFF     421   fldtl dz,f0
             **** ERROR   91
0664 FFFF  FFFF     422   fldtl dz,r4
             **** ERROR   91
0668 FFFF  FFFF     423   fldtl dz,@r4
             **** ERROR   91
066C FFFF  FFFF     424   fldtl inx,f0
             **** ERROR   91
0670 FFFF  FFFF     425   fldtl inx,r4
             **** ERROR   91
0674 FFFF  FFFF     426   fldtl inx,@r4
             **** ERROR   91
0678 FFFF  FFFF     427   fldtl de,f0
             **** ERROR   91
067C FFFF  FFFF     428   fldtl de,r4
             **** ERROR   91
0680 FFFF  FFFF     429   fldtl de,@r4
             **** ERROR   91
0684 FFFF  FFFF     430   fldtl nan,f0
             **** ERROR   91
0688 FFFF  FFFF     431   fldtl nan,r4
             **** ERROR   91
068C FFFF  FFFF     432   fldtl nan,@r4
             **** ERROR   91
0690 FFFF  FFFF     433   fldtl ix,f0
             **** ERROR   91
0694 FFFF  FFFF     434   fldtl ix,r4
             **** ERROR   91
0698 FFFF  FFFF     435   fldtl ix,@r4
             **** ERROR   91
069C FFFF  FFFF     436   fldtl inv fov,f0
             **** ERROR   91
06A0 FFFF  FFFF     437   fldtl inv fov,r4
             **** ERROR   91
06A4 FFFF  FFFF     438   fldtl inv fov,@r4
             **** ERROR   91
06A8 FFFF  FFFF     439   fldtl un dz inx de nan ix,f0
             **** ERROR   91
06AC FFFF  FFFF     440   fldtl un dz inx de nan ix,r4
             **** ERROR   91
06B0 FFFF  FFFF     441   fldtl un dz inx de nan ix,@r4
             **** ERROR   91
06B4 FFFF  FFFF     442   fldtl rn,f0
             **** ERROR   91
06B8 FFFF  FFFF     443   fldtl rn,r4
             **** ERROR   91
06BC FFFF  FFFF     444   fldtl rn,@r4
             **** ERROR   91
06C0 FFFF  FFFF     445   fldtl rz,f0
             **** ERROR   91
06C4 FFFF  FFFF     446   fldtl rz,r4
             **** ERROR   91
06C8 FFFF  FFFF     447   fldtl rz,@r4
             **** ERROR   91
06CC FFFF  FFFF     448   fldtl rp,f0
             **** ERROR   91
06D0 FFFF  FFFF     449   fldtl rp,r4
             **** ERROR   91
06D4 FFFF  FFFF     450   fldtl rp,@r4
             **** ERROR   91
06D8 FFFF  FFFF     451   fldtl rm,f0
             **** ERROR   91
06DC FFFF  FFFF     452   fldtl rm,r4
             **** ERROR   91
06E0 FFFF  FFFF     453   fldtl rm,@r4
             **** ERROR   91
06E4 FFFF  FFFF     454   fldtl aff,f0
             **** ERROR   91
06E8 FFFF  FFFF     455   fldtl aff,r4
             **** ERROR   91
06EC FFFF  FFFF     456   fldtl aff,@r4
             **** ERROR   91
06F0 FFFF  FFFF     457   fldtl proj,f0
             **** ERROR   91
06F4 FFFF  FFFF     458   fldtl proj,r4
             **** ERROR   91
06F8 FFFF  FFFF     459   fldtl proj,@r4
             **** ERROR   91
06FC FFFF  FFFF     460   fldtl rn aff,f0
             **** ERROR   91
0700 FFFF  FFFF     461   fldtl rn aff,r4
             **** ERROR   91
0704 FFFF  FFFF     462   fldtl rn aff,@r4
             **** ERROR   91
0708 FFFF  FFFF     463   fldtl dbl,f0
             **** ERROR   91
070C FFFF  FFFF     464   fldtl dbl,r4
             **** ERROR   91
0710 FFFF  FFFF     465   fldtl dbl,@r4
             **** ERROR   91
0714 FFFF  FFFF     466   fldtl sgl,f0
             **** ERROR   91
0718 FFFF  FFFF     467   fldtl sgl,r4
             **** ERROR   91
071C FFFF  FFFF     468   fldtl sgl,@r4
             **** ERROR   91
0720 FFFF  FFFF     469   fldtl flags,f0
             **** ERROR   91
0724 FFFF  FFFF     470   fldtl flags,r4
             **** ERROR   91
0728 FFFF  FFFF     471   fldtl flags,@r4
             **** ERROR   91
072C 4F0C  8041     472   fldtl other,f0
0730 0000' 
0732 FFFF  FFFF     473   fldtl other,r4
             **** ERROR   91
0736 FFFF  FFFF     474   fldtl other,@r4
             **** ERROR   91
073A FFFF  FFFF     475   fldtl #2,f0
             **** ERROR   91
073E FFFF  FFFF     476   fldtl #2,r4
             **** ERROR   91
0742 FFFF  FFFF     477   fldtl #2,@r4
             **** ERROR   91
0746 8F00  8441     478   fldtl rr4,f0
074A FFFF  FFFF     479   fldtl rr4,r4
             **** ERROR   91
074E FFFF  FFFF     480   fldtl rr4,@r4
             **** ERROR   91
0752 FFFF  FFFF     481   fldtl rh4,f0
             **** ERROR   91
0756 FFFF  FFFF     482   fldtl rh4,r4
             **** ERROR   91
075A FFFF  FFFF     483   fldtl rh4,@r4
             **** ERROR   91
075E 4F4C  8041     484   fldtl other(r4),f0
0762 0000' 
0764 FFFF  FFFF     485   fldtl other(r4),r4
             **** ERROR   91
0768 FFFF  FFFF     486   fldtl other(r4),@r4
             **** ERROR   91
076C FFFF  FFFF     487   fldtl r4(#2),f0
             **** ERROR   91
0770 FFFF  FFFF     488   fldtl r4(#2),r4
             **** ERROR   91
0774 FFFF  FFFF     489   fldtl r4(#2),@r4
             **** ERROR   91
0778 FFFF  FFFF     490   fldtl r4(r5),f0
             **** ERROR   91
077C FFFF  FFFF     491   fldtl r4(r5),r4
             **** ERROR   91
0780 FFFF  FFFF     492   fldtl r4(r5),@r4
             **** ERROR   91
0784 FFFF  FFFF     493   fldtl f0,f1,f2
             **** ERROR   91
0788 FFFF  FFFF     494   fldtl f0,@r4,#2
             **** ERROR   91
078C FFFF  FFFF     495   fldtl f0,r4,#4
             **** ERROR   91
0790 FFFF  FFFF     496   fldtl @r4,f0,#2
             **** ERROR   91
                    497 fwd:
0794 9E08           498   ret
0796 01  
079A                499 END tproc
                    500 END t

 481 errors
Assembly complete
