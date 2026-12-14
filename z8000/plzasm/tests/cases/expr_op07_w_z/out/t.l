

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
0000 2105  0000      15   ld r5,#(0 LAND 0)
0004 2105  0000      16   ld r5,#(0 LAND 1)
0008 2105  0000      17   ld r5,#(0 LAND 5)
000C 2105  0000      18   ld r5,#(0 LAND -5)
0010 2105  0000      19   ld r5,#(0 LAND %7F)
0014 2105  0000      20   ld r5,#(0 LAND %FF)
0018 2105  0000      21   ld r5,#(0 LAND %7FFF)
001C 2105  0000      22   ld r5,#(0 LAND %FFFF)
0020 2105  0000      23   ld r5,#(0 LAND %8000)
0024 2105  0000      24   ld r5,#(0 LAND %12345678)
0028 2105  0000      25   ld r5,#(0 LAND %FFFFFFFF)
002C 2105  0000      26   ld r5,#(0 LAND 'A')
0030 2105  0000      27   ld r5,#(0 LAND 'AB')
0034 2105  0000      28   ld r5,#(0 LAND K)
0038 2105  0000      29   ld r5,#(0 LAND KN)
003C 2105  0000      30   ld r5,#(0 LAND SIZEOF REC)
0040 2105  0000      31   ld r5,#(0 LAND back)
             **** ERROR  110
0044 2105  0000      32   ld r5,#(0 LAND fwd)
             **** ERROR  110
0048 2105  0000      33   ld r5,#(0 LAND xdat)
             **** ERROR  110
004C 2105  0000      34   ld r5,#(0 LAND other)
             **** ERROR  110
0050 2105  0000      35   ld r5,#(0 LAND 33)
0054 2105  0000      36   ld r5,#(0 LAND 16)
0058 2105  0000      37   ld r5,#(0 LAND 32)
005C 2105  0000      38   ld r5,#(1 LAND 0)
0060 2105  0001      39   ld r5,#(1 LAND 1)
0064 2105  0001      40   ld r5,#(1 LAND 5)
0068 2105  0001      41   ld r5,#(1 LAND -5)
006C 2105  0001      42   ld r5,#(1 LAND %7F)
0070 2105  0001      43   ld r5,#(1 LAND %FF)
0074 2105  0001      44   ld r5,#(1 LAND %7FFF)
0078 2105  0001      45   ld r5,#(1 LAND %FFFF)
007C 2105  0000      46   ld r5,#(1 LAND %8000)
0080 2105  0000      47   ld r5,#(1 LAND %12345678)
0084 2105  0001      48   ld r5,#(1 LAND %FFFFFFFF)
0088 2105  0001      49   ld r5,#(1 LAND 'A')
008C 2105  0000      50   ld r5,#(1 LAND 'AB')
0090 2105  0001      51   ld r5,#(1 LAND K)
0094 2105  0001      52   ld r5,#(1 LAND KN)
0098 2105  0000      53   ld r5,#(1 LAND SIZEOF REC)
009C 2105  0000      54   ld r5,#(1 LAND back)
             **** ERROR  110
00A0 2105  0000      55   ld r5,#(1 LAND fwd)
             **** ERROR  110
00A4 2105  0000      56   ld r5,#(1 LAND xdat)
             **** ERROR  110
00A8 2105  0000      57   ld r5,#(1 LAND other)
             **** ERROR  110
00AC 2105  0001      58   ld r5,#(1 LAND 33)
00B0 2105  0000      59   ld r5,#(1 LAND 16)
00B4 2105  0000      60   ld r5,#(1 LAND 32)
00B8 2105  0000      61   ld r5,#(5 LAND 0)
00BC 2105  0001      62   ld r5,#(5 LAND 1)
00C0 2105  0005      63   ld r5,#(5 LAND 5)
00C4 2105  0001      64   ld r5,#(5 LAND -5)
00C8 2105  0005      65   ld r5,#(5 LAND %7F)
00CC 2105  0005      66   ld r5,#(5 LAND %FF)
00D0 2105  0005      67   ld r5,#(5 LAND %7FFF)
00D4 2105  0005      68   ld r5,#(5 LAND %FFFF)
00D8 2105  0000      69   ld r5,#(5 LAND %8000)
00DC 2105  0000      70   ld r5,#(5 LAND %12345678)
00E0 2105  0005      71   ld r5,#(5 LAND %FFFFFFFF)
00E4 2105  0001      72   ld r5,#(5 LAND 'A')
00E8 2105  0000      73   ld r5,#(5 LAND 'AB')
00EC 2105  0005      74   ld r5,#(5 LAND K)
00F0 2105  0005      75   ld r5,#(5 LAND KN)
00F4 2105  0000      76   ld r5,#(5 LAND SIZEOF REC)
00F8 2105  0000      77   ld r5,#(5 LAND back)
             **** ERROR  110
00FC 2105  0000      78   ld r5,#(5 LAND fwd)
             **** ERROR  110
0100 2105  0000      79   ld r5,#(5 LAND xdat)
             **** ERROR  110
0104 2105  0000      80   ld r5,#(5 LAND other)
             **** ERROR  110
