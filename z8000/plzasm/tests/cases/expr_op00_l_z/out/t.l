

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
0000 1404  0000      15   ldl rr4,#(0 + 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 + 1)
000A 0001  
000C 1404  0000      17   ldl rr4,#(0 + 5)
0010 0005  
0012 1404  FFFF      18   ldl rr4,#(0 + -5)
0016 FFFB  
0018 1404  0000      19   ldl rr4,#(0 + %7F)
001C 007F  
001E 1404  0000      20   ldl rr4,#(0 + %FF)
0022 00FF  
0024 1404  0000      21   ldl rr4,#(0 + %7FFF)
0028 7FFF  
002A 1404  0000      22   ldl rr4,#(0 + %FFFF)
002E FFFF  
0030 1404  0000      23   ldl rr4,#(0 + %8000)
0034 8000  
0036 1404  1234      24   ldl rr4,#(0 + %12345678)
003A 5678  
003C 1404  FFFF      25   ldl rr4,#(0 + %FFFFFFFF)
0040 FFFF  
0042 1404  0000      26   ldl rr4,#(0 + 'A')
0046 0041  
0048 1404  0000      27   ldl rr4,#(0 + 'AB')
004C 4142  
004E 1404  0000      28   ldl rr4,#(0 + K)
0052 0007  
0054 1404  FFFF      29   ldl rr4,#(0 + KN)
0058 FFFD  
005A 1404  0000      30   ldl rr4,#(0 + SIZEOF REC)
005E 0008  
0060 1404  0000      31   ldl rr4,#(0 + back)
0064 0000' 
0066 1404  0000      32   ldl rr4,#(0 + fwd)
006A 0C66' 
006C 1404  0000      33   ldl rr4,#(0 + xdat)
0070 0000  
0072 1404  0000      34   ldl rr4,#(0 + other)
0076 0000' 
0078 1404  0000      35   ldl rr4,#(0 + 33)
007C 0021  
007E 1404  0000      36   ldl rr4,#(0 + 16)
0082 0010  
0084 1404  0000      37   ldl rr4,#(0 + 32)
0088 0020  
008A 1404  0000      38   ldl rr4,#(1 + 0)
008E 0001  
0090 1404  0000      39   ldl rr4,#(1 + 1)
0094 0002  
0096 1404  0000      40   ldl rr4,#(1 + 5)
009A 0006  
009C 1404  FFFF      41   ldl rr4,#(1 + -5)
00A0 FFFC  
00A2 1404  0000      42   ldl rr4,#(1 + %7F)
00A6 0080  
00A8 1404  0000      43   ldl rr4,#(1 + %FF)
00AC 0100  
00AE 1404  0000      44   ldl rr4,#(1 + %7FFF)
00B2 8000  
00B4 1404  0001      45   ldl rr4,#(1 + %FFFF)
00B8 0000  
00BA 1404  0000      46   ldl rr4,#(1 + %8000)
00BE 8001  
00C0 1404  1234      47   ldl rr4,#(1 + %12345678)
00C4 5679  
00C6 1404  0000      48   ldl rr4,#(1 + %FFFFFFFF)
00CA 0000  
00CC 1404  0000      49   ldl rr4,#(1 + 'A')
00D0 0042  
00D2 1404  0000      50   ldl rr4,#(1 + 'AB')
00D6 4143  
00D8 1404  0000      51   ldl rr4,#(1 + K)
00DC 0008  
00DE 1404  FFFF      52   ldl rr4,#(1 + KN)
00E2 FFFE  
00E4 1404  0000      53   ldl rr4,#(1 + SIZEOF REC)
00E8 0009  
00EA 1404  0000      54   ldl rr4,#(1 + back)
00EE 0001' 
00F0 1404  0000      55   ldl rr4,#(1 + fwd)
00F4 0C67' 
00F6 1404  0001      56   ldl rr4,#(1 + xdat)
00FA 0000  
00FC 1404  0000      57   ldl rr4,#(1 + other)
0100 0001' 
0102 1404  0000      58   ldl rr4,#(1 + 33)
0106 0022  
0108 1404  0000      59   ldl rr4,#(1 + 16)
010C 0011  
010E 1404  0000      60   ldl rr4,#(1 + 32)
0112 0021  
0114 1404  0000      61   ldl rr4,#(5 + 0)
0118 0005  
011A 1404  0000      62   ldl rr4,#(5 + 1)
011E 0006  
0120 1404  0000      63   ldl rr4,#(5 + 5)
0124 000A  
0126 1404  0000      64   ldl rr4,#(5 + -5)
012A 0000  
012C 1404  0000      65   ldl rr4,#(5 + %7F)
0130 0084  
0132 1404  0000      66   ldl rr4,#(5 + %FF)
0136 0104  
0138 1404  0000      67   ldl rr4,#(5 + %7FFF)
013C 8004  
013E 1404  0001      68   ldl rr4,#(5 + %FFFF)
0142 0004  
0144 1404  0000      69   ldl rr4,#(5 + %8000)
0148 8005  
014A 1404  1234      70   ldl rr4,#(5 + %12345678)
014E 567D  
0150 1404  0000      71   ldl rr4,#(5 + %FFFFFFFF)
0154 0004  
0156 1404  0000      72   ldl rr4,#(5 + 'A')
015A 0046  
015C 1404  0000      73   ldl rr4,#(5 + 'AB')
0160 4147  
0162 1404  0000      74   ldl rr4,#(5 + K)
0166 000C  
0168 1404  0000      75   ldl rr4,#(5 + KN)
016C 0002  
016E 1404  0000      76   ldl rr4,#(5 + SIZEOF REC)
0172 000D  
0174 1404  0000      77   ldl rr4,#(5 + back)
0178 0005' 
017A 1404  0000      78   ldl rr4,#(5 + fwd)
017E 0C6B' 
0180 1404  0005      79   ldl rr4,#(5 + xdat)
0184 0000  
0186 1404  0000      80   ldl rr4,#(5 + other)
018A 0005' 
018C 1404  0000      81   ldl rr4,#(5 + 33)
0190 0026  
0192 1404  0000      82   ldl rr4,#(5 + 16)
0196 0015  
0198 1404  0000      83   ldl rr4,#(5 + 32)
019C 0025  
019E 1404  FFFF      84   ldl rr4,#(-5 + 0)
01A2 FFFB  
01A4 1404  FFFF      85   ldl rr4,#(-5 + 1)
01A8 FFFC  
01AA 1404  0000      86   ldl rr4,#(-5 + 5)
01AE 0000  
01B0 1404  FFFF      87   ldl rr4,#(-5 + -5)
01B4 FFF6  
01B6 1404  0000      88   ldl rr4,#(-5 + %7F)
01BA 007A  
01BC 1404  0000      89   ldl rr4,#(-5 + %FF)
01C0 00FA  
01C2 1404  0000      90   ldl rr4,#(-5 + %7FFF)
01C6 7FFA  
01C8 1404  0000      91   ldl rr4,#(-5 + %FFFF)
01CC FFFA  
01CE 1404  0000      92   ldl rr4,#(-5 + %8000)
01D2 7FFB  
01D4 1404  1234      93   ldl rr4,#(-5 + %12345678)
01D8 5673  
01DA 1404  FFFF      94   ldl rr4,#(-5 + %FFFFFFFF)
01DE FFFA  
01E0 1404  0000      95   ldl rr4,#(-5 + 'A')
01E4 003C  
01E6 1404  0000      96   ldl rr4,#(-5 + 'AB')
01EA 413D  
01EC 1404  0000      97   ldl rr4,#(-5 + K)
01F0 0002  
01F2 1404  FFFF      98   ldl rr4,#(-5 + KN)
01F6 FFF8  
01F8 1404  0000      99   ldl rr4,#(-5 + SIZEOF REC)
01FC 0003  
01FE 1404  0000     100   ldl rr4,#(-5 + back)
0202 FFFB' 
0204 1404  0000     101   ldl rr4,#(-5 + fwd)
0208 0C61' 
020A 1404  FFFB     102   ldl rr4,#(-5 + xdat)
020E 0000  
0210 1404  0000     103   ldl rr4,#(-5 + other)
0214 FFFB' 
0216 1404  0000     104   ldl rr4,#(-5 + 33)
021A 001C  
021C 1404  0000     105   ldl rr4,#(-5 + 16)
0220 000B  
0222 1404  0000     106   ldl rr4,#(-5 + 32)
0226 001B  
0228 1404  0000     107   ldl rr4,#(%7F + 0)
022C 007F  
022E 1404  0000     108   ldl rr4,#(%7F + 1)
0232 0080  
0234 1404  0000     109   ldl rr4,#(%7F + 5)
0238 0084  
023A 1404  0000     110   ldl rr4,#(%7F + -5)
023E 007A  
0240 1404  0000     111   ldl rr4,#(%7F + %7F)
0244 00FE  
0246 1404  0000     112   ldl rr4,#(%7F + %FF)
024A 017E  
024C 1404  0000     113   ldl rr4,#(%7F + %7FFF)
0250 807E  
0252 1404  0001     114   ldl rr4,#(%7F + %FFFF)
0256 007E  
0258 1404  0000     115   ldl rr4,#(%7F + %8000)
025C 807F  
025E 1404  1234     116   ldl rr4,#(%7F + %12345678)
0262 56F7  
0264 1404  0000     117   ldl rr4,#(%7F + %FFFFFFFF)
0268 007E  
026A 1404  0000     118   ldl rr4,#(%7F + 'A')
026E 00C0  
0270 1404  0000     119   ldl rr4,#(%7F + 'AB')
0274 41C1  
0276 1404  0000     120   ldl rr4,#(%7F + K)
027A 0086  
027C 1404  0000     121   ldl rr4,#(%7F + KN)
0280 007C  
0282 1404  0000     122   ldl rr4,#(%7F + SIZEOF REC)
0286 0087  
0288 1404  0000     123   ldl rr4,#(%7F + back)
028C 007F' 
028E 1404  0000     124   ldl rr4,#(%7F + fwd)
0292 0CE5' 
0294 1404  007F     125   ldl rr4,#(%7F + xdat)
0298 0000  
029A 1404  0000     126   ldl rr4,#(%7F + other)
029E 007F' 
02A0 1404  0000     127   ldl rr4,#(%7F + 33)
02A4 00A0  
02A6 1404  0000     128   ldl rr4,#(%7F + 16)
02AA 008F  
02AC 1404  0000     129   ldl rr4,#(%7F + 32)
02B0 009F  
02B2 1404  0000     130   ldl rr4,#(%FF + 0)
02B6 00FF  
02B8 1404  0000     131   ldl rr4,#(%FF + 1)
02BC 0100  
02BE 1404  0000     132   ldl rr4,#(%FF + 5)
02C2 0104  
02C4 1404  0000     133   ldl rr4,#(%FF + -5)
02C8 00FA  
02CA 1404  0000     134   ldl rr4,#(%FF + %7F)
02CE 017E  
02D0 1404  0000     135   ldl rr4,#(%FF + %FF)
02D4 01FE  
02D6 1404  0000     136   ldl rr4,#(%FF + %7FFF)
02DA 80FE  
02DC 1404  0001     137   ldl rr4,#(%FF + %FFFF)
02E0 00FE  
02E2 1404  0000     138   ldl rr4,#(%FF + %8000)
02E6 80FF  
02E8 1404  1234     139   ldl rr4,#(%FF + %12345678)
02EC 5777  
02EE 1404  0000     140   ldl rr4,#(%FF + %FFFFFFFF)
02F2 00FE  
02F4 1404  0000     141   ldl rr4,#(%FF + 'A')
02F8 0140  
02FA 1404  0000     142   ldl rr4,#(%FF + 'AB')
02FE 4241  
0300 1404  0000     143   ldl rr4,#(%FF + K)
0304 0106  
0306 1404  0000     144   ldl rr4,#(%FF + KN)
030A 00FC  
030C 1404  0000     145   ldl rr4,#(%FF + SIZEOF REC)
0310 0107  
0312 1404  0000     146   ldl rr4,#(%FF + back)
0316 00FF' 
0318 1404  0000     147   ldl rr4,#(%FF + fwd)
031C 0D65' 
031E 1404  00FF     148   ldl rr4,#(%FF + xdat)
0322 0000  
0324 1404  0000     149   ldl rr4,#(%FF + other)
0328 00FF' 
032A 1404  0000     150   ldl rr4,#(%FF + 33)
032E 0120  
0330 1404  0000     151   ldl rr4,#(%FF + 16)
0334 010F  
0336 1404  0000     152   ldl rr4,#(%FF + 32)
033A 011F  
033C 1404  0000     153   ldl rr4,#(%7FFF + 0)
0340 7FFF  
0342 1404  0000     154   ldl rr4,#(%7FFF + 1)
0346 8000  
0348 1404  0000     155   ldl rr4,#(%7FFF + 5)
034C 8004  
034E 1404  0000     156   ldl rr4,#(%7FFF + -5)
0352 7FFA  
0354 1404  0000     157   ldl rr4,#(%7FFF + %7F)
0358 807E  
035A 1404  0000     158   ldl rr4,#(%7FFF + %FF)
035E 80FE  
0360 1404  0000     159   ldl rr4,#(%7FFF + %7FFF)
0364 FFFE  
0366 1404  0001     160   ldl rr4,#(%7FFF + %FFFF)
036A 7FFE  
036C 1404  0000     161   ldl rr4,#(%7FFF + %8000)
0370 FFFF  
0372 1404  1234     162   ldl rr4,#(%7FFF + %12345678)
0376 D677  
0378 1404  0000     163   ldl rr4,#(%7FFF + %FFFFFFFF)
037C 7FFE  
037E 1404  0000     164   ldl rr4,#(%7FFF + 'A')
0382 8040  
0384 1404  0000     165   ldl rr4,#(%7FFF + 'AB')
0388 C141  
038A 1404  0000     166   ldl rr4,#(%7FFF + K)
038E 8006  
0390 1404  0000     167   ldl rr4,#(%7FFF + KN)
0394 7FFC  
0396 1404  0000     168   ldl rr4,#(%7FFF + SIZEOF REC)
039A 8007  
039C 1404  0000     169   ldl rr4,#(%7FFF + back)
03A0 7FFF' 
03A2 1404  0000     170   ldl rr4,#(%7FFF + fwd)
03A6 8C65' 
03A8 1404  7FFF     171   ldl rr4,#(%7FFF + xdat)
03AC 0000  
03AE 1404  0000     172   ldl rr4,#(%7FFF + other)
03B2 7FFF' 
03B4 1404  0000     173   ldl rr4,#(%7FFF + 33)
03B8 8020  
03BA 1404  0000     174   ldl rr4,#(%7FFF + 16)
03BE 800F  
03C0 1404  0000     175   ldl rr4,#(%7FFF + 32)
03C4 801F  
03C6 1404  0000     176   ldl rr4,#(%FFFF + 0)
03CA FFFF  
03CC 1404  0001     177   ldl rr4,#(%FFFF + 1)
03D0 0000  
03D2 1404  0001     178   ldl rr4,#(%FFFF + 5)
03D6 0004  
03D8 1404  0000     179   ldl rr4,#(%FFFF + -5)
03DC FFFA  
03DE 1404  0001     180   ldl rr4,#(%FFFF + %7F)
03E2 007E  
03E4 1404  0001     181   ldl rr4,#(%FFFF + %FF)
03E8 00FE  
03EA 1404  0001     182   ldl rr4,#(%FFFF + %7FFF)
03EE 7FFE  
03F0 1404  0001     183   ldl rr4,#(%FFFF + %FFFF)
03F4 FFFE  
03F6 1404  0001     184   ldl rr4,#(%FFFF + %8000)
03FA 7FFF  
03FC 1404  1235     185   ldl rr4,#(%FFFF + %12345678)
0400 5677  
0402 1404  0000     186   ldl rr4,#(%FFFF + %FFFFFFFF)
0406 FFFE  
0408 1404  0001     187   ldl rr4,#(%FFFF + 'A')
040C 0040  
040E 1404  0001     188   ldl rr4,#(%FFFF + 'AB')
0412 4141  
0414 1404  0001     189   ldl rr4,#(%FFFF + K)
0418 0006  
041A 1404  0000     190   ldl rr4,#(%FFFF + KN)
041E FFFC  
0420 1404  0001     191   ldl rr4,#(%FFFF + SIZEOF REC)
0424 0007  
0426 1404  0000     192   ldl rr4,#(%FFFF + back)
042A FFFF' 
042C 1404  0000     193   ldl rr4,#(%FFFF + fwd)
0430 0C65' 
0432 1404  FFFF     194   ldl rr4,#(%FFFF + xdat)
0436 0000  
0438 1404  0000     195   ldl rr4,#(%FFFF + other)
043C FFFF' 
043E 1404  0001     196   ldl rr4,#(%FFFF + 33)
0442 0020  
0444 1404  0001     197   ldl rr4,#(%FFFF + 16)
0448 000F  
044A 1404  0001     198   ldl rr4,#(%FFFF + 32)
044E 001F  
0450 1404  0000     199   ldl rr4,#(%8000 + 0)
0454 8000  
0456 1404  0000     200   ldl rr4,#(%8000 + 1)
045A 8001  
045C 1404  0000     201   ldl rr4,#(%8000 + 5)
0460 8005  
0462 1404  0000     202   ldl rr4,#(%8000 + -5)
0466 7FFB  
0468 1404  0000     203   ldl rr4,#(%8000 + %7F)
046C 807F  
046E 1404  0000     204   ldl rr4,#(%8000 + %FF)
0472 80FF  
0474 1404  0000     205   ldl rr4,#(%8000 + %7FFF)
0478 FFFF  
047A 1404  0001     206   ldl rr4,#(%8000 + %FFFF)
047E 7FFF  
0480 1404  0001     207   ldl rr4,#(%8000 + %8000)
0484 0000  
0486 1404  1234     208   ldl rr4,#(%8000 + %12345678)
048A D678  
048C 1404  0000     209   ldl rr4,#(%8000 + %FFFFFFFF)
0490 7FFF  
0492 1404  0000     210   ldl rr4,#(%8000 + 'A')
0496 8041  
0498 1404  0000     211   ldl rr4,#(%8000 + 'AB')
049C C142  
049E 1404  0000     212   ldl rr4,#(%8000 + K)
04A2 8007  
04A4 1404  0000     213   ldl rr4,#(%8000 + KN)
04A8 7FFD  
04AA 1404  0000     214   ldl rr4,#(%8000 + SIZEOF REC)
04AE 8008  
04B0 1404  0000     215   ldl rr4,#(%8000 + back)
04B4 8000' 
04B6 1404  0000     216   ldl rr4,#(%8000 + fwd)
04BA 8C66' 
04BC 1404  8000     217   ldl rr4,#(%8000 + xdat)
04C0 0000  
04C2 1404  0000     218   ldl rr4,#(%8000 + other)
04C6 8000' 
04C8 1404  0000     219   ldl rr4,#(%8000 + 33)
04CC 8021  
04CE 1404  0000     220   ldl rr4,#(%8000 + 16)
04D2 8010  
04D4 1404  0000     221   ldl rr4,#(%8000 + 32)
04D8 8020  
04DA 1404  1234     222   ldl rr4,#(%12345678 + 0)
04DE 5678  
04E0 1404  1234     223   ldl rr4,#(%12345678 + 1)
04E4 5679  
04E6 1404  1234     224   ldl rr4,#(%12345678 + 5)
04EA 567D  
04EC 1404  1234     225   ldl rr4,#(%12345678 + -5)
04F0 5673  
04F2 1404  1234     226   ldl rr4,#(%12345678 + %7F)
04F6 56F7  
04F8 1404  1234     227   ldl rr4,#(%12345678 + %FF)
04FC 5777  
04FE 1404  1234     228   ldl rr4,#(%12345678 + %7FFF)
0502 D677  
0504 1404  1235     229   ldl rr4,#(%12345678 + %FFFF)
0508 5677  
050A 1404  1234     230   ldl rr4,#(%12345678 + %8000)
050E D678  
0510 1404  2468     231   ldl rr4,#(%12345678 + %12345678)
0514 ACF0  
0516 1404  1234     232   ldl rr4,#(%12345678 + %FFFFFFFF)
051A 5677  
051C 1404  1234     233   ldl rr4,#(%12345678 + 'A')
0520 56B9  
0522 1404  1234     234   ldl rr4,#(%12345678 + 'AB')
0526 97BA  
0528 1404  1234     235   ldl rr4,#(%12345678 + K)
052C 567F  
052E 1404  1234     236   ldl rr4,#(%12345678 + KN)
0532 5675  
0534 1404  1234     237   ldl rr4,#(%12345678 + SIZEOF REC)
0538 5680  
053A 1404  0000     238   ldl rr4,#(%12345678 + back)
053E 5678' 
0540 1404  0000     239   ldl rr4,#(%12345678 + fwd)
0544 62DE' 
0546 1404  5678     240   ldl rr4,#(%12345678 + xdat)
054A 0000  
054C 1404  0000     241   ldl rr4,#(%12345678 + other)
0550 5678' 
0552 1404  1234     242   ldl rr4,#(%12345678 + 33)
0556 5699  
0558 1404  1234     243   ldl rr4,#(%12345678 + 16)
055C 5688  
055E 1404  1234     244   ldl rr4,#(%12345678 + 32)
0562 5698  
0564 1404  FFFF     245   ldl rr4,#(%FFFFFFFF + 0)
0568 FFFF  
056A 1404  0000     246   ldl rr4,#(%FFFFFFFF + 1)
056E 0000  
0570 1404  0000     247   ldl rr4,#(%FFFFFFFF + 5)
0574 0004  
0576 1404  FFFF     248   ldl rr4,#(%FFFFFFFF + -5)
057A FFFA  
057C 1404  0000     249   ldl rr4,#(%FFFFFFFF + %7F)
0580 007E  
0582 1404  0000     250   ldl rr4,#(%FFFFFFFF + %FF)
0586 00FE  
0588 1404  0000     251   ldl rr4,#(%FFFFFFFF + %7FFF)
058C 7FFE  
058E 1404  0000     252   ldl rr4,#(%FFFFFFFF + %FFFF)
0592 FFFE  
0594 1404  0000     253   ldl rr4,#(%FFFFFFFF + %8000)
0598 7FFF  
059A 1404  1234     254   ldl rr4,#(%FFFFFFFF + %12345678)
059E 5677  
05A0 1404  FFFF     255   ldl rr4,#(%FFFFFFFF + %FFFFFFFF)
05A4 FFFE  
05A6 1404  0000     256   ldl rr4,#(%FFFFFFFF + 'A')
05AA 0040  
05AC 1404  0000     257   ldl rr4,#(%FFFFFFFF + 'AB')
05B0 4141  
05B2 1404  0000     258   ldl rr4,#(%FFFFFFFF + K)
05B6 0006  
05B8 1404  FFFF     259   ldl rr4,#(%FFFFFFFF + KN)
05BC FFFC  
05BE 1404  0000     260   ldl rr4,#(%FFFFFFFF + SIZEOF REC)
05C2 0007  
05C4 1404  0000     261   ldl rr4,#(%FFFFFFFF + back)
05C8 FFFF' 
05CA 1404  0000     262   ldl rr4,#(%FFFFFFFF + fwd)
05CE 0C65' 
05D0 1404  FFFF     263   ldl rr4,#(%FFFFFFFF + xdat)
05D4 0000  
05D6 1404  0000     264   ldl rr4,#(%FFFFFFFF + other)
05DA FFFF' 
05DC 1404  0000     265   ldl rr4,#(%FFFFFFFF + 33)
05E0 0020  
05E2 1404  0000     266   ldl rr4,#(%FFFFFFFF + 16)
05E6 000F  
05E8 1404  0000     267   ldl rr4,#(%FFFFFFFF + 32)
05EC 001F  
05EE 1404  0000     268   ldl rr4,#('A' + 0)
05F2 0041  
05F4 1404  0000     269   ldl rr4,#('A' + 1)
05F8 0042  
05FA 1404  0000     270   ldl rr4,#('A' + 5)
05FE 0046  
0600 1404  0000     271   ldl rr4,#('A' + -5)
0604 003C  
0606 1404  0000     272   ldl rr4,#('A' + %7F)
060A 00C0  
060C 1404  0000     273   ldl rr4,#('A' + %FF)
0610 0140  
0612 1404  0000     274   ldl rr4,#('A' + %7FFF)
0616 8040  
0618 1404  0001     275   ldl rr4,#('A' + %FFFF)
061C 0040  
061E 1404  0000     276   ldl rr4,#('A' + %8000)
0622 8041  
0624 1404  1234     277   ldl rr4,#('A' + %12345678)
0628 56B9  
062A 1404  0000     278   ldl rr4,#('A' + %FFFFFFFF)
062E 0040  
0630 1404  0000     279   ldl rr4,#('A' + 'A')
0634 0082  
0636 1404  0000     280   ldl rr4,#('A' + 'AB')
063A 4183  
063C 1404  0000     281   ldl rr4,#('A' + K)
0640 0048  
0642 1404  0000     282   ldl rr4,#('A' + KN)
0646 003E  
0648 1404  0000     283   ldl rr4,#('A' + SIZEOF REC)
064C 0049  
064E 1404  0000     284   ldl rr4,#('A' + back)
0652 0041' 
0654 1404  0000     285   ldl rr4,#('A' + fwd)
0658 0CA7' 
065A 1404  0041     286   ldl rr4,#('A' + xdat)
065E 0000  
0660 1404  0000     287   ldl rr4,#('A' + other)
0664 0041' 
0666 1404  0000     288   ldl rr4,#('A' + 33)
066A 0062  
066C 1404  0000     289   ldl rr4,#('A' + 16)
0670 0051  
0672 1404  0000     290   ldl rr4,#('A' + 32)
0676 0061  
0678 1404  0000     291   ldl rr4,#('AB' + 0)
067C 4142  
067E 1404  0000     292   ldl rr4,#('AB' + 1)
0682 4143  
0684 1404  0000     293   ldl rr4,#('AB' + 5)
0688 4147  
068A 1404  0000     294   ldl rr4,#('AB' + -5)
068E 413D  
0690 1404  0000     295   ldl rr4,#('AB' + %7F)
0694 41C1  
0696 1404  0000     296   ldl rr4,#('AB' + %FF)
069A 4241  
069C 1404  0000     297   ldl rr4,#('AB' + %7FFF)
06A0 C141  
06A2 1404  0001     298   ldl rr4,#('AB' + %FFFF)
06A6 4141  
06A8 1404  0000     299   ldl rr4,#('AB' + %8000)
06AC C142  
06AE 1404  1234     300   ldl rr4,#('AB' + %12345678)
06B2 97BA  
06B4 1404  0000     301   ldl rr4,#('AB' + %FFFFFFFF)
06B8 4141  
06BA 1404  0000     302   ldl rr4,#('AB' + 'A')
06BE 4183  
06C0 1404  0000     303   ldl rr4,#('AB' + 'AB')
06C4 8284  
06C6 1404  0000     304   ldl rr4,#('AB' + K)
06CA 4149  
06CC 1404  0000     305   ldl rr4,#('AB' + KN)
06D0 413F  
06D2 1404  0000     306   ldl rr4,#('AB' + SIZEOF REC)
06D6 414A  
06D8 1404  0000     307   ldl rr4,#('AB' + back)
06DC 4142' 
06DE 1404  0000     308   ldl rr4,#('AB' + fwd)
06E2 4DA8' 
06E4 1404  4142     309   ldl rr4,#('AB' + xdat)
06E8 0000  
06EA 1404  0000     310   ldl rr4,#('AB' + other)
06EE 4142' 
06F0 1404  0000     311   ldl rr4,#('AB' + 33)
06F4 4163  
06F6 1404  0000     312   ldl rr4,#('AB' + 16)
06FA 4152  
06FC 1404  0000     313   ldl rr4,#('AB' + 32)
0700 4162  
0702 1404  0000     314   ldl rr4,#(K + 0)
0706 0007  
0708 1404  0000     315   ldl rr4,#(K + 1)
070C 0008  
070E 1404  0000     316   ldl rr4,#(K + 5)
0712 000C  
0714 1404  0000     317   ldl rr4,#(K + -5)
0718 0002  
071A 1404  0000     318   ldl rr4,#(K + %7F)
071E 0086  
0720 1404  0000     319   ldl rr4,#(K + %FF)
0724 0106  
0726 1404  0000     320   ldl rr4,#(K + %7FFF)
072A 8006  
072C 1404  0001     321   ldl rr4,#(K + %FFFF)
0730 0006  
0732 1404  0000     322   ldl rr4,#(K + %8000)
0736 8007  
0738 1404  1234     323   ldl rr4,#(K + %12345678)
073C 567F  
073E 1404  0000     324   ldl rr4,#(K + %FFFFFFFF)
0742 0006  
0744 1404  0000     325   ldl rr4,#(K + 'A')
0748 0048  
074A 1404  0000     326   ldl rr4,#(K + 'AB')
074E 4149  
0750 1404  0000     327   ldl rr4,#(K + K)
0754 000E  
0756 1404  0000     328   ldl rr4,#(K + KN)
075A 0004  
075C 1404  0000     329   ldl rr4,#(K + SIZEOF REC)
0760 000F  
0762 1404  0000     330   ldl rr4,#(K + back)
0766 0007' 
0768 1404  0000     331   ldl rr4,#(K + fwd)
076C 0C6D' 
076E 1404  0007     332   ldl rr4,#(K + xdat)
0772 0000  
0774 1404  0000     333   ldl rr4,#(K + other)
0778 0007' 
077A 1404  0000     334   ldl rr4,#(K + 33)
077E 0028  
0780 1404  0000     335   ldl rr4,#(K + 16)
0784 0017  
0786 1404  0000     336   ldl rr4,#(K + 32)
078A 0027  
078C 1404  FFFF     337   ldl rr4,#(KN + 0)
0790 FFFD  
0792 1404  FFFF     338   ldl rr4,#(KN + 1)
0796 FFFE  
0798 1404  0000     339   ldl rr4,#(KN + 5)
079C 0002  
079E 1404  FFFF     340   ldl rr4,#(KN + -5)
07A2 FFF8  
07A4 1404  0000     341   ldl rr4,#(KN + %7F)
07A8 007C  
07AA 1404  0000     342   ldl rr4,#(KN + %FF)
07AE 00FC  
07B0 1404  0000     343   ldl rr4,#(KN + %7FFF)
07B4 7FFC  
07B6 1404  0000     344   ldl rr4,#(KN + %FFFF)
07BA FFFC  
07BC 1404  0000     345   ldl rr4,#(KN + %8000)
07C0 7FFD  
07C2 1404  1234     346   ldl rr4,#(KN + %12345678)
07C6 5675  
07C8 1404  FFFF     347   ldl rr4,#(KN + %FFFFFFFF)
07CC FFFC  
07CE 1404  0000     348   ldl rr4,#(KN + 'A')
07D2 003E  
07D4 1404  0000     349   ldl rr4,#(KN + 'AB')
07D8 413F  
07DA 1404  0000     350   ldl rr4,#(KN + K)
07DE 0004  
07E0 1404  FFFF     351   ldl rr4,#(KN + KN)
07E4 FFFA  
07E6 1404  0000     352   ldl rr4,#(KN + SIZEOF REC)
07EA 0005  
07EC 1404  0000     353   ldl rr4,#(KN + back)
07F0 FFFD' 
07F2 1404  0000     354   ldl rr4,#(KN + fwd)
07F6 0C63' 
07F8 1404  FFFD     355   ldl rr4,#(KN + xdat)
07FC 0000  
07FE 1404  0000     356   ldl rr4,#(KN + other)
0802 FFFD' 
0804 1404  0000     357   ldl rr4,#(KN + 33)
0808 001E  
080A 1404  0000     358   ldl rr4,#(KN + 16)
080E 000D  
0810 1404  0000     359   ldl rr4,#(KN + 32)
0814 001D  
0816 1404  0000     360   ldl rr4,#(SIZEOF REC + 0)
081A 0008  
081C 1404  0000     361   ldl rr4,#(SIZEOF REC + 1)
0820 0009  
0822 1404  0000     362   ldl rr4,#(SIZEOF REC + 5)
0826 000D  
0828 1404  0000     363   ldl rr4,#(SIZEOF REC + -5)
082C 0003  
082E 1404  0000     364   ldl rr4,#(SIZEOF REC + %7F)
0832 0087  
0834 1404  0000     365   ldl rr4,#(SIZEOF REC + %FF)
0838 0107  
083A 1404  0000     366   ldl rr4,#(SIZEOF REC + %7FFF)
083E 8007  
0840 1404  0001     367   ldl rr4,#(SIZEOF REC + %FFFF)
0844 0007  
0846 1404  0000     368   ldl rr4,#(SIZEOF REC + %8000)
084A 8008  
084C 1404  1234     369   ldl rr4,#(SIZEOF REC + %12345678)
0850 5680  
0852 1404  0000     370   ldl rr4,#(SIZEOF REC + %FFFFFFFF)
0856 0007  
0858 1404  0000     371   ldl rr4,#(SIZEOF REC + 'A')
085C 0049  
085E 1404  0000     372   ldl rr4,#(SIZEOF REC + 'AB')
0862 414A  
0864 1404  0000     373   ldl rr4,#(SIZEOF REC + K)
0868 000F  
086A 1404  0000     374   ldl rr4,#(SIZEOF REC + KN)
086E 0005  
0870 1404  0000     375   ldl rr4,#(SIZEOF REC + SIZEOF REC)
0874 0010  
0876 1404  0000     376   ldl rr4,#(SIZEOF REC + back)
087A 0008' 
087C 1404  0000     377   ldl rr4,#(SIZEOF REC + fwd)
0880 0C6E' 
0882 1404  0008     378   ldl rr4,#(SIZEOF REC + xdat)
0886 0000  
0888 1404  0000     379   ldl rr4,#(SIZEOF REC + other)
088C 0008' 
088E 1404  0000     380   ldl rr4,#(SIZEOF REC + 33)
0892 0029  
0894 1404  0000     381   ldl rr4,#(SIZEOF REC + 16)
0898 0018  
089A 1404  0000     382   ldl rr4,#(SIZEOF REC + 32)
089E 0028  
08A0 1404  0000     383   ldl rr4,#(back + 0)
08A4 0000' 
08A6 1404  0000     384   ldl rr4,#(back + 1)
08AA 0001' 
08AC 1404  0000     385   ldl rr4,#(back + 5)
08B0 0005' 
08B2 1404  0000     386   ldl rr4,#(back + -5)
08B6 FFFB' 
08B8 1404  0000     387   ldl rr4,#(back + %7F)
08BC 007F' 
08BE 1404  0000     388   ldl rr4,#(back + %FF)
08C2 00FF' 
08C4 1404  0000     389   ldl rr4,#(back + %7FFF)
08C8 7FFF' 
08CA 1404  0000     390   ldl rr4,#(back + %FFFF)
08CE FFFF' 
08D0 1404  0000     391   ldl rr4,#(back + %8000)
08D4 8000' 
08D6 1404  0000     392   ldl rr4,#(back + %12345678)
08DA 5678' 
08DC 1404  0000     393   ldl rr4,#(back + %FFFFFFFF)
08E0 FFFF' 
08E2 1404  0000     394   ldl rr4,#(back + 'A')
08E6 0041' 
08E8 1404  0000     395   ldl rr4,#(back + 'AB')
08EC 4142' 
08EE 1404  0000     396   ldl rr4,#(back + K)
08F2 0007' 
08F4 1404  0000     397   ldl rr4,#(back + KN)
08F8 FFFD' 
08FA 1404  0000     398   ldl rr4,#(back + SIZEOF REC)
08FE 0008' 
0900 1404  0000     399   ldl rr4,#(back + back)
             **** ERROR  110
