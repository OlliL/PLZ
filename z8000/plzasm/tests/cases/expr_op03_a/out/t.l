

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
0000 6105  0000      15   ld r5,0 / 0
0004 6105  0000      16   ld r5,0 / 1
0008 6105  0000      17   ld r5,0 / 5
000C 6105  0000      18   ld r5,0 / %7F
0010 6105  0000      19   ld r5,0 / %FF
0014 6105  0000      20   ld r5,0 / %7FFF
0018 6105  0000      21   ld r5,0 / %FFFF
001C 6105  0000      22   ld r5,0 / %8000
0020 6105  0000      23   ld r5,0 / %12345678
0024 6105  0000      24   ld r5,0 / 'A'
0028 6105  0000      25   ld r5,0 / 'AB'
002C 6105  0000      26   ld r5,0 / K
0030 6105  0000      27   ld r5,0 / SIZEOF REC
0034 6105  0000      28   ld r5,0 / back
             **** ERROR  110
0038 6105  0000      29   ld r5,0 / fwd
             **** ERROR  110
003C 6105  0000      30   ld r5,0 / xdat
             **** ERROR  110
0040 6105  0000      31   ld r5,0 / other
             **** ERROR  110
0044 6105  0000      32   ld r5,0 / 33
0048 6105  0000      33   ld r5,0 / 16
004C 6105  0000      34   ld r5,0 / 32
0050 6105  0001      35   ld r5,1 / 0
0054 6105  0001      36   ld r5,1 / 1
0058 6105  0000      37   ld r5,1 / 5
005C 6105  0000      38   ld r5,1 / %7F
0060 6105  0000      39   ld r5,1 / %FF
0064 6105  0000      40   ld r5,1 / %7FFF
0068 6105  0000      41   ld r5,1 / %FFFF
006C 6105  0000      42   ld r5,1 / %8000
0070 6105  0000      43   ld r5,1 / %12345678
0074 6105  0000      44   ld r5,1 / 'A'
0078 6105  0000      45   ld r5,1 / 'AB'
007C 6105  0000      46   ld r5,1 / K
0080 6105  0000      47   ld r5,1 / SIZEOF REC
0084 6105  0000      48   ld r5,1 / back
             **** ERROR  110
0088 6105  0000      49   ld r5,1 / fwd
             **** ERROR  110
008C 6105  0000      50   ld r5,1 / xdat
             **** ERROR  110
0090 6105  0000      51   ld r5,1 / other
             **** ERROR  110
0094 6105  0000      52   ld r5,1 / 33
0098 6105  0000      53   ld r5,1 / 16
009C 6105  0000      54   ld r5,1 / 32
00A0 6105  0005      55   ld r5,5 / 0
00A4 6105  0005      56   ld r5,5 / 1
00A8 6105  0001      57   ld r5,5 / 5
00AC 6105  0000      58   ld r5,5 / %7F
00B0 6105  0000      59   ld r5,5 / %FF
00B4 6105  0000      60   ld r5,5 / %7FFF
00B8 6105  0000      61   ld r5,5 / %FFFF
00BC 6105  0000      62   ld r5,5 / %8000
00C0 6105  0000      63   ld r5,5 / %12345678
00C4 6105  0000      64   ld r5,5 / 'A'
00C8 6105  0000      65   ld r5,5 / 'AB'
00CC 6105  0000      66   ld r5,5 / K
00D0 6105  0000      67   ld r5,5 / SIZEOF REC
00D4 6105  0000      68   ld r5,5 / back
             **** ERROR  110
00D8 6105  0000      69   ld r5,5 / fwd
             **** ERROR  110
00DC 6105  0000      70   ld r5,5 / xdat
             **** ERROR  110
00E0 6105  0000      71   ld r5,5 / other
             **** ERROR  110