0108 2105  0001      81   ld r5,#(5 LAND 33)
010C 2105  0000      82   ld r5,#(5 LAND 16)
0110 2105  0000      83   ld r5,#(5 LAND 32)
0114 2105  0000      84   ld r5,#(-5 LAND 0)
0118 2105  0001      85   ld r5,#(-5 LAND 1)
011C 2105  0001      86   ld r5,#(-5 LAND 5)
0120 2105  FFFB      87   ld r5,#(-5 LAND -5)
0124 2105  007B      88   ld r5,#(-5 LAND %7F)
0128 2105  00FB      89   ld r5,#(-5 LAND %FF)
012C 2105  7FFB      90   ld r5,#(-5 LAND %7FFF)
0130 2105  FFFB      91   ld r5,#(-5 LAND %FFFF)
0134 2105  8000      92   ld r5,#(-5 LAND %8000)
0138 2105  5678      93   ld r5,#(-5 LAND %12345678)
013C 2105  FFFB      94   ld r5,#(-5 LAND %FFFFFFFF)
0140 2105  0041      95   ld r5,#(-5 LAND 'A')
0144 2105  4142      96   ld r5,#(-5 LAND 'AB')
0148 2105  0003      97   ld r5,#(-5 LAND K)
014C 2105  FFF9      98   ld r5,#(-5 LAND KN)
0150 2105  0008      99   ld r5,#(-5 LAND SIZEOF REC)
0154 2105  0000     100   ld r5,#(-5 LAND back)
             **** ERROR  110
0158 2105  0000     101   ld r5,#(-5 LAND fwd)
             **** ERROR  110
015C 2105  0000     102   ld r5,#(-5 LAND xdat)
             **** ERROR  110
0160 2105  0000     103   ld r5,#(-5 LAND other)
             **** ERROR  110
0164 2105  0021     104   ld r5,#(-5 LAND 33)
0168 2105  0010     105   ld r5,#(-5 LAND 16)
016C 2105  0020     106   ld r5,#(-5 LAND 32)
0170 2105  0000     107   ld r5,#(%7F LAND 0)
0174 2105  0001     108   ld r5,#(%7F LAND 1)
0178 2105  0005     109   ld r5,#(%7F LAND 5)
017C 2105  007B     110   ld r5,#(%7F LAND -5)
0180 2105  007F     111   ld r5,#(%7F LAND %7F)
0184 2105  007F     112   ld r5,#(%7F LAND %FF)
0188 2105  007F     113   ld r5,#(%7F LAND %7FFF)
018C 2105  007F     114   ld r5,#(%7F LAND %FFFF)
0190 2105  0000     115   ld r5,#(%7F LAND %8000)
0194 2105  0078     116   ld r5,#(%7F LAND %12345678)
0198 2105  007F     117   ld r5,#(%7F LAND %FFFFFFFF)
019C 2105  0041     118   ld r5,#(%7F LAND 'A')
01A0 2105  0042     119   ld r5,#(%7F LAND 'AB')
01A4 2105  0007     120   ld r5,#(%7F LAND K)
01A8 2105  007D     121   ld r5,#(%7F LAND KN)
01AC 2105  0008     122   ld r5,#(%7F LAND SIZEOF REC)
01B0 2105  0000     123   ld r5,#(%7F LAND back)
             **** ERROR  110
01B4 2105  0000     124   ld r5,#(%7F LAND fwd)
             **** ERROR  110
01B8 2105  0000     125   ld r5,#(%7F LAND xdat)
             **** ERROR  110
01BC 2105  0000     126   ld r5,#(%7F LAND other)
             **** ERROR  110
01C0 2105  0021     127   ld r5,#(%7F LAND 33)
01C4 2105  0010     128   ld r5,#(%7F LAND 16)
01C8 2105  0020     129   ld r5,#(%7F LAND 32)
01CC 2105  0000     130   ld r5,#(%FF LAND 0)
01D0 2105  0001     131   ld r5,#(%FF LAND 1)
01D4 2105  0005     132   ld r5,#(%FF LAND 5)
01D8 2105  00FB     133   ld r5,#(%FF LAND -5)
01DC 2105  007F     134   ld r5,#(%FF LAND %7F)
01E0 2105  00FF     135   ld r5,#(%FF LAND %FF)
01E4 2105  00FF     136   ld r5,#(%FF LAND %7FFF)
01E8 2105  00FF     137   ld r5,#(%FF LAND %FFFF)
01EC 2105  0000     138   ld r5,#(%FF LAND %8000)
01F0 2105  0078     139   ld r5,#(%FF LAND %12345678)
01F4 2105  00FF     140   ld r5,#(%FF LAND %FFFFFFFF)
01F8 2105  0041     141   ld r5,#(%FF LAND 'A')
01FC 2105  0042     142   ld r5,#(%FF LAND 'AB')
0200 2105  0007     143   ld r5,#(%FF LAND K)
0204 2105  00FD     144   ld r5,#(%FF LAND KN)
0208 2105  0008     145   ld r5,#(%FF LAND SIZEOF REC)
020C 2105  0000     146   ld r5,#(%FF LAND back)
             **** ERROR  110
0210 2105  0000     147   ld r5,#(%FF LAND fwd)
             **** ERROR  110
0214 2105  0000     148   ld r5,#(%FF LAND xdat)
             **** ERROR  110
0218 2105  0000     149   ld r5,#(%FF LAND other)
             **** ERROR  110