0904 0000  FFFF  
0908 FFFF  
090A 1404  0000     400   ldl rr4,#(back + fwd)
             **** ERROR  110
090E 0000  FFFF  
0912 FFFF  
0914 1404  0000     401   ldl rr4,#(back + xdat)
             **** ERROR  110
0918 0000  FFFF  
091C FFFF  
091E 1404  0000     402   ldl rr4,#(back + other)
             **** ERROR  110
0922 0000  FFFF  
0926 FFFF  
0928 1404  0000     403   ldl rr4,#(back + 33)
092C 0021' 
092E 1404  0000     404   ldl rr4,#(back + 16)
0932 0010' 
0934 1404  0000     405   ldl rr4,#(back + 32)
0938 0020' 
093A 1404  0000     406   ldl rr4,#(fwd + 0)
093E 0C66' 
0940 1404  0000     407   ldl rr4,#(fwd + 1)
0944 0C67' 
0946 1404  0000     408   ldl rr4,#(fwd + 5)
094A 0C6B' 
094C 1404  0000     409   ldl rr4,#(fwd + -5)
0950 0C61' 
0952 1404  0000     410   ldl rr4,#(fwd + %7F)
0956 0CE5' 
0958 1404  0000     411   ldl rr4,#(fwd + %FF)
095C 0D65' 
095E 1404  0000     412   ldl rr4,#(fwd + %7FFF)
0962 8C65' 
0964 1404  0000     413   ldl rr4,#(fwd + %FFFF)
0968 0C65' 
096A 1404  0000     414   ldl rr4,#(fwd + %8000)
096E 8C66' 
0970 1404  0000     415   ldl rr4,#(fwd + %12345678)
0974 62DE' 
0976 1404  0000     416   ldl rr4,#(fwd + %FFFFFFFF)
097A 0C65' 
097C 1404  0000     417   ldl rr4,#(fwd + 'A')
0980 0CA7' 
0982 1404  0000     418   ldl rr4,#(fwd + 'AB')
0986 4DA8' 
0988 1404  0000     419   ldl rr4,#(fwd + K)
098C 0C6D' 
098E 1404  0000     420   ldl rr4,#(fwd + KN)
0992 0C63' 
0994 1404  0000     421   ldl rr4,#(fwd + SIZEOF REC)
0998 0C6E' 
099A 1404  0000     422   ldl rr4,#(fwd + back)
             **** ERROR  110
