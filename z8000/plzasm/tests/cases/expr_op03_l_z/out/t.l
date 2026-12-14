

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
0000 1404  0000      15   ldl rr4,#(0 / 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 / 1)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 / 5)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 / %7F)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 / %FF)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 / %7FFF)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 / %FFFF)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 / %8000)
002E 0000  
0030 1404  0000      23   ldl rr4,#(0 / %12345678)
0034 0000  
0036 1404  0000      24   ldl rr4,#(0 / 'A')
003A 0000  
003C 1404  0000      25   ldl rr4,#(0 / 'AB')
0040 0000  
0042 1404  0000      26   ldl rr4,#(0 / K)
0046 0000  
0048 1404  0000      27   ldl rr4,#(0 / SIZEOF REC)
004C 0000  
004E 1404  0000      28   ldl rr4,#(0 / back)
             **** ERROR  110
0052 0000  FFFF  
0056 FFFF  
0058 1404  0000      29   ldl rr4,#(0 / fwd)
             **** ERROR  110
005C 0000  FFFF  
0060 FFFF  
0062 1404  0000      30   ldl rr4,#(0 / xdat)
             **** ERROR  110
0066 0000  FFFF  
006A FFFF  
006C 1404  0000      31   ldl rr4,#(0 / other)
             **** ERROR  110
0070 0000  FFFF  
0074 FFFF  
0076 1404  0000      32   ldl rr4,#(0 / 33)
007A 0000  
007C 1404  0000      33   ldl rr4,#(0 / 16)
0080 0000  
0082 1404  0000      34   ldl rr4,#(0 / 32)
0086 0000  
0088 1404  0000      35   ldl rr4,#(1 / 0)
008C 0001  
008E 1404  0000      36   ldl rr4,#(1 / 1)
0092 0001  
0094 1404  0000      37   ldl rr4,#(1 / 5)
0098 0000  
009A 1404  0000      38   ldl rr4,#(1 / %7F)
009E 0000  
00A0 1404  0000      39   ldl rr4,#(1 / %FF)
00A4 0000  
00A6 1404  0000      40   ldl rr4,#(1 / %7FFF)
00AA 0000  
00AC 1404  0000      41   ldl rr4,#(1 / %FFFF)
00B0 0000  
00B2 1404  0000      42   ldl rr4,#(1 / %8000)
00B6 0000  
00B8 1404  0000      43   ldl rr4,#(1 / %12345678)
00BC 0000  
00BE 1404  0000      44   ldl rr4,#(1 / 'A')
00C2 0000  
00C4 1404  0000      45   ldl rr4,#(1 / 'AB')
00C8 0000  
00CA 1404  0000      46   ldl rr4,#(1 / K)
00CE 0000  
00D0 1404  0000      47   ldl rr4,#(1 / SIZEOF REC)
00D4 0000  
00D6 1404  0000      48   ldl rr4,#(1 / back)
             **** ERROR  110
00DA 0000  FFFF  
00DE FFFF  
00E0 1404  0000      49   ldl rr4,#(1 / fwd)
             **** ERROR  110
00E4 0000  FFFF  
00E8 FFFF  
00EA 1404  0000      50   ldl rr4,#(1 / xdat)
             **** ERROR  110
00EE 0000  FFFF  
00F2 FFFF  
00F4 1404  0000      51   ldl rr4,#(1 / other)
             **** ERROR  110
00F8 0000  FFFF  
00FC FFFF  
00FE 1404  0000      52   ldl rr4,#(1 / 33)
0102 0000  
0104 1404  0000      53   ldl rr4,#(1 / 16)
0108 0000  
010A 1404  0000      54   ldl rr4,#(1 / 32)
010E 0000  
0110 1404  0000      55   ldl rr4,#(5 / 0)
0114 0005  
0116 1404  0000      56   ldl rr4,#(5 / 1)
011A 0005  
011C 1404  0000      57   ldl rr4,#(5 / 5)
0120 0001  
0122 1404  0000      58   ldl rr4,#(5 / %7F)
0126 0000  
0128 1404  0000      59   ldl rr4,#(5 / %FF)
012C 0000  
012E 1404  0000      60   ldl rr4,#(5 / %7FFF)
0132 0000  
0134 1404  0000      61   ldl rr4,#(5 / %FFFF)
0138 0000  
013A 1404  0000      62   ldl rr4,#(5 / %8000)
013E 0000  
0140 1404  0000      63   ldl rr4,#(5 / %12345678)
0144 0000  
0146 1404  0000      64   ldl rr4,#(5 / 'A')
014A 0000  
014C 1404  0000      65   ldl rr4,#(5 / 'AB')
0150 0000  
0152 1404  0000      66   ldl rr4,#(5 / K)
0156 0000  
0158 1404  0000      67   ldl rr4,#(5 / SIZEOF REC)
015C 0000  
015E 1404  0000      68   ldl rr4,#(5 / back)
             **** ERROR  110
0162 0000  FFFF  
0166 FFFF  
0168 1404  0000      69   ldl rr4,#(5 / fwd)
             **** ERROR  110
016C 0000  FFFF  
0170 FFFF  
0172 1404  0000      70   ldl rr4,#(5 / xdat)
             **** ERROR  110
0176 0000  FFFF  
017A FFFF  
017C 1404  0000      71   ldl rr4,#(5 / other)
             **** ERROR  110
0180 0000  FFFF  
0184 FFFF  
0186 1404  0000      72   ldl rr4,#(5 / 33)
018A 0000  
018C 1404  0000      73   ldl rr4,#(5 / 16)
0190 0000  
0192 1404  0000      74   ldl rr4,#(5 / 32)
0196 0000  
0198 1404  FFFF      75   ldl rr4,#(-5 / 0)
019C FFFB  
019E 1404  FFFF      76   ldl rr4,#(-5 / 1)
01A2 FFFB  
01A4 1404  3333      77   ldl rr4,#(-5 / 5)
01A8 3332  
01AA 1404  0204      78   ldl rr4,#(-5 / %7F)
01AE 0810  
01B0 1404  0101      79   ldl rr4,#(-5 / %FF)
01B4 0100  
01B6 1404  0002      80   ldl rr4,#(-5 / %7FFF)
01BA 0003  
01BC 1404  0001      81   ldl rr4,#(-5 / %FFFF)
01C0 0000  
01C2 1404  0001      82   ldl rr4,#(-5 / %8000)
01C6 FFFF  
01C8 1404  0000      83   ldl rr4,#(-5 / %12345678)
01CC 000E  
01CE 1404  03F0      84   ldl rr4,#(-5 / 'A')
01D2 3F03  
01D4 1404  0003      85   ldl rr4,#(-5 / 'AB')
01D8 EC43  
01DA 1404  2492      86   ldl rr4,#(-5 / K)
01DE 4923  
01E0 1404  1FFF      87   ldl rr4,#(-5 / SIZEOF REC)
01E4 FFFF  
01E6 1404  0000      88   ldl rr4,#(-5 / back)
             **** ERROR  110
