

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
0000 2105  0000      15   ld r5,#(0 <> 0)
0004 2105  00FF      16   ld r5,#(0 <> 1)
0008 2105  00FF      17   ld r5,#(0 <> 5)
000C 2105  00FF      18   ld r5,#(0 <> -5)
0010 2105  00FF      19   ld r5,#(0 <> %7F)
0014 2105  00FF      20   ld r5,#(0 <> %FF)
0018 2105  00FF      21   ld r5,#(0 <> %7FFF)
001C 2105  00FF      22   ld r5,#(0 <> %FFFF)
0020 2105  00FF      23   ld r5,#(0 <> %8000)
0024 2105  00FF      24   ld r5,#(0 <> %12345678)
0028 2105  00FF      25   ld r5,#(0 <> %FFFFFFFF)
002C 2105  00FF      26   ld r5,#(0 <> 'A')
0030 2105  00FF      27   ld r5,#(0 <> 'AB')
0034 2105  00FF      28   ld r5,#(0 <> K)
0038 2105  00FF      29   ld r5,#(0 <> KN)
003C 2105  00FF      30   ld r5,#(0 <> SIZEOF REC)
0040 2105  0000      31   ld r5,#(0 <> back)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(0 <> fwd)
             **** ERROR  110
0048 2105  0000      33   ld r5,#(0 <> xdat)
             **** ERROR  110
004C 2105  0000      34   ld r5,#(0 <> other)
             **** ERROR  110
0050 2105  00FF      35   ld r5,#(0 <> 33)
0054 2105  00FF      36   ld r5,#(0 <> 16)
0058 2105  00FF      37   ld r5,#(0 <> 32)
005C 2105  00FF      38   ld r5,#(1 <> 0)
0060 2105  0000      39   ld r5,#(1 <> 1)
0064 2105  00FF      40   ld r5,#(1 <> 5)
0068 2105  00FF      41   ld r5,#(1 <> -5)
006C 2105  00FF      42   ld r5,#(1 <> %7F)
0070 2105  00FF      43   ld r5,#(1 <> %FF)
0074 2105  00FF      44   ld r5,#(1 <> %7FFF)
0078 2105  00FF      45   ld r5,#(1 <> %FFFF)
007C 2105  00FF      46   ld r5,#(1 <> %8000)
0080 2105  00FF      47   ld r5,#(1 <> %12345678)
0084 2105  00FF      48   ld r5,#(1 <> %FFFFFFFF)
0088 2105  00FF      49   ld r5,#(1 <> 'A')
008C 2105  00FF      50   ld r5,#(1 <> 'AB')
0090 2105  00FF      51   ld r5,#(1 <> K)
0094 2105  00FF      52   ld r5,#(1 <> KN)
0098 2105  00FF      53   ld r5,#(1 <> SIZEOF REC)
009C 2105  0000      54   ld r5,#(1 <> back)
             **** ERROR  110
00A0 2105  0000      55   ld r5,#(1 <> fwd)
             **** ERROR  110
00A4 2105  0000      56   ld r5,#(1 <> xdat)
             **** ERROR  110
00A8 2105  0000      57   ld r5,#(1 <> other)
             **** ERROR  110
00AC 2105  00FF      58   ld r5,#(1 <> 33)
00B0 2105  00FF      59   ld r5,#(1 <> 16)
00B4 2105  00FF      60   ld r5,#(1 <> 32)
00B8 2105  00FF      61   ld r5,#(5 <> 0)
00BC 2105  00FF      62   ld r5,#(5 <> 1)
00C0 2105  0000      63   ld r5,#(5 <> 5)
00C4 2105  00FF      64   ld r5,#(5 <> -5)
00C8 2105  00FF      65   ld r5,#(5 <> %7F)
00CC 2105  00FF      66   ld r5,#(5 <> %FF)
00D0 2105  00FF      67   ld r5,#(5 <> %7FFF)
00D4 2105  00FF      68   ld r5,#(5 <> %FFFF)
00D8 2105  00FF      69   ld r5,#(5 <> %8000)
00DC 2105  00FF      70   ld r5,#(5 <> %12345678)
00E0 2105  00FF      71   ld r5,#(5 <> %FFFFFFFF)
00E4 2105  00FF      72   ld r5,#(5 <> 'A')
00E8 2105  00FF      73   ld r5,#(5 <> 'AB')
00EC 2105  00FF      74   ld r5,#(5 <> K)
00F0 2105  00FF      75   ld r5,#(5 <> KN)
00F4 2105  00FF      76   ld r5,#(5 <> SIZEOF REC)
00F8 2105  0000      77   ld r5,#(5 <> back)
             **** ERROR  110
00FC 2105  0000      78   ld r5,#(5 <> fwd)
             **** ERROR  110
0100 2105  0000      79   ld r5,#(5 <> xdat)
             **** ERROR  110
0104 2105  0000      80   ld r5,#(5 <> other)
             **** ERROR  110