021C 2105  0021     150   ld r5,#(%FF LAND 33)
0220 2105  0010     151   ld r5,#(%FF LAND 16)
0224 2105  0020     152   ld r5,#(%FF LAND 32)
0228 2105  0000     153   ld r5,#(%7FFF LAND 0)
022C 2105  0001     154   ld r5,#(%7FFF LAND 1)
0230 2105  0005     155   ld r5,#(%7FFF LAND 5)
0234 2105  7FFB     156   ld r5,#(%7FFF LAND -5)
0238 2105  007F     157   ld r5,#(%7FFF LAND %7F)
023C 2105  00FF     158   ld r5,#(%7FFF LAND %FF)
0240 2105  7FFF     159   ld r5,#(%7FFF LAND %7FFF)
0244 2105  7FFF     160   ld r5,#(%7FFF LAND %FFFF)
0248 2105  0000     161   ld r5,#(%7FFF LAND %8000)
024C 2105  5678     162   ld r5,#(%7FFF LAND %12345678)
0250 2105  7FFF     163   ld r5,#(%7FFF LAND %FFFFFFFF)
0254 2105  0041     164   ld r5,#(%7FFF LAND 'A')
0258 2105  4142     165   ld r5,#(%7FFF LAND 'AB')
025C 2105  0007     166   ld r5,#(%7FFF LAND K)
0260 2105  7FFD     167   ld r5,#(%7FFF LAND KN)
0264 2105  0008     168   ld r5,#(%7FFF LAND SIZEOF REC)
0268 2105  0000     169   ld r5,#(%7FFF LAND back)
             **** ERROR  110
026C 2105  0000     170   ld r5,#(%7FFF LAND fwd)
             **** ERROR  110
0270 2105  0000     171   ld r5,#(%7FFF LAND xdat)
             **** ERROR  110
0274 2105  0000     172   ld r5,#(%7FFF LAND other)
             **** ERROR  110
0278 2105  0021     173   ld r5,#(%7FFF LAND 33)
027C 2105  0010     174   ld r5,#(%7FFF LAND 16)
0280 2105  0020     175   ld r5,#(%7FFF LAND 32)
0284 2105  0000     176   ld r5,#(%FFFF LAND 0)
0288 2105  0001     177   ld r5,#(%FFFF LAND 1)
028C 2105  0005     178   ld r5,#(%FFFF LAND 5)
0290 2105  FFFB     179   ld r5,#(%FFFF LAND -5)
0294 2105  007F     180   ld r5,#(%FFFF LAND %7F)
0298 2105  00FF     181   ld r5,#(%FFFF LAND %FF)
029C 2105  7FFF     182   ld r5,#(%FFFF LAND %7FFF)
02A0 2105  FFFF     183   ld r5,#(%FFFF LAND %FFFF)
02A4 2105  8000     184   ld r5,#(%FFFF LAND %8000)
02A8 2105  5678     185   ld r5,#(%FFFF LAND %12345678)
02AC 2105  FFFF     186   ld r5,#(%FFFF LAND %FFFFFFFF)
02B0 2105  0041     187   ld r5,#(%FFFF LAND 'A')
02B4 2105  4142     188   ld r5,#(%FFFF LAND 'AB')
02B8 2105  0007     189   ld r5,#(%FFFF LAND K)
02BC 2105  FFFD     190   ld r5,#(%FFFF LAND KN)
02C0 2105  0008     191   ld r5,#(%FFFF LAND SIZEOF REC)
02C4 2105  0000     192   ld r5,#(%FFFF LAND back)
             **** ERROR  110
02C8 2105  0000     193   ld r5,#(%FFFF LAND fwd)
             **** ERROR  110
02CC 2105  0000     194   ld r5,#(%FFFF LAND xdat)
             **** ERROR  110
02D0 2105  0000     195   ld r5,#(%FFFF LAND other)
             **** ERROR  110
02D4 2105  0021     196   ld r5,#(%FFFF LAND 33)
02D8 2105  0010     197   ld r5,#(%FFFF LAND 16)
02DC 2105  0020     198   ld r5,#(%FFFF LAND 32)
02E0 2105  0000     199   ld r5,#(%8000 LAND 0)
02E4 2105  0000     200   ld r5,#(%8000 LAND 1)
02E8 2105  0000     201   ld r5,#(%8000 LAND 5)
02EC 2105  8000     202   ld r5,#(%8000 LAND -5)
02F0 2105  0000     203   ld r5,#(%8000 LAND %7F)
02F4 2105  0000     204   ld r5,#(%8000 LAND %FF)
02F8 2105  0000     205   ld r5,#(%8000 LAND %7FFF)
02FC 2105  8000     206   ld r5,#(%8000 LAND %FFFF)
0300 2105  8000     207   ld r5,#(%8000 LAND %8000)
0304 2105  0000     208   ld r5,#(%8000 LAND %12345678)
0308 2105  8000     209   ld r5,#(%8000 LAND %FFFFFFFF)
030C 2105  0000     210   ld r5,#(%8000 LAND 'A')
0310 2105  0000     211   ld r5,#(%8000 LAND 'AB')
0314 2105  0000     212   ld r5,#(%8000 LAND K)
0318 2105  8000     213   ld r5,#(%8000 LAND KN)
031C 2105  0000     214   ld r5,#(%8000 LAND SIZEOF REC)
0320 2105  0000     215   ld r5,#(%8000 LAND back)
             **** ERROR  110
0324 2105  0000     216   ld r5,#(%8000 LAND fwd)
             **** ERROR  110
0328 2105  0000     217   ld r5,#(%8000 LAND xdat)
             **** ERROR  110
032C 2105  0000     218   ld r5,#(%8000 LAND other)
             **** ERROR  110
