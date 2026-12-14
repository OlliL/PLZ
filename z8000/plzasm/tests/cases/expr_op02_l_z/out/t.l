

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
0000 1404  0000      15   ldl rr4,#(0 * 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 * 1)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 * 5)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 * -5)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 * %7F)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 * %FF)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 * %7FFF)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 * %FFFF)
002E 0000  
0030 1404  0000      23   ldl rr4,#(0 * %8000)
0034 0000  
0036 1404  0000      24   ldl rr4,#(0 * %12345678)
003A 0000  
003C 1404  0000      25   ldl rr4,#(0 * %FFFFFFFF)
0040 0000  
0042 1404  0000      26   ldl rr4,#(0 * 'A')
0046 0000  
0048 1404  0000      27   ldl rr4,#(0 * 'AB')
004C 0000  
004E 1404  0000      28   ldl rr4,#(0 * K)
0052 0000  
0054 1404  0000      29   ldl rr4,#(0 * KN)
0058 0000  
005A 1404  0000      30   ldl rr4,#(0 * SIZEOF REC)
005E 0000  
0060 1404  0000      31   ldl rr4,#(0 * back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(0 * fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(0 * xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(0 * other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  0000      35   ldl rr4,#(0 * 33)
008C 0000  
008E 1404  0000      36   ldl rr4,#(0 * 16)
0092 0000  
0094 1404  0000      37   ldl rr4,#(0 * 32)
0098 0000  
009A 1404  0000      38   ldl rr4,#(1 * 0)
009E 0000  
00A0 1404  0000      39   ldl rr4,#(1 * 1)
00A4 0001  
00A6 1404  0000      40   ldl rr4,#(1 * 5)
00AA 0005  
00AC 1404  FFFF      41   ldl rr4,#(1 * -5)
00B0 FFFB  
00B2 1404  0000      42   ldl rr4,#(1 * %7F)
00B6 007F  
00B8 1404  0000      43   ldl rr4,#(1 * %FF)
00BC 00FF  
00BE 1404  0000      44   ldl rr4,#(1 * %7FFF)
00C2 7FFF  
00C4 1404  0000      45   ldl rr4,#(1 * %FFFF)
00C8 FFFF  
00CA 1404  0000      46   ldl rr4,#(1 * %8000)
00CE 8000  
00D0 1404  1234      47   ldl rr4,#(1 * %12345678)
00D4 5678  
00D6 1404  FFFF      48   ldl rr4,#(1 * %FFFFFFFF)
00DA FFFF  
00DC 1404  0000      49   ldl rr4,#(1 * 'A')
00E0 0041  
00E2 1404  0000      50   ldl rr4,#(1 * 'AB')
00E6 4142  
00E8 1404  0000      51   ldl rr4,#(1 * K)
00EC 0007  
00EE 1404  FFFF      52   ldl rr4,#(1 * KN)
00F2 FFFD  
00F4 1404  0000      53   ldl rr4,#(1 * SIZEOF REC)
00F8 0008  
00FA 1404  0000      54   ldl rr4,#(1 * back)
             **** ERROR  110
00FE 0000  FFFF  
0102 FFFF  
0104 1404  0000      55   ldl rr4,#(1 * fwd)
             **** ERROR  110
0108 0000  FFFF  
010C FFFF  
010E 1404  0000      56   ldl rr4,#(1 * xdat)
             **** ERROR  110
0112 0000  FFFF  
0116 FFFF  
0118 1404  0000      57   ldl rr4,#(1 * other)
             **** ERROR  110
011C 0000  FFFF  
0120 FFFF  
0122 1404  0000      58   ldl rr4,#(1 * 33)
0126 0021  
0128 1404  0000      59   ldl rr4,#(1 * 16)
012C 0010  
012E 1404  0000      60   ldl rr4,#(1 * 32)
0132 0020  
0134 1404  0000      61   ldl rr4,#(5 * 0)
0138 0000  
013A 1404  0000      62   ldl rr4,#(5 * 1)
013E 0005  
0140 1404  0000      63   ldl rr4,#(5 * 5)
0144 0019  
0146 1404  FFFF      64   ldl rr4,#(5 * -5)
014A FFE7  
014C 1404  0000      65   ldl rr4,#(5 * %7F)
0150 027B  
0152 1404  0000      66   ldl rr4,#(5 * %FF)
0156 04FB  
0158 1404  0002      67   ldl rr4,#(5 * %7FFF)
015C 7FFB  
015E 1404  0004      68   ldl rr4,#(5 * %FFFF)
0162 FFFB  
0164 1404  0002      69   ldl rr4,#(5 * %8000)
0168 8000  
016A 1404  5B05      70   ldl rr4,#(5 * %12345678)
016E B058  
0170 1404  FFFF      71   ldl rr4,#(5 * %FFFFFFFF)
0174 FFFB  
0176 1404  0000      72   ldl rr4,#(5 * 'A')
017A 0145  
017C 1404  0001      73   ldl rr4,#(5 * 'AB')
0180 464A  
0182 1404  0000      74   ldl rr4,#(5 * K)
0186 0023  
0188 1404  FFFF      75   ldl rr4,#(5 * KN)
018C FFF1  
018E 1404  0000      76   ldl rr4,#(5 * SIZEOF REC)
0192 0028  
0194 1404  0000      77   ldl rr4,#(5 * back)
             **** ERROR  110
0198 0000  FFFF  
019C FFFF  
019E 1404  0000      78   ldl rr4,#(5 * fwd)
             **** ERROR  110
01A2 0000  FFFF  
01A6 FFFF  
01A8 1404  0000      79   ldl rr4,#(5 * xdat)
             **** ERROR  110
01AC 0000  FFFF  
01B0 FFFF  
01B2 1404  0000      80   ldl rr4,#(5 * other)
             **** ERROR  110
01B6 0000  FFFF  
01BA FFFF  
01BC 1404  0000      81   ldl rr4,#(5 * 33)
01C0 00A5  
01C2 1404  0000      82   ldl rr4,#(5 * 16)
01C6 0050  
01C8 1404  0000      83   ldl rr4,#(5 * 32)
01CC 00A0  
01CE 1404  0000      84   ldl rr4,#(-5 * 0)
01D2 0000  
01D4 1404  FFFF      85   ldl rr4,#(-5 * 1)
01D8 FFFB  
01DA 1404  FFFF      86   ldl rr4,#(-5 * 5)
01DE FFE7  
01E0 1404  0000      87   ldl rr4,#(-5 * -5)
01E4 0019  
01E6 1404  FFFF      88   ldl rr4,#(-5 * %7F)
01EA FD85  
01EC 1404  FFFF      89   ldl rr4,#(-5 * %FF)
01F0 FB05  
01F2 1404  FFFD      90   ldl rr4,#(-5 * %7FFF)
01F6 8005  
01F8 1404  FFFB      91   ldl rr4,#(-5 * %FFFF)
01FC 0005  
01FE 1404  FFFD      92   ldl rr4,#(-5 * %8000)
0202 8000  
0204 1404  A4FA      93   ldl rr4,#(-5 * %12345678)
0208 4FA8  
020A 1404  0000      94   ldl rr4,#(-5 * %FFFFFFFF)
020E 0005  
0210 1404  FFFF      95   ldl rr4,#(-5 * 'A')
0214 FEBB  
0216 1404  FFFE      96   ldl rr4,#(-5 * 'AB')
021A B9B6  
021C 1404  FFFF      97   ldl rr4,#(-5 * K)
0220 FFDD  
0222 1404  0000      98   ldl rr4,#(-5 * KN)
0226 000F  
0228 1404  FFFF      99   ldl rr4,#(-5 * SIZEOF REC)
022C FFD8  
022E 1404  0000     100   ldl rr4,#(-5 * back)
             **** ERROR  110