01EA 0000  FFFF  
01EE FFFF  
01F0 1404  0000      89   ldl rr4,#(-5 / fwd)
             **** ERROR  110
01F4 0000  FFFF  
01F8 FFFF  
01FA 1404  0000      90   ldl rr4,#(-5 / xdat)
             **** ERROR  110
01FE 0000  FFFF  
0202 FFFF  
0204 1404  0000      91   ldl rr4,#(-5 / other)
             **** ERROR  110
0208 0000  FFFF  
020C FFFF  
020E 1404  07C1      92   ldl rr4,#(-5 / 33)
0212 F07B  
0214 1404  0FFF      93   ldl rr4,#(-5 / 16)
0218 FFFF  
021A 1404  07FF      94   ldl rr4,#(-5 / 32)
021E FFFF  
0220 1404  0000      95   ldl rr4,#(%7F / 0)
0224 007F  
0226 1404  0000      96   ldl rr4,#(%7F / 1)
022A 007F  
022C 1404  0000      97   ldl rr4,#(%7F / 5)
0230 0019  
0232 1404  0000      98   ldl rr4,#(%7F / %7F)
0236 0001  
0238 1404  0000      99   ldl rr4,#(%7F / %FF)
023C 0000  
023E 1404  0000     100   ldl rr4,#(%7F / %7FFF)
0242 0000  
0244 1404  0000     101   ldl rr4,#(%7F / %FFFF)
0248 0000  
024A 1404  0000     102   ldl rr4,#(%7F / %8000)
024E 0000  
0250 1404  0000     103   ldl rr4,#(%7F / %12345678)
0254 0000  
0256 1404  0000     104   ldl rr4,#(%7F / 'A')
025A 0001  
025C 1404  0000     105   ldl rr4,#(%7F / 'AB')
0260 0000  
0262 1404  0000     106   ldl rr4,#(%7F / K)
0266 0012  
0268 1404  0000     107   ldl rr4,#(%7F / SIZEOF REC)
026C 000F  
026E 1404  0000     108   ldl rr4,#(%7F / back)
             **** ERROR  110
0272 0000  FFFF  
0276 FFFF  
0278 1404  0000     109   ldl rr4,#(%7F / fwd)
             **** ERROR  110
027C 0000  FFFF  
0280 FFFF  
0282 1404  0000     110   ldl rr4,#(%7F / xdat)
             **** ERROR  110
0286 0000  FFFF  
028A FFFF  
028C 1404  0000     111   ldl rr4,#(%7F / other)
             **** ERROR  110
0290 0000  FFFF  
0294 FFFF  
0296 1404  0000     112   ldl rr4,#(%7F / 33)
029A 0003  
029C 1404  0000     113   ldl rr4,#(%7F / 16)
02A0 0007  
02A2 1404  0000     114   ldl rr4,#(%7F / 32)
02A6 0003  
02A8 1404  0000     115   ldl rr4,#(%FF / 0)
02AC 00FF  
02AE 1404  0000     116   ldl rr4,#(%FF / 1)
02B2 00FF  
02B4 1404  0000     117   ldl rr4,#(%FF / 5)
02B8 0033  
02BA 1404  0000     118   ldl rr4,#(%FF / %7F)
02BE 0002  
02C0 1404  0000     119   ldl rr4,#(%FF / %FF)
02C4 0001  
02C6 1404  0000     120   ldl rr4,#(%FF / %7FFF)
02CA 0000  
02CC 1404  0000     121   ldl rr4,#(%FF / %FFFF)
02D0 0000  
02D2 1404  0000     122   ldl rr4,#(%FF / %8000)
02D6 0000  
02D8 1404  0000     123   ldl rr4,#(%FF / %12345678)
02DC 0000  
02DE 1404  0000     124   ldl rr4,#(%FF / 'A')
02E2 0003  
02E4 1404  0000     125   ldl rr4,#(%FF / 'AB')
02E8 0000  
02EA 1404  0000     126   ldl rr4,#(%FF / K)
02EE 0024  
02F0 1404  0000     127   ldl rr4,#(%FF / SIZEOF REC)
02F4 001F  
02F6 1404  0000     128   ldl rr4,#(%FF / back)
             **** ERROR  110
02FA 0000  FFFF  
02FE FFFF  
0300 1404  0000     129   ldl rr4,#(%FF / fwd)
             **** ERROR  110
0304 0000  FFFF  
0308 FFFF  
030A 1404  0000     130   ldl rr4,#(%FF / xdat)
             **** ERROR  110
030E 0000  FFFF  
0312 FFFF  
0314 1404  0000     131   ldl rr4,#(%FF / other)
             **** ERROR  110
0318 0000  FFFF  
031C FFFF  
031E 1404  0000     132   ldl rr4,#(%FF / 33)
0322 0007  
0324 1404  0000     133   ldl rr4,#(%FF / 16)
0328 000F  
032A 1404  0000     134   ldl rr4,#(%FF / 32)
032E 0007  
0330 1404  0000     135   ldl rr4,#(%7FFF / 0)
0334 7FFF  
0336 1404  0000     136   ldl rr4,#(%7FFF / 1)
033A 7FFF  
033C 1404  0000     137   ldl rr4,#(%7FFF / 5)
0340 1999  
0342 1404  0000     138   ldl rr4,#(%7FFF / %7F)
0346 0102  
0348 1404  0000     139   ldl rr4,#(%7FFF / %FF)
034C 0080  
034E 1404  0000     140   ldl rr4,#(%7FFF / %7FFF)
0352 0001  
0354 1404  0000     141   ldl rr4,#(%7FFF / %FFFF)
0358 0000  
035A 1404  0000     142   ldl rr4,#(%7FFF / %8000)
035E 0000  
0360 1404  0000     143   ldl rr4,#(%7FFF / %12345678)
0364 0000  
0366 1404  0000     144   ldl rr4,#(%7FFF / 'A')
036A 01F8  
036C 1404  0000     145   ldl rr4,#(%7FFF / 'AB')
0370 0001  
0372 1404  0000     146   ldl rr4,#(%7FFF / K)
0376 1249  
0378 1404  0000     147   ldl rr4,#(%7FFF / SIZEOF REC)
037C 0FFF  
037E 1404  0000     148   ldl rr4,#(%7FFF / back)
             **** ERROR  110