0330 2105  0000     219   ld r5,#(%8000 LAND 33)
0334 2105  0000     220   ld r5,#(%8000 LAND 16)
0338 2105  0000     221   ld r5,#(%8000 LAND 32)
033C 2105  0000     222   ld r5,#(%12345678 LAND 0)
0340 2105  0000     223   ld r5,#(%12345678 LAND 1)
0344 2105  0000     224   ld r5,#(%12345678 LAND 5)
0348 2105  5678     225   ld r5,#(%12345678 LAND -5)
034C 2105  0078     226   ld r5,#(%12345678 LAND %7F)
0350 2105  0078     227   ld r5,#(%12345678 LAND %FF)
0354 2105  5678     228   ld r5,#(%12345678 LAND %7FFF)
0358 2105  5678     229   ld r5,#(%12345678 LAND %FFFF)
035C 2105  0000     230   ld r5,#(%12345678 LAND %8000)
0360 2105  5678     231   ld r5,#(%12345678 LAND %12345678)
0364 2105  5678     232   ld r5,#(%12345678 LAND %FFFFFFFF)
0368 2105  0040     233   ld r5,#(%12345678 LAND 'A')
036C 2105  4040     234   ld r5,#(%12345678 LAND 'AB')
0370 2105  0000     235   ld r5,#(%12345678 LAND K)
0374 2105  5678     236   ld r5,#(%12345678 LAND KN)
0378 2105  0008     237   ld r5,#(%12345678 LAND SIZEOF REC)
037C 2105  0000     238   ld r5,#(%12345678 LAND back)
             **** ERROR  110
0380 2105  0000     239   ld r5,#(%12345678 LAND fwd)
             **** ERROR  110
0384 2105  0000     240   ld r5,#(%12345678 LAND xdat)
             **** ERROR  110
0388 2105  0000     241   ld r5,#(%12345678 LAND other)
             **** ERROR  110
038C 2105  0020     242   ld r5,#(%12345678 LAND 33)
0390 2105  0010     243   ld r5,#(%12345678 LAND 16)
0394 2105  0020     244   ld r5,#(%12345678 LAND 32)
0398 2105  0000     245   ld r5,#(%FFFFFFFF LAND 0)
039C 2105  0001     246   ld r5,#(%FFFFFFFF LAND 1)
03A0 2105  0005     247   ld r5,#(%FFFFFFFF LAND 5)
03A4 2105  FFFB     248   ld r5,#(%FFFFFFFF LAND -5)
03A8 2105  007F     249   ld r5,#(%FFFFFFFF LAND %7F)
03AC 2105  00FF     250   ld r5,#(%FFFFFFFF LAND %FF)
03B0 2105  7FFF     251   ld r5,#(%FFFFFFFF LAND %7FFF)
03B4 2105  FFFF     252   ld r5,#(%FFFFFFFF LAND %FFFF)
03B8 2105  8000     253   ld r5,#(%FFFFFFFF LAND %8000)
03BC 2105  5678     254   ld r5,#(%FFFFFFFF LAND %12345678)
03C0 2105  FFFF     255   ld r5,#(%FFFFFFFF LAND %FFFFFFFF)
03C4 2105  0041     256   ld r5,#(%FFFFFFFF LAND 'A')
03C8 2105  4142     257   ld r5,#(%FFFFFFFF LAND 'AB')
03CC 2105  0007     258   ld r5,#(%FFFFFFFF LAND K)
03D0 2105  FFFD     259   ld r5,#(%FFFFFFFF LAND KN)
03D4 2105  0008     260   ld r5,#(%FFFFFFFF LAND SIZEOF REC)
03D8 2105  0000     261   ld r5,#(%FFFFFFFF LAND back)
             **** ERROR  110
03DC 2105  0000     262   ld r5,#(%FFFFFFFF LAND fwd)
             **** ERROR  110
03E0 2105  0000     263   ld r5,#(%FFFFFFFF LAND xdat)
             **** ERROR  110
03E4 2105  0000     264   ld r5,#(%FFFFFFFF LAND other)
             **** ERROR  110
03E8 2105  0021     265   ld r5,#(%FFFFFFFF LAND 33)
03EC 2105  0010     266   ld r5,#(%FFFFFFFF LAND 16)
03F0 2105  0020     267   ld r5,#(%FFFFFFFF LAND 32)
03F4 2105  0000     268   ld r5,#('A' LAND 0)
03F8 2105  0001     269   ld r5,#('A' LAND 1)
03FC 2105  0001     270   ld r5,#('A' LAND 5)
0400 2105  0041     271   ld r5,#('A' LAND -5)
0404 2105  0041     272   ld r5,#('A' LAND %7F)
0408 2105  0041     273   ld r5,#('A' LAND %FF)
040C 2105  0041     274   ld r5,#('A' LAND %7FFF)
0410 2105  0041     275   ld r5,#('A' LAND %FFFF)
0414 2105  0000     276   ld r5,#('A' LAND %8000)
0418 2105  0040     277   ld r5,#('A' LAND %12345678)
041C 2105  0041     278   ld r5,#('A' LAND %FFFFFFFF)
0420 2105  0041     279   ld r5,#('A' LAND 'A')
0424 2105  0040     280   ld r5,#('A' LAND 'AB')
0428 2105  0001     281   ld r5,#('A' LAND K)
042C 2105  0041     282   ld r5,#('A' LAND KN)
0430 2105  0000     283   ld r5,#('A' LAND SIZEOF REC)
0434 2105  0000     284   ld r5,#('A' LAND back)
             **** ERROR  110
0438 2105  0000     285   ld r5,#('A' LAND fwd)
             **** ERROR  110