0108 2105  00FF      81   ld r5,#(5 <> 33)
010C 2105  00FF      82   ld r5,#(5 <> 16)
0110 2105  00FF      83   ld r5,#(5 <> 32)
0114 2105  00FF      84   ld r5,#(-5 <> 0)
0118 2105  00FF      85   ld r5,#(-5 <> 1)
011C 2105  00FF      86   ld r5,#(-5 <> 5)
0120 2105  0000      87   ld r5,#(-5 <> -5)
0124 2105  00FF      88   ld r5,#(-5 <> %7F)
0128 2105  00FF      89   ld r5,#(-5 <> %FF)
012C 2105  00FF      90   ld r5,#(-5 <> %7FFF)
0130 2105  00FF      91   ld r5,#(-5 <> %FFFF)
0134 2105  00FF      92   ld r5,#(-5 <> %8000)
0138 2105  00FF      93   ld r5,#(-5 <> %12345678)
013C 2105  00FF      94   ld r5,#(-5 <> %FFFFFFFF)
0140 2105  00FF      95   ld r5,#(-5 <> 'A')
0144 2105  00FF      96   ld r5,#(-5 <> 'AB')
0148 2105  00FF      97   ld r5,#(-5 <> K)
014C 2105  00FF      98   ld r5,#(-5 <> KN)
0150 2105  00FF      99   ld r5,#(-5 <> SIZEOF REC)
0154 2105  0000     100   ld r5,#(-5 <> back)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(-5 <> fwd)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(-5 <> xdat)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(-5 <> other)
             **** ERROR  110
0164 2105  00FF     104   ld r5,#(-5 <> 33)
0168 2105  00FF     105   ld r5,#(-5 <> 16)
016C 2105  00FF     106   ld r5,#(-5 <> 32)
0170 2105  00FF     107   ld r5,#(%7F <> 0)
0174 2105  00FF     108   ld r5,#(%7F <> 1)
0178 2105  00FF     109   ld r5,#(%7F <> 5)
017C 2105  00FF     110   ld r5,#(%7F <> -5)
0180 2105  0000     111   ld r5,#(%7F <> %7F)
0184 2105  00FF     112   ld r5,#(%7F <> %FF)
0188 2105  00FF     113   ld r5,#(%7F <> %7FFF)
018C 2105  00FF     114   ld r5,#(%7F <> %FFFF)
0190 2105  00FF     115   ld r5,#(%7F <> %8000)
0194 2105  00FF     116   ld r5,#(%7F <> %12345678)
0198 2105  00FF     117   ld r5,#(%7F <> %FFFFFFFF)
019C 2105  00FF     118   ld r5,#(%7F <> 'A')
01A0 2105  00FF     119   ld r5,#(%7F <> 'AB')
01A4 2105  00FF     120   ld r5,#(%7F <> K)
01A8 2105  00FF     121   ld r5,#(%7F <> KN)
01AC 2105  00FF     122   ld r5,#(%7F <> SIZEOF REC)
01B0 2105  0000     123   ld r5,#(%7F <> back)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#(%7F <> fwd)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#(%7F <> xdat)
             **** ERROR  110
01BC 2105  0000     126   ld r5,#(%7F <> other)
             **** ERROR  110
01C0 2105  00FF     127   ld r5,#(%7F <> 33)
01C4 2105  00FF     128   ld r5,#(%7F <> 16)
01C8 2105  00FF     129   ld r5,#(%7F <> 32)
01CC 2105  00FF     130   ld r5,#(%FF <> 0)
01D0 2105  00FF     131   ld r5,#(%FF <> 1)
01D4 2105  00FF     132   ld r5,#(%FF <> 5)
01D8 2105  00FF     133   ld r5,#(%FF <> -5)
01DC 2105  00FF     134   ld r5,#(%FF <> %7F)
01E0 2105  0000     135   ld r5,#(%FF <> %FF)
01E4 2105  00FF     136   ld r5,#(%FF <> %7FFF)
01E8 2105  00FF     137   ld r5,#(%FF <> %FFFF)
01EC 2105  00FF     138   ld r5,#(%FF <> %8000)
01F0 2105  00FF     139   ld r5,#(%FF <> %12345678)
01F4 2105  00FF     140   ld r5,#(%FF <> %FFFFFFFF)
01F8 2105  00FF     141   ld r5,#(%FF <> 'A')
01FC 2105  00FF     142   ld r5,#(%FF <> 'AB')
0200 2105  00FF     143   ld r5,#(%FF <> K)
0204 2105  00FF     144   ld r5,#(%FF <> KN)
0208 2105  00FF     145   ld r5,#(%FF <> SIZEOF REC)
020C 2105  0000     146   ld r5,#(%FF <> back)
             **** ERROR  110
0210 2105  0000     147   ld r5,#(%FF <> fwd)
             **** ERROR  110
0214 2105  0000     148   ld r5,#(%FF <> xdat)
             **** ERROR  110
0218 2105  0000     149   ld r5,#(%FF <> other)
             **** ERROR  110