0382 0000  FFFF  
0386 FFFF  
0388 1404  0000     149   ldl rr4,#(%7FFF / fwd)
             **** ERROR  110
038C 0000  FFFF  
0390 FFFF  
0392 1404  0000     150   ldl rr4,#(%7FFF / xdat)
             **** ERROR  110
0396 0000  FFFF  
039A FFFF  
039C 1404  0000     151   ldl rr4,#(%7FFF / other)
             **** ERROR  110
03A0 0000  FFFF  
03A4 FFFF  
03A6 1404  0000     152   ldl rr4,#(%7FFF / 33)
03AA 03E0  
03AC 1404  0000     153   ldl rr4,#(%7FFF / 16)
03B0 07FF  
03B2 1404  0000     154   ldl rr4,#(%7FFF / 32)
03B6 03FF  
03B8 1404  0000     155   ldl rr4,#(%FFFF / 0)
03BC FFFF  
03BE 1404  0000     156   ldl rr4,#(%FFFF / 1)
03C2 FFFF  
03C4 1404  0000     157   ldl rr4,#(%FFFF / 5)
03C8 3333  
03CA 1404  0000     158   ldl rr4,#(%FFFF / %7F)
03CE 0204  
03D0 1404  0000     159   ldl rr4,#(%FFFF / %FF)
03D4 0101  
03D6 1404  0000     160   ldl rr4,#(%FFFF / %7FFF)
03DA 0002  
03DC 1404  0000     161   ldl rr4,#(%FFFF / %FFFF)
03E0 0001  
03E2 1404  0000     162   ldl rr4,#(%FFFF / %8000)
03E6 0001  
03E8 1404  0000     163   ldl rr4,#(%FFFF / %12345678)
03EC 0000  
03EE 1404  0000     164   ldl rr4,#(%FFFF / 'A')
03F2 03F0  
03F4 1404  0000     165   ldl rr4,#(%FFFF / 'AB')
03F8 0003  
03FA 1404  0000     166   ldl rr4,#(%FFFF / K)
03FE 2492  
0400 1404  0000     167   ldl rr4,#(%FFFF / SIZEOF REC)
0404 1FFF  
0406 1404  0000     168   ldl rr4,#(%FFFF / back)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     169   ldl rr4,#(%FFFF / fwd)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     170   ldl rr4,#(%FFFF / xdat)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0000     171   ldl rr4,#(%FFFF / other)
             **** ERROR  110
0428 0000  FFFF  
042C FFFF  
042E 1404  0000     172   ldl rr4,#(%FFFF / 33)
0432 07C1  
0434 1404  0000     173   ldl rr4,#(%FFFF / 16)
0438 0FFF  
043A 1404  0000     174   ldl rr4,#(%FFFF / 32)
043E 07FF  
0440 1404  0000     175   ldl rr4,#(%8000 / 0)
0444 8000  
0446 1404  0000     176   ldl rr4,#(%8000 / 1)
044A 8000  
044C 1404  0000     177   ldl rr4,#(%8000 / 5)
0450 1999  
0452 1404  0000     178   ldl rr4,#(%8000 / %7F)
0456 0102  
0458 1404  0000     179   ldl rr4,#(%8000 / %FF)
045C 0080  
045E 1404  0000     180   ldl rr4,#(%8000 / %7FFF)
0462 0001  
0464 1404  0000     181   ldl rr4,#(%8000 / %FFFF)
0468 0000  
046A 1404  0000     182   ldl rr4,#(%8000 / %8000)
046E 0001  
0470 1404  0000     183   ldl rr4,#(%8000 / %12345678)
0474 0000  
0476 1404  0000     184   ldl rr4,#(%8000 / 'A')
047A 01F8  
047C 1404  0000     185   ldl rr4,#(%8000 / 'AB')
0480 0001  
0482 1404  0000     186   ldl rr4,#(%8000 / K)
0486 1249  
0488 1404  0000     187   ldl rr4,#(%8000 / SIZEOF REC)
048C 1000  
048E 1404  0000     188   ldl rr4,#(%8000 / back)
             **** ERROR  110
0492 0000  FFFF  
0496 FFFF  
0498 1404  0000     189   ldl rr4,#(%8000 / fwd)
             **** ERROR  110
049C 0000  FFFF  
04A0 FFFF  
04A2 1404  0000     190   ldl rr4,#(%8000 / xdat)
             **** ERROR  110
04A6 0000  FFFF  
04AA FFFF  
04AC 1404  0000     191   ldl rr4,#(%8000 / other)
             **** ERROR  110
04B0 0000  FFFF  
04B4 FFFF  
04B6 1404  0000     192   ldl rr4,#(%8000 / 33)
04BA 03E0  
04BC 1404  0000     193   ldl rr4,#(%8000 / 16)
04C0 0800  
04C2 1404  0000     194   ldl rr4,#(%8000 / 32)
04C6 0400  
04C8 1404  1234     195   ldl rr4,#(%12345678 / 0)
04CC 5678  
04CE 1404  1234     196   ldl rr4,#(%12345678 / 1)
04D2 5678  
04D4 1404  03A4     197   ldl rr4,#(%12345678 / 5)
04D8 114B  
04DA 1404  0024     198   ldl rr4,#(%12345678 / %7F)
04DE B211  
04E0 1404  0012     199   ldl rr4,#(%12345678 / %FF)
04E4 469D  
04E6 1404  0000     200   ldl rr4,#(%12345678 / %7FFF)
04EA 2468  
04EC 1404  0000     201   ldl rr4,#(%12345678 / %FFFF)
04F0 1234  
04F2 1404  0000     202   ldl rr4,#(%12345678 / %8000)
04F6 2468  
04F8 1404  0000     203   ldl rr4,#(%12345678 / %12345678)
04FC 0001  
04FE 1404  0047     204   ldl rr4,#(%12345678 / 'A')
0502 B28F  
0504 1404  0000     205   ldl rr4,#(%12345678 / 'AB')
0508 476A  
050A 1404  0299     206   ldl rr4,#(%12345678 / K)
050E C335  
0510 1404  0246     207   ldl rr4,#(%12345678 / SIZEOF REC)
0514 8ACF  
0516 1404  0000     208   ldl rr4,#(%12345678 / back)
             **** ERROR  110