00E4 6105  0000      72   ld r5,5 / 33
00E8 6105  0000      73   ld r5,5 / 16
00EC 6105  0000      74   ld r5,5 / 32
00F0 6105  FFFB      75   ld r5,-5 / 0
00F4 6105  FFFB      76   ld r5,-5 / 1
00F8 6105  3332      77   ld r5,-5 / 5
00FC 6105  0810      78   ld r5,-5 / %7F
0100 6105  0100      79   ld r5,-5 / %FF
0104 6105  0003      80   ld r5,-5 / %7FFF
0108 6105  0000      81   ld r5,-5 / %FFFF
010C 6105  FFFF      82   ld r5,-5 / %8000
0110 6105  000E      83   ld r5,-5 / %12345678
0114 6105  3F03      84   ld r5,-5 / 'A'
0118 6105  EC43      85   ld r5,-5 / 'AB'
011C 6105  4923      86   ld r5,-5 / K
0120 6105  FFFF      87   ld r5,-5 / SIZEOF REC
0124 6105  0000      88   ld r5,-5 / back
             **** ERROR  110
0128 6105  0000      89   ld r5,-5 / fwd
             **** ERROR  110
012C 6105  0000      90   ld r5,-5 / xdat
             **** ERROR  110
0130 6105  0000      91   ld r5,-5 / other
             **** ERROR  110
0134 6105  F07B      92   ld r5,-5 / 33
0138 6105  FFFF      93   ld r5,-5 / 16
013C 6105  FFFF      94   ld r5,-5 / 32
0140 6105  007F      95   ld r5,%7F / 0
0144 6105  007F      96   ld r5,%7F / 1
0148 6105  0019      97   ld r5,%7F / 5
014C 6105  0001      98   ld r5,%7F / %7F
0150 6105  0000      99   ld r5,%7F / %FF
0154 6105  0000     100   ld r5,%7F / %7FFF
0158 6105  0000     101   ld r5,%7F / %FFFF
015C 6105  0000     102   ld r5,%7F / %8000
0160 6105  0000     103   ld r5,%7F / %12345678
0164 6105  0001     104   ld r5,%7F / 'A'
0168 6105  0000     105   ld r5,%7F / 'AB'
016C 6105  0012     106   ld r5,%7F / K
0170 6105  000F     107   ld r5,%7F / SIZEOF REC
0174 6105  0000     108   ld r5,%7F / back
             **** ERROR  110
0178 6105  0000     109   ld r5,%7F / fwd
             **** ERROR  110
017C 6105  0000     110   ld r5,%7F / xdat
             **** ERROR  110
0180 6105  0000     111   ld r5,%7F / other
             **** ERROR  110
0184 6105  0003     112   ld r5,%7F / 33
0188 6105  0007     113   ld r5,%7F / 16
018C 6105  0003     114   ld r5,%7F / 32
0190 6105  00FF     115   ld r5,%FF / 0
0194 6105  00FF     116   ld r5,%FF / 1
0198 6105  0033     117   ld r5,%FF / 5
019C 6105  0002     118   ld r5,%FF / %7F
01A0 6105  0001     119   ld r5,%FF / %FF
01A4 6105  0000     120   ld r5,%FF / %7FFF
01A8 6105  0000     121   ld r5,%FF / %FFFF
01AC 6105  0000     122   ld r5,%FF / %8000
01B0 6105  0000     123   ld r5,%FF / %12345678
01B4 6105  0003     124   ld r5,%FF / 'A'
01B8 6105  0000     125   ld r5,%FF / 'AB'
01BC 6105  0024     126   ld r5,%FF / K
01C0 6105  001F     127   ld r5,%FF / SIZEOF REC
01C4 6105  0000     128   ld r5,%FF / back
             **** ERROR  110
01C8 6105  0000     129   ld r5,%FF / fwd
             **** ERROR  110
01CC 6105  0000     130   ld r5,%FF / xdat
             **** ERROR  110
01D0 6105  0000     131   ld r5,%FF / other
             **** ERROR  110