021C 2105  00FF     150   ld r5,#(%FF <> 33)
0220 2105  00FF     151   ld r5,#(%FF <> 16)
0224 2105  00FF     152   ld r5,#(%FF <> 32)
0228 2105  00FF     153   ld r5,#(%7FFF <> 0)
022C 2105  00FF     154   ld r5,#(%7FFF <> 1)
0230 2105  00FF     155   ld r5,#(%7FFF <> 5)
0234 2105  00FF     156   ld r5,#(%7FFF <> -5)
0238 2105  00FF     157   ld r5,#(%7FFF <> %7F)
023C 2105  00FF     158   ld r5,#(%7FFF <> %FF)
0240 2105  0000     159   ld r5,#(%7FFF <> %7FFF)
0244 2105  00FF     160   ld r5,#(%7FFF <> %FFFF)
0248 2105  00FF     161   ld r5,#(%7FFF <> %8000)
024C 2105  00FF     162   ld r5,#(%7FFF <> %12345678)
0250 2105  00FF     163   ld r5,#(%7FFF <> %FFFFFFFF)
0254 2105  00FF     164   ld r5,#(%7FFF <> 'A')
0258 2105  00FF     165   ld r5,#(%7FFF <> 'AB')
025C 2105  00FF     166   ld r5,#(%7FFF <> K)
0260 2105  00FF     167   ld r5,#(%7FFF <> KN)
0264 2105  00FF     168   ld r5,#(%7FFF <> SIZEOF REC)
0268 2105  0000     169   ld r5,#(%7FFF <> back)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(%7FFF <> fwd)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(%7FFF <> xdat)
             **** ERROR  110
0274 2105  0000     172   ld r5,#(%7FFF <> other)
             **** ERROR  110
0278 2105  00FF     173   ld r5,#(%7FFF <> 33)
027C 2105  00FF     174   ld r5,#(%7FFF <> 16)
0280 2105  00FF     175   ld r5,#(%7FFF <> 32)
0284 2105  00FF     176   ld r5,#(%FFFF <> 0)
0288 2105  00FF     177   ld r5,#(%FFFF <> 1)
028C 2105  00FF     178   ld r5,#(%FFFF <> 5)
0290 2105  00FF     179   ld r5,#(%FFFF <> -5)
0294 2105  00FF     180   ld r5,#(%FFFF <> %7F)
0298 2105  00FF     181   ld r5,#(%FFFF <> %FF)
029C 2105  00FF     182   ld r5,#(%FFFF <> %7FFF)
02A0 2105  0000     183   ld r5,#(%FFFF <> %FFFF)
02A4 2105  00FF     184   ld r5,#(%FFFF <> %8000)
02A8 2105  00FF     185   ld r5,#(%FFFF <> %12345678)
02AC 2105  00FF     186   ld r5,#(%FFFF <> %FFFFFFFF)
02B0 2105  00FF     187   ld r5,#(%FFFF <> 'A')
02B4 2105  00FF     188   ld r5,#(%FFFF <> 'AB')
02B8 2105  00FF     189   ld r5,#(%FFFF <> K)
02BC 2105  00FF     190   ld r5,#(%FFFF <> KN)
02C0 2105  00FF     191   ld r5,#(%FFFF <> SIZEOF REC)
02C4 2105  0000     192   ld r5,#(%FFFF <> back)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(%FFFF <> fwd)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(%FFFF <> xdat)
             **** ERROR  110
02D0 2105  0000     195   ld r5,#(%FFFF <> other)
             **** ERROR  110
02D4 2105  00FF     196   ld r5,#(%FFFF <> 33)
02D8 2105  00FF     197   ld r5,#(%FFFF <> 16)
02DC 2105  00FF     198   ld r5,#(%FFFF <> 32)
02E0 2105  00FF     199   ld r5,#(%8000 <> 0)
02E4 2105  00FF     200   ld r5,#(%8000 <> 1)
02E8 2105  00FF     201   ld r5,#(%8000 <> 5)
02EC 2105  00FF     202   ld r5,#(%8000 <> -5)
02F0 2105  00FF     203   ld r5,#(%8000 <> %7F)
02F4 2105  00FF     204   ld r5,#(%8000 <> %FF)
02F8 2105  00FF     205   ld r5,#(%8000 <> %7FFF)
02FC 2105  00FF     206   ld r5,#(%8000 <> %FFFF)
0300 2105  0000     207   ld r5,#(%8000 <> %8000)
0304 2105  00FF     208   ld r5,#(%8000 <> %12345678)
0308 2105  00FF     209   ld r5,#(%8000 <> %FFFFFFFF)
030C 2105  00FF     210   ld r5,#(%8000 <> 'A')
0310 2105  00FF     211   ld r5,#(%8000 <> 'AB')
0314 2105  00FF     212   ld r5,#(%8000 <> K)
0318 2105  00FF     213   ld r5,#(%8000 <> KN)
031C 2105  00FF     214   ld r5,#(%8000 <> SIZEOF REC)
0320 2105  0000     215   ld r5,#(%8000 <> back)
             **** ERROR  110
0324 2105  0000     216   ld r5,#(%8000 <> fwd)
             **** ERROR  110
0328 2105  0000     217   ld r5,#(%8000 <> xdat)
             **** ERROR  110
032C 2105  0000     218   ld r5,#(%8000 <> other)
             **** ERROR  110