099E 0000  FFFF  
09A2 FFFF  
09A4 1404  0000     423   ldl rr4,#(fwd + fwd)
             **** ERROR  110
09A8 0000  FFFF  
09AC FFFF  
09AE 1404  0000     424   ldl rr4,#(fwd + xdat)
             **** ERROR  110
09B2 0000  FFFF  
09B6 FFFF  
09B8 1404  0000     425   ldl rr4,#(fwd + other)
             **** ERROR  110
09BC 0000  FFFF  
09C0 FFFF  
09C2 1404  0000     426   ldl rr4,#(fwd + 33)
09C6 0C87' 
09C8 1404  0000     427   ldl rr4,#(fwd + 16)
09CC 0C76' 
09CE 1404  0000     428   ldl rr4,#(fwd + 32)
09D2 0C86' 
09D4 1404  0000     429   ldl rr4,#(xdat + 0)
09D8 0000  
09DA 1404  0001     430   ldl rr4,#(xdat + 1)
09DE 0000  
09E0 1404  0005     431   ldl rr4,#(xdat + 5)
09E4 0000  
09E6 1404  FFFB     432   ldl rr4,#(xdat + -5)
09EA 0000  
09EC 1404  007F     433   ldl rr4,#(xdat + %7F)
09F0 0000  
09F2 1404  00FF     434   ldl rr4,#(xdat + %FF)
09F6 0000  
09F8 1404  7FFF     435   ldl rr4,#(xdat + %7FFF)
09FC 0000  
09FE 1404  FFFF     436   ldl rr4,#(xdat + %FFFF)
0A02 0000  
0A04 1404  8000     437   ldl rr4,#(xdat + %8000)
0A08 0000  
0A0A 1404  5678     438   ldl rr4,#(xdat + %12345678)
0A0E 0000  
0A10 1404  FFFF     439   ldl rr4,#(xdat + %FFFFFFFF)
0A14 0000  
0A16 1404  0041     440   ldl rr4,#(xdat + 'A')
0A1A 0000  
0A1C 1404  4142     441   ldl rr4,#(xdat + 'AB')
0A20 0000  
0A22 1404  0007     442   ldl rr4,#(xdat + K)
0A26 0000  
0A28 1404  FFFD     443   ldl rr4,#(xdat + KN)
0A2C 0000  
0A2E 1404  0008     444   ldl rr4,#(xdat + SIZEOF REC)
0A32 0000  
0A34 1404  0000     445   ldl rr4,#(xdat + back)
             **** ERROR  110