01D4 6105  0007     132   ld r5,%FF / 33
01D8 6105  000F     133   ld r5,%FF / 16
01DC 6105  0007     134   ld r5,%FF / 32
01E0 6105  7FFF     135   ld r5,%7FFF / 0
01E4 6105  7FFF     136   ld r5,%7FFF / 1
01E8 6105  1999     137   ld r5,%7FFF / 5
01EC 6105  0102     138   ld r5,%7FFF / %7F
01F0 6105  0080     139   ld r5,%7FFF / %FF
01F4 6105  0001     140   ld r5,%7FFF / %7FFF
01F8 6105  0000     141   ld r5,%7FFF / %FFFF
01FC 6105  0000     142   ld r5,%7FFF / %8000
0200 6105  0000     143   ld r5,%7FFF / %12345678
0204 6105  01F8     144   ld r5,%7FFF / 'A'
0208 6105  0001     145   ld r5,%7FFF / 'AB'
020C 6105  1249     146   ld r5,%7FFF / K
0210 6105  0FFF     147   ld r5,%7FFF / SIZEOF REC
0214 6105  0000     148   ld r5,%7FFF / back
             **** ERROR  110
0218 6105  0000     149   ld r5,%7FFF / fwd
             **** ERROR  110
021C 6105  0000     150   ld r5,%7FFF / xdat
             **** ERROR  110
0220 6105  0000     151   ld r5,%7FFF / other
             **** ERROR  110
0224 6105  03E0     152   ld r5,%7FFF / 33
0228 6105  07FF     153   ld r5,%7FFF / 16
022C 6105  03FF     154   ld r5,%7FFF / 32
0230 6105  FFFF     155   ld r5,%FFFF / 0
0234 6105  FFFF     156   ld r5,%FFFF / 1
0238 6105  3333     157   ld r5,%FFFF / 5
023C 6105  0204     158   ld r5,%FFFF / %7F
0240 6105  0101     159   ld r5,%FFFF / %FF
0244 6105  0002     160   ld r5,%FFFF / %7FFF
0248 6105  0001     161   ld r5,%FFFF / %FFFF
024C 6105  0001     162   ld r5,%FFFF / %8000
0250 6105  0000     163   ld r5,%FFFF / %12345678
0254 6105  03F0     164   ld r5,%FFFF / 'A'
0258 6105  0003     165   ld r5,%FFFF / 'AB'
025C 6105  2492     166   ld r5,%FFFF / K
0260 6105  1FFF     167   ld r5,%FFFF / SIZEOF REC
0264 6105  0000     168   ld r5,%FFFF / back
             **** ERROR  110
0268 6105  0000     169   ld r5,%FFFF / fwd
             **** ERROR  110
026C 6105  0000     170   ld r5,%FFFF / xdat
             **** ERROR  110
0270 6105  0000     171   ld r5,%FFFF / other
             **** ERROR  110
0274 6105  07C1     172   ld r5,%FFFF / 33
0278 6105  0FFF     173   ld r5,%FFFF / 16
027C 6105  07FF     174   ld r5,%FFFF / 32
0280 6105  8000     175   ld r5,%8000 / 0
0284 6105  8000     176   ld r5,%8000 / 1
0288 6105  1999     177   ld r5,%8000 / 5
028C 6105  0102     178   ld r5,%8000 / %7F
0290 6105  0080     179   ld r5,%8000 / %FF
0294 6105  0001     180   ld r5,%8000 / %7FFF
0298 6105  0000     181   ld r5,%8000 / %FFFF
029C 6105  0001     182   ld r5,%8000 / %8000
02A0 6105  0000     183   ld r5,%8000 / %12345678
02A4 6105  01F8     184   ld r5,%8000 / 'A'
02A8 6105  0001     185   ld r5,%8000 / 'AB'
02AC 6105  1249     186   ld r5,%8000 / K
02B0 6105  1000     187   ld r5,%8000 / SIZEOF REC
02B4 6105  0000     188   ld r5,%8000 / back
             **** ERROR  110
02B8 6105  0000     189   ld r5,%8000 / fwd
             **** ERROR  110
02BC 6105  0000     190   ld r5,%8000 / xdat
             **** ERROR  110
02C0 6105  0000     191   ld r5,%8000 / other
             **** ERROR  110