0330 2105  00FF     219   ld r5,#(%8000 <> 33)
0334 2105  00FF     220   ld r5,#(%8000 <> 16)
0338 2105  00FF     221   ld r5,#(%8000 <> 32)
033C 2105  00FF     222   ld r5,#(%12345678 <> 0)
0340 2105  00FF     223   ld r5,#(%12345678 <> 1)
0344 2105  00FF     224   ld r5,#(%12345678 <> 5)
0348 2105  00FF     225   ld r5,#(%12345678 <> -5)
034C 2105  00FF     226   ld r5,#(%12345678 <> %7F)
0350 2105  00FF     227   ld r5,#(%12345678 <> %FF)
0354 2105  00FF     228   ld r5,#(%12345678 <> %7FFF)
0358 2105  00FF     229   ld r5,#(%12345678 <> %FFFF)
035C 2105  00FF     230   ld r5,#(%12345678 <> %8000)
0360 2105  0000     231   ld r5,#(%12345678 <> %12345678)
0364 2105  00FF     232   ld r5,#(%12345678 <> %FFFFFFFF)
0368 2105  00FF     233   ld r5,#(%12345678 <> 'A')
036C 2105  00FF     234   ld r5,#(%12345678 <> 'AB')
0370 2105  00FF     235   ld r5,#(%12345678 <> K)
0374 2105  00FF     236   ld r5,#(%12345678 <> KN)
0378 2105  00FF     237   ld r5,#(%12345678 <> SIZEOF REC)
037C 2105  0000     238   ld r5,#(%12345678 <> back)
             **** ERROR  110
0380 2105  0000     239   ld r5,#(%12345678 <> fwd)
             **** ERROR  110
0384 2105  0000     240   ld r5,#(%12345678 <> xdat)
             **** ERROR  110
0388 2105  0000     241   ld r5,#(%12345678 <> other)
             **** ERROR  110
038C 2105  00FF     242   ld r5,#(%12345678 <> 33)
0390 2105  00FF     243   ld r5,#(%12345678 <> 16)
0394 2105  00FF     244   ld r5,#(%12345678 <> 32)
0398 2105  00FF     245   ld r5,#(%FFFFFFFF <> 0)
039C 2105  00FF     246   ld r5,#(%FFFFFFFF <> 1)
03A0 2105  00FF     247   ld r5,#(%FFFFFFFF <> 5)
03A4 2105  00FF     248   ld r5,#(%FFFFFFFF <> -5)
03A8 2105  00FF     249   ld r5,#(%FFFFFFFF <> %7F)
03AC 2105  00FF     250   ld r5,#(%FFFFFFFF <> %FF)
03B0 2105  00FF     251   ld r5,#(%FFFFFFFF <> %7FFF)
03B4 2105  00FF     252   ld r5,#(%FFFFFFFF <> %FFFF)
03B8 2105  00FF     253   ld r5,#(%FFFFFFFF <> %8000)
03BC 2105  00FF     254   ld r5,#(%FFFFFFFF <> %12345678)
03C0 2105  0000     255   ld r5,#(%FFFFFFFF <> %FFFFFFFF)
03C4 2105  00FF     256   ld r5,#(%FFFFFFFF <> 'A')
03C8 2105  00FF     257   ld r5,#(%FFFFFFFF <> 'AB')
03CC 2105  00FF     258   ld r5,#(%FFFFFFFF <> K)
03D0 2105  00FF     259   ld r5,#(%FFFFFFFF <> KN)
03D4 2105  00FF     260   ld r5,#(%FFFFFFFF <> SIZEOF REC)
03D8 2105  0000     261   ld r5,#(%FFFFFFFF <> back)
             **** ERROR  110
03DC 2105  0000     262   ld r5,#(%FFFFFFFF <> fwd)
             **** ERROR  110
03E0 2105  0000     263   ld r5,#(%FFFFFFFF <> xdat)
             **** ERROR  110
03E4 2105  0000     264   ld r5,#(%FFFFFFFF <> other)
             **** ERROR  110
03E8 2105  00FF     265   ld r5,#(%FFFFFFFF <> 33)
03EC 2105  00FF     266   ld r5,#(%FFFFFFFF <> 16)
03F0 2105  00FF     267   ld r5,#(%FFFFFFFF <> 32)
03F4 2105  00FF     268   ld r5,#('A' <> 0)
03F8 2105  00FF     269   ld r5,#('A' <> 1)
03FC 2105  00FF     270   ld r5,#('A' <> 5)
0400 2105  00FF     271   ld r5,#('A' <> -5)
0404 2105  00FF     272   ld r5,#('A' <> %7F)
0408 2105  00FF     273   ld r5,#('A' <> %FF)
040C 2105  00FF     274   ld r5,#('A' <> %7FFF)
0410 2105  00FF     275   ld r5,#('A' <> %FFFF)
0414 2105  00FF     276   ld r5,#('A' <> %8000)
0418 2105  00FF     277   ld r5,#('A' <> %12345678)
041C 2105  00FF     278   ld r5,#('A' <> %FFFFFFFF)
0420 2105  0000     279   ld r5,#('A' <> 'A')
0424 2105  00FF     280   ld r5,#('A' <> 'AB')
0428 2105  00FF     281   ld r5,#('A' <> K)
042C 2105  00FF     282   ld r5,#('A' <> KN)
0430 2105  00FF     283   ld r5,#('A' <> SIZEOF REC)
0434 2105  0000     284   ld r5,#('A' <> back)
             **** ERROR  110
0438 2105  0000     285   ld r5,#('A' <> fwd)
             **** ERROR  110
043C 2105  0000     286   ld r5,#('A' <> xdat)
             **** ERROR  110
0440 2105  0000     287   ld r5,#('A' <> other)
             **** ERROR  110