0232 0000  FFFF  
0236 FFFF  
0238 1404  0000     101   ldl rr4,#(-5 * fwd)
             **** ERROR  110
023C 0000  FFFF  
0240 FFFF  
0242 1404  0000     102   ldl rr4,#(-5 * xdat)
             **** ERROR  110
0246 0000  FFFF  
024A FFFF  
024C 1404  0000     103   ldl rr4,#(-5 * other)
             **** ERROR  110
0250 0000  FFFF  
0254 FFFF  
0256 1404  FFFF     104   ldl rr4,#(-5 * 33)
025A FF5B  
025C 1404  FFFF     105   ldl rr4,#(-5 * 16)
0260 FFB0  
0262 1404  FFFF     106   ldl rr4,#(-5 * 32)
0266 FF60  
0268 1404  0000     107   ldl rr4,#(%7F * 0)
026C 0000  
026E 1404  0000     108   ldl rr4,#(%7F * 1)
0272 007F  
0274 1404  0000     109   ldl rr4,#(%7F * 5)
0278 027B  
027A 1404  FFFF     110   ldl rr4,#(%7F * -5)
027E FD85  
0280 1404  0000     111   ldl rr4,#(%7F * %7F)
0284 3F01  
0286 1404  0000     112   ldl rr4,#(%7F * %FF)
028A 7E81  
028C 1404  003F     113   ldl rr4,#(%7F * %7FFF)
0290 7F81  
0292 1404  007E     114   ldl rr4,#(%7F * %FFFF)
0296 FF81  
0298 1404  003F     115   ldl rr4,#(%7F * %8000)
029C 8000  
029E 1404  07F6     116   ldl rr4,#(%7F * %12345678)
02A2 E588  
02A4 1404  FFFF     117   ldl rr4,#(%7F * %FFFFFFFF)
02A8 FF81  
02AA 1404  0000     118   ldl rr4,#(%7F * 'A')
02AE 203F  
02B0 1404  0020     119   ldl rr4,#(%7F * 'AB')
02B4 5FBE  
02B6 1404  0000     120   ldl rr4,#(%7F * K)
02BA 0379  
02BC 1404  FFFF     121   ldl rr4,#(%7F * KN)
02C0 FE83  
02C2 1404  0000     122   ldl rr4,#(%7F * SIZEOF REC)
02C6 03F8  
02C8 1404  0000     123   ldl rr4,#(%7F * back)
             **** ERROR  110
02CC 0000  FFFF  
02D0 FFFF  
02D2 1404  0000     124   ldl rr4,#(%7F * fwd)
             **** ERROR  110
02D6 0000  FFFF  
02DA FFFF  
02DC 1404  0000     125   ldl rr4,#(%7F * xdat)
             **** ERROR  110
02E0 0000  FFFF  
02E4 FFFF  
02E6 1404  0000     126   ldl rr4,#(%7F * other)
             **** ERROR  110
02EA 0000  FFFF  
02EE FFFF  
02F0 1404  0000     127   ldl rr4,#(%7F * 33)
02F4 105F  
02F6 1404  0000     128   ldl rr4,#(%7F * 16)
02FA 07F0  
02FC 1404  0000     129   ldl rr4,#(%7F * 32)
0300 0FE0  
0302 1404  0000     130   ldl rr4,#(%FF * 0)
0306 0000  
0308 1404  0000     131   ldl rr4,#(%FF * 1)
030C 00FF  
030E 1404  0000     132   ldl rr4,#(%FF * 5)
0312 04FB  
0314 1404  FFFF     133   ldl rr4,#(%FF * -5)
0318 FB05  
031A 1404  0000     134   ldl rr4,#(%FF * %7F)
031E 7E81  
0320 1404  0000     135   ldl rr4,#(%FF * %FF)
0324 FE01  
0326 1404  007F     136   ldl rr4,#(%FF * %7FFF)
032A 7F01  
032C 1404  00FE     137   ldl rr4,#(%FF * %FFFF)
0330 FF01  
0332 1404  007F     138   ldl rr4,#(%FF * %8000)
0336 8000  
0338 1404  2222     139   ldl rr4,#(%FF * %12345678)
033C 2188  
033E 1404  FFFF     140   ldl rr4,#(%FF * %FFFFFFFF)
0342 FF01  
0344 1404  0000     141   ldl rr4,#(%FF * 'A')
0348 40BF  
034A 1404  0041     142   ldl rr4,#(%FF * 'AB')
034E 00BE  
0350 1404  0000     143   ldl rr4,#(%FF * K)
0354 06F9  
0356 1404  FFFF     144   ldl rr4,#(%FF * KN)
035A FD03  
035C 1404  0000     145   ldl rr4,#(%FF * SIZEOF REC)
0360 07F8  
0362 1404  0000     146   ldl rr4,#(%FF * back)
             **** ERROR  110
0366 0000  FFFF  
036A FFFF  
036C 1404  0000     147   ldl rr4,#(%FF * fwd)
             **** ERROR  110
0370 0000  FFFF  
0374 FFFF  
0376 1404  0000     148   ldl rr4,#(%FF * xdat)
             **** ERROR  110
037A 0000  FFFF  
037E FFFF  
0380 1404  0000     149   ldl rr4,#(%FF * other)
             **** ERROR  110
0384 0000  FFFF  
0388 FFFF  
038A 1404  0000     150   ldl rr4,#(%FF * 33)
038E 20DF  
0390 1404  0000     151   ldl rr4,#(%FF * 16)
0394 0FF0  
0396 1404  0000     152   ldl rr4,#(%FF * 32)
039A 1FE0  
039C 1404  0000     153   ldl rr4,#(%7FFF * 0)
03A0 0000  
03A2 1404  0000     154   ldl rr4,#(%7FFF * 1)
03A6 7FFF  
03A8 1404  0002     155   ldl rr4,#(%7FFF * 5)
03AC 7FFB  
03AE 1404  FFFD     156   ldl rr4,#(%7FFF * -5)
03B2 8005  
03B4 1404  003F     157   ldl rr4,#(%7FFF * %7F)
03B8 7F81  
03BA 1404  007F     158   ldl rr4,#(%7FFF * %FF)
03BE 7F01  
03C0 1404  3FFF     159   ldl rr4,#(%7FFF * %7FFF)
03C4 0001  
03C6 1404  7FFE     160   ldl rr4,#(%7FFF * %FFFF)
03CA 8001  
03CC 1404  3FFF     161   ldl rr4,#(%7FFF * %8000)
03D0 8000  
03D2 1404  1907     162   ldl rr4,#(%7FFF * %12345678)
03D6 A988  
03D8 1404  FFFF     163   ldl rr4,#(%7FFF * %FFFFFFFF)
03DC 8001  
03DE 1404  0020     164   ldl rr4,#(%7FFF * 'A')
03E2 7FBF  
03E4 1404  20A0     165   ldl rr4,#(%7FFF * 'AB')
03E8 BEBE  
03EA 1404  0003     166   ldl rr4,#(%7FFF * K)
03EE 7FF9  
03F0 1404  FFFE     167   ldl rr4,#(%7FFF * KN)
03F4 8003  
03F6 1404  0003     168   ldl rr4,#(%7FFF * SIZEOF REC)
03FA FFF8  
03FC 1404  0000     169   ldl rr4,#(%7FFF * back)
             **** ERROR  110