02C4 6105  03E0     192   ld r5,%8000 / 33
02C8 6105  0800     193   ld r5,%8000 / 16
02CC 6105  0400     194   ld r5,%8000 / 32
02D0 6105  5678     195   ld r5,%12345678 / 0
02D4 6105  5678     196   ld r5,%12345678 / 1
02D8 6105  114B     197   ld r5,%12345678 / 5
02DC 6105  B211     198   ld r5,%12345678 / %7F
02E0 6105  469D     199   ld r5,%12345678 / %FF
02E4 6105  2468     200   ld r5,%12345678 / %7FFF
02E8 6105  1234     201   ld r5,%12345678 / %FFFF
02EC 6105  2468     202   ld r5,%12345678 / %8000
02F0 6105  0001     203   ld r5,%12345678 / %12345678
02F4 6105  B28F     204   ld r5,%12345678 / 'A'
02F8 6105  476A     205   ld r5,%12345678 / 'AB'
02FC 6105  C335     206   ld r5,%12345678 / K
0300 6105  8ACF     207   ld r5,%12345678 / SIZEOF REC
0304 6105  0000     208   ld r5,%12345678 / back
             **** ERROR  110
0308 6105  0000     209   ld r5,%12345678 / fwd
             **** ERROR  110
030C 6105  0000     210   ld r5,%12345678 / xdat
             **** ERROR  110
0310 6105  0000     211   ld r5,%12345678 / other
             **** ERROR  110
0314 6105  38EC     212   ld r5,%12345678 / 33
0318 6105  4567     213   ld r5,%12345678 / 16
031C 6105  A2B3     214   ld r5,%12345678 / 32
0320 6105  FFFF     215   ld r5,%FFFFFFFF / 0
0324 6105  FFFF     216   ld r5,%FFFFFFFF / 1
0328 6105  3333     217   ld r5,%FFFFFFFF / 5
032C 6105  0810     218   ld r5,%FFFFFFFF / %7F
0330 6105  0101     219   ld r5,%FFFFFFFF / %FF
0334 6105  0004     220   ld r5,%FFFFFFFF / %7FFF
0338 6105  0001     221   ld r5,%FFFFFFFF / %FFFF
033C 6105  FFFF     222   ld r5,%FFFFFFFF / %8000
0340 6105  000E     223   ld r5,%FFFFFFFF / %12345678
0344 6105  3F03     224   ld r5,%FFFFFFFF / 'A'
0348 6105  EC43     225   ld r5,%FFFFFFFF / 'AB'
034C 6105  4924     226   ld r5,%FFFFFFFF / K
0350 6105  FFFF     227   ld r5,%FFFFFFFF / SIZEOF REC
0354 6105  0000     228   ld r5,%FFFFFFFF / back
             **** ERROR  110
0358 6105  0000     229   ld r5,%FFFFFFFF / fwd
             **** ERROR  110
035C 6105  0000     230   ld r5,%FFFFFFFF / xdat
             **** ERROR  110
0360 6105  0000     231   ld r5,%FFFFFFFF / other
             **** ERROR  110
0364 6105  F07C     232   ld r5,%FFFFFFFF / 33
0368 6105  FFFF     233   ld r5,%FFFFFFFF / 16
036C 6105  FFFF     234   ld r5,%FFFFFFFF / 32
0370 6105  0041     235   ld r5,'A' / 0
0374 6105  0041     236   ld r5,'A' / 1
0378 6105  000D     237   ld r5,'A' / 5
037C 6105  0000     238   ld r5,'A' / %7F
0380 6105  0000     239   ld r5,'A' / %FF
0384 6105  0000     240   ld r5,'A' / %7FFF
0388 6105  0000     241   ld r5,'A' / %FFFF
038C 6105  0000     242   ld r5,'A' / %8000
0390 6105  0000     243   ld r5,'A' / %12345678
0394 6105  0001     244   ld r5,'A' / 'A'
0398 6105  0000     245   ld r5,'A' / 'AB'
039C 6105  0009     246   ld r5,'A' / K
03A0 6105  0008     247   ld r5,'A' / SIZEOF REC
03A4 6105  0000     248   ld r5,'A' / back
             **** ERROR  110
03A8 6105  0000     249   ld r5,'A' / fwd
             **** ERROR  110
03AC 6105  0000     250   ld r5,'A' / xdat
             **** ERROR  110