0444 2105  00FF     288   ld r5,#('A' <> 33)
0448 2105  00FF     289   ld r5,#('A' <> 16)
044C 2105  00FF     290   ld r5,#('A' <> 32)
0450 2105  00FF     291   ld r5,#('AB' <> 0)
0454 2105  00FF     292   ld r5,#('AB' <> 1)
0458 2105  00FF     293   ld r5,#('AB' <> 5)
045C 2105  00FF     294   ld r5,#('AB' <> -5)
0460 2105  00FF     295   ld r5,#('AB' <> %7F)
0464 2105  00FF     296   ld r5,#('AB' <> %FF)
0468 2105  00FF     297   ld r5,#('AB' <> %7FFF)
046C 2105  00FF     298   ld r5,#('AB' <> %FFFF)
0470 2105  00FF     299   ld r5,#('AB' <> %8000)
0474 2105  00FF     300   ld r5,#('AB' <> %12345678)
0478 2105  00FF     301   ld r5,#('AB' <> %FFFFFFFF)
047C 2105  00FF     302   ld r5,#('AB' <> 'A')
0480 2105  0000     303   ld r5,#('AB' <> 'AB')
0484 2105  00FF     304   ld r5,#('AB' <> K)
0488 2105  00FF     305   ld r5,#('AB' <> KN)
048C 2105  00FF     306   ld r5,#('AB' <> SIZEOF REC)
0490 2105  0000     307   ld r5,#('AB' <> back)
             **** ERROR  110
0494 2105  0000     308   ld r5,#('AB' <> fwd)
             **** ERROR  110
0498 2105  0000     309   ld r5,#('AB' <> xdat)
             **** ERROR  110
049C 2105  0000     310   ld r5,#('AB' <> other)
             **** ERROR  110
04A0 2105  00FF     311   ld r5,#('AB' <> 33)
04A4 2105  00FF     312   ld r5,#('AB' <> 16)
04A8 2105  00FF     313   ld r5,#('AB' <> 32)
04AC 2105  00FF     314   ld r5,#(K <> 0)
04B0 2105  00FF     315   ld r5,#(K <> 1)
04B4 2105  00FF     316   ld r5,#(K <> 5)
04B8 2105  00FF     317   ld r5,#(K <> -5)
04BC 2105  00FF     318   ld r5,#(K <> %7F)
04C0 2105  00FF     319   ld r5,#(K <> %FF)
04C4 2105  00FF     320   ld r5,#(K <> %7FFF)
04C8 2105  00FF     321   ld r5,#(K <> %FFFF)
04CC 2105  00FF     322   ld r5,#(K <> %8000)
04D0 2105  00FF     323   ld r5,#(K <> %12345678)
04D4 2105  00FF     324   ld r5,#(K <> %FFFFFFFF)
04D8 2105  00FF     325   ld r5,#(K <> 'A')
04DC 2105  00FF     326   ld r5,#(K <> 'AB')
04E0 2105  0000     327   ld r5,#(K <> K)
04E4 2105  00FF     328   ld r5,#(K <> KN)
04E8 2105  00FF     329   ld r5,#(K <> SIZEOF REC)
04EC 2105  0000     330   ld r5,#(K <> back)
             **** ERROR  110
04F0 2105  0000     331   ld r5,#(K <> fwd)
             **** ERROR  110
04F4 2105  0000     332   ld r5,#(K <> xdat)
             **** ERROR  110
04F8 2105  0000     333   ld r5,#(K <> other)
             **** ERROR  110
04FC 2105  00FF     334   ld r5,#(K <> 33)
0500 2105  00FF     335   ld r5,#(K <> 16)
0504 2105  00FF     336   ld r5,#(K <> 32)
0508 2105  00FF     337   ld r5,#(KN <> 0)
050C 2105  00FF     338   ld r5,#(KN <> 1)
0510 2105  00FF     339   ld r5,#(KN <> 5)
0514 2105  00FF     340   ld r5,#(KN <> -5)
0518 2105  00FF     341   ld r5,#(KN <> %7F)
051C 2105  00FF     342   ld r5,#(KN <> %FF)
0520 2105  00FF     343   ld r5,#(KN <> %7FFF)
0524 2105  00FF     344   ld r5,#(KN <> %FFFF)
0528 2105  00FF     345   ld r5,#(KN <> %8000)
052C 2105  00FF     346   ld r5,#(KN <> %12345678)
0530 2105  00FF     347   ld r5,#(KN <> %FFFFFFFF)
0534 2105  00FF     348   ld r5,#(KN <> 'A')
0538 2105  00FF     349   ld r5,#(KN <> 'AB')
053C 2105  00FF     350   ld r5,#(KN <> K)
0540 2105  0000     351   ld r5,#(KN <> KN)
0544 2105  00FF     352   ld r5,#(KN <> SIZEOF REC)
0548 2105  0000     353   ld r5,#(KN <> back)
             **** ERROR  110
054C 2105  0000     354   ld r5,#(KN <> fwd)
             **** ERROR  110
0550 2105  0000     355   ld r5,#(KN <> xdat)
             **** ERROR  110
0554 2105  0000     356   ld r5,#(KN <> other)
             **** ERROR  110