051A 0000  FFFF  
051E FFFF  
0520 1404  0000     209   ldl rr4,#(%12345678 / fwd)
             **** ERROR  110
0524 0000  FFFF  
0528 FFFF  
052A 1404  0000     210   ldl rr4,#(%12345678 / xdat)
             **** ERROR  110
052E 0000  FFFF  
0532 FFFF  
0534 1404  0000     211   ldl rr4,#(%12345678 / other)
             **** ERROR  110
0538 0000  FFFF  
053C FFFF  
053E 1404  008D     212   ldl rr4,#(%12345678 / 33)
0542 38EC  
0544 1404  0123     213   ldl rr4,#(%12345678 / 16)
0548 4567  
054A 1404  0091     214   ldl rr4,#(%12345678 / 32)
054E A2B3  
0550 1404  FFFF     215   ldl rr4,#(%FFFFFFFF / 0)
0554 FFFF  
0556 1404  FFFF     216   ldl rr4,#(%FFFFFFFF / 1)
055A FFFF  
055C 1404  3333     217   ldl rr4,#(%FFFFFFFF / 5)
0560 3333  
0562 1404  0204     218   ldl rr4,#(%FFFFFFFF / %7F)
0566 0810  
0568 1404  0101     219   ldl rr4,#(%FFFFFFFF / %FF)
056C 0101  
056E 1404  0002     220   ldl rr4,#(%FFFFFFFF / %7FFF)
0572 0004  
0574 1404  0001     221   ldl rr4,#(%FFFFFFFF / %FFFF)
0578 0001  
057A 1404  0001     222   ldl rr4,#(%FFFFFFFF / %8000)
057E FFFF  
0580 1404  0000     223   ldl rr4,#(%FFFFFFFF / %12345678)
0584 000E  
0586 1404  03F0     224   ldl rr4,#(%FFFFFFFF / 'A')
058A 3F03  
058C 1404  0003     225   ldl rr4,#(%FFFFFFFF / 'AB')
0590 EC43  
0592 1404  2492     226   ldl rr4,#(%FFFFFFFF / K)
0596 4924  
0598 1404  1FFF     227   ldl rr4,#(%FFFFFFFF / SIZEOF REC)
059C FFFF  
059E 1404  0000     228   ldl rr4,#(%FFFFFFFF / back)
             **** ERROR  110
05A2 0000  FFFF  
05A6 FFFF  
05A8 1404  0000     229   ldl rr4,#(%FFFFFFFF / fwd)
             **** ERROR  110
05AC 0000  FFFF  
05B0 FFFF  
05B2 1404  0000     230   ldl rr4,#(%FFFFFFFF / xdat)
             **** ERROR  110
05B6 0000  FFFF  
05BA FFFF  
05BC 1404  0000     231   ldl rr4,#(%FFFFFFFF / other)
             **** ERROR  110
05C0 0000  FFFF  
05C4 FFFF  
05C6 1404  07C1     232   ldl rr4,#(%FFFFFFFF / 33)
05CA F07C  
05CC 1404  0FFF     233   ldl rr4,#(%FFFFFFFF / 16)
05D0 FFFF  
05D2 1404  07FF     234   ldl rr4,#(%FFFFFFFF / 32)
05D6 FFFF  
05D8 1404  0000     235   ldl rr4,#('A' / 0)
05DC 0041  
05DE 1404  0000     236   ldl rr4,#('A' / 1)
05E2 0041  
05E4 1404  0000     237   ldl rr4,#('A' / 5)
05E8 000D  
05EA 1404  0000     238   ldl rr4,#('A' / %7F)
05EE 0000  
05F0 1404  0000     239   ldl rr4,#('A' / %FF)
05F4 0000  
05F6 1404  0000     240   ldl rr4,#('A' / %7FFF)
05FA 0000  
05FC 1404  0000     241   ldl rr4,#('A' / %FFFF)
0600 0000  
0602 1404  0000     242   ldl rr4,#('A' / %8000)
0606 0000  
0608 1404  0000     243   ldl rr4,#('A' / %12345678)
060C 0000  
060E 1404  0000     244   ldl rr4,#('A' / 'A')
0612 0001  
0614 1404  0000     245   ldl rr4,#('A' / 'AB')
0618 0000  
061A 1404  0000     246   ldl rr4,#('A' / K)
061E 0009  
0620 1404  0000     247   ldl rr4,#('A' / SIZEOF REC)
0624 0008  
0626 1404  0000     248   ldl rr4,#('A' / back)
             **** ERROR  110
062A 0000  FFFF  
062E FFFF  
0630 1404  0000     249   ldl rr4,#('A' / fwd)
             **** ERROR  110
0634 0000  FFFF  
0638 FFFF  
063A 1404  0000     250   ldl rr4,#('A' / xdat)
             **** ERROR  110
063E 0000  FFFF  
0642 FFFF  
0644 1404  0000     251   ldl rr4,#('A' / other)
             **** ERROR  110
0648 0000  FFFF  
064C FFFF  
064E 1404  0000     252   ldl rr4,#('A' / 33)
0652 0001  
0654 1404  0000     253   ldl rr4,#('A' / 16)
0658 0004  
065A 1404  0000     254   ldl rr4,#('A' / 32)
065E 0002  
0660 1404  0000     255   ldl rr4,#('AB' / 0)
0664 4142  
0666 1404  0000     256   ldl rr4,#('AB' / 1)
066A 4142  
066C 1404  0000     257   ldl rr4,#('AB' / 5)
0670 0D0D  
0672 1404  0000     258   ldl rr4,#('AB' / %7F)
0676 0083  
0678 1404  0000     259   ldl rr4,#('AB' / %FF)
067C 0041  
067E 1404  0000     260   ldl rr4,#('AB' / %7FFF)
0682 0000  
0684 1404  0000     261   ldl rr4,#('AB' / %FFFF)
0688 0000  
068A 1404  0000     262   ldl rr4,#('AB' / %8000)
068E 0000  
0690 1404  0000     263   ldl rr4,#('AB' / %12345678)
0694 0000  
0696 1404  0000     264   ldl rr4,#('AB' / 'A')
069A 0101  
069C 1404  0000     265   ldl rr4,#('AB' / 'AB')
06A0 0001  
06A2 1404  0000     266   ldl rr4,#('AB' / K)
06A6 0952  
06A8 1404  0000     267   ldl rr4,#('AB' / SIZEOF REC)
06AC 0828  
06AE 1404  0000     268   ldl rr4,#('AB' / back)
             **** ERROR  110