03B0 6105  0000     251   ld r5,'A' / other
             **** ERROR  110
03B4 6105  0001     252   ld r5,'A' / 33
03B8 6105  0004     253   ld r5,'A' / 16
03BC 6105  0002     254   ld r5,'A' / 32
03C0 6105  4142     255   ld r5,'AB' / 0
03C4 6105  4142     256   ld r5,'AB' / 1
03C8 6105  0D0D     257   ld r5,'AB' / 5
03CC 6105  0083     258   ld r5,'AB' / %7F
03D0 6105  0041     259   ld r5,'AB' / %FF
03D4 6105  0000     260   ld r5,'AB' / %7FFF
03D8 6105  0000     261   ld r5,'AB' / %FFFF
03DC 6105  0000     262   ld r5,'AB' / %8000
03E0 6105  0000     263   ld r5,'AB' / %12345678
03E4 6105  0101     264   ld r5,'AB' / 'A'
03E8 6105  0001     265   ld r5,'AB' / 'AB'
03EC 6105  0952     266   ld r5,'AB' / K
03F0 6105  0828     267   ld r5,'AB' / SIZEOF REC
03F4 6105  0000     268   ld r5,'AB' / back
             **** ERROR  110
03F8 6105  0000     269   ld r5,'AB' / fwd
             **** ERROR  110
03FC 6105  0000     270   ld r5,'AB' / xdat
             **** ERROR  110
0400 6105  0000     271   ld r5,'AB' / other
             **** ERROR  110
0404 6105  01FA     272   ld r5,'AB' / 33
0408 6105  0414     273   ld r5,'AB' / 16
040C 6105  020A     274   ld r5,'AB' / 32
0410 6105  0007     275   ld r5,K / 0
0414 6105  0007     276   ld r5,K / 1
0418 6105  0001     277   ld r5,K / 5
041C 6105  0000     278   ld r5,K / %7F
0420 6105  0000     279   ld r5,K / %FF
0424 6105  0000     280   ld r5,K / %7FFF
0428 6105  0000     281   ld r5,K / %FFFF
042C 6105  0000     282   ld r5,K / %8000
0430 6105  0000     283   ld r5,K / %12345678
0434 6105  0000     284   ld r5,K / 'A'
0438 6105  0000     285   ld r5,K / 'AB'
043C 6105  0001     286   ld r5,K / K
0440 6105  0000     287   ld r5,K / SIZEOF REC
0444 6105  0000     288   ld r5,K / back
             **** ERROR  110
0448 6105  0000     289   ld r5,K / fwd
             **** ERROR  110
044C 6105  0000     290   ld r5,K / xdat
             **** ERROR  110
0450 6105  0000     291   ld r5,K / other
             **** ERROR  110
0454 6105  0000     292   ld r5,K / 33
0458 6105  0000     293   ld r5,K / 16
045C 6105  0000     294   ld r5,K / 32
0460 6105  FFFD     295   ld r5,KN / 0
0464 6105  FFFD     296   ld r5,KN / 1
0468 6105  3332     297   ld r5,KN / 5
046C 6105  0810     298   ld r5,KN / %7F
0470 6105  0100     299   ld r5,KN / %FF
0474 6105  0004     300   ld r5,KN / %7FFF
0478 6105  0000     301   ld r5,KN / %FFFF
047C 6105  FFFF     302   ld r5,KN / %8000
0480 6105  000E     303   ld r5,KN / %12345678
0484 6105  3F03     304   ld r5,KN / 'A'
0488 6105  EC43     305   ld r5,KN / 'AB'
048C 6105  4924     306   ld r5,KN / K
0490 6105  FFFF     307   ld r5,KN / SIZEOF REC
0494 6105  0000     308   ld r5,KN / back
             **** ERROR  110
0498 6105  0000     309   ld r5,KN / fwd
             **** ERROR  110
049C 6105  0000     310   ld r5,KN / xdat
             **** ERROR  110
04A0 6105  0000     311   ld r5,KN / other
             **** ERROR  110