0400 0000  FFFF  
0404 FFFF  
0406 1404  0000     170   ldl rr4,#(%7FFF * fwd)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     171   ldl rr4,#(%7FFF * xdat)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     172   ldl rr4,#(%7FFF * other)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0010     173   ldl rr4,#(%7FFF * 33)
0428 7FDF  
042A 1404  0007     174   ldl rr4,#(%7FFF * 16)
042E FFF0  
0430 1404  000F     175   ldl rr4,#(%7FFF * 32)
0434 FFE0  
0436 1404  0000     176   ldl rr4,#(%FFFF * 0)
043A 0000  
043C 1404  0000     177   ldl rr4,#(%FFFF * 1)
0440 FFFF  
0442 1404  0004     178   ldl rr4,#(%FFFF * 5)
0446 FFFB  
0448 1404  FFFB     179   ldl rr4,#(%FFFF * -5)
044C 0005  
044E 1404  007E     180   ldl rr4,#(%FFFF * %7F)
0452 FF81  
0454 1404  00FE     181   ldl rr4,#(%FFFF * %FF)
0458 FF01  
045A 1404  7FFE     182   ldl rr4,#(%FFFF * %7FFF)
045E 8001  
0460 1404  FFFE     183   ldl rr4,#(%FFFF * %FFFF)
0464 0001  
0466 1404  7FFF     184   ldl rr4,#(%FFFF * %8000)
046A 8000  
046C 1404  4443     185   ldl rr4,#(%FFFF * %12345678)
0470 A988  
0472 1404  FFFF     186   ldl rr4,#(%FFFF * %FFFFFFFF)
0476 0001  
0478 1404  0040     187   ldl rr4,#(%FFFF * 'A')
047C FFBF  
047E 1404  4141     188   ldl rr4,#(%FFFF * 'AB')
0482 BEBE  
0484 1404  0006     189   ldl rr4,#(%FFFF * K)
0488 FFF9  
048A 1404  FFFD     190   ldl rr4,#(%FFFF * KN)
048E 0003  
0490 1404  0007     191   ldl rr4,#(%FFFF * SIZEOF REC)
0494 FFF8  
0496 1404  0000     192   ldl rr4,#(%FFFF * back)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     193   ldl rr4,#(%FFFF * fwd)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     194   ldl rr4,#(%FFFF * xdat)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     195   ldl rr4,#(%FFFF * other)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0020     196   ldl rr4,#(%FFFF * 33)
04C2 FFDF  
04C4 1404  000F     197   ldl rr4,#(%FFFF * 16)
04C8 FFF0  
04CA 1404  001F     198   ldl rr4,#(%FFFF * 32)
04CE FFE0  
04D0 1404  0000     199   ldl rr4,#(%8000 * 0)
04D4 0000  
04D6 1404  0000     200   ldl rr4,#(%8000 * 1)
04DA 8000  
04DC 1404  0002     201   ldl rr4,#(%8000 * 5)
04E0 8000  
04E2 1404  FFFD     202   ldl rr4,#(%8000 * -5)
04E6 8000  
04E8 1404  003F     203   ldl rr4,#(%8000 * %7F)
04EC 8000  
04EE 1404  007F     204   ldl rr4,#(%8000 * %FF)
04F2 8000  
04F4 1404  3FFF     205   ldl rr4,#(%8000 * %7FFF)
04F8 8000  
04FA 1404  7FFF     206   ldl rr4,#(%8000 * %FFFF)
04FE 8000  
0500 1404  4000     207   ldl rr4,#(%8000 * %8000)
0504 0000  
0506 1404  2B3C     208   ldl rr4,#(%8000 * %12345678)
050A 0000  
050C 1404  FFFF     209   ldl rr4,#(%8000 * %FFFFFFFF)
0510 8000  
0512 1404  0020     210   ldl rr4,#(%8000 * 'A')
0516 8000  
0518 1404  20A1     211   ldl rr4,#(%8000 * 'AB')
051C 0000  
051E 1404  0003     212   ldl rr4,#(%8000 * K)
0522 8000  
0524 1404  FFFE     213   ldl rr4,#(%8000 * KN)
0528 8000  
052A 1404  0004     214   ldl rr4,#(%8000 * SIZEOF REC)
052E 0000  
0530 1404  0000     215   ldl rr4,#(%8000 * back)
             **** ERROR  110
0534 0000  FFFF  
0538 FFFF  
053A 1404  0000     216   ldl rr4,#(%8000 * fwd)
             **** ERROR  110
053E 0000  FFFF  
0542 FFFF  
0544 1404  0000     217   ldl rr4,#(%8000 * xdat)
             **** ERROR  110
0548 0000  FFFF  
054C FFFF  
054E 1404  0000     218   ldl rr4,#(%8000 * other)
             **** ERROR  110
0552 0000  FFFF  
0556 FFFF  
0558 1404  0010     219   ldl rr4,#(%8000 * 33)
055C 8000  
055E 1404  0008     220   ldl rr4,#(%8000 * 16)
0562 0000  
0564 1404  0010     221   ldl rr4,#(%8000 * 32)
0568 0000  
056A 1404  0000     222   ldl rr4,#(%12345678 * 0)
056E 0000  
0570 1404  1234     223   ldl rr4,#(%12345678 * 1)
0574 5678  
0576 1404  5B05     224   ldl rr4,#(%12345678 * 5)
057A B058  
057C 1404  A4FA     225   ldl rr4,#(%12345678 * -5)
0580 4FA8  
0582 1404  07F6     226   ldl rr4,#(%12345678 * %7F)
0586 E588  
0588 1404  2222     227   ldl rr4,#(%12345678 * %FF)
058C 2188  
058E 1404  1907     228   ldl rr4,#(%12345678 * %7FFF)
0592 A988  
0594 1404  4443     229   ldl rr4,#(%12345678 * %FFFF)
0598 A988  
059A 1404  2B3C     230   ldl rr4,#(%12345678 * %8000)
059E 0000  
05A0 1404  1DF4     231   ldl rr4,#(%12345678 * %12345678)
05A4 D840  
05A6 1404  EDCB     232   ldl rr4,#(%12345678 * %FFFFFFFF)
05AA A988  
05AC 1404  9F49     233   ldl rr4,#(%12345678 * 'A')
05B0 F478  
05B2 1404  FB72     234   ldl rr4,#(%12345678 * 'AB')
05B6 C2F0  
05B8 1404  7F6E     235   ldl rr4,#(%12345678 * K)
05BC 5D48  
05BE 1404  C962     236   ldl rr4,#(%12345678 * KN)
05C2 FC98  
05C4 1404  91A2     237   ldl rr4,#(%12345678 * SIZEOF REC)
05C8 B3C0  
05CA 1404  0000     238   ldl rr4,#(%12345678 * back)
             **** ERROR  110
05CE 0000  FFFF  
05D2 FFFF  
05D4 1404  0000     239   ldl rr4,#(%12345678 * fwd)
             **** ERROR  110
05D8 0000  FFFF  
05DC FFFF  
05DE 1404  0000     240   ldl rr4,#(%12345678 * xdat)
             **** ERROR  110