043C 2105  0000     286   ld r5,#('A' LAND xdat)
             **** ERROR  110
0440 2105  0000     287   ld r5,#('A' LAND other)
             **** ERROR  110
0444 2105  0001     288   ld r5,#('A' LAND 33)
0448 2105  0000     289   ld r5,#('A' LAND 16)
044C 2105  0000     290   ld r5,#('A' LAND 32)
0450 2105  0000     291   ld r5,#('AB' LAND 0)
0454 2105  0000     292   ld r5,#('AB' LAND 1)
0458 2105  0000     293   ld r5,#('AB' LAND 5)
045C 2105  4142     294   ld r5,#('AB' LAND -5)
0460 2105  0042     295   ld r5,#('AB' LAND %7F)
0464 2105  0042     296   ld r5,#('AB' LAND %FF)
0468 2105  4142     297   ld r5,#('AB' LAND %7FFF)
046C 2105  4142     298   ld r5,#('AB' LAND %FFFF)
0470 2105  0000     299   ld r5,#('AB' LAND %8000)
0474 2105  4040     300   ld r5,#('AB' LAND %12345678)
0478 2105  4142     301   ld r5,#('AB' LAND %FFFFFFFF)
047C 2105  0040     302   ld r5,#('AB' LAND 'A')
0480 2105  4142     303   ld r5,#('AB' LAND 'AB')
0484 2105  0002     304   ld r5,#('AB' LAND K)
0488 2105  4140     305   ld r5,#('AB' LAND KN)
048C 2105  0000     306   ld r5,#('AB' LAND SIZEOF REC)
0490 2105  0000     307   ld r5,#('AB' LAND back)
             **** ERROR  110
0494 2105  0000     308   ld r5,#('AB' LAND fwd)
             **** ERROR  110
0498 2105  0000     309   ld r5,#('AB' LAND xdat)
             **** ERROR  110
049C 2105  0000     310   ld r5,#('AB' LAND other)
             **** ERROR  110
04A0 2105  0000     311   ld r5,#('AB' LAND 33)
04A4 2105  0000     312   ld r5,#('AB' LAND 16)
04A8 2105  0000     313   ld r5,#('AB' LAND 32)
04AC 2105  0000     314   ld r5,#(K LAND 0)
04B0 2105  0001     315   ld r5,#(K LAND 1)
04B4 2105  0005     316   ld r5,#(K LAND 5)
04B8 2105  0003     317   ld r5,#(K LAND -5)
04BC 2105  0007     318   ld r5,#(K LAND %7F)
04C0 2105  0007     319   ld r5,#(K LAND %FF)
04C4 2105  0007     320   ld r5,#(K LAND %7FFF)
04C8 2105  0007     321   ld r5,#(K LAND %FFFF)
04CC 2105  0000     322   ld r5,#(K LAND %8000)
04D0 2105  0000     323   ld r5,#(K LAND %12345678)
04D4 2105  0007     324   ld r5,#(K LAND %FFFFFFFF)
04D8 2105  0001     325   ld r5,#(K LAND 'A')
04DC 2105  0002     326   ld r5,#(K LAND 'AB')
04E0 2105  0007     327   ld r5,#(K LAND K)
04E4 2105  0005     328   ld r5,#(K LAND KN)
04E8 2105  0000     329   ld r5,#(K LAND SIZEOF REC)
04EC 2105  0000     330   ld r5,#(K LAND back)
             **** ERROR  110
04F0 2105  0000     331   ld r5,#(K LAND fwd)
             **** ERROR  110
04F4 2105  0000     332   ld r5,#(K LAND xdat)
             **** ERROR  110
04F8 2105  0000     333   ld r5,#(K LAND other)
             **** ERROR  110
04FC 2105  0001     334   ld r5,#(K LAND 33)
0500 2105  0000     335   ld r5,#(K LAND 16)
0504 2105  0000     336   ld r5,#(K LAND 32)
0508 2105  0000     337   ld r5,#(KN LAND 0)
050C 2105  0001     338   ld r5,#(KN LAND 1)
0510 2105  0005     339   ld r5,#(KN LAND 5)
0514 2105  FFF9     340   ld r5,#(KN LAND -5)
0518 2105  007D     341   ld r5,#(KN LAND %7F)
051C 2105  00FD     342   ld r5,#(KN LAND %FF)
0520 2105  7FFD     343   ld r5,#(KN LAND %7FFF)
0524 2105  FFFD     344   ld r5,#(KN LAND %FFFF)
0528 2105  8000     345   ld r5,#(KN LAND %8000)
052C 2105  5678     346   ld r5,#(KN LAND %12345678)
0530 2105  FFFD     347   ld r5,#(KN LAND %FFFFFFFF)
0534 2105  0041     348   ld r5,#(KN LAND 'A')
0538 2105  4140     349   ld r5,#(KN LAND 'AB')
053C 2105  0005     350   ld r5,#(KN LAND K)
0540 2105  FFFD     351   ld r5,#(KN LAND KN)
0544 2105  0008     352   ld r5,#(KN LAND SIZEOF REC)
0548 2105  0000     353   ld r5,#(KN LAND back)
             **** ERROR  110
054C 2105  0000     354   ld r5,#(KN LAND fwd)
             **** ERROR  110
0550 2105  0000     355   ld r5,#(KN LAND xdat)
             **** ERROR  110
0554 2105  0000     356   ld r5,#(KN LAND other)
             **** ERROR  110