04A4 6105  F07C     312   ld r5,KN / 33
04A8 6105  FFFF     313   ld r5,KN / 16
04AC 6105  FFFF     314   ld r5,KN / 32
04B0 6105  0008     315   ld r5,SIZEOF REC / 0
04B4 6105  0008     316   ld r5,SIZEOF REC / 1
04B8 6105  0001     317   ld r5,SIZEOF REC / 5
04BC 6105  0000     318   ld r5,SIZEOF REC / %7F
04C0 6105  0000     319   ld r5,SIZEOF REC / %FF
04C4 6105  0000     320   ld r5,SIZEOF REC / %7FFF
04C8 6105  0000     321   ld r5,SIZEOF REC / %FFFF
04CC 6105  0000     322   ld r5,SIZEOF REC / %8000
04D0 6105  0000     323   ld r5,SIZEOF REC / %12345678
04D4 6105  0000     324   ld r5,SIZEOF REC / 'A'
04D8 6105  0000     325   ld r5,SIZEOF REC / 'AB'
04DC 6105  0001     326   ld r5,SIZEOF REC / K
04E0 6105  0001     327   ld r5,SIZEOF REC / SIZEOF REC
04E4 6105  0000     328   ld r5,SIZEOF REC / back
             **** ERROR  110
04E8 6105  0000     329   ld r5,SIZEOF REC / fwd
             **** ERROR  110
04EC 6105  0000     330   ld r5,SIZEOF REC / xdat
             **** ERROR  110
04F0 6105  0000     331   ld r5,SIZEOF REC / other
             **** ERROR  110
04F4 6105  0000     332   ld r5,SIZEOF REC / 33
04F8 6105  0000     333   ld r5,SIZEOF REC / 16
04FC 6105  0000     334   ld r5,SIZEOF REC / 32
0500 6105  0000     335   ld r5,back / 0
             **** ERROR  110
0504 6105  0000     336   ld r5,back / 1
             **** ERROR  110
0508 6105  0000     337   ld r5,back / 5
             **** ERROR  110
050C 6105  0000     338   ld r5,back / %7F
             **** ERROR  110
0510 6105  0000     339   ld r5,back / %FF
             **** ERROR  110
0514 6105  0000     340   ld r5,back / %7FFF
             **** ERROR  110
0518 6105  0000     341   ld r5,back / %FFFF
             **** ERROR  110
051C 6105  0000     342   ld r5,back / %8000
             **** ERROR  110
0520 6105  0000     343   ld r5,back / %12345678
             **** ERROR  110
0524 6105  0000     344   ld r5,back / 'A'
             **** ERROR  110
0528 6105  0000     345   ld r5,back / 'AB'
             **** ERROR  110
052C 6105  0000     346   ld r5,back / K
             **** ERROR  110
0530 6105  0000     347   ld r5,back / SIZEOF REC
             **** ERROR  110
0534 6105  0000     348   ld r5,back / back
             **** ERROR  110
0538 6105  0000     349   ld r5,back / fwd
             **** ERROR  110
053C 6105  0000     350   ld r5,back / xdat
             **** ERROR  110
0540 6105  0000     351   ld r5,back / other
             **** ERROR  110
0544 6105  0000     352   ld r5,back / 33
             **** ERROR  110
0548 6105  0000     353   ld r5,back / 16
             **** ERROR  110
054C 6105  0000     354   ld r5,back / 32
             **** ERROR  110
0550 6105  0000     355   ld r5,fwd / 0
             **** ERROR  110
0554 6105  0000     356   ld r5,fwd / 1
             **** ERROR  110
0558 6105  0000     357   ld r5,fwd / 5
             **** ERROR  110
055C 6105  0000     358   ld r5,fwd / %7F
             **** ERROR  110
0560 6105  0000     359   ld r5,fwd / %FF
             **** ERROR  110
0564 6105  0000     360   ld r5,fwd / %7FFF
             **** ERROR  110
0568 6105  0000     361   ld r5,fwd / %FFFF
             **** ERROR  110
056C 6105  0000     362   ld r5,fwd / %8000
             **** ERROR  110
0570 6105  0000     363   ld r5,fwd / %12345678
             **** ERROR  110
0574 6105  0000     364   ld r5,fwd / 'A'
             **** ERROR  110