05E2 0000  FFFF  
05E6 FFFF  
05E8 1404  0000     241   ldl rr4,#(%12345678 * other)
             **** ERROR  110
05EC 0000  FFFF  
05F0 FFFF  
05F2 1404  58BF     242   ldl rr4,#(%12345678 * 33)
05F6 2578  
05F8 1404  2345     243   ldl rr4,#(%12345678 * 16)
05FC 6780  
05FE 1404  468A     244   ldl rr4,#(%12345678 * 32)
0602 CF00  
0604 1404  0000     245   ldl rr4,#(%FFFFFFFF * 0)
0608 0000  
060A 1404  FFFF     246   ldl rr4,#(%FFFFFFFF * 1)
060E FFFF  
0610 1404  FFFF     247   ldl rr4,#(%FFFFFFFF * 5)
0614 FFFB  
0616 1404  0000     248   ldl rr4,#(%FFFFFFFF * -5)
061A 0005  
061C 1404  FFFF     249   ldl rr4,#(%FFFFFFFF * %7F)
0620 FF81  
0622 1404  FFFF     250   ldl rr4,#(%FFFFFFFF * %FF)
0626 FF01  
0628 1404  FFFF     251   ldl rr4,#(%FFFFFFFF * %7FFF)
062C 8001  
062E 1404  FFFF     252   ldl rr4,#(%FFFFFFFF * %FFFF)
0632 0001  
0634 1404  FFFF     253   ldl rr4,#(%FFFFFFFF * %8000)
0638 8000  
063A 1404  EDCB     254   ldl rr4,#(%FFFFFFFF * %12345678)
063E A988  
0640 1404  0000     255   ldl rr4,#(%FFFFFFFF * %FFFFFFFF)
0644 0001  
0646 1404  FFFF     256   ldl rr4,#(%FFFFFFFF * 'A')
064A FFBF  
064C 1404  FFFF     257   ldl rr4,#(%FFFFFFFF * 'AB')
0650 BEBE  
0652 1404  FFFF     258   ldl rr4,#(%FFFFFFFF * K)
0656 FFF9  
0658 1404  0000     259   ldl rr4,#(%FFFFFFFF * KN)
065C 0003  
065E 1404  FFFF     260   ldl rr4,#(%FFFFFFFF * SIZEOF REC)
0662 FFF8  
0664 1404  0000     261   ldl rr4,#(%FFFFFFFF * back)
             **** ERROR  110
0668 0000  FFFF  
066C FFFF  
066E 1404  0000     262   ldl rr4,#(%FFFFFFFF * fwd)
             **** ERROR  110
0672 0000  FFFF  
0676 FFFF  
0678 1404  0000     263   ldl rr4,#(%FFFFFFFF * xdat)
             **** ERROR  110
067C 0000  FFFF  
0680 FFFF  
0682 1404  0000     264   ldl rr4,#(%FFFFFFFF * other)
             **** ERROR  110
0686 0000  FFFF  
068A FFFF  
068C 1404  FFFF     265   ldl rr4,#(%FFFFFFFF * 33)
0690 FFDF  
0692 1404  FFFF     266   ldl rr4,#(%FFFFFFFF * 16)
0696 FFF0  
0698 1404  FFFF     267   ldl rr4,#(%FFFFFFFF * 32)
069C FFE0  
069E 1404  0000     268   ldl rr4,#('A' * 0)
06A2 0000  
06A4 1404  0000     269   ldl rr4,#('A' * 1)
06A8 0041  
06AA 1404  0000     270   ldl rr4,#('A' * 5)
06AE 0145  
06B0 1404  FFFF     271   ldl rr4,#('A' * -5)
06B4 FEBB  
06B6 1404  0000     272   ldl rr4,#('A' * %7F)
06BA 203F  
06BC 1404  0000     273   ldl rr4,#('A' * %FF)
06C0 40BF  
06C2 1404  0020     274   ldl rr4,#('A' * %7FFF)
06C6 7FBF  
06C8 1404  0040     275   ldl rr4,#('A' * %FFFF)
06CC FFBF  
06CE 1404  0020     276   ldl rr4,#('A' * %8000)
06D2 8000  
06D4 1404  9F49     277   ldl rr4,#('A' * %12345678)
06D8 F478  
06DA 1404  FFFF     278   ldl rr4,#('A' * %FFFFFFFF)
06DE FFBF  
06E0 1404  0000     279   ldl rr4,#('A' * 'A')
06E4 1081  
06E6 1404  0010     280   ldl rr4,#('A' * 'AB')
06EA 91C2  
06EC 1404  0000     281   ldl rr4,#('A' * K)
06F0 01C7  
06F2 1404  FFFF     282   ldl rr4,#('A' * KN)
06F6 FF3D  
06F8 1404  0000     283   ldl rr4,#('A' * SIZEOF REC)
06FC 0208  
06FE 1404  0000     284   ldl rr4,#('A' * back)
             **** ERROR  110
0702 0000  FFFF  
0706 FFFF  
0708 1404  0000     285   ldl rr4,#('A' * fwd)
             **** ERROR  110
070C 0000  FFFF  
0710 FFFF  
0712 1404  0000     286   ldl rr4,#('A' * xdat)
             **** ERROR  110
0716 0000  FFFF  
071A FFFF  
071C 1404  0000     287   ldl rr4,#('A' * other)
             **** ERROR  110
0720 0000  FFFF  
0724 FFFF  
0726 1404  0000     288   ldl rr4,#('A' * 33)
072A 0861  
072C 1404  0000     289   ldl rr4,#('A' * 16)
0730 0410  
0732 1404  0000     290   ldl rr4,#('A' * 32)
0736 0820  
0738 1404  0000     291   ldl rr4,#('AB' * 0)
073C 0000  
073E 1404  0000     292   ldl rr4,#('AB' * 1)
0742 4142  
0744 1404  0001     293   ldl rr4,#('AB' * 5)
0748 464A  
074A 1404  FFFE     294   ldl rr4,#('AB' * -5)
074E B9B6  
0750 1404  0020     295   ldl rr4,#('AB' * %7F)
0754 5FBE  
0756 1404  0041     296   ldl rr4,#('AB' * %FF)
075A 00BE  
075C 1404  20A0     297   ldl rr4,#('AB' * %7FFF)
0760 BEBE  
0762 1404  4141     298   ldl rr4,#('AB' * %FFFF)
0766 BEBE  
0768 1404  20A1     299   ldl rr4,#('AB' * %8000)
076C 0000  
076E 1404  FB72     300   ldl rr4,#('AB' * %12345678)
0772 C2F0  
0774 1404  FFFF     301   ldl rr4,#('AB' * %FFFFFFFF)
0778 BEBE  
077A 1404  0010     302   ldl rr4,#('AB' * 'A')
077E 91C2  
0780 1404  10A2     303   ldl rr4,#('AB' * 'AB')
0784 9504  
0786 1404  0001     304   ldl rr4,#('AB' * K)
078A C8CE  
078C 1404  FFFF     305   ldl rr4,#('AB' * KN)
0790 3C3A  
0792 1404  0002     306   ldl rr4,#('AB' * SIZEOF REC)
0796 0A10  
0798 1404  0000     307   ldl rr4,#('AB' * back)
             **** ERROR  110
079C 0000  FFFF  
07A0 FFFF  
07A2 1404  0000     308   ldl rr4,#('AB' * fwd)
             **** ERROR  110