06B2 0000  FFFF  
06B6 FFFF  
06B8 1404  0000     269   ldl rr4,#('AB' / fwd)
             **** ERROR  110
06BC 0000  FFFF  
06C0 FFFF  
06C2 1404  0000     270   ldl rr4,#('AB' / xdat)
             **** ERROR  110
06C6 0000  FFFF  
06CA FFFF  
06CC 1404  0000     271   ldl rr4,#('AB' / other)
             **** ERROR  110
06D0 0000  FFFF  
06D4 FFFF  
06D6 1404  0000     272   ldl rr4,#('AB' / 33)
06DA 01FA  
06DC 1404  0000     273   ldl rr4,#('AB' / 16)
06E0 0414  
06E2 1404  0000     274   ldl rr4,#('AB' / 32)
06E6 020A  
06E8 1404  0000     275   ldl rr4,#(K / 0)
06EC 0007  
06EE 1404  0000     276   ldl rr4,#(K / 1)
06F2 0007  
06F4 1404  0000     277   ldl rr4,#(K / 5)
06F8 0001  
06FA 1404  0000     278   ldl rr4,#(K / %7F)
06FE 0000  
0700 1404  0000     279   ldl rr4,#(K / %FF)
0704 0000  
0706 1404  0000     280   ldl rr4,#(K / %7FFF)
070A 0000  
070C 1404  0000     281   ldl rr4,#(K / %FFFF)
0710 0000  
0712 1404  0000     282   ldl rr4,#(K / %8000)
0716 0000  
0718 1404  0000     283   ldl rr4,#(K / %12345678)
071C 0000  
071E 1404  0000     284   ldl rr4,#(K / 'A')
0722 0000  
0724 1404  0000     285   ldl rr4,#(K / 'AB')
0728 0000  
072A 1404  0000     286   ldl rr4,#(K / K)
072E 0001  
0730 1404  0000     287   ldl rr4,#(K / SIZEOF REC)
0734 0000  
0736 1404  0000     288   ldl rr4,#(K / back)
             **** ERROR  110
073A 0000  FFFF  
073E FFFF  
0740 1404  0000     289   ldl rr4,#(K / fwd)
             **** ERROR  110
0744 0000  FFFF  
0748 FFFF  
074A 1404  0000     290   ldl rr4,#(K / xdat)
             **** ERROR  110
074E 0000  FFFF  
0752 FFFF  
0754 1404  0000     291   ldl rr4,#(K / other)
             **** ERROR  110
0758 0000  FFFF  
075C FFFF  
075E 1404  0000     292   ldl rr4,#(K / 33)
0762 0000  
0764 1404  0000     293   ldl rr4,#(K / 16)
0768 0000  
076A 1404  0000     294   ldl rr4,#(K / 32)
076E 0000  
0770 1404  FFFF     295   ldl rr4,#(KN / 0)
0774 FFFD  
0776 1404  FFFF     296   ldl rr4,#(KN / 1)
077A FFFD  
077C 1404  3333     297   ldl rr4,#(KN / 5)
0780 3332  
0782 1404  0204     298   ldl rr4,#(KN / %7F)
0786 0810  
0788 1404  0101     299   ldl rr4,#(KN / %FF)
078C 0100  
078E 1404  0002     300   ldl rr4,#(KN / %7FFF)
0792 0004  
0794 1404  0001     301   ldl rr4,#(KN / %FFFF)
0798 0000  
079A 1404  0001     302   ldl rr4,#(KN / %8000)
079E FFFF  
07A0 1404  0000     303   ldl rr4,#(KN / %12345678)
07A4 000E  
07A6 1404  03F0     304   ldl rr4,#(KN / 'A')
07AA 3F03  
07AC 1404  0003     305   ldl rr4,#(KN / 'AB')
07B0 EC43  
07B2 1404  2492     306   ldl rr4,#(KN / K)
07B6 4924  
07B8 1404  1FFF     307   ldl rr4,#(KN / SIZEOF REC)
07BC FFFF  
07BE 1404  0000     308   ldl rr4,#(KN / back)
             **** ERROR  110
07C2 0000  FFFF  
07C6 FFFF  
07C8 1404  0000     309   ldl rr4,#(KN / fwd)
             **** ERROR  110
07CC 0000  FFFF  
07D0 FFFF  
07D2 1404  0000     310   ldl rr4,#(KN / xdat)
             **** ERROR  110
07D6 0000  FFFF  
07DA FFFF  
07DC 1404  0000     311   ldl rr4,#(KN / other)
             **** ERROR  110
07E0 0000  FFFF  
07E4 FFFF  
07E6 1404  07C1     312   ldl rr4,#(KN / 33)
07EA F07C  
07EC 1404  0FFF     313   ldl rr4,#(KN / 16)
07F0 FFFF  
07F2 1404  07FF     314   ldl rr4,#(KN / 32)
07F6 FFFF  
07F8 1404  0000     315   ldl rr4,#(SIZEOF REC / 0)
07FC 0008  
07FE 1404  0000     316   ldl rr4,#(SIZEOF REC / 1)
0802 0008  
0804 1404  0000     317   ldl rr4,#(SIZEOF REC / 5)
0808 0001  
080A 1404  0000     318   ldl rr4,#(SIZEOF REC / %7F)
080E 0000  
0810 1404  0000     319   ldl rr4,#(SIZEOF REC / %FF)
0814 0000  
0816 1404  0000     320   ldl rr4,#(SIZEOF REC / %7FFF)
081A 0000  
081C 1404  0000     321   ldl rr4,#(SIZEOF REC / %FFFF)
0820 0000  
0822 1404  0000     322   ldl rr4,#(SIZEOF REC / %8000)
0826 0000  
0828 1404  0000     323   ldl rr4,#(SIZEOF REC / %12345678)
082C 0000  
082E 1404  0000     324   ldl rr4,#(SIZEOF REC / 'A')
0832 0000  
0834 1404  0000     325   ldl rr4,#(SIZEOF REC / 'AB')
0838 0000  
083A 1404  0000     326   ldl rr4,#(SIZEOF REC / K)
083E 0001  
0840 1404  0000     327   ldl rr4,#(SIZEOF REC / SIZEOF REC)
0844 0001  
0846 1404  0000     328   ldl rr4,#(SIZEOF REC / back)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     329   ldl rr4,#(SIZEOF REC / fwd)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  0000     330   ldl rr4,#(SIZEOF REC / xdat)
             **** ERROR  110