0578 6105  0000     365   ld r5,fwd / 'AB'
             **** ERROR  110
057C 6105  0000     366   ld r5,fwd / K
             **** ERROR  110
0580 6105  0000     367   ld r5,fwd / SIZEOF REC
             **** ERROR  110
0584 6105  0000     368   ld r5,fwd / back
             **** ERROR  110
0588 6105  0000     369   ld r5,fwd / fwd
             **** ERROR  110
058C 6105  0000     370   ld r5,fwd / xdat
             **** ERROR  110
0590 6105  0000     371   ld r5,fwd / other
             **** ERROR  110
0594 6105  0000     372   ld r5,fwd / 33
             **** ERROR  110
0598 6105  0000     373   ld r5,fwd / 16
             **** ERROR  110
059C 6105  0000     374   ld r5,fwd / 32
             **** ERROR  110
05A0 6105  0000     375   ld r5,xdat / 0
             **** ERROR  110
05A4 6105  0000     376   ld r5,xdat / 1
             **** ERROR  110
05A8 6105  0000     377   ld r5,xdat / 5
             **** ERROR  110
05AC 6105  0000     378   ld r5,xdat / %7F
             **** ERROR  110
05B0 6105  0000     379   ld r5,xdat / %FF
             **** ERROR  110
05B4 6105  0000     380   ld r5,xdat / %7FFF
             **** ERROR  110
05B8 6105  0000     381   ld r5,xdat / %FFFF
             **** ERROR  110
05BC 6105  0000     382   ld r5,xdat / %8000
             **** ERROR  110
05C0 6105  0000     383   ld r5,xdat / %12345678
             **** ERROR  110
05C4 6105  0000     384   ld r5,xdat / 'A'
             **** ERROR  110
05C8 6105  0000     385   ld r5,xdat / 'AB'
             **** ERROR  110
05CC 6105  0000     386   ld r5,xdat / K
             **** ERROR  110
05D0 6105  0000     387   ld r5,xdat / SIZEOF REC
             **** ERROR  110
05D4 6105  0000     388   ld r5,xdat / back
             **** ERROR  110
05D8 6105  0000     389   ld r5,xdat / fwd
             **** ERROR  110
05DC 6105  0000     390   ld r5,xdat / xdat
             **** ERROR  110
05E0 6105  0000     391   ld r5,xdat / other
             **** ERROR  110
05E4 6105  0000     392   ld r5,xdat / 33
             **** ERROR  110
05E8 6105  0000     393   ld r5,xdat / 16
             **** ERROR  110
05EC 6105  0000     394   ld r5,xdat / 32
             **** ERROR  110
05F0 6105  0000     395   ld r5,other / 0
             **** ERROR  110
05F4 6105  0000     396   ld r5,other / 1
             **** ERROR  110
05F8 6105  0000     397   ld r5,other / 5
             **** ERROR  110
05FC 6105  0000     398   ld r5,other / %7F
             **** ERROR  110
0600 6105  0000     399   ld r5,other / %FF
             **** ERROR  110
0604 6105  0000     400   ld r5,other / %7FFF
             **** ERROR  110
0608 6105  0000     401   ld r5,other / %FFFF
             **** ERROR  110
060C 6105  0000     402   ld r5,other / %8000
             **** ERROR  110
0610 6105  0000     403   ld r5,other / %12345678
             **** ERROR  110
0614 6105  0000     404   ld r5,other / 'A'
             **** ERROR  110
0618 6105  0000     405   ld r5,other / 'AB'
             **** ERROR  110
061C 6105  0000     406   ld r5,other / K
             **** ERROR  110
0620 6105  0000     407   ld r5,other / SIZEOF REC
             **** ERROR  110
0624 6105  0000     408   ld r5,other / back
             **** ERROR  110
0628 6105  0000     409   ld r5,other / fwd
             **** ERROR  110
062C 6105  0000     410   ld r5,other / xdat
             **** ERROR  110
0630 6105  0000     411   ld r5,other / other
             **** ERROR  110
0634 6105  0000     412   ld r5,other / 33
             **** ERROR  110