0558 2105  0021     357   ld r5,#(KN LAND 33)
055C 2105  0010     358   ld r5,#(KN LAND 16)
0560 2105  0020     359   ld r5,#(KN LAND 32)
0564 2105  0000     360   ld r5,#(SIZEOF REC LAND 0)
0568 2105  0000     361   ld r5,#(SIZEOF REC LAND 1)
056C 2105  0000     362   ld r5,#(SIZEOF REC LAND 5)
0570 2105  0008     363   ld r5,#(SIZEOF REC LAND -5)
0574 2105  0008     364   ld r5,#(SIZEOF REC LAND %7F)
0578 2105  0008     365   ld r5,#(SIZEOF REC LAND %FF)
057C 2105  0008     366   ld r5,#(SIZEOF REC LAND %7FFF)
0580 2105  0008     367   ld r5,#(SIZEOF REC LAND %FFFF)
0584 2105  0000     368   ld r5,#(SIZEOF REC LAND %8000)
0588 2105  0008     369   ld r5,#(SIZEOF REC LAND %12345678)
058C 2105  0008     370   ld r5,#(SIZEOF REC LAND %FFFFFFFF)
0590 2105  0000     371   ld r5,#(SIZEOF REC LAND 'A')
0594 2105  0000     372   ld r5,#(SIZEOF REC LAND 'AB')
0598 2105  0000     373   ld r5,#(SIZEOF REC LAND K)
059C 2105  0008     374   ld r5,#(SIZEOF REC LAND KN)
05A0 2105  0008     375   ld r5,#(SIZEOF REC LAND SIZEOF REC)
05A4 2105  0000     376   ld r5,#(SIZEOF REC LAND back)
             **** ERROR  110
05A8 2105  0000     377   ld r5,#(SIZEOF REC LAND fwd)
             **** ERROR  110
05AC 2105  0000     378   ld r5,#(SIZEOF REC LAND xdat)
             **** ERROR  110
05B0 2105  0000     379   ld r5,#(SIZEOF REC LAND other)
             **** ERROR  110
05B4 2105  0000     380   ld r5,#(SIZEOF REC LAND 33)
05B8 2105  0000     381   ld r5,#(SIZEOF REC LAND 16)
05BC 2105  0000     382   ld r5,#(SIZEOF REC LAND 32)
05C0 2105  0000     383   ld r5,#(back LAND 0)
             **** ERROR  110
05C4 2105  0000     384   ld r5,#(back LAND 1)
             **** ERROR  110
05C8 2105  0000     385   ld r5,#(back LAND 5)
             **** ERROR  110
05CC 2105  0000     386   ld r5,#(back LAND -5)
             **** ERROR  110
05D0 2105  0000     387   ld r5,#(back LAND %7F)
             **** ERROR  110
05D4 2105  0000     388   ld r5,#(back LAND %FF)
             **** ERROR  110
05D8 2105  0000     389   ld r5,#(back LAND %7FFF)
             **** ERROR  110
05DC 2105  0000     390   ld r5,#(back LAND %FFFF)
             **** ERROR  110
05E0 2105  0000     391   ld r5,#(back LAND %8000)
             **** ERROR  110
05E4 2105  0000     392   ld r5,#(back LAND %12345678)
             **** ERROR  110
05E8 2105  0000     393   ld r5,#(back LAND %FFFFFFFF)
             **** ERROR  110
05EC 2105  0000     394   ld r5,#(back LAND 'A')
             **** ERROR  110
05F0 2105  0000     395   ld r5,#(back LAND 'AB')
             **** ERROR  110
05F4 2105  0000     396   ld r5,#(back LAND K)
             **** ERROR  110
05F8 2105  0000     397   ld r5,#(back LAND KN)
             **** ERROR  110
05FC 2105  0000     398   ld r5,#(back LAND SIZEOF REC)
             **** ERROR  110
0600 2105  0000     399   ld r5,#(back LAND back)
             **** ERROR  110
0604 2105  0000     400   ld r5,#(back LAND fwd)
             **** ERROR  110
0608 2105  0000     401   ld r5,#(back LAND xdat)
             **** ERROR  110
060C 2105  0000     402   ld r5,#(back LAND other)
             **** ERROR  110
0610 2105  0000     403   ld r5,#(back LAND 33)
             **** ERROR  110
0614 2105  0000     404   ld r5,#(back LAND 16)
             **** ERROR  110
0618 2105  0000     405   ld r5,#(back LAND 32)
             **** ERROR  110
061C 2105  0000     406   ld r5,#(fwd LAND 0)
             **** ERROR  110
0620 2105  0000     407   ld r5,#(fwd LAND 1)
             **** ERROR  110
0624 2105  0000     408   ld r5,#(fwd LAND 5)
             **** ERROR  110
0628 2105  0000     409   ld r5,#(fwd LAND -5)
             **** ERROR  110
062C 2105  0000     410   ld r5,#(fwd LAND %7F)
             **** ERROR  110
0630 2105  0000     411   ld r5,#(fwd LAND %FF)
             **** ERROR  110
0634 2105  0000     412   ld r5,#(fwd LAND %7FFF)
             **** ERROR  110
0638 2105  0000     413   ld r5,#(fwd LAND %FFFF)
             **** ERROR  110
063C 2105  0000     414   ld r5,#(fwd LAND %8000)
             **** ERROR  110
0640 2105  0000     415   ld r5,#(fwd LAND %12345678)
             **** ERROR  110
0644 2105  0000     416   ld r5,#(fwd LAND %FFFFFFFF)
             **** ERROR  110