07A6 0000  FFFF  
07AA FFFF  
07AC 1404  0000     309   ldl rr4,#('AB' * xdat)
             **** ERROR  110
07B0 0000  FFFF  
07B4 FFFF  
07B6 1404  0000     310   ldl rr4,#('AB' * other)
             **** ERROR  110
07BA 0000  FFFF  
07BE FFFF  
07C0 1404  0008     311   ldl rr4,#('AB' * 33)
07C4 6982  
07C6 1404  0004     312   ldl rr4,#('AB' * 16)
07CA 1420  
07CC 1404  0008     313   ldl rr4,#('AB' * 32)
07D0 2840  
07D2 1404  0000     314   ldl rr4,#(K * 0)
07D6 0000  
07D8 1404  0000     315   ldl rr4,#(K * 1)
07DC 0007  
07DE 1404  0000     316   ldl rr4,#(K * 5)
07E2 0023  
07E4 1404  FFFF     317   ldl rr4,#(K * -5)
07E8 FFDD  
07EA 1404  0000     318   ldl rr4,#(K * %7F)
07EE 0379  
07F0 1404  0000     319   ldl rr4,#(K * %FF)
07F4 06F9  
07F6 1404  0003     320   ldl rr4,#(K * %7FFF)
07FA 7FF9  
07FC 1404  0006     321   ldl rr4,#(K * %FFFF)
0800 FFF9  
0802 1404  0003     322   ldl rr4,#(K * %8000)
0806 8000  
0808 1404  7F6E     323   ldl rr4,#(K * %12345678)
080C 5D48  
080E 1404  FFFF     324   ldl rr4,#(K * %FFFFFFFF)
0812 FFF9  
0814 1404  0000     325   ldl rr4,#(K * 'A')
0818 01C7  
081A 1404  0001     326   ldl rr4,#(K * 'AB')
081E C8CE  
0820 1404  0000     327   ldl rr4,#(K * K)
0824 0031  
0826 1404  FFFF     328   ldl rr4,#(K * KN)
082A FFEB  
082C 1404  0000     329   ldl rr4,#(K * SIZEOF REC)
0830 0038  
0832 1404  0000     330   ldl rr4,#(K * back)
             **** ERROR  110
0836 0000  FFFF  
083A FFFF  
083C 1404  0000     331   ldl rr4,#(K * fwd)
             **** ERROR  110
0840 0000  FFFF  
0844 FFFF  
0846 1404  0000     332   ldl rr4,#(K * xdat)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     333   ldl rr4,#(K * other)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  0000     334   ldl rr4,#(K * 33)
085E 00E7  
0860 1404  0000     335   ldl rr4,#(K * 16)
0864 0070  
0866 1404  0000     336   ldl rr4,#(K * 32)
086A 00E0  
086C 1404  0000     337   ldl rr4,#(KN * 0)
0870 0000  
0872 1404  FFFF     338   ldl rr4,#(KN * 1)
0876 FFFD  
0878 1404  FFFF     339   ldl rr4,#(KN * 5)
087C FFF1  
087E 1404  0000     340   ldl rr4,#(KN * -5)
0882 000F  
0884 1404  FFFF     341   ldl rr4,#(KN * %7F)
0888 FE83  
088A 1404  FFFF     342   ldl rr4,#(KN * %FF)
088E FD03  
0890 1404  FFFE     343   ldl rr4,#(KN * %7FFF)
0894 8003  
0896 1404  FFFD     344   ldl rr4,#(KN * %FFFF)
089A 0003  
089C 1404  FFFE     345   ldl rr4,#(KN * %8000)
08A0 8000  
08A2 1404  C962     346   ldl rr4,#(KN * %12345678)
08A6 FC98  
08A8 1404  0000     347   ldl rr4,#(KN * %FFFFFFFF)
08AC 0003  
08AE 1404  FFFF     348   ldl rr4,#(KN * 'A')
08B2 FF3D  
08B4 1404  FFFF     349   ldl rr4,#(KN * 'AB')
08B8 3C3A  
08BA 1404  FFFF     350   ldl rr4,#(KN * K)
08BE FFEB  
08C0 1404  0000     351   ldl rr4,#(KN * KN)
08C4 0009  
08C6 1404  FFFF     352   ldl rr4,#(KN * SIZEOF REC)
08CA FFE8  
08CC 1404  0000     353   ldl rr4,#(KN * back)
             **** ERROR  110
08D0 0000  FFFF  
08D4 FFFF  
08D6 1404  0000     354   ldl rr4,#(KN * fwd)
             **** ERROR  110
08DA 0000  FFFF  
08DE FFFF  
08E0 1404  0000     355   ldl rr4,#(KN * xdat)
             **** ERROR  110
08E4 0000  FFFF  
08E8 FFFF  
08EA 1404  0000     356   ldl rr4,#(KN * other)
             **** ERROR  110
08EE 0000  FFFF  
08F2 FFFF  
08F4 1404  FFFF     357   ldl rr4,#(KN * 33)
08F8 FF9D  
08FA 1404  FFFF     358   ldl rr4,#(KN * 16)
08FE FFD0  
0900 1404  FFFF     359   ldl rr4,#(KN * 32)
0904 FFA0  
0906 1404  0000     360   ldl rr4,#(SIZEOF REC * 0)
090A 0000  
090C 1404  0000     361   ldl rr4,#(SIZEOF REC * 1)
0910 0008  
0912 1404  0000     362   ldl rr4,#(SIZEOF REC * 5)
0916 0028  
0918 1404  FFFF     363   ldl rr4,#(SIZEOF REC * -5)
091C FFD8  
091E 1404  0000     364   ldl rr4,#(SIZEOF REC * %7F)
0922 03F8  
0924 1404  0000     365   ldl rr4,#(SIZEOF REC * %FF)
0928 07F8  
092A 1404  0003     366   ldl rr4,#(SIZEOF REC * %7FFF)
092E FFF8  
0930 1404  0007     367   ldl rr4,#(SIZEOF REC * %FFFF)
0934 FFF8  
0936 1404  0004     368   ldl rr4,#(SIZEOF REC * %8000)
093A 0000  
093C 1404  91A2     369   ldl rr4,#(SIZEOF REC * %12345678)
0940 B3C0  
0942 1404  FFFF     370   ldl rr4,#(SIZEOF REC * %FFFFFFFF)
0946 FFF8  
0948 1404  0000     371   ldl rr4,#(SIZEOF REC * 'A')
094C 0208  
094E 1404  0002     372   ldl rr4,#(SIZEOF REC * 'AB')
0952 0A10  
0954 1404  0000     373   ldl rr4,#(SIZEOF REC * K)
0958 0038  
095A 1404  FFFF     374   ldl rr4,#(SIZEOF REC * KN)
095E FFE8  
0960 1404  0000     375   ldl rr4,#(SIZEOF REC * SIZEOF REC)
0964 0040  
0966 1404  0000     376   ldl rr4,#(SIZEOF REC * back)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     377   ldl rr4,#(SIZEOF REC * fwd)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     378   ldl rr4,#(SIZEOF REC * xdat)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     379   ldl rr4,#(SIZEOF REC * other)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  0000     380   ldl rr4,#(SIZEOF REC * 33)
0992 0108  
0994 1404  0000     381   ldl rr4,#(SIZEOF REC * 16)
0998 0080  
099A 1404  0000     382   ldl rr4,#(SIZEOF REC * 32)
099E 0100  
09A0 1404  0000     383   ldl rr4,#(back * 0)
             **** ERROR  110