0558 2105  00FF     357   ld r5,#(KN <> 33)
055C 2105  00FF     358   ld r5,#(KN <> 16)
0560 2105  00FF     359   ld r5,#(KN <> 32)
0564 2105  00FF     360   ld r5,#(SIZEOF REC <> 0)
0568 2105  00FF     361   ld r5,#(SIZEOF REC <> 1)
056C 2105  00FF     362   ld r5,#(SIZEOF REC <> 5)
0570 2105  00FF     363   ld r5,#(SIZEOF REC <> -5)
0574 2105  00FF     364   ld r5,#(SIZEOF REC <> %7F)
0578 2105  00FF     365   ld r5,#(SIZEOF REC <> %FF)
057C 2105  00FF     366   ld r5,#(SIZEOF REC <> %7FFF)
0580 2105  00FF     367   ld r5,#(SIZEOF REC <> %FFFF)
0584 2105  00FF     368   ld r5,#(SIZEOF REC <> %8000)
0588 2105  00FF     369   ld r5,#(SIZEOF REC <> %12345678)
058C 2105  00FF     370   ld r5,#(SIZEOF REC <> %FFFFFFFF)
0590 2105  00FF     371   ld r5,#(SIZEOF REC <> 'A')
0594 2105  00FF     372   ld r5,#(SIZEOF REC <> 'AB')
0598 2105  00FF     373   ld r5,#(SIZEOF REC <> K)
059C 2105  00FF     374   ld r5,#(SIZEOF REC <> KN)
05A0 2105  0000     375   ld r5,#(SIZEOF REC <> SIZEOF REC)
05A4 2105  0000     376   ld r5,#(SIZEOF REC <> back)
             **** ERROR  110
05A8 2105  0000     377   ld r5,#(SIZEOF REC <> fwd)
             **** ERROR  110
05AC 2105  0000     378   ld r5,#(SIZEOF REC <> xdat)
             **** ERROR  110
05B0 2105  0000     379   ld r5,#(SIZEOF REC <> other)
             **** ERROR  110
05B4 2105  00FF     380   ld r5,#(SIZEOF REC <> 33)
05B8 2105  00FF     381   ld r5,#(SIZEOF REC <> 16)
05BC 2105  00FF     382   ld r5,#(SIZEOF REC <> 32)
05C0 2105  0000     383   ld r5,#(back <> 0)
             **** ERROR  110
05C4 2105  0000     384   ld r5,#(back <> 1)
             **** ERROR  110
05C8 2105  0000     385   ld r5,#(back <> 5)
             **** ERROR  110
05CC 2105  0000     386   ld r5,#(back <> -5)
             **** ERROR  110
05D0 2105  0000     387   ld r5,#(back <> %7F)
             **** ERROR  110
05D4 2105  0000     388   ld r5,#(back <> %FF)
             **** ERROR  110
05D8 2105  0000     389   ld r5,#(back <> %7FFF)
             **** ERROR  110
05DC 2105  0000     390   ld r5,#(back <> %FFFF)
             **** ERROR  110
05E0 2105  0000     391   ld r5,#(back <> %8000)
             **** ERROR  110
05E4 2105  0000     392   ld r5,#(back <> %12345678)
             **** ERROR  110
05E8 2105  0000     393   ld r5,#(back <> %FFFFFFFF)
             **** ERROR  110
05EC 2105  0000     394   ld r5,#(back <> 'A')
             **** ERROR  110
05F0 2105  0000     395   ld r5,#(back <> 'AB')
             **** ERROR  110
05F4 2105  0000     396   ld r5,#(back <> K)
             **** ERROR  110
05F8 2105  0000     397   ld r5,#(back <> KN)
             **** ERROR  110
05FC 2105  0000     398   ld r5,#(back <> SIZEOF REC)
             **** ERROR  110
0600 2105  0000     399   ld r5,#(back <> back)
             **** ERROR  110
0604 2105  0000     400   ld r5,#(back <> fwd)
             **** ERROR  110
0608 2105  0000     401   ld r5,#(back <> xdat)
             **** ERROR  110
060C 2105  0000     402   ld r5,#(back <> other)
             **** ERROR  110
0610 2105  0000     403   ld r5,#(back <> 33)
             **** ERROR  110
0614 2105  0000     404   ld r5,#(back <> 16)
             **** ERROR  110
0618 2105  0000     405   ld r5,#(back <> 32)
             **** ERROR  110
061C 2105  0000     406   ld r5,#(fwd <> 0)
             **** ERROR  110
0620 2105  0000     407   ld r5,#(fwd <> 1)
             **** ERROR  110
0624 2105  0000     408   ld r5,#(fwd <> 5)
             **** ERROR  110
0628 2105  0000     409   ld r5,#(fwd <> -5)
             **** ERROR  110
062C 2105  0000     410   ld r5,#(fwd <> %7F)
             **** ERROR  110
0630 2105  0000     411   ld r5,#(fwd <> %FF)
             **** ERROR  110
0634 2105  0000     412   ld r5,#(fwd <> %7FFF)
             **** ERROR  110
0638 2105  0000     413   ld r5,#(fwd <> %FFFF)
             **** ERROR  110
063C 2105  0000     414   ld r5,#(fwd <> %8000)
             **** ERROR  110
0640 2105  0000     415   ld r5,#(fwd <> %12345678)
             **** ERROR  110
0644 2105  0000     416   ld r5,#(fwd <> %FFFFFFFF)
             **** ERROR  110
0648 2105  0000     417   ld r5,#(fwd <> 'A')
             **** ERROR  110