0648 2105  0000     417   ld r5,#(fwd LAND 'A')
             **** ERROR  110
064C 2105  0000     418   ld r5,#(fwd LAND 'AB')
             **** ERROR  110
0650 2105  0000     419   ld r5,#(fwd LAND K)
             **** ERROR  110
0654 2105  0000     420   ld r5,#(fwd LAND KN)
             **** ERROR  110
0658 2105  0000     421   ld r5,#(fwd LAND SIZEOF REC)
             **** ERROR  110
065C 2105  0000     422   ld r5,#(fwd LAND back)
             **** ERROR  110
0660 2105  0000     423   ld r5,#(fwd LAND fwd)
             **** ERROR  110
0664 2105  0000     424   ld r5,#(fwd LAND xdat)
             **** ERROR  110
0668 2105  0000     425   ld r5,#(fwd LAND other)
             **** ERROR  110
066C 2105  0000     426   ld r5,#(fwd LAND 33)
             **** ERROR  110
0670 2105  0000     427   ld r5,#(fwd LAND 16)
             **** ERROR  110
0674 2105  0000     428   ld r5,#(fwd LAND 32)
             **** ERROR  110
0678 2105  0000     429   ld r5,#(xdat LAND 0)
             **** ERROR  110
067C 2105  0000     430   ld r5,#(xdat LAND 1)
             **** ERROR  110
0680 2105  0000     431   ld r5,#(xdat LAND 5)
             **** ERROR  110
0684 2105  0000     432   ld r5,#(xdat LAND -5)
             **** ERROR  110
0688 2105  0000     433   ld r5,#(xdat LAND %7F)
             **** ERROR  110
068C 2105  0000     434   ld r5,#(xdat LAND %FF)
             **** ERROR  110
0690 2105  0000     435   ld r5,#(xdat LAND %7FFF)
             **** ERROR  110
0694 2105  0000     436   ld r5,#(xdat LAND %FFFF)
             **** ERROR  110
0698 2105  0000     437   ld r5,#(xdat LAND %8000)
             **** ERROR  110
069C 2105  0000     438   ld r5,#(xdat LAND %12345678)
             **** ERROR  110
06A0 2105  0000     439   ld r5,#(xdat LAND %FFFFFFFF)
             **** ERROR  110
06A4 2105  0000     440   ld r5,#(xdat LAND 'A')
             **** ERROR  110
06A8 2105  0000     441   ld r5,#(xdat LAND 'AB')
             **** ERROR  110
06AC 2105  0000     442   ld r5,#(xdat LAND K)
             **** ERROR  110
06B0 2105  0000     443   ld r5,#(xdat LAND KN)
             **** ERROR  110
06B4 2105  0000     444   ld r5,#(xdat LAND SIZEOF REC)
             **** ERROR  110
06B8 2105  0000     445   ld r5,#(xdat LAND back)
             **** ERROR  110
06BC 2105  0000     446   ld r5,#(xdat LAND fwd)
             **** ERROR  110
06C0 2105  0000     447   ld r5,#(xdat LAND xdat)
             **** ERROR  110
06C4 2105  0000     448   ld r5,#(xdat LAND other)
             **** ERROR  110
06C8 2105  0000     449   ld r5,#(xdat LAND 33)
             **** ERROR  110
06CC 2105  0000     450   ld r5,#(xdat LAND 16)
             **** ERROR  110
06D0 2105  0000     451   ld r5,#(xdat LAND 32)
             **** ERROR  110
06D4 2105  0000     452   ld r5,#(other LAND 0)
             **** ERROR  110
06D8 2105  0000     453   ld r5,#(other LAND 1)
             **** ERROR  110
06DC 2105  0000     454   ld r5,#(other LAND 5)
             **** ERROR  110
06E0 2105  0000     455   ld r5,#(other LAND -5)
             **** ERROR  110
06E4 2105  0000     456   ld r5,#(other LAND %7F)
             **** ERROR  110
06E8 2105  0000     457   ld r5,#(other LAND %FF)
             **** ERROR  110
06EC 2105  0000     458   ld r5,#(other LAND %7FFF)
             **** ERROR  110
06F0 2105  0000     459   ld r5,#(other LAND %FFFF)
             **** ERROR  110
06F4 2105  0000     460   ld r5,#(other LAND %8000)
             **** ERROR  110
06F8 2105  0000     461   ld r5,#(other LAND %12345678)
             **** ERROR  110
06FC 2105  0000     462   ld r5,#(other LAND %FFFFFFFF)
             **** ERROR  110
0700 2105  0000     463   ld r5,#(other LAND 'A')
             **** ERROR  110
0704 2105  0000     464   ld r5,#(other LAND 'AB')
             **** ERROR  110
0708 2105  0000     465   ld r5,#(other LAND K)
             **** ERROR  110
070C 2105  0000     466   ld r5,#(other LAND KN)
             **** ERROR  110
0710 2105  0000     467   ld r5,#(other LAND SIZEOF REC)
             **** ERROR  110
0714 2105  0000     468   ld r5,#(other LAND back)
             **** ERROR  110
0718 2105  0000     469   ld r5,#(other LAND fwd)
             **** ERROR  110
071C 2105  0000     470   ld r5,#(other LAND xdat)
             **** ERROR  110
0720 2105  0000     471   ld r5,#(other LAND other)
             **** ERROR  110
0724 2105  0000     472   ld r5,#(other LAND 33)
             **** ERROR  110