09A4 0000  FFFF  
09A8 FFFF  
09AA 1404  0000     384   ldl rr4,#(back * 1)
             **** ERROR  110
09AE 0000  FFFF  
09B2 FFFF  
09B4 1404  0000     385   ldl rr4,#(back * 5)
             **** ERROR  110
09B8 0000  FFFF  
09BC FFFF  
09BE 1404  0000     386   ldl rr4,#(back * -5)
             **** ERROR  110
09C2 0000  FFFF  
09C6 FFFF  
09C8 1404  0000     387   ldl rr4,#(back * %7F)
             **** ERROR  110
09CC 0000  FFFF  
09D0 FFFF  
09D2 1404  0000     388   ldl rr4,#(back * %FF)
             **** ERROR  110
09D6 0000  FFFF  
09DA FFFF  
09DC 1404  0000     389   ldl rr4,#(back * %7FFF)
             **** ERROR  110
09E0 0000  FFFF  
09E4 FFFF  
09E6 1404  0000     390   ldl rr4,#(back * %FFFF)
             **** ERROR  110
09EA 0000  FFFF  
09EE FFFF  
09F0 1404  0000     391   ldl rr4,#(back * %8000)
             **** ERROR  110
09F4 0000  FFFF  
09F8 FFFF  
09FA 1404  0000     392   ldl rr4,#(back * %12345678)
             **** ERROR  110
09FE 0000  FFFF  
0A02 FFFF  
0A04 1404  0000     393   ldl rr4,#(back * %FFFFFFFF)
             **** ERROR  110
0A08 0000  FFFF  
0A0C FFFF  
0A0E 1404  0000     394   ldl rr4,#(back * 'A')
             **** ERROR  110
0A12 0000  FFFF  
0A16 FFFF  
0A18 1404  0000     395   ldl rr4,#(back * 'AB')
             **** ERROR  110
0A1C 0000  FFFF  
0A20 FFFF  
0A22 1404  0000     396   ldl rr4,#(back * K)
             **** ERROR  110
0A26 0000  FFFF  
0A2A FFFF  
0A2C 1404  0000     397   ldl rr4,#(back * KN)
             **** ERROR  110
0A30 0000  FFFF  
0A34 FFFF  
0A36 1404  0000     398   ldl rr4,#(back * SIZEOF REC)
             **** ERROR  110
0A3A 0000  FFFF  
0A3E FFFF  
0A40 1404  0000     399   ldl rr4,#(back * back)
             **** ERROR  110
0A44 0000  FFFF  
0A48 FFFF  
0A4A 1404  0000     400   ldl rr4,#(back * fwd)
             **** ERROR  110
0A4E 0000  FFFF  
0A52 FFFF  
0A54 1404  0000     401   ldl rr4,#(back * xdat)
             **** ERROR  110
0A58 0000  FFFF  
0A5C FFFF  
0A5E 1404  0000     402   ldl rr4,#(back * other)
             **** ERROR  110
0A62 0000  FFFF  
0A66 FFFF  
0A68 1404  0000     403   ldl rr4,#(back * 33)
             **** ERROR  110
0A6C 0000  FFFF  
0A70 FFFF  
0A72 1404  0000     404   ldl rr4,#(back * 16)
             **** ERROR  110
0A76 0000  FFFF  
0A7A FFFF  
0A7C 1404  0000     405   ldl rr4,#(back * 32)
             **** ERROR  110
0A80 0000  FFFF  
0A84 FFFF  
0A86 1404  0000     406   ldl rr4,#(fwd * 0)
             **** ERROR  110
0A8A 0000  FFFF  
0A8E FFFF  
0A90 1404  0000     407   ldl rr4,#(fwd * 1)
             **** ERROR  110
0A94 0000  FFFF  
0A98 FFFF  
0A9A 1404  0000     408   ldl rr4,#(fwd * 5)
             **** ERROR  110
0A9E 0000  FFFF  
0AA2 FFFF  
0AA4 1404  0000     409   ldl rr4,#(fwd * -5)
             **** ERROR  110
0AA8 0000  FFFF  
0AAC FFFF  
0AAE 1404  0000     410   ldl rr4,#(fwd * %7F)
             **** ERROR  110
0AB2 0000  FFFF  
0AB6 FFFF  
0AB8 1404  0000     411   ldl rr4,#(fwd * %FF)
             **** ERROR  110
0ABC 0000  FFFF  
0AC0 FFFF  
0AC2 1404  0000     412   ldl rr4,#(fwd * %7FFF)
             **** ERROR  110
0AC6 0000  FFFF  
0ACA FFFF  
0ACC 1404  0000     413   ldl rr4,#(fwd * %FFFF)
             **** ERROR  110
0AD0 0000  FFFF  
0AD4 FFFF  
0AD6 1404  0000     414   ldl rr4,#(fwd * %8000)
             **** ERROR  110
0ADA 0000  FFFF  
0ADE FFFF  
0AE0 1404  0000     415   ldl rr4,#(fwd * %12345678)
             **** ERROR  110
0AE4 0000  FFFF  
0AE8 FFFF  
0AEA 1404  0000     416   ldl rr4,#(fwd * %FFFFFFFF)
             **** ERROR  110
0AEE 0000  FFFF  
0AF2 FFFF  
0AF4 1404  0000     417   ldl rr4,#(fwd * 'A')
             **** ERROR  110
0AF8 0000  FFFF  
0AFC FFFF  
0AFE 1404  0000     418   ldl rr4,#(fwd * 'AB')
             **** ERROR  110
0B02 0000  FFFF  
0B06 FFFF  
0B08 1404  0000     419   ldl rr4,#(fwd * K)
             **** ERROR  110
0B0C 0000  FFFF  
0B10 FFFF  
0B12 1404  0000     420   ldl rr4,#(fwd * KN)
             **** ERROR  110
0B16 0000  FFFF  
0B1A FFFF  
0B1C 1404  0000     421   ldl rr4,#(fwd * SIZEOF REC)
             **** ERROR  110
0B20 0000  FFFF  
0B24 FFFF  
0B26 1404  0000     422   ldl rr4,#(fwd * back)
             **** ERROR  110
0B2A 0000  FFFF  
0B2E FFFF  
0B30 1404  0000     423   ldl rr4,#(fwd * fwd)
             **** ERROR  110
0B34 0000  FFFF  
0B38 FFFF  
0B3A 1404  0000     424   ldl rr4,#(fwd * xdat)
             **** ERROR  110
0B3E 0000  FFFF  
0B42 FFFF  
0B44 1404  0000     425   ldl rr4,#(fwd * other)
             **** ERROR  110
0B48 0000  FFFF  
0B4C FFFF  
0B4E 1404  0000     426   ldl rr4,#(fwd * 33)
             **** ERROR  110
0B52 0000  FFFF  
0B56 FFFF  
0B58 1404  0000     427   ldl rr4,#(fwd * 16)
             **** ERROR  110
0B5C 0000  FFFF  
0B60 FFFF  
0B62 1404  0000     428   ldl rr4,#(fwd * 32)
             **** ERROR  110
0B66 0000  FFFF  
0B6A FFFF  
0B6C 1404  0000     429   ldl rr4,#(xdat * 0)
             **** ERROR  110