085E 0000  FFFF  
0862 FFFF  
0864 1404  0000     331   ldl rr4,#(SIZEOF REC / other)
             **** ERROR  110
0868 0000  FFFF  
086C FFFF  
086E 1404  0000     332   ldl rr4,#(SIZEOF REC / 33)
0872 0000  
0874 1404  0000     333   ldl rr4,#(SIZEOF REC / 16)
0878 0000  
087A 1404  0000     334   ldl rr4,#(SIZEOF REC / 32)
087E 0000  
0880 1404  0000     335   ldl rr4,#(back / 0)
             **** ERROR  110
0884 0000  FFFF  
0888 FFFF  
088A 1404  0000     336   ldl rr4,#(back / 1)
             **** ERROR  110
088E 0000  FFFF  
0892 FFFF  
0894 1404  0000     337   ldl rr4,#(back / 5)
             **** ERROR  110
0898 0000  FFFF  
089C FFFF  
089E 1404  0000     338   ldl rr4,#(back / %7F)
             **** ERROR  110
08A2 0000  FFFF  
08A6 FFFF  
08A8 1404  0000     339   ldl rr4,#(back / %FF)
             **** ERROR  110
08AC 0000  FFFF  
08B0 FFFF  
08B2 1404  0000     340   ldl rr4,#(back / %7FFF)
             **** ERROR  110
08B6 0000  FFFF  
08BA FFFF  
08BC 1404  0000     341   ldl rr4,#(back / %FFFF)
             **** ERROR  110
08C0 0000  FFFF  
08C4 FFFF  
08C6 1404  0000     342   ldl rr4,#(back / %8000)
             **** ERROR  110
08CA 0000  FFFF  
08CE FFFF  
08D0 1404  0000     343   ldl rr4,#(back / %12345678)
             **** ERROR  110
08D4 0000  FFFF  
08D8 FFFF  
08DA 1404  0000     344   ldl rr4,#(back / 'A')
             **** ERROR  110
08DE 0000  FFFF  
08E2 FFFF  
08E4 1404  0000     345   ldl rr4,#(back / 'AB')
             **** ERROR  110
08E8 0000  FFFF  
08EC FFFF  
08EE 1404  0000     346   ldl rr4,#(back / K)
             **** ERROR  110
08F2 0000  FFFF  
08F6 FFFF  
08F8 1404  0000     347   ldl rr4,#(back / SIZEOF REC)
             **** ERROR  110
08FC 0000  FFFF  
0900 FFFF  
0902 1404  0000     348   ldl rr4,#(back / back)
             **** ERROR  110
0906 0000  FFFF  
090A FFFF  
090C 1404  0000     349   ldl rr4,#(back / fwd)
             **** ERROR  110
0910 0000  FFFF  
0914 FFFF  
0916 1404  0000     350   ldl rr4,#(back / xdat)
             **** ERROR  110
091A 0000  FFFF  
091E FFFF  
0920 1404  0000     351   ldl rr4,#(back / other)
             **** ERROR  110
0924 0000  FFFF  
0928 FFFF  
092A 1404  0000     352   ldl rr4,#(back / 33)
             **** ERROR  110
092E 0000  FFFF  
0932 FFFF  
0934 1404  0000     353   ldl rr4,#(back / 16)
             **** ERROR  110
0938 0000  FFFF  
093C FFFF  
093E 1404  0000     354   ldl rr4,#(back / 32)
             **** ERROR  110
0942 0000  FFFF  
0946 FFFF  
0948 1404  0000     355   ldl rr4,#(fwd / 0)
             **** ERROR  110
094C 0000  FFFF  
0950 FFFF  
0952 1404  0000     356   ldl rr4,#(fwd / 1)
             **** ERROR  110
0956 0000  FFFF  
095A FFFF  
095C 1404  0000     357   ldl rr4,#(fwd / 5)
             **** ERROR  110
0960 0000  FFFF  
0964 FFFF  
0966 1404  0000     358   ldl rr4,#(fwd / %7F)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     359   ldl rr4,#(fwd / %FF)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     360   ldl rr4,#(fwd / %7FFF)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     361   ldl rr4,#(fwd / %FFFF)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  0000     362   ldl rr4,#(fwd / %8000)
             **** ERROR  110
0992 0000  FFFF  
0996 FFFF  
0998 1404  0000     363   ldl rr4,#(fwd / %12345678)
             **** ERROR  110
099C 0000  FFFF  
09A0 FFFF  
09A2 1404  0000     364   ldl rr4,#(fwd / 'A')
             **** ERROR  110
09A6 0000  FFFF  
09AA FFFF  
09AC 1404  0000     365   ldl rr4,#(fwd / 'AB')
             **** ERROR  110
09B0 0000  FFFF  
09B4 FFFF  
09B6 1404  0000     366   ldl rr4,#(fwd / K)
             **** ERROR  110
09BA 0000  FFFF  
09BE FFFF  
09C0 1404  0000     367   ldl rr4,#(fwd / SIZEOF REC)
             **** ERROR  110
09C4 0000  FFFF  
09C8 FFFF  
09CA 1404  0000     368   ldl rr4,#(fwd / back)
             **** ERROR  110
09CE 0000  FFFF  
09D2 FFFF  
09D4 1404  0000     369   ldl rr4,#(fwd / fwd)
             **** ERROR  110
09D8 0000  FFFF  
09DC FFFF  
09DE 1404  0000     370   ldl rr4,#(fwd / xdat)
             **** ERROR  110
09E2 0000  FFFF  
09E6 FFFF  
09E8 1404  0000     371   ldl rr4,#(fwd / other)
             **** ERROR  110
09EC 0000  FFFF  
09F0 FFFF  
09F2 1404  0000     372   ldl rr4,#(fwd / 33)
             **** ERROR  110
09F6 0000  FFFF  
09FA FFFF  
09FC 1404  0000     373   ldl rr4,#(fwd / 16)
             **** ERROR  110
0A00 0000  FFFF  
0A04 FFFF  
0A06 1404  0000     374   ldl rr4,#(fwd / 32)
             **** ERROR  110
0A0A 0000  FFFF  
0A0E FFFF  
0A10 1404  0000     375   ldl rr4,#(xdat / 0)
             **** ERROR  110