0728 2105  0000     473   ld r5,#(other LAND 16)
             **** ERROR  110
072C 2105  0000     474   ld r5,#(other LAND 32)
             **** ERROR  110
0730 2105  0000     475   ld r5,#(33 LAND 0)
0734 2105  0001     476   ld r5,#(33 LAND 1)
0738 2105  0001     477   ld r5,#(33 LAND 5)
073C 2105  0021     478   ld r5,#(33 LAND -5)
0740 2105  0021     479   ld r5,#(33 LAND %7F)
0744 2105  0021     480   ld r5,#(33 LAND %FF)
0748 2105  0021     481   ld r5,#(33 LAND %7FFF)
074C 2105  0021     482   ld r5,#(33 LAND %FFFF)
0750 2105  0000     483   ld r5,#(33 LAND %8000)
0754 2105  0020     484   ld r5,#(33 LAND %12345678)
0758 2105  0021     485   ld r5,#(33 LAND %FFFFFFFF)
075C 2105  0001     486   ld r5,#(33 LAND 'A')
0760 2105  0000     487   ld r5,#(33 LAND 'AB')
0764 2105  0001     488   ld r5,#(33 LAND K)
0768 2105  0021     489   ld r5,#(33 LAND KN)
076C 2105  0000     490   ld r5,#(33 LAND SIZEOF REC)
0770 2105  0000     491   ld r5,#(33 LAND back)
             **** ERROR  110
0774 2105  0000     492   ld r5,#(33 LAND fwd)
             **** ERROR  110
0778 2105  0000     493   ld r5,#(33 LAND xdat)
             **** ERROR  110
077C 2105  0000     494   ld r5,#(33 LAND other)
             **** ERROR  110
0780 2105  0021     495   ld r5,#(33 LAND 33)
0784 2105  0000     496   ld r5,#(33 LAND 16)
0788 2105  0020     497   ld r5,#(33 LAND 32)
078C 2105  0000     498   ld r5,#(16 LAND 0)
0790 2105  0000     499   ld r5,#(16 LAND 1)
0794 2105  0000     500   ld r5,#(16 LAND 5)
0798 2105  0010     501   ld r5,#(16 LAND -5)
079C 2105  0010     502   ld r5,#(16 LAND %7F)
07A0 2105  0010     503   ld r5,#(16 LAND %FF)
07A4 2105  0010     504   ld r5,#(16 LAND %7FFF)
07A8 2105  0010     505   ld r5,#(16 LAND %FFFF)
07AC 2105  0000     506   ld r5,#(16 LAND %8000)
07B0 2105  0010     507   ld r5,#(16 LAND %12345678)
07B4 2105  0010     508   ld r5,#(16 LAND %FFFFFFFF)
07B8 2105  0000     509   ld r5,#(16 LAND 'A')
07BC 2105  0000     510   ld r5,#(16 LAND 'AB')
07C0 2105  0000     511   ld r5,#(16 LAND K)
07C4 2105  0010     512   ld r5,#(16 LAND KN)
07C8 2105  0000     513   ld r5,#(16 LAND SIZEOF REC)
07CC 2105  0000     514   ld r5,#(16 LAND back)
             **** ERROR  110
07D0 2105  0000     515   ld r5,#(16 LAND fwd)
             **** ERROR  110
07D4 2105  0000     516   ld r5,#(16 LAND xdat)
             **** ERROR  110
07D8 2105  0000     517   ld r5,#(16 LAND other)
             **** ERROR  110
07DC 2105  0000     518   ld r5,#(16 LAND 33)
07E0 2105  0010     519   ld r5,#(16 LAND 16)
07E4 2105  0000     520   ld r5,#(16 LAND 32)
07E8 2105  0000     521   ld r5,#(32 LAND 0)
07EC 2105  0000     522   ld r5,#(32 LAND 1)
07F0 2105  0000     523   ld r5,#(32 LAND 5)
07F4 2105  0020     524   ld r5,#(32 LAND -5)
07F8 2105  0020     525   ld r5,#(32 LAND %7F)
07FC 2105  0020     526   ld r5,#(32 LAND %FF)
0800 2105  0020     527   ld r5,#(32 LAND %7FFF)
0804 2105  0020     528   ld r5,#(32 LAND %FFFF)
0808 2105  0000     529   ld r5,#(32 LAND %8000)
080C 2105  0020     530   ld r5,#(32 LAND %12345678)
0810 2105  0020     531   ld r5,#(32 LAND %FFFFFFFF)
0814 2105  0000     532   ld r5,#(32 LAND 'A')
0818 2105  0000     533   ld r5,#(32 LAND 'AB')
081C 2105  0000     534   ld r5,#(32 LAND K)
0820 2105  0020     535   ld r5,#(32 LAND KN)
0824 2105  0000     536   ld r5,#(32 LAND SIZEOF REC)
0828 2105  0000     537   ld r5,#(32 LAND back)
             **** ERROR  110
082C 2105  0000     538   ld r5,#(32 LAND fwd)
             **** ERROR  110
0830 2105  0000     539   ld r5,#(32 LAND xdat)
             **** ERROR  110
0834 2105  0000     540   ld r5,#(32 LAND other)
             **** ERROR  110
0838 2105  0020     541   ld r5,#(32 LAND 33)
083C 2105  0000     542   ld r5,#(32 LAND 16)
0840 2105  0020     543   ld r5,#(32 LAND 32)
                    544 fwd:
0844 9E08           545   ret
0846                546 END tproc
                    547 END t

 168 errors
Assembly complete