0B70 0000  FFFF  
0B74 FFFF  
0B76 1404  0000     430   ldl rr4,#(xdat * 1)
             **** ERROR  110
0B7A 0000  FFFF  
0B7E FFFF  
0B80 1404  0000     431   ldl rr4,#(xdat * 5)
             **** ERROR  110
0B84 0000  FFFF  
0B88 FFFF  
0B8A 1404  0000     432   ldl rr4,#(xdat * -5)
             **** ERROR  110
0B8E 0000  FFFF  
0B92 FFFF  
0B94 1404  0000     433   ldl rr4,#(xdat * %7F)
             **** ERROR  110
0B98 0000  FFFF  
0B9C FFFF  
0B9E 1404  0000     434   ldl rr4,#(xdat * %FF)
             **** ERROR  110
0BA2 0000  FFFF  
0BA6 FFFF  
0BA8 1404  0000     435   ldl rr4,#(xdat * %7FFF)
             **** ERROR  110
0BAC 0000  FFFF  
0BB0 FFFF  
0BB2 1404  0000     436   ldl rr4,#(xdat * %FFFF)
             **** ERROR  110
0BB6 0000  FFFF  
0BBA FFFF  
0BBC 1404  0000     437   ldl rr4,#(xdat * %8000)
             **** ERROR  110
0BC0 0000  FFFF  
0BC4 FFFF  
0BC6 1404  0000     438   ldl rr4,#(xdat * %12345678)
             **** ERROR  110
0BCA 0000  FFFF  
0BCE FFFF  
0BD0 1404  0000     439   ldl rr4,#(xdat * %FFFFFFFF)
             **** ERROR  110
0BD4 0000  FFFF  
0BD8 FFFF  
0BDA 1404  0000     440   ldl rr4,#(xdat * 'A')
             **** ERROR  110
0BDE 0000  FFFF  
0BE2 FFFF  
0BE4 1404  0000     441   ldl rr4,#(xdat * 'AB')
             **** ERROR  110
0BE8 0000  FFFF  
0BEC FFFF  
0BEE 1404  0000     442   ldl rr4,#(xdat * K)
             **** ERROR  110
0BF2 0000  FFFF  
0BF6 FFFF  
0BF8 1404  0000     443   ldl rr4,#(xdat * KN)
             **** ERROR  110
0BFC 0000  FFFF  
0C00 FFFF  
0C02 1404  0000     444   ldl rr4,#(xdat * SIZEOF REC)
             **** ERROR  110
0C06 0000  FFFF  
0C0A FFFF  
0C0C 1404  0000     445   ldl rr4,#(xdat * back)
             **** ERROR  110
0C10 0000  FFFF  
0C14 FFFF  
0C16 1404  0000     446   ldl rr4,#(xdat * fwd)
             **** ERROR  110
0C1A 0000  FFFF  
0C1E FFFF  
0C20 1404  0000     447   ldl rr4,#(xdat * xdat)
             **** ERROR  110
0C24 0000  FFFF  
0C28 FFFF  
0C2A 1404  0000     448   ldl rr4,#(xdat * other)
             **** ERROR  110
0C2E 0000  FFFF  
0C32 FFFF  
0C34 1404  0000     449   ldl rr4,#(xdat * 33)
             **** ERROR  110
0C38 0000  FFFF  
0C3C FFFF  
0C3E 1404  0000     450   ldl rr4,#(xdat * 16)
             **** ERROR  110
0C42 0000  FFFF  
0C46 FFFF  
0C48 1404  0000     451   ldl rr4,#(xdat * 32)
             **** ERROR  110
0C4C 0000  FFFF  
0C50 FFFF  
0C52 1404  0000     452   ldl rr4,#(other * 0)
             **** ERROR  110
0C56 0000  FFFF  
0C5A FFFF  
0C5C 1404  0000     453   ldl rr4,#(other * 1)
             **** ERROR  110
0C60 0000  FFFF  
0C64 FFFF  
0C66 1404  0000     454   ldl rr4,#(other * 5)
             **** ERROR  110
0C6A 0000  FFFF  
0C6E FFFF  
0C70 1404  0000     455   ldl rr4,#(other * -5)
             **** ERROR  110
0C74 0000  FFFF  
0C78 FFFF  
0C7A 1404  0000     456   ldl rr4,#(other * %7F)
             **** ERROR  110
0C7E 0000  FFFF  
0C82 FFFF  
0C84 1404  0000     457   ldl rr4,#(other * %FF)
             **** ERROR  110
0C88 0000  FFFF  
0C8C FFFF  
0C8E 1404  0000     458   ldl rr4,#(other * %7FFF)
             **** ERROR  110
0C92 0000  FFFF  
0C96 FFFF  
0C98 1404  0000     459   ldl rr4,#(other * %FFFF)
             **** ERROR  110
0C9C 0000  FFFF  
0CA0 FFFF  
0CA2 1404  0000     460   ldl rr4,#(other * %8000)
             **** ERROR  110
0CA6 0000  FFFF  
0CAA FFFF  
0CAC 1404  0000     461   ldl rr4,#(other * %12345678)
             **** ERROR  110
0CB0 0000  FFFF  
0CB4 FFFF  
0CB6 1404  0000     462   ldl rr4,#(other * %FFFFFFFF)
             **** ERROR  110
0CBA 0000  FFFF  
0CBE FFFF  
0CC0 1404  0000     463   ldl rr4,#(other * 'A')
             **** ERROR  110
0CC4 0000  FFFF  
0CC8 FFFF  
0CCA 1404  0000     464   ldl rr4,#(other * 'AB')
             **** ERROR  110
0CCE 0000  FFFF  
0CD2 FFFF  
0CD4 1404  0000     465   ldl rr4,#(other * K)
             **** ERROR  110
0CD8 0000  FFFF  
0CDC FFFF  
0CDE 1404  0000     466   ldl rr4,#(other * KN)
             **** ERROR  110
0CE2 0000  FFFF  
0CE6 FFFF  
0CE8 1404  0000     467   ldl rr4,#(other * SIZEOF REC)
             **** ERROR  110
0CEC 0000  FFFF  
0CF0 FFFF  
0CF2 1404  0000     468   ldl rr4,#(other * back)
             **** ERROR  110
0CF6 0000  FFFF  
0CFA FFFF  
0CFC 1404  0000     469   ldl rr4,#(other * fwd)
             **** ERROR  110
0D00 0000  FFFF  
0D04 FFFF  
0D06 1404  0000     470   ldl rr4,#(other * xdat)
             **** ERROR  110
0D0A 0000  FFFF  
0D0E FFFF  
0D10 1404  0000     471   ldl rr4,#(other * other)
             **** ERROR  110
0D14 0000  FFFF  
0D18 FFFF  
0D1A 1404  0000     472   ldl rr4,#(other * 33)
             **** ERROR  110
0D1E 0000  FFFF  
0D22 FFFF  
0D24 1404  0000     473   ldl rr4,#(other * 16)
             **** ERROR  110
0D28 0000  FFFF  
0D2C FFFF  
0D2E 1404  0000     474   ldl rr4,#(other * 32)
             **** ERROR  110