0A14 0000  FFFF  
0A18 FFFF  
0A1A 1404  0000     376   ldl rr4,#(xdat / 1)
             **** ERROR  110
0A1E 0000  FFFF  
0A22 FFFF  
0A24 1404  0000     377   ldl rr4,#(xdat / 5)
             **** ERROR  110
0A28 0000  FFFF  
0A2C FFFF  
0A2E 1404  0000     378   ldl rr4,#(xdat / %7F)
             **** ERROR  110
0A32 0000  FFFF  
0A36 FFFF  
0A38 1404  0000     379   ldl rr4,#(xdat / %FF)
             **** ERROR  110
0A3C 0000  FFFF  
0A40 FFFF  
0A42 1404  0000     380   ldl rr4,#(xdat / %7FFF)
             **** ERROR  110
0A46 0000  FFFF  
0A4A FFFF  
0A4C 1404  0000     381   ldl rr4,#(xdat / %FFFF)
             **** ERROR  110
0A50 0000  FFFF  
0A54 FFFF  
0A56 1404  0000     382   ldl rr4,#(xdat / %8000)
             **** ERROR  110
0A5A 0000  FFFF  
0A5E FFFF  
0A60 1404  0000     383   ldl rr4,#(xdat / %12345678)
             **** ERROR  110
0A64 0000  FFFF  
0A68 FFFF  
0A6A 1404  0000     384   ldl rr4,#(xdat / 'A')
             **** ERROR  110
0A6E 0000  FFFF  
0A72 FFFF  
0A74 1404  0000     385   ldl rr4,#(xdat / 'AB')
             **** ERROR  110
0A78 0000  FFFF  
0A7C FFFF  
0A7E 1404  0000     386   ldl rr4,#(xdat / K)
             **** ERROR  110
0A82 0000  FFFF  
0A86 FFFF  
0A88 1404  0000     387   ldl rr4,#(xdat / SIZEOF REC)
             **** ERROR  110
0A8C 0000  FFFF  
0A90 FFFF  
0A92 1404  0000     388   ldl rr4,#(xdat / back)
             **** ERROR  110
0A96 0000  FFFF  
0A9A FFFF  
0A9C 1404  0000     389   ldl rr4,#(xdat / fwd)
             **** ERROR  110
0AA0 0000  FFFF  
0AA4 FFFF  
0AA6 1404  0000     390   ldl rr4,#(xdat / xdat)
             **** ERROR  110
0AAA 0000  FFFF  
0AAE FFFF  
0AB0 1404  0000     391   ldl rr4,#(xdat / other)
             **** ERROR  110
0AB4 0000  FFFF  
0AB8 FFFF  
0ABA 1404  0000     392   ldl rr4,#(xdat / 33)
             **** ERROR  110
0ABE 0000  FFFF  
0AC2 FFFF  
0AC4 1404  0000     393   ldl rr4,#(xdat / 16)
             **** ERROR  110
0AC8 0000  FFFF  
0ACC FFFF  
0ACE 1404  0000     394   ldl rr4,#(xdat / 32)
             **** ERROR  110
0AD2 0000  FFFF  
0AD6 FFFF  
0AD8 1404  0000     395   ldl rr4,#(other / 0)
             **** ERROR  110
0ADC 0000  FFFF  
0AE0 FFFF  
0AE2 1404  0000     396   ldl rr4,#(other / 1)
             **** ERROR  110
0AE6 0000  FFFF  
0AEA FFFF  
0AEC 1404  0000     397   ldl rr4,#(other / 5)
             **** ERROR  110
0AF0 0000  FFFF  
0AF4 FFFF  
0AF6 1404  0000     398   ldl rr4,#(other / %7F)
             **** ERROR  110
0AFA 0000  FFFF  
0AFE FFFF  
0B00 1404  0000     399   ldl rr4,#(other / %FF)
             **** ERROR  110
0B04 0000  FFFF  
0B08 FFFF  
0B0A 1404  0000     400   ldl rr4,#(other / %7FFF)
             **** ERROR  110
0B0E 0000  FFFF  
0B12 FFFF  
0B14 1404  0000     401   ldl rr4,#(other / %FFFF)
             **** ERROR  110
0B18 0000  FFFF  
0B1C FFFF  
0B1E 1404  0000     402   ldl rr4,#(other / %8000)
             **** ERROR  110
0B22 0000  FFFF  
0B26 FFFF  
0B28 1404  0000     403   ldl rr4,#(other / %12345678)
             **** ERROR  110
0B2C 0000  FFFF  
0B30 FFFF  
0B32 1404  0000     404   ldl rr4,#(other / 'A')
             **** ERROR  110
0B36 0000  FFFF  
0B3A FFFF  
0B3C 1404  0000     405   ldl rr4,#(other / 'AB')
             **** ERROR  110
0B40 0000  FFFF  
0B44 FFFF  
0B46 1404  0000     406   ldl rr4,#(other / K)
             **** ERROR  110
0B4A 0000  FFFF  
0B4E FFFF  
0B50 1404  0000     407   ldl rr4,#(other / SIZEOF REC)
             **** ERROR  110
0B54 0000  FFFF  
0B58 FFFF  
0B5A 1404  0000     408   ldl rr4,#(other / back)
             **** ERROR  110
0B5E 0000  FFFF  
0B62 FFFF  
0B64 1404  0000     409   ldl rr4,#(other / fwd)
             **** ERROR  110
0B68 0000  FFFF  
0B6C FFFF  
0B6E 1404  0000     410   ldl rr4,#(other / xdat)
             **** ERROR  110
0B72 0000  FFFF  
0B76 FFFF  
0B78 1404  0000     411   ldl rr4,#(other / other)
             **** ERROR  110
0B7C 0000  FFFF  
0B80 FFFF  
0B82 1404  0000     412   ldl rr4,#(other / 33)
             **** ERROR  110
0B86 0000  FFFF  
0B8A FFFF  
0B8C 1404  0000     413   ldl rr4,#(other / 16)
             **** ERROR  110
0B90 0000  FFFF  
0B94 FFFF  
0B96 1404  0000     414   ldl rr4,#(other / 32)
             **** ERROR  110