0638 6105  0000     413   ld r5,other / 16
             **** ERROR  110
063C 6105  0000     414   ld r5,other / 32
             **** ERROR  110
0640 6105  0021     415   ld r5,33 / 0
0644 6105  0021     416   ld r5,33 / 1
0648 6105  0006     417   ld r5,33 / 5
064C 6105  0000     418   ld r5,33 / %7F
0650 6105  0000     419   ld r5,33 / %FF
0654 6105  0000     420   ld r5,33 / %7FFF
0658 6105  0000     421   ld r5,33 / %FFFF
065C 6105  0000     422   ld r5,33 / %8000
0660 6105  0000     423   ld r5,33 / %12345678
0664 6105  0000     424   ld r5,33 / 'A'
0668 6105  0000     425   ld r5,33 / 'AB'
066C 6105  0004     426   ld r5,33 / K
0670 6105  0004     427   ld r5,33 / SIZEOF REC
0674 6105  0000     428   ld r5,33 / back
             **** ERROR  110
0678 6105  0000     429   ld r5,33 / fwd
             **** ERROR  110
067C 6105  0000     430   ld r5,33 / xdat
             **** ERROR  110
0680 6105  0000     431   ld r5,33 / other
             **** ERROR  110
0684 6105  0001     432   ld r5,33 / 33
0688 6105  0002     433   ld r5,33 / 16
068C 6105  0001     434   ld r5,33 / 32
0690 6105  0010     435   ld r5,16 / 0
0694 6105  0010     436   ld r5,16 / 1
0698 6105  0003     437   ld r5,16 / 5
069C 6105  0000     438   ld r5,16 / %7F
06A0 6105  0000     439   ld r5,16 / %FF
06A4 6105  0000     440   ld r5,16 / %7FFF
06A8 6105  0000     441   ld r5,16 / %FFFF
06AC 6105  0000     442   ld r5,16 / %8000
06B0 6105  0000     443   ld r5,16 / %12345678
06B4 6105  0000     444   ld r5,16 / 'A'
06B8 6105  0000     445   ld r5,16 / 'AB'
06BC 6105  0002     446   ld r5,16 / K
06C0 6105  0002     447   ld r5,16 / SIZEOF REC
06C4 6105  0000     448   ld r5,16 / back
             **** ERROR  110
06C8 6105  0000     449   ld r5,16 / fwd
             **** ERROR  110
06CC 6105  0000     450   ld r5,16 / xdat
             **** ERROR  110
06D0 6105  0000     451   ld r5,16 / other
             **** ERROR  110
06D4 6105  0000     452   ld r5,16 / 33
06D8 6105  0001     453   ld r5,16 / 16
06DC 6105  0000     454   ld r5,16 / 32
06E0 6105  0020     455   ld r5,32 / 0
06E4 6105  0020     456   ld r5,32 / 1
06E8 6105  0006     457   ld r5,32 / 5
06EC 6105  0000     458   ld r5,32 / %7F
06F0 6105  0000     459   ld r5,32 / %FF
06F4 6105  0000     460   ld r5,32 / %7FFF
06F8 6105  0000     461   ld r5,32 / %FFFF
06FC 6105  0000     462   ld r5,32 / %8000
0700 6105  0000     463   ld r5,32 / %12345678
0704 6105  0000     464   ld r5,32 / 'A'
0708 6105  0000     465   ld r5,32 / 'AB'
070C 6105  0004     466   ld r5,32 / K
0710 6105  0004     467   ld r5,32 / SIZEOF REC
0714 6105  0000     468   ld r5,32 / back
             **** ERROR  110
0718 6105  0000     469   ld r5,32 / fwd
             **** ERROR  110
071C 6105  0000     470   ld r5,32 / xdat
             **** ERROR  110
0720 6105  0000     471   ld r5,32 / other
             **** ERROR  110
0724 6105  0000     472   ld r5,32 / 33
0728 6105  0002     473   ld r5,32 / 16
072C 6105  0001     474   ld r5,32 / 32
                    475 fwd:
0730 9E08           476   ret
0732                477 END tproc
                    478 END t

 156 errors
Assembly complete