064C 2105  0000     418   ld r5,#(fwd <> 'AB')
             **** ERROR  110
0650 2105  0000     419   ld r5,#(fwd <> K)
             **** ERROR  110
0654 2105  0000     420   ld r5,#(fwd <> KN)
             **** ERROR  110
0658 2105  0000     421   ld r5,#(fwd <> SIZEOF REC)
             **** ERROR  110
065C 2105  0000     422   ld r5,#(fwd <> back)
             **** ERROR  110
0660 2105  0000     423   ld r5,#(fwd <> fwd)
             **** ERROR  110
0664 2105  0000     424   ld r5,#(fwd <> xdat)
             **** ERROR  110
0668 2105  0000     425   ld r5,#(fwd <> other)
             **** ERROR  110
066C 2105  0000     426   ld r5,#(fwd <> 33)
             **** ERROR  110
0670 2105  0000     427   ld r5,#(fwd <> 16)
             **** ERROR  110
0674 2105  0000     428   ld r5,#(fwd <> 32)
             **** ERROR  110
0678 2105  0000     429   ld r5,#(xdat <> 0)
             **** ERROR  110
067C 2105  0000     430   ld r5,#(xdat <> 1)
             **** ERROR  110
0680 2105  0000     431   ld r5,#(xdat <> 5)
             **** ERROR  110
0684 2105  0000     432   ld r5,#(xdat <> -5)
             **** ERROR  110
0688 2105  0000     433   ld r5,#(xdat <> %7F)
             **** ERROR  110
068C 2105  0000     434   ld r5,#(xdat <> %FF)
             **** ERROR  110
0690 2105  0000     435   ld r5,#(xdat <> %7FFF)
             **** ERROR  110
0694 2105  0000     436   ld r5,#(xdat <> %FFFF)
             **** ERROR  110
0698 2105  0000     437   ld r5,#(xdat <> %8000)
             **** ERROR  110
069C 2105  0000     438   ld r5,#(xdat <> %12345678)
             **** ERROR  110
06A0 2105  0000     439   ld r5,#(xdat <> %FFFFFFFF)
             **** ERROR  110
06A4 2105  0000     440   ld r5,#(xdat <> 'A')
             **** ERROR  110
06A8 2105  0000     441   ld r5,#(xdat <> 'AB')
             **** ERROR  110
06AC 2105  0000     442   ld r5,#(xdat <> K)
             **** ERROR  110
06B0 2105  0000     443   ld r5,#(xdat <> KN)
             **** ERROR  110
06B4 2105  0000     444   ld r5,#(xdat <> SIZEOF REC)
             **** ERROR  110
06B8 2105  0000     445   ld r5,#(xdat <> back)
             **** ERROR  110
06BC 2105  0000     446   ld r5,#(xdat <> fwd)
             **** ERROR  110
06C0 2105  0000     447   ld r5,#(xdat <> xdat)
             **** ERROR  110
06C4 2105  0000     448   ld r5,#(xdat <> other)
             **** ERROR  110
06C8 2105  0000     449   ld r5,#(xdat <> 33)
             **** ERROR  110
06CC 2105  0000     450   ld r5,#(xdat <> 16)
             **** ERROR  110
06D0 2105  0000     451   ld r5,#(xdat <> 32)
             **** ERROR  110
06D4 2105  0000     452   ld r5,#(other <> 0)
             **** ERROR  110
06D8 2105  0000     453   ld r5,#(other <> 1)
             **** ERROR  110
06DC 2105  0000     454   ld r5,#(other <> 5)
             **** ERROR  110
06E0 2105  0000     455   ld r5,#(other <> -5)
             **** ERROR  110
06E4 2105  0000     456   ld r5,#(other <> %7F)
             **** ERROR  110
06E8 2105  0000     457   ld r5,#(other <> %FF)
             **** ERROR  110
06EC 2105  0000     458   ld r5,#(other <> %7FFF)
             **** ERROR  110
06F0 2105  0000     459   ld r5,#(other <> %FFFF)
             **** ERROR  110
06F4 2105  0000     460   ld r5,#(other <> %8000)
             **** ERROR  110
06F8 2105  0000     461   ld r5,#(other <> %12345678)
             **** ERROR  110
06FC 2105  0000     462   ld r5,#(other <> %FFFFFFFF)
             **** ERROR  110
0700 2105  0000     463   ld r5,#(other <> 'A')
             **** ERROR  110
0704 2105  0000     464   ld r5,#(other <> 'AB')
             **** ERROR  110
0708 2105  0000     465   ld r5,#(other <> K)
             **** ERROR  110
070C 2105  0000     466   ld r5,#(other <> KN)
             **** ERROR  110
0710 2105  0000     467   ld r5,#(other <> SIZEOF REC)
             **** ERROR  110
0714 2105  0000     468   ld r5,#(other <> back)
             **** ERROR  110
0718 2105  0000     469   ld r5,#(other <> fwd)
             **** ERROR  110
071C 2105  0000     470   ld r5,#(other <> xdat)
             **** ERROR  110
0720 2105  0000     471   ld r5,#(other <> other)
             **** ERROR  110
0724 2105  0000     472   ld r5,#(other <> 33)
             **** ERROR  110
0728 2105  0000     473   ld r5,#(other <> 16)
             **** ERROR  110