0B9A 0000  FFFF  
0B9E FFFF  
0BA0 1404  0000     415   ldl rr4,#(33 / 0)
0BA4 0021  
0BA6 1404  0000     416   ldl rr4,#(33 / 1)
0BAA 0021  
0BAC 1404  0000     417   ldl rr4,#(33 / 5)
0BB0 0006  
0BB2 1404  0000     418   ldl rr4,#(33 / %7F)
0BB6 0000  
0BB8 1404  0000     419   ldl rr4,#(33 / %FF)
0BBC 0000  
0BBE 1404  0000     420   ldl rr4,#(33 / %7FFF)
0BC2 0000  
0BC4 1404  0000     421   ldl rr4,#(33 / %FFFF)
0BC8 0000  
0BCA 1404  0000     422   ldl rr4,#(33 / %8000)
0BCE 0000  
0BD0 1404  0000     423   ldl rr4,#(33 / %12345678)
0BD4 0000  
0BD6 1404  0000     424   ldl rr4,#(33 / 'A')
0BDA 0000  
0BDC 1404  0000     425   ldl rr4,#(33 / 'AB')
0BE0 0000  
0BE2 1404  0000     426   ldl rr4,#(33 / K)
0BE6 0004  
0BE8 1404  0000     427   ldl rr4,#(33 / SIZEOF REC)
0BEC 0004  
0BEE 1404  0000     428   ldl rr4,#(33 / back)
             **** ERROR  110
0BF2 0000  FFFF  
0BF6 FFFF  
0BF8 1404  0000     429   ldl rr4,#(33 / fwd)
             **** ERROR  110
0BFC 0000  FFFF  
0C00 FFFF  
0C02 1404  0000     430   ldl rr4,#(33 / xdat)
             **** ERROR  110
0C06 0000  FFFF  
0C0A FFFF  
0C0C 1404  0000     431   ldl rr4,#(33 / other)
             **** ERROR  110
0C10 0000  FFFF  
0C14 FFFF  
0C16 1404  0000     432   ldl rr4,#(33 / 33)
0C1A 0001  
0C1C 1404  0000     433   ldl rr4,#(33 / 16)
0C20 0002  
0C22 1404  0000     434   ldl rr4,#(33 / 32)
0C26 0001  
0C28 1404  0000     435   ldl rr4,#(16 / 0)
0C2C 0010  
0C2E 1404  0000     436   ldl rr4,#(16 / 1)
0C32 0010  
0C34 1404  0000     437   ldl rr4,#(16 / 5)
0C38 0003  
0C3A 1404  0000     438   ldl rr4,#(16 / %7F)
0C3E 0000  
0C40 1404  0000     439   ldl rr4,#(16 / %FF)
0C44 0000  
0C46 1404  0000     440   ldl rr4,#(16 / %7FFF)
0C4A 0000  
0C4C 1404  0000     441   ldl rr4,#(16 / %FFFF)
0C50 0000  
0C52 1404  0000     442   ldl rr4,#(16 / %8000)
0C56 0000  
0C58 1404  0000     443   ldl rr4,#(16 / %12345678)
0C5C 0000  
0C5E 1404  0000     444   ldl rr4,#(16 / 'A')
0C62 0000  
0C64 1404  0000     445   ldl rr4,#(16 / 'AB')
0C68 0000  
0C6A 1404  0000     446   ldl rr4,#(16 / K)
0C6E 0002  
0C70 1404  0000     447   ldl rr4,#(16 / SIZEOF REC)
0C74 0002  
0C76 1404  0000     448   ldl rr4,#(16 / back)
             **** ERROR  110
0C7A 0000  FFFF  
0C7E FFFF  
0C80 1404  0000     449   ldl rr4,#(16 / fwd)
             **** ERROR  110
0C84 0000  FFFF  
0C88 FFFF  
0C8A 1404  0000     450   ldl rr4,#(16 / xdat)
             **** ERROR  110
0C8E 0000  FFFF  
0C92 FFFF  
0C94 1404  0000     451   ldl rr4,#(16 / other)
             **** ERROR  110
0C98 0000  FFFF  
0C9C FFFF  
0C9E 1404  0000     452   ldl rr4,#(16 / 33)
0CA2 0000  
0CA4 1404  0000     453   ldl rr4,#(16 / 16)
0CA8 0001  
0CAA 1404  0000     454   ldl rr4,#(16 / 32)
0CAE 0000  
0CB0 1404  0000     455   ldl rr4,#(32 / 0)
0CB4 0020  
0CB6 1404  0000     456   ldl rr4,#(32 / 1)
0CBA 0020  
0CBC 1404  0000     457   ldl rr4,#(32 / 5)
0CC0 0006  
0CC2 1404  0000     458   ldl rr4,#(32 / %7F)
0CC6 0000  
0CC8 1404  0000     459   ldl rr4,#(32 / %FF)
0CCC 0000  
0CCE 1404  0000     460   ldl rr4,#(32 / %7FFF)
0CD2 0000  
0CD4 1404  0000     461   ldl rr4,#(32 / %FFFF)
0CD8 0000  
0CDA 1404  0000     462   ldl rr4,#(32 / %8000)
0CDE 0000  
0CE0 1404  0000     463   ldl rr4,#(32 / %12345678)
0CE4 0000  
0CE6 1404  0000     464   ldl rr4,#(32 / 'A')
0CEA 0000  
0CEC 1404  0000     465   ldl rr4,#(32 / 'AB')
0CF0 0000  
0CF2 1404  0000     466   ldl rr4,#(32 / K)
0CF6 0004  
0CF8 1404  0000     467   ldl rr4,#(32 / SIZEOF REC)
0CFC 0004  
0CFE 1404  0000     468   ldl rr4,#(32 / back)
             **** ERROR  110
0D02 0000  FFFF  
0D06 FFFF  
0D08 1404  0000     469   ldl rr4,#(32 / fwd)
             **** ERROR  110
0D0C 0000  FFFF  
0D10 FFFF  
0D12 1404  0000     470   ldl rr4,#(32 / xdat)
             **** ERROR  110
0D16 0000  FFFF  
0D1A FFFF  
0D1C 1404  0000     471   ldl rr4,#(32 / other)
             **** ERROR  110
0D20 0000  FFFF  
0D24 FFFF  
0D26 1404  0000     472   ldl rr4,#(32 / 33)
0D2A 0000  
0D2C 1404  0000     473   ldl rr4,#(32 / 16)
0D30 0002  
0D32 1404  0000     474   ldl rr4,#(32 / 32)
0D36 0001  
                    475 fwd:
0D38 9E08           476   ret
0ACA                477 END tproc
                    478 END t

 156 errors
Assembly complete