0A38 0000  FFFF  
0A3C FFFF  
0A3E 1404  0000     446   ldl rr4,#(xdat + fwd)
             **** ERROR  110
0A42 0000  FFFF  
0A46 FFFF  
0A48 1404  0000     447   ldl rr4,#(xdat + xdat)
             **** ERROR  110
0A4C 0000  FFFF  
0A50 FFFF  
0A52 1404  0000     448   ldl rr4,#(xdat + other)
             **** ERROR  110
0A56 0000  FFFF  
0A5A FFFF  
0A5C 1404  0021     449   ldl rr4,#(xdat + 33)
0A60 0000  
0A62 1404  0010     450   ldl rr4,#(xdat + 16)
0A66 0000  
0A68 1404  0020     451   ldl rr4,#(xdat + 32)
0A6C 0000  
0A6E 1404  0000     452   ldl rr4,#(other + 0)
0A72 0000' 
0A74 1404  0000     453   ldl rr4,#(other + 1)
0A78 0001' 
0A7A 1404  0000     454   ldl rr4,#(other + 5)
0A7E 0005' 
0A80 1404  0000     455   ldl rr4,#(other + -5)
0A84 FFFB' 
0A86 1404  0000     456   ldl rr4,#(other + %7F)
0A8A 007F' 
0A8C 1404  0000     457   ldl rr4,#(other + %FF)
0A90 00FF' 
0A92 1404  0000     458   ldl rr4,#(other + %7FFF)
0A96 7FFF' 
0A98 1404  0000     459   ldl rr4,#(other + %FFFF)
0A9C FFFF' 
0A9E 1404  0000     460   ldl rr4,#(other + %8000)
0AA2 8000' 
0AA4 1404  0000     461   ldl rr4,#(other + %12345678)
0AA8 5678' 
0AAA 1404  0000     462   ldl rr4,#(other + %FFFFFFFF)
0AAE FFFF' 
0AB0 1404  0000     463   ldl rr4,#(other + 'A')
0AB4 0041' 
0AB6 1404  0000     464   ldl rr4,#(other + 'AB')
0ABA 4142' 
0ABC 1404  0000     465   ldl rr4,#(other + K)
0AC0 0007' 
0AC2 1404  0000     466   ldl rr4,#(other + KN)
0AC6 FFFD' 
0AC8 1404  0000     467   ldl rr4,#(other + SIZEOF REC)
0ACC 0008' 
0ACE 1404  0000     468   ldl rr4,#(other + back)
             **** ERROR  110