0D32 0000  FFFF  
0D36 FFFF  
0D38 1404  0000     475   ldl rr4,#(33 * 0)
0D3C 0000  
0D3E 1404  0000     476   ldl rr4,#(33 * 1)
0D42 0021  
0D44 1404  0000     477   ldl rr4,#(33 * 5)
0D48 00A5  
0D4A 1404  FFFF     478   ldl rr4,#(33 * -5)
0D4E FF5B  
0D50 1404  0000     479   ldl rr4,#(33 * %7F)
0D54 105F  
0D56 1404  0000     480   ldl rr4,#(33 * %FF)
0D5A 20DF  
0D5C 1404  0010     481   ldl rr4,#(33 * %7FFF)
0D60 7FDF  
0D62 1404  0020     482   ldl rr4,#(33 * %FFFF)
0D66 FFDF  
0D68 1404  0010     483   ldl rr4,#(33 * %8000)
0D6C 8000  
0D6E 1404  58BF     484   ldl rr4,#(33 * %12345678)
0D72 2578  
0D74 1404  FFFF     485   ldl rr4,#(33 * %FFFFFFFF)
0D78 FFDF  
0D7A 1404  0000     486   ldl rr4,#(33 * 'A')
0D7E 0861  
0D80 1404  0008     487   ldl rr4,#(33 * 'AB')
0D84 6982  
0D86 1404  0000     488   ldl rr4,#(33 * K)
0D8A 00E7  
0D8C 1404  FFFF     489   ldl rr4,#(33 * KN)
0D90 FF9D  
0D92 1404  0000     490   ldl rr4,#(33 * SIZEOF REC)
0D96 0108  
0D98 1404  0000     491   ldl rr4,#(33 * back)
             **** ERROR  110
0D9C 0000  FFFF  
0DA0 FFFF  
0DA2 1404  0000     492   ldl rr4,#(33 * fwd)
             **** ERROR  110
0DA6 0000  FFFF  
0DAA FFFF  
0DAC 1404  0000     493   ldl rr4,#(33 * xdat)
             **** ERROR  110
0DB0 0000  FFFF  
0DB4 FFFF  
0DB6 1404  0000     494   ldl rr4,#(33 * other)
             **** ERROR  110
0DBA 0000  FFFF  
0DBE FFFF  
0DC0 1404  0000     495   ldl rr4,#(33 * 33)
0DC4 0441  
0DC6 1404  0000     496   ldl rr4,#(33 * 16)
0DCA 0210  
0DCC 1404  0000     497   ldl rr4,#(33 * 32)
0DD0 0420  
0DD2 1404  0000     498   ldl rr4,#(16 * 0)
0DD6 0000  
0DD8 1404  0000     499   ldl rr4,#(16 * 1)
0DDC 0010  
0DDE 1404  0000     500   ldl rr4,#(16 * 5)
0DE2 0050  
0DE4 1404  FFFF     501   ldl rr4,#(16 * -5)
0DE8 FFB0  
0DEA 1404  0000     502   ldl rr4,#(16 * %7F)
0DEE 07F0  
0DF0 1404  0000     503   ldl rr4,#(16 * %FF)
0DF4 0FF0  
0DF6 1404  0007     504   ldl rr4,#(16 * %7FFF)
0DFA FFF0  
0DFC 1404  000F     505   ldl rr4,#(16 * %FFFF)
0E00 FFF0  
0E02 1404  0008     506   ldl rr4,#(16 * %8000)
0E06 0000  
0E08 1404  2345     507   ldl rr4,#(16 * %12345678)
0E0C 6780  
0E0E 1404  FFFF     508   ldl rr4,#(16 * %FFFFFFFF)
0E12 FFF0  
0E14 1404  0000     509   ldl rr4,#(16 * 'A')
0E18 0410  
0E1A 1404  0004     510   ldl rr4,#(16 * 'AB')
0E1E 1420  
0E20 1404  0000     511   ldl rr4,#(16 * K)
0E24 0070  
0E26 1404  FFFF     512   ldl rr4,#(16 * KN)
0E2A FFD0  
0E2C 1404  0000     513   ldl rr4,#(16 * SIZEOF REC)
0E30 0080  
0E32 1404  0000     514   ldl rr4,#(16 * back)
             **** ERROR  110
0E36 0000  FFFF  
0E3A FFFF  
0E3C 1404  0000     515   ldl rr4,#(16 * fwd)
             **** ERROR  110
0E40 0000  FFFF  
0E44 FFFF  
0E46 1404  0000     516   ldl rr4,#(16 * xdat)
             **** ERROR  110
0E4A 0000  FFFF  
0E4E FFFF  
0E50 1404  0000     517   ldl rr4,#(16 * other)
             **** ERROR  110
0E54 0000  FFFF  
0E58 FFFF  
0E5A 1404  0000     518   ldl rr4,#(16 * 33)
0E5E 0210  
0E60 1404  0000     519   ldl rr4,#(16 * 16)
0E64 0100  
0E66 1404  0000     520   ldl rr4,#(16 * 32)
0E6A 0200  
0E6C 1404  0000     521   ldl rr4,#(32 * 0)
0E70 0000  
0E72 1404  0000     522   ldl rr4,#(32 * 1)
0E76 0020  
0E78 1404  0000     523   ldl rr4,#(32 * 5)
0E7C 00A0  
0E7E 1404  FFFF     524   ldl rr4,#(32 * -5)
0E82 FF60  
0E84 1404  0000     525   ldl rr4,#(32 * %7F)
0E88 0FE0  
0E8A 1404  0000     526   ldl rr4,#(32 * %FF)
0E8E 1FE0  
0E90 1404  000F     527   ldl rr4,#(32 * %7FFF)
0E94 FFE0  
0E96 1404  001F     528   ldl rr4,#(32 * %FFFF)
0E9A FFE0  
0E9C 1404  0010     529   ldl rr4,#(32 * %8000)
0EA0 0000  
0EA2 1404  468A     530   ldl rr4,#(32 * %12345678)
0EA6 CF00  
0EA8 1404  FFFF     531   ldl rr4,#(32 * %FFFFFFFF)
0EAC FFE0  
0EAE 1404  0000     532   ldl rr4,#(32 * 'A')
0EB2 0820  
0EB4 1404  0008     533   ldl rr4,#(32 * 'AB')
0EB8 2840  
0EBA 1404  0000     534   ldl rr4,#(32 * K)
0EBE 00E0  
0EC0 1404  FFFF     535   ldl rr4,#(32 * KN)
0EC4 FFA0  
0EC6 1404  0000     536   ldl rr4,#(32 * SIZEOF REC)
0ECA 0100  
0ECC 1404  0000     537   ldl rr4,#(32 * back)
             **** ERROR  110
0ED0 0000  FFFF  
0ED4 FFFF  
0ED6 1404  0000     538   ldl rr4,#(32 * fwd)
             **** ERROR  110
0EDA 0000  FFFF  
0EDE FFFF  
0EE0 1404  0000     539   ldl rr4,#(32 * xdat)
             **** ERROR  110
0EE4 0000  FFFF  
0EE8 FFFF  
0EEA 1404  0000     540   ldl rr4,#(32 * other)
             **** ERROR  110
0EEE 0000  FFFF  
0EF2 FFFF  
0EF4 1404  0000     541   ldl rr4,#(32 * 33)
0EF8 0420  
0EFA 1404  0000     542   ldl rr4,#(32 * 16)
0EFE 0200  
0F00 1404  0000     543   ldl rr4,#(32 * 32)
0F04 0400  
                    544 fwd:
0F06 9E08           545   ret
0C68                546 END tproc
                    547 END t

 168 errors
Assembly complete