072C 2105  0000     474   ld r5,#(other <> 32)
             **** ERROR  110
0730 2105  00FF     475   ld r5,#(33 <> 0)
0734 2105  00FF     476   ld r5,#(33 <> 1)
0738 2105  00FF     477   ld r5,#(33 <> 5)
073C 2105  00FF     478   ld r5,#(33 <> -5)
0740 2105  00FF     479   ld r5,#(33 <> %7F)
0744 2105  00FF     480   ld r5,#(33 <> %FF)
0748 2105  00FF     481   ld r5,#(33 <> %7FFF)
074C 2105  00FF     482   ld r5,#(33 <> %FFFF)
0750 2105  00FF     483   ld r5,#(33 <> %8000)
0754 2105  00FF     484   ld r5,#(33 <> %12345678)
0758 2105  00FF     485   ld r5,#(33 <> %FFFFFFFF)
075C 2105  00FF     486   ld r5,#(33 <> 'A')
0760 2105  00FF     487   ld r5,#(33 <> 'AB')
0764 2105  00FF     488   ld r5,#(33 <> K)
0768 2105  00FF     489   ld r5,#(33 <> KN)
076C 2105  00FF     490   ld r5,#(33 <> SIZEOF REC)
0770 2105  0000     491   ld r5,#(33 <> back)
             **** ERROR  110
0774 2105  0000     492   ld r5,#(33 <> fwd)
             **** ERROR  110
0778 2105  0000     493   ld r5,#(33 <> xdat)
             **** ERROR  110
077C 2105  0000     494   ld r5,#(33 <> other)
             **** ERROR  110
0780 2105  0000     495   ld r5,#(33 <> 33)
0784 2105  00FF     496   ld r5,#(33 <> 16)
0788 2105  00FF     497   ld r5,#(33 <> 32)
078C 2105  00FF     498   ld r5,#(16 <> 0)
0790 2105  00FF     499   ld r5,#(16 <> 1)
0794 2105  00FF     500   ld r5,#(16 <> 5)
0798 2105  00FF     501   ld r5,#(16 <> -5)
079C 2105  00FF     502   ld r5,#(16 <> %7F)
07A0 2105  00FF     503   ld r5,#(16 <> %FF)
07A4 2105  00FF     504   ld r5,#(16 <> %7FFF)
07A8 2105  00FF     505   ld r5,#(16 <> %FFFF)
07AC 2105  00FF     506   ld r5,#(16 <> %8000)
07B0 2105  00FF     507   ld r5,#(16 <> %12345678)
07B4 2105  00FF     508   ld r5,#(16 <> %FFFFFFFF)
07B8 2105  00FF     509   ld r5,#(16 <> 'A')
07BC 2105  00FF     510   ld r5,#(16 <> 'AB')
07C0 2105  00FF     511   ld r5,#(16 <> K)
07C4 2105  00FF     512   ld r5,#(16 <> KN)
07C8 2105  00FF     513   ld r5,#(16 <> SIZEOF REC)
07CC 2105  0000     514   ld r5,#(16 <> back)
             **** ERROR  110
07D0 2105  0000     515   ld r5,#(16 <> fwd)
             **** ERROR  110
07D4 2105  0000     516   ld r5,#(16 <> xdat)
             **** ERROR  110
07D8 2105  0000     517   ld r5,#(16 <> other)
             **** ERROR  110
07DC 2105  00FF     518   ld r5,#(16 <> 33)
07E0 2105  0000     519   ld r5,#(16 <> 16)
07E4 2105  00FF     520   ld r5,#(16 <> 32)
07E8 2105  00FF     521   ld r5,#(32 <> 0)
07EC 2105  00FF     522   ld r5,#(32 <> 1)
07F0 2105  00FF     523   ld r5,#(32 <> 5)
07F4 2105  00FF     524   ld r5,#(32 <> -5)
07F8 2105  00FF     525   ld r5,#(32 <> %7F)
07FC 2105  00FF     526   ld r5,#(32 <> %FF)
0800 2105  00FF     527   ld r5,#(32 <> %7FFF)
0804 2105  00FF     528   ld r5,#(32 <> %FFFF)
0808 2105  00FF     529   ld r5,#(32 <> %8000)
080C 2105  00FF     530   ld r5,#(32 <> %12345678)
0810 2105  00FF     531   ld r5,#(32 <> %FFFFFFFF)
0814 2105  00FF     532   ld r5,#(32 <> 'A')
0818 2105  00FF     533   ld r5,#(32 <> 'AB')
081C 2105  00FF     534   ld r5,#(32 <> K)
0820 2105  00FF     535   ld r5,#(32 <> KN)
0824 2105  00FF     536   ld r5,#(32 <> SIZEOF REC)
0828 2105  0000     537   ld r5,#(32 <> back)
             **** ERROR  110
082C 2105  0000     538   ld r5,#(32 <> fwd)
             **** ERROR  110
0830 2105  0000     539   ld r5,#(32 <> xdat)
             **** ERROR  110
0834 2105  0000     540   ld r5,#(32 <> other)
             **** ERROR  110
0838 2105  00FF     541   ld r5,#(32 <> 33)
083C 2105  00FF     542   ld r5,#(32 <> 16)
0840 2105  0000     543   ld r5,#(32 <> 32)
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

 168 errors
Assembly complete