0AD2 0000  FFFF  
0AD6 FFFF  
0AD8 1404  0000     469   ldl rr4,#(other + fwd)
             **** ERROR  110
0ADC 0000  FFFF  
0AE0 FFFF  
0AE2 1404  0000     470   ldl rr4,#(other + xdat)
             **** ERROR  110
0AE6 0000  FFFF  
0AEA FFFF  
0AEC 1404  0000     471   ldl rr4,#(other + other)
             **** ERROR  110
0AF0 0000  FFFF  
0AF4 FFFF  
0AF6 1404  0000     472   ldl rr4,#(other + 33)
0AFA 0021' 
0AFC 1404  0000     473   ldl rr4,#(other + 16)
0B00 0010' 
0B02 1404  0000     474   ldl rr4,#(other + 32)
0B06 0020' 
0B08 1404  0000     475   ldl rr4,#(33 + 0)
0B0C 0021  
0B0E 1404  0000     476   ldl rr4,#(33 + 1)
0B12 0022  
0B14 1404  0000     477   ldl rr4,#(33 + 5)
0B18 0026  
0B1A 1404  0000     478   ldl rr4,#(33 + -5)
0B1E 001C  
0B20 1404  0000     479   ldl rr4,#(33 + %7F)
0B24 00A0  
0B26 1404  0000     480   ldl rr4,#(33 + %FF)
0B2A 0120  
0B2C 1404  0000     481   ldl rr4,#(33 + %7FFF)
0B30 8020  
0B32 1404  0001     482   ldl rr4,#(33 + %FFFF)
0B36 0020  
0B38 1404  0000     483   ldl rr4,#(33 + %8000)
0B3C 8021  
0B3E 1404  1234     484   ldl rr4,#(33 + %12345678)
0B42 5699  
0B44 1404  0000     485   ldl rr4,#(33 + %FFFFFFFF)
0B48 0020  
0B4A 1404  0000     486   ldl rr4,#(33 + 'A')
0B4E 0062  
0B50 1404  0000     487   ldl rr4,#(33 + 'AB')
0B54 4163  
0B56 1404  0000     488   ldl rr4,#(33 + K)
0B5A 0028  
0B5C 1404  0000     489   ldl rr4,#(33 + KN)
0B60 001E  
0B62 1404  0000     490   ldl rr4,#(33 + SIZEOF REC)
0B66 0029  
0B68 1404  0000     491   ldl rr4,#(33 + back)
0B6C 0021' 
0B6E 1404  0000     492   ldl rr4,#(33 + fwd)
0B72 0C87' 
0B74 1404  0021     493   ldl rr4,#(33 + xdat)
0B78 0000  
0B7A 1404  0000     494   ldl rr4,#(33 + other)
0B7E 0021' 
0B80 1404  0000     495   ldl rr4,#(33 + 33)
0B84 0042  
0B86 1404  0000     496   ldl rr4,#(33 + 16)
0B8A 0031  
0B8C 1404  0000     497   ldl rr4,#(33 + 32)
0B90 0041  
0B92 1404  0000     498   ldl rr4,#(16 + 0)
0B96 0010  
0B98 1404  0000     499   ldl rr4,#(16 + 1)
0B9C 0011  
0B9E 1404  0000     500   ldl rr4,#(16 + 5)
0BA2 0015  
0BA4 1404  0000     501   ldl rr4,#(16 + -5)
0BA8 000B  
0BAA 1404  0000     502   ldl rr4,#(16 + %7F)
0BAE 008F  
0BB0 1404  0000     503   ldl rr4,#(16 + %FF)
0BB4 010F  
0BB6 1404  0000     504   ldl rr4,#(16 + %7FFF)
0BBA 800F  
0BBC 1404  0001     505   ldl rr4,#(16 + %FFFF)
0BC0 000F  
0BC2 1404  0000     506   ldl rr4,#(16 + %8000)
0BC6 8010  
0BC8 1404  1234     507   ldl rr4,#(16 + %12345678)
0BCC 5688  
0BCE 1404  0000     508   ldl rr4,#(16 + %FFFFFFFF)
0BD2 000F  
0BD4 1404  0000     509   ldl rr4,#(16 + 'A')
0BD8 0051  
0BDA 1404  0000     510   ldl rr4,#(16 + 'AB')
0BDE 4152  
0BE0 1404  0000     511   ldl rr4,#(16 + K)
0BE4 0017  
0BE6 1404  0000     512   ldl rr4,#(16 + KN)
0BEA 000D  
0BEC 1404  0000     513   ldl rr4,#(16 + SIZEOF REC)
0BF0 0018  
0BF2 1404  0000     514   ldl rr4,#(16 + back)
0BF6 0010' 
0BF8 1404  0000     515   ldl rr4,#(16 + fwd)
0BFC 0C76' 
0BFE 1404  0010     516   ldl rr4,#(16 + xdat)
0C02 0000  
0C04 1404  0000     517   ldl rr4,#(16 + other)
0C08 0010' 
0C0A 1404  0000     518   ldl rr4,#(16 + 33)
0C0E 0031  
0C10 1404  0000     519   ldl rr4,#(16 + 16)
0C14 0020  
0C16 1404  0000     520   ldl rr4,#(16 + 32)
0C1A 0030  
0C1C 1404  0000     521   ldl rr4,#(32 + 0)
0C20 0020  
0C22 1404  0000     522   ldl rr4,#(32 + 1)
0C26 0021  
0C28 1404  0000     523   ldl rr4,#(32 + 5)
0C2C 0025  
0C2E 1404  0000     524   ldl rr4,#(32 + -5)
0C32 001B  
0C34 1404  0000     525   ldl rr4,#(32 + %7F)
0C38 009F  
0C3A 1404  0000     526   ldl rr4,#(32 + %FF)
0C3E 011F  
0C40 1404  0000     527   ldl rr4,#(32 + %7FFF)
0C44 801F  
0C46 1404  0001     528   ldl rr4,#(32 + %FFFF)
0C4A 001F  
0C4C 1404  0000     529   ldl rr4,#(32 + %8000)
0C50 8020  
0C52 1404  1234     530   ldl rr4,#(32 + %12345678)
0C56 5698  
0C58 1404  0000     531   ldl rr4,#(32 + %FFFFFFFF)
0C5C 001F  
0C5E 1404  0000     532   ldl rr4,#(32 + 'A')
0C62 0061  
0C64 1404  0000     533   ldl rr4,#(32 + 'AB')
0C68 4162  
0C6A 1404  0000     534   ldl rr4,#(32 + K)
0C6E 0027  
0C70 1404  0000     535   ldl rr4,#(32 + KN)
0C74 001D  
0C76 1404  0000     536   ldl rr4,#(32 + SIZEOF REC)
0C7A 0028  
0C7C 1404  0000     537   ldl rr4,#(32 + back)
0C80 0020' 
0C82 1404  0000     538   ldl rr4,#(32 + fwd)
0C86 0C86' 
0C88 1404  0020     539   ldl rr4,#(32 + xdat)
0C8C 0000  
0C8E 1404  0000     540   ldl rr4,#(32 + other)
0C92 0020' 
0C94 1404  0000     541   ldl rr4,#(32 + 33)
0C98 0041  
0C9A 1404  0000     542   ldl rr4,#(32 + 16)
0C9E 0030  
0CA0 1404  0000     543   ldl rr4,#(32 + 32)
0CA4 0040  
                    544 fwd:
0CA6 9E08           545   ret
0C68                546 END tproc
                    547 END t

  16 errors
Assembly complete
