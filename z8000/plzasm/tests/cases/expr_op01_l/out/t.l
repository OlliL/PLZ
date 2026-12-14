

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
0000 1404  0000      15   ldl rr4,#(0 - 0)
0004 0000  
0006 1404  FFFF      16   ldl rr4,#(0 - 1)
000A FFFF  
000C 1404  FFFF      17   ldl rr4,#(0 - 5)
0010 FFFB  
0012 1404  0000      18   ldl rr4,#(0 - -5)
0016 0005  
0018 1404  FFFF      19   ldl rr4,#(0 - %7F)
001C FF81  
001E 1404  FFFF      20   ldl rr4,#(0 - %FF)
0022 FF01  
0024 1404  FFFF      21   ldl rr4,#(0 - %7FFF)
0028 8001  
002A 1404  FFFF      22   ldl rr4,#(0 - %FFFF)
002E 0001  
0030 1404  FFFF      23   ldl rr4,#(0 - %8000)
0034 8000  
0036 1404  EDCB      24   ldl rr4,#(0 - %12345678)
003A A988  
003C 1404  0000      25   ldl rr4,#(0 - %FFFFFFFF)
0040 0001  
0042 1404  FFFF      26   ldl rr4,#(0 - 'A')
0046 FFBF  
0048 1404  FFFF      27   ldl rr4,#(0 - 'AB')
004C BEBE  
004E 1404  FFFF      28   ldl rr4,#(0 - K)
0052 FFF9  
0054 1404  0000      29   ldl rr4,#(0 - KN)
0058 0003  
005A 1404  FFFF      30   ldl rr4,#(0 - SIZEOF REC)
005E FFF8  
0060 1404  0000      31   ldl rr4,#(0 - back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(0 - fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(0 - xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(0 - other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  FFFF      35   ldl rr4,#(0 - 33)
008C FFDF  
008E 1404  FFFF      36   ldl rr4,#(0 - 16)
0092 FFF0  
0094 1404  FFFF      37   ldl rr4,#(0 - 32)
0098 FFE0  
009A 1404  0000      38   ldl rr4,#(1 - 0)
009E 0001  
00A0 1404  0000      39   ldl rr4,#(1 - 1)
00A4 0000  
00A6 1404  FFFF      40   ldl rr4,#(1 - 5)
00AA FFFC  
00AC 1404  0000      41   ldl rr4,#(1 - -5)
00B0 0006  
00B2 1404  FFFF      42   ldl rr4,#(1 - %7F)
00B6 FF82  
00B8 1404  FFFF      43   ldl rr4,#(1 - %FF)
00BC FF02  
00BE 1404  FFFF      44   ldl rr4,#(1 - %7FFF)
00C2 8002  
00C4 1404  FFFF      45   ldl rr4,#(1 - %FFFF)
00C8 0002  
00CA 1404  FFFF      46   ldl rr4,#(1 - %8000)
00CE 8001  
00D0 1404  EDCB      47   ldl rr4,#(1 - %12345678)
00D4 A989  
00D6 1404  0000      48   ldl rr4,#(1 - %FFFFFFFF)
00DA 0002  
00DC 1404  FFFF      49   ldl rr4,#(1 - 'A')
00E0 FFC0  
00E2 1404  FFFF      50   ldl rr4,#(1 - 'AB')
00E6 BEBF  
00E8 1404  FFFF      51   ldl rr4,#(1 - K)
00EC FFFA  
00EE 1404  0000      52   ldl rr4,#(1 - KN)
00F2 0004  
00F4 1404  FFFF      53   ldl rr4,#(1 - SIZEOF REC)
00F8 FFF9  
00FA 1404  0000      54   ldl rr4,#(1 - back)
             **** ERROR  110
00FE 0000  FFFF  
0102 FFFF  
0104 1404  0000      55   ldl rr4,#(1 - fwd)
             **** ERROR  110
0108 0000  FFFF  
010C FFFF  
010E 1404  0000      56   ldl rr4,#(1 - xdat)
             **** ERROR  110
0112 0000  FFFF  
0116 FFFF  
0118 1404  0000      57   ldl rr4,#(1 - other)
             **** ERROR  110
011C 0000  FFFF  
0120 FFFF  
0122 1404  FFFF      58   ldl rr4,#(1 - 33)
0126 FFE0  
0128 1404  FFFF      59   ldl rr4,#(1 - 16)
012C FFF1  
012E 1404  FFFF      60   ldl rr4,#(1 - 32)
0132 FFE1  
0134 1404  0000      61   ldl rr4,#(5 - 0)
0138 0005  
013A 1404  0000      62   ldl rr4,#(5 - 1)
013E 0004  
0140 1404  0000      63   ldl rr4,#(5 - 5)
0144 0000  
0146 1404  0000      64   ldl rr4,#(5 - -5)
014A 000A  
014C 1404  FFFF      65   ldl rr4,#(5 - %7F)
0150 FF86  
0152 1404  FFFF      66   ldl rr4,#(5 - %FF)
0156 FF06  
0158 1404  FFFF      67   ldl rr4,#(5 - %7FFF)
015C 8006  
015E 1404  FFFF      68   ldl rr4,#(5 - %FFFF)
0162 0006  
0164 1404  FFFF      69   ldl rr4,#(5 - %8000)
0168 8005  
016A 1404  EDCB      70   ldl rr4,#(5 - %12345678)
016E A98D  
0170 1404  0000      71   ldl rr4,#(5 - %FFFFFFFF)
0174 0006  
0176 1404  FFFF      72   ldl rr4,#(5 - 'A')
017A FFC4  
017C 1404  FFFF      73   ldl rr4,#(5 - 'AB')
0180 BEC3  
0182 1404  FFFF      74   ldl rr4,#(5 - K)
0186 FFFE  
0188 1404  0000      75   ldl rr4,#(5 - KN)
018C 0008  
018E 1404  FFFF      76   ldl rr4,#(5 - SIZEOF REC)
0192 FFFD  
0194 1404  0000      77   ldl rr4,#(5 - back)
             **** ERROR  110
0198 0000  FFFF  
019C FFFF  
019E 1404  0000      78   ldl rr4,#(5 - fwd)
             **** ERROR  110
01A2 0000  FFFF  
01A6 FFFF  
01A8 1404  0000      79   ldl rr4,#(5 - xdat)
             **** ERROR  110
01AC 0000  FFFF  
01B0 FFFF  
01B2 1404  0000      80   ldl rr4,#(5 - other)
             **** ERROR  110
01B6 0000  FFFF  
01BA FFFF  
01BC 1404  FFFF      81   ldl rr4,#(5 - 33)
01C0 FFE4  
01C2 1404  FFFF      82   ldl rr4,#(5 - 16)
01C6 FFF5  
01C8 1404  FFFF      83   ldl rr4,#(5 - 32)
01CC FFE5  
01CE 1404  FFFF      84   ldl rr4,#(-5 - 0)
01D2 FFFB  
01D4 1404  FFFF      85   ldl rr4,#(-5 - 1)
01D8 FFFA  
01DA 1404  FFFF      86   ldl rr4,#(-5 - 5)
01DE FFF6  
01E0 1404  0000      87   ldl rr4,#(-5 - -5)
01E4 0000  
01E6 1404  FFFF      88   ldl rr4,#(-5 - %7F)
01EA FF7C  
01EC 1404  FFFF      89   ldl rr4,#(-5 - %FF)
01F0 FEFC  
01F2 1404  FFFF      90   ldl rr4,#(-5 - %7FFF)
01F6 7FFC  
01F8 1404  FFFE      91   ldl rr4,#(-5 - %FFFF)
01FC FFFC  
01FE 1404  FFFF      92   ldl rr4,#(-5 - %8000)
0202 7FFB  
0204 1404  EDCB      93   ldl rr4,#(-5 - %12345678)
0208 A983  
020A 1404  FFFF      94   ldl rr4,#(-5 - %FFFFFFFF)
020E FFFC  
0210 1404  FFFF      95   ldl rr4,#(-5 - 'A')
0214 FFBA  
0216 1404  FFFF      96   ldl rr4,#(-5 - 'AB')
021A BEB9  
021C 1404  FFFF      97   ldl rr4,#(-5 - K)
0220 FFF4  
0222 1404  FFFF      98   ldl rr4,#(-5 - KN)
0226 FFFE  
0228 1404  FFFF      99   ldl rr4,#(-5 - SIZEOF REC)
022C FFF3  
022E 1404  0000     100   ldl rr4,#(-5 - back)
             **** ERROR  110
0232 0000  FFFF  
0236 FFFF  
0238 1404  0000     101   ldl rr4,#(-5 - fwd)
             **** ERROR  110
023C 0000  FFFF  
0240 FFFF  
0242 1404  0000     102   ldl rr4,#(-5 - xdat)
             **** ERROR  110
0246 0000  FFFF  
024A FFFF  
024C 1404  0000     103   ldl rr4,#(-5 - other)
             **** ERROR  110
0250 0000  FFFF  
0254 FFFF  
0256 1404  FFFF     104   ldl rr4,#(-5 - 33)
025A FFDA  
025C 1404  FFFF     105   ldl rr4,#(-5 - 16)
0260 FFEB  
0262 1404  FFFF     106   ldl rr4,#(-5 - 32)
0266 FFDB  
0268 1404  0000     107   ldl rr4,#(%7F - 0)
026C 007F  
026E 1404  0000     108   ldl rr4,#(%7F - 1)
0272 007E  
0274 1404  0000     109   ldl rr4,#(%7F - 5)
0278 007A  
027A 1404  0000     110   ldl rr4,#(%7F - -5)
027E 0084  
0280 1404  0000     111   ldl rr4,#(%7F - %7F)
0284 0000  
0286 1404  FFFF     112   ldl rr4,#(%7F - %FF)
028A FF80  
028C 1404  FFFF     113   ldl rr4,#(%7F - %7FFF)
0290 8080  
0292 1404  FFFF     114   ldl rr4,#(%7F - %FFFF)
0296 0080  
0298 1404  FFFF     115   ldl rr4,#(%7F - %8000)
029C 807F  
029E 1404  EDCB     116   ldl rr4,#(%7F - %12345678)
02A2 AA07  
02A4 1404  0000     117   ldl rr4,#(%7F - %FFFFFFFF)
02A8 0080  
02AA 1404  0000     118   ldl rr4,#(%7F - 'A')
02AE 003E  
02B0 1404  FFFF     119   ldl rr4,#(%7F - 'AB')
02B4 BF3D  
02B6 1404  0000     120   ldl rr4,#(%7F - K)
02BA 0078  
02BC 1404  0000     121   ldl rr4,#(%7F - KN)
02C0 0082  
02C2 1404  0000     122   ldl rr4,#(%7F - SIZEOF REC)
02C6 0077  
02C8 1404  0000     123   ldl rr4,#(%7F - back)
             **** ERROR  110
02CC 0000  FFFF  
02D0 FFFF  
02D2 1404  0000     124   ldl rr4,#(%7F - fwd)
             **** ERROR  110
02D6 0000  FFFF  
02DA FFFF  
02DC 1404  0000     125   ldl rr4,#(%7F - xdat)
             **** ERROR  110
02E0 0000  FFFF  
02E4 FFFF  
02E6 1404  0000     126   ldl rr4,#(%7F - other)
             **** ERROR  110
02EA 0000  FFFF  
02EE FFFF  
02F0 1404  0000     127   ldl rr4,#(%7F - 33)
02F4 005E  
02F6 1404  0000     128   ldl rr4,#(%7F - 16)
02FA 006F  
02FC 1404  0000     129   ldl rr4,#(%7F - 32)
0300 005F  
0302 1404  0000     130   ldl rr4,#(%FF - 0)
0306 00FF  
0308 1404  0000     131   ldl rr4,#(%FF - 1)
030C 00FE  
030E 1404  0000     132   ldl rr4,#(%FF - 5)
0312 00FA  
0314 1404  0000     133   ldl rr4,#(%FF - -5)
0318 0104  
031A 1404  0000     134   ldl rr4,#(%FF - %7F)
031E 0080  
0320 1404  0000     135   ldl rr4,#(%FF - %FF)
0324 0000  
0326 1404  FFFF     136   ldl rr4,#(%FF - %7FFF)
032A 8100  
032C 1404  FFFF     137   ldl rr4,#(%FF - %FFFF)
0330 0100  
0332 1404  FFFF     138   ldl rr4,#(%FF - %8000)
0336 80FF  
0338 1404  EDCB     139   ldl rr4,#(%FF - %12345678)
033C AA87  
033E 1404  0000     140   ldl rr4,#(%FF - %FFFFFFFF)
0342 0100  
0344 1404  0000     141   ldl rr4,#(%FF - 'A')
0348 00BE  
034A 1404  FFFF     142   ldl rr4,#(%FF - 'AB')
034E BFBD  
0350 1404  0000     143   ldl rr4,#(%FF - K)
0354 00F8  
0356 1404  0000     144   ldl rr4,#(%FF - KN)
035A 0102  
035C 1404  0000     145   ldl rr4,#(%FF - SIZEOF REC)
0360 00F7  
0362 1404  0000     146   ldl rr4,#(%FF - back)
             **** ERROR  110
0366 0000  FFFF  
036A FFFF  
036C 1404  0000     147   ldl rr4,#(%FF - fwd)
             **** ERROR  110
0370 0000  FFFF  
0374 FFFF  
0376 1404  0000     148   ldl rr4,#(%FF - xdat)
             **** ERROR  110
037A 0000  FFFF  
037E FFFF  
0380 1404  0000     149   ldl rr4,#(%FF - other)
             **** ERROR  110
0384 0000  FFFF  
0388 FFFF  
038A 1404  0000     150   ldl rr4,#(%FF - 33)
038E 00DE  
0390 1404  0000     151   ldl rr4,#(%FF - 16)
0394 00EF  
0396 1404  0000     152   ldl rr4,#(%FF - 32)
039A 00DF  
039C 1404  0000     153   ldl rr4,#(%7FFF - 0)
03A0 7FFF  
03A2 1404  0000     154   ldl rr4,#(%7FFF - 1)
03A6 7FFE  
03A8 1404  0000     155   ldl rr4,#(%7FFF - 5)
03AC 7FFA  
03AE 1404  0000     156   ldl rr4,#(%7FFF - -5)
03B2 8004  
03B4 1404  0000     157   ldl rr4,#(%7FFF - %7F)
03B8 7F80  
03BA 1404  0000     158   ldl rr4,#(%7FFF - %FF)
03BE 7F00  
03C0 1404  0000     159   ldl rr4,#(%7FFF - %7FFF)
03C4 0000  
03C6 1404  FFFF     160   ldl rr4,#(%7FFF - %FFFF)
03CA 8000  
03CC 1404  FFFF     161   ldl rr4,#(%7FFF - %8000)
03D0 FFFF  
03D2 1404  EDCC     162   ldl rr4,#(%7FFF - %12345678)
03D6 2987  
03D8 1404  0000     163   ldl rr4,#(%7FFF - %FFFFFFFF)
03DC 8000  
03DE 1404  0000     164   ldl rr4,#(%7FFF - 'A')
03E2 7FBE  
03E4 1404  0000     165   ldl rr4,#(%7FFF - 'AB')
03E8 3EBD  
03EA 1404  0000     166   ldl rr4,#(%7FFF - K)
03EE 7FF8  
03F0 1404  0000     167   ldl rr4,#(%7FFF - KN)
03F4 8002  
03F6 1404  0000     168   ldl rr4,#(%7FFF - SIZEOF REC)
03FA 7FF7  
03FC 1404  0000     169   ldl rr4,#(%7FFF - back)
             **** ERROR  110
0400 0000  FFFF  
0404 FFFF  
0406 1404  0000     170   ldl rr4,#(%7FFF - fwd)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     171   ldl rr4,#(%7FFF - xdat)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     172   ldl rr4,#(%7FFF - other)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0000     173   ldl rr4,#(%7FFF - 33)
0428 7FDE  
042A 1404  0000     174   ldl rr4,#(%7FFF - 16)
042E 7FEF  
0430 1404  0000     175   ldl rr4,#(%7FFF - 32)
0434 7FDF  
0436 1404  0000     176   ldl rr4,#(%FFFF - 0)
043A FFFF  
043C 1404  0000     177   ldl rr4,#(%FFFF - 1)
0440 FFFE  
0442 1404  0000     178   ldl rr4,#(%FFFF - 5)
0446 FFFA  
0448 1404  0001     179   ldl rr4,#(%FFFF - -5)
044C 0004  
044E 1404  0000     180   ldl rr4,#(%FFFF - %7F)
0452 FF80  
0454 1404  0000     181   ldl rr4,#(%FFFF - %FF)
0458 FF00  
045A 1404  0000     182   ldl rr4,#(%FFFF - %7FFF)
045E 8000  
0460 1404  0000     183   ldl rr4,#(%FFFF - %FFFF)
0464 0000  
0466 1404  0000     184   ldl rr4,#(%FFFF - %8000)
046A 7FFF  
046C 1404  EDCC     185   ldl rr4,#(%FFFF - %12345678)
0470 A987  
0472 1404  0001     186   ldl rr4,#(%FFFF - %FFFFFFFF)
0476 0000  
0478 1404  0000     187   ldl rr4,#(%FFFF - 'A')
047C FFBE  
047E 1404  0000     188   ldl rr4,#(%FFFF - 'AB')
0482 BEBD  
0484 1404  0000     189   ldl rr4,#(%FFFF - K)
0488 FFF8  
048A 1404  0001     190   ldl rr4,#(%FFFF - KN)
048E 0002  
0490 1404  0000     191   ldl rr4,#(%FFFF - SIZEOF REC)
0494 FFF7  
0496 1404  0000     192   ldl rr4,#(%FFFF - back)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     193   ldl rr4,#(%FFFF - fwd)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     194   ldl rr4,#(%FFFF - xdat)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     195   ldl rr4,#(%FFFF - other)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     196   ldl rr4,#(%FFFF - 33)
04C2 FFDE  
04C4 1404  0000     197   ldl rr4,#(%FFFF - 16)
04C8 FFEF  
04CA 1404  0000     198   ldl rr4,#(%FFFF - 32)
04CE FFDF  
04D0 1404  0000     199   ldl rr4,#(%8000 - 0)
04D4 8000  
04D6 1404  0000     200   ldl rr4,#(%8000 - 1)
04DA 7FFF  
04DC 1404  0000     201   ldl rr4,#(%8000 - 5)
04E0 7FFB  
04E2 1404  0000     202   ldl rr4,#(%8000 - -5)
04E6 8005  
04E8 1404  0000     203   ldl rr4,#(%8000 - %7F)
04EC 7F81  
04EE 1404  0000     204   ldl rr4,#(%8000 - %FF)
04F2 7F01  
04F4 1404  0000     205   ldl rr4,#(%8000 - %7FFF)
04F8 0001  
04FA 1404  FFFF     206   ldl rr4,#(%8000 - %FFFF)
04FE 8001  
0500 1404  0000     207   ldl rr4,#(%8000 - %8000)
0504 0000  
0506 1404  EDCC     208   ldl rr4,#(%8000 - %12345678)
050A 2988  
050C 1404  0000     209   ldl rr4,#(%8000 - %FFFFFFFF)
0510 8001  
0512 1404  0000     210   ldl rr4,#(%8000 - 'A')
0516 7FBF  
0518 1404  0000     211   ldl rr4,#(%8000 - 'AB')
051C 3EBE  
051E 1404  0000     212   ldl rr4,#(%8000 - K)
0522 7FF9  
0524 1404  0000     213   ldl rr4,#(%8000 - KN)
0528 8003  
052A 1404  0000     214   ldl rr4,#(%8000 - SIZEOF REC)
052E 7FF8  
0530 1404  0000     215   ldl rr4,#(%8000 - back)
             **** ERROR  110
0534 0000  FFFF  
0538 FFFF  
053A 1404  0000     216   ldl rr4,#(%8000 - fwd)
             **** ERROR  110
053E 0000  FFFF  
0542 FFFF  
0544 1404  0000     217   ldl rr4,#(%8000 - xdat)
             **** ERROR  110
0548 0000  FFFF  
054C FFFF  
054E 1404  0000     218   ldl rr4,#(%8000 - other)
             **** ERROR  110
0552 0000  FFFF  
0556 FFFF  
0558 1404  0000     219   ldl rr4,#(%8000 - 33)
055C 7FDF  
055E 1404  0000     220   ldl rr4,#(%8000 - 16)
0562 7FF0  
0564 1404  0000     221   ldl rr4,#(%8000 - 32)
0568 7FE0  
056A 1404  1234     222   ldl rr4,#(%12345678 - 0)
056E 5678  
0570 1404  1234     223   ldl rr4,#(%12345678 - 1)
0574 5677  
0576 1404  1234     224   ldl rr4,#(%12345678 - 5)
057A 5673  
057C 1404  1234     225   ldl rr4,#(%12345678 - -5)
0580 567D  
0582 1404  1234     226   ldl rr4,#(%12345678 - %7F)
0586 55F9  
0588 1404  1234     227   ldl rr4,#(%12345678 - %FF)
058C 5579  
058E 1404  1233     228   ldl rr4,#(%12345678 - %7FFF)
0592 D679  
0594 1404  1233     229   ldl rr4,#(%12345678 - %FFFF)
0598 5679  
059A 1404  1233     230   ldl rr4,#(%12345678 - %8000)
059E D678  
05A0 1404  0000     231   ldl rr4,#(%12345678 - %12345678)
05A4 0000  
05A6 1404  1234     232   ldl rr4,#(%12345678 - %FFFFFFFF)
05AA 5679  
05AC 1404  1234     233   ldl rr4,#(%12345678 - 'A')
05B0 5637  
05B2 1404  1234     234   ldl rr4,#(%12345678 - 'AB')
05B6 1536  
05B8 1404  1234     235   ldl rr4,#(%12345678 - K)
05BC 5671  
05BE 1404  1234     236   ldl rr4,#(%12345678 - KN)
05C2 567B  
05C4 1404  1234     237   ldl rr4,#(%12345678 - SIZEOF REC)
05C8 5670  
05CA 1404  0000     238   ldl rr4,#(%12345678 - back)
             **** ERROR  110
05CE 0000  FFFF  
05D2 FFFF  
05D4 1404  0000     239   ldl rr4,#(%12345678 - fwd)
             **** ERROR  110
05D8 0000  FFFF  
05DC FFFF  
05DE 1404  0000     240   ldl rr4,#(%12345678 - xdat)
             **** ERROR  110
05E2 0000  FFFF  
05E6 FFFF  
05E8 1404  0000     241   ldl rr4,#(%12345678 - other)
             **** ERROR  110
05EC 0000  FFFF  
05F0 FFFF  
05F2 1404  1234     242   ldl rr4,#(%12345678 - 33)
05F6 5657  
05F8 1404  1234     243   ldl rr4,#(%12345678 - 16)
05FC 5668  
05FE 1404  1234     244   ldl rr4,#(%12345678 - 32)
0602 5658  
0604 1404  FFFF     245   ldl rr4,#(%FFFFFFFF - 0)
0608 FFFF  
060A 1404  FFFF     246   ldl rr4,#(%FFFFFFFF - 1)
060E FFFE  
0610 1404  FFFF     247   ldl rr4,#(%FFFFFFFF - 5)
0614 FFFA  
0616 1404  0000     248   ldl rr4,#(%FFFFFFFF - -5)
061A 0004  
061C 1404  FFFF     249   ldl rr4,#(%FFFFFFFF - %7F)
0620 FF80  
0622 1404  FFFF     250   ldl rr4,#(%FFFFFFFF - %FF)
0626 FF00  
0628 1404  FFFF     251   ldl rr4,#(%FFFFFFFF - %7FFF)
062C 8000  
062E 1404  FFFF     252   ldl rr4,#(%FFFFFFFF - %FFFF)
0632 0000  
0634 1404  FFFF     253   ldl rr4,#(%FFFFFFFF - %8000)
0638 7FFF  
063A 1404  EDCB     254   ldl rr4,#(%FFFFFFFF - %12345678)
063E A987  
0640 1404  0000     255   ldl rr4,#(%FFFFFFFF - %FFFFFFFF)
0644 0000  
0646 1404  FFFF     256   ldl rr4,#(%FFFFFFFF - 'A')
064A FFBE  
064C 1404  FFFF     257   ldl rr4,#(%FFFFFFFF - 'AB')
0650 BEBD  
0652 1404  FFFF     258   ldl rr4,#(%FFFFFFFF - K)
0656 FFF8  
0658 1404  0000     259   ldl rr4,#(%FFFFFFFF - KN)
065C 0002  
065E 1404  FFFF     260   ldl rr4,#(%FFFFFFFF - SIZEOF REC)
0662 FFF7  
0664 1404  0000     261   ldl rr4,#(%FFFFFFFF - back)
             **** ERROR  110
0668 0000  FFFF  
066C FFFF  
066E 1404  0000     262   ldl rr4,#(%FFFFFFFF - fwd)
             **** ERROR  110
0672 0000  FFFF  
0676 FFFF  
0678 1404  0000     263   ldl rr4,#(%FFFFFFFF - xdat)
             **** ERROR  110
067C 0000  FFFF  
0680 FFFF  
0682 1404  0000     264   ldl rr4,#(%FFFFFFFF - other)
             **** ERROR  110
0686 0000  FFFF  
068A FFFF  
068C 1404  FFFF     265   ldl rr4,#(%FFFFFFFF - 33)
0690 FFDE  
0692 1404  FFFF     266   ldl rr4,#(%FFFFFFFF - 16)
0696 FFEF  
0698 1404  FFFF     267   ldl rr4,#(%FFFFFFFF - 32)
069C FFDF  
069E 1404  0000     268   ldl rr4,#('A' - 0)
06A2 0041  
06A4 1404  0000     269   ldl rr4,#('A' - 1)
06A8 0040  
06AA 1404  0000     270   ldl rr4,#('A' - 5)
06AE 003C  
06B0 1404  0000     271   ldl rr4,#('A' - -5)
06B4 0046  
06B6 1404  FFFF     272   ldl rr4,#('A' - %7F)
06BA FFC2  
06BC 1404  FFFF     273   ldl rr4,#('A' - %FF)
06C0 FF42  
06C2 1404  FFFF     274   ldl rr4,#('A' - %7FFF)
06C6 8042  
06C8 1404  FFFF     275   ldl rr4,#('A' - %FFFF)
06CC 0042  
06CE 1404  FFFF     276   ldl rr4,#('A' - %8000)
06D2 8041  
06D4 1404  EDCB     277   ldl rr4,#('A' - %12345678)
06D8 A9C9  
06DA 1404  0000     278   ldl rr4,#('A' - %FFFFFFFF)
06DE 0042  
06E0 1404  0000     279   ldl rr4,#('A' - 'A')
06E4 0000  
06E6 1404  FFFF     280   ldl rr4,#('A' - 'AB')
06EA BEFF  
06EC 1404  0000     281   ldl rr4,#('A' - K)
06F0 003A  
06F2 1404  0000     282   ldl rr4,#('A' - KN)
06F6 0044  
06F8 1404  0000     283   ldl rr4,#('A' - SIZEOF REC)
06FC 0039  
06FE 1404  0000     284   ldl rr4,#('A' - back)
             **** ERROR  110
0702 0000  FFFF  
0706 FFFF  
0708 1404  0000     285   ldl rr4,#('A' - fwd)
             **** ERROR  110
070C 0000  FFFF  
0710 FFFF  
0712 1404  0000     286   ldl rr4,#('A' - xdat)
             **** ERROR  110
0716 0000  FFFF  
071A FFFF  
071C 1404  0000     287   ldl rr4,#('A' - other)
             **** ERROR  110
0720 0000  FFFF  
0724 FFFF  
0726 1404  0000     288   ldl rr4,#('A' - 33)
072A 0020  
072C 1404  0000     289   ldl rr4,#('A' - 16)
0730 0031  
0732 1404  0000     290   ldl rr4,#('A' - 32)
0736 0021  
0738 1404  0000     291   ldl rr4,#('AB' - 0)
073C 4142  
073E 1404  0000     292   ldl rr4,#('AB' - 1)
0742 4141  
0744 1404  0000     293   ldl rr4,#('AB' - 5)
0748 413D  
074A 1404  0000     294   ldl rr4,#('AB' - -5)
074E 4147  
0750 1404  0000     295   ldl rr4,#('AB' - %7F)
0754 40C3  
0756 1404  0000     296   ldl rr4,#('AB' - %FF)
075A 4043  
075C 1404  FFFF     297   ldl rr4,#('AB' - %7FFF)
0760 C143  
0762 1404  FFFF     298   ldl rr4,#('AB' - %FFFF)
0766 4143  
0768 1404  FFFF     299   ldl rr4,#('AB' - %8000)
076C C142  
076E 1404  EDCB     300   ldl rr4,#('AB' - %12345678)
0772 EACA  
0774 1404  0000     301   ldl rr4,#('AB' - %FFFFFFFF)
0778 4143  
077A 1404  0000     302   ldl rr4,#('AB' - 'A')
077E 4101  
0780 1404  0000     303   ldl rr4,#('AB' - 'AB')
0784 0000  
0786 1404  0000     304   ldl rr4,#('AB' - K)
078A 413B  
078C 1404  0000     305   ldl rr4,#('AB' - KN)
0790 4145  
0792 1404  0000     306   ldl rr4,#('AB' - SIZEOF REC)
0796 413A  
0798 1404  0000     307   ldl rr4,#('AB' - back)
             **** ERROR  110
079C 0000  FFFF  
07A0 FFFF  
07A2 1404  0000     308   ldl rr4,#('AB' - fwd)
             **** ERROR  110
07A6 0000  FFFF  
07AA FFFF  
07AC 1404  0000     309   ldl rr4,#('AB' - xdat)
             **** ERROR  110
07B0 0000  FFFF  
07B4 FFFF  
07B6 1404  0000     310   ldl rr4,#('AB' - other)
             **** ERROR  110
07BA 0000  FFFF  
07BE FFFF  
07C0 1404  0000     311   ldl rr4,#('AB' - 33)
07C4 4121  
07C6 1404  0000     312   ldl rr4,#('AB' - 16)
07CA 4132  
07CC 1404  0000     313   ldl rr4,#('AB' - 32)
07D0 4122  
07D2 1404  0000     314   ldl rr4,#(K - 0)
07D6 0007  
07D8 1404  0000     315   ldl rr4,#(K - 1)
07DC 0006  
07DE 1404  0000     316   ldl rr4,#(K - 5)
07E2 0002  
07E4 1404  0000     317   ldl rr4,#(K - -5)
07E8 000C  
07EA 1404  FFFF     318   ldl rr4,#(K - %7F)
07EE FF88  
07F0 1404  FFFF     319   ldl rr4,#(K - %FF)
07F4 FF08  
07F6 1404  FFFF     320   ldl rr4,#(K - %7FFF)
07FA 8008  
07FC 1404  FFFF     321   ldl rr4,#(K - %FFFF)
0800 0008  
0802 1404  FFFF     322   ldl rr4,#(K - %8000)
0806 8007  
0808 1404  EDCB     323   ldl rr4,#(K - %12345678)
080C A98F  
080E 1404  0000     324   ldl rr4,#(K - %FFFFFFFF)
0812 0008  
0814 1404  FFFF     325   ldl rr4,#(K - 'A')
0818 FFC6  
081A 1404  FFFF     326   ldl rr4,#(K - 'AB')
081E BEC5  
0820 1404  0000     327   ldl rr4,#(K - K)
0824 0000  
0826 1404  0000     328   ldl rr4,#(K - KN)
082A 000A  
082C 1404  FFFF     329   ldl rr4,#(K - SIZEOF REC)
0830 FFFF  
0832 1404  0000     330   ldl rr4,#(K - back)
             **** ERROR  110
0836 0000  FFFF  
083A FFFF  
083C 1404  0000     331   ldl rr4,#(K - fwd)
             **** ERROR  110
0840 0000  FFFF  
0844 FFFF  
0846 1404  0000     332   ldl rr4,#(K - xdat)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     333   ldl rr4,#(K - other)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  FFFF     334   ldl rr4,#(K - 33)
085E FFE6  
0860 1404  FFFF     335   ldl rr4,#(K - 16)
0864 FFF7  
0866 1404  FFFF     336   ldl rr4,#(K - 32)
086A FFE7  
086C 1404  FFFF     337   ldl rr4,#(KN - 0)
0870 FFFD  
0872 1404  FFFF     338   ldl rr4,#(KN - 1)
0876 FFFC  
0878 1404  FFFF     339   ldl rr4,#(KN - 5)
087C FFF8  
087E 1404  0000     340   ldl rr4,#(KN - -5)
0882 0002  
0884 1404  FFFF     341   ldl rr4,#(KN - %7F)
0888 FF7E  
088A 1404  FFFF     342   ldl rr4,#(KN - %FF)
088E FEFE  
0890 1404  FFFF     343   ldl rr4,#(KN - %7FFF)
0894 7FFE  
0896 1404  FFFE     344   ldl rr4,#(KN - %FFFF)
089A FFFE  
089C 1404  FFFF     345   ldl rr4,#(KN - %8000)
08A0 7FFD  
08A2 1404  EDCB     346   ldl rr4,#(KN - %12345678)
08A6 A985  
08A8 1404  FFFF     347   ldl rr4,#(KN - %FFFFFFFF)
08AC FFFE  
08AE 1404  FFFF     348   ldl rr4,#(KN - 'A')
08B2 FFBC  
08B4 1404  FFFF     349   ldl rr4,#(KN - 'AB')
08B8 BEBB  
08BA 1404  FFFF     350   ldl rr4,#(KN - K)
08BE FFF6  
08C0 1404  0000     351   ldl rr4,#(KN - KN)
08C4 0000  
08C6 1404  FFFF     352   ldl rr4,#(KN - SIZEOF REC)
08CA FFF5  
08CC 1404  0000     353   ldl rr4,#(KN - back)
             **** ERROR  110
08D0 0000  FFFF  
08D4 FFFF  
08D6 1404  0000     354   ldl rr4,#(KN - fwd)
             **** ERROR  110
08DA 0000  FFFF  
08DE FFFF  
08E0 1404  0000     355   ldl rr4,#(KN - xdat)
             **** ERROR  110
08E4 0000  FFFF  
08E8 FFFF  
08EA 1404  0000     356   ldl rr4,#(KN - other)
             **** ERROR  110
08EE 0000  FFFF  
08F2 FFFF  
08F4 1404  FFFF     357   ldl rr4,#(KN - 33)
08F8 FFDC  
08FA 1404  FFFF     358   ldl rr4,#(KN - 16)
08FE FFED  
0900 1404  FFFF     359   ldl rr4,#(KN - 32)
0904 FFDD  
0906 1404  0000     360   ldl rr4,#(SIZEOF REC - 0)
090A 0008  
090C 1404  0000     361   ldl rr4,#(SIZEOF REC - 1)
0910 0007  
0912 1404  0000     362   ldl rr4,#(SIZEOF REC - 5)
0916 0003  
0918 1404  0000     363   ldl rr4,#(SIZEOF REC - -5)
091C 000D  
091E 1404  FFFF     364   ldl rr4,#(SIZEOF REC - %7F)
0922 FF89  
0924 1404  FFFF     365   ldl rr4,#(SIZEOF REC - %FF)
0928 FF09  
092A 1404  FFFF     366   ldl rr4,#(SIZEOF REC - %7FFF)
092E 8009  
0930 1404  FFFF     367   ldl rr4,#(SIZEOF REC - %FFFF)
0934 0009  
0936 1404  FFFF     368   ldl rr4,#(SIZEOF REC - %8000)
093A 8008  
093C 1404  EDCB     369   ldl rr4,#(SIZEOF REC - %12345678)
0940 A990  
0942 1404  0000     370   ldl rr4,#(SIZEOF REC - %FFFFFFFF)
0946 0009  
0948 1404  FFFF     371   ldl rr4,#(SIZEOF REC - 'A')
094C FFC7  
094E 1404  FFFF     372   ldl rr4,#(SIZEOF REC - 'AB')
0952 BEC6  
0954 1404  0000     373   ldl rr4,#(SIZEOF REC - K)
0958 0001  
095A 1404  0000     374   ldl rr4,#(SIZEOF REC - KN)
095E 000B  
0960 1404  0000     375   ldl rr4,#(SIZEOF REC - SIZEOF REC)
0964 0000  
0966 1404  0000     376   ldl rr4,#(SIZEOF REC - back)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     377   ldl rr4,#(SIZEOF REC - fwd)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     378   ldl rr4,#(SIZEOF REC - xdat)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     379   ldl rr4,#(SIZEOF REC - other)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  FFFF     380   ldl rr4,#(SIZEOF REC - 33)
0992 FFE7  
0994 1404  FFFF     381   ldl rr4,#(SIZEOF REC - 16)
0998 FFF8  
099A 1404  FFFF     382   ldl rr4,#(SIZEOF REC - 32)
099E FFE8  
09A0 1404  0000     383   ldl rr4,#(back - 0)
09A4 0000' 
09A6 1404  0000     384   ldl rr4,#(back - 1)
09AA FFFF' 
09AC 1404  0000     385   ldl rr4,#(back - 5)
09B0 FFFB' 
09B2 1404  0000     386   ldl rr4,#(back - -5)
09B6 0005' 
09B8 1404  0000     387   ldl rr4,#(back - %7F)
09BC FF81' 
09BE 1404  0000     388   ldl rr4,#(back - %FF)
09C2 FF01' 
09C4 1404  0000     389   ldl rr4,#(back - %7FFF)
09C8 8001' 
09CA 1404  0000     390   ldl rr4,#(back - %FFFF)
09CE 0001' 
09D0 1404  0000     391   ldl rr4,#(back - %8000)
09D4 8000' 
09D6 1404  0000     392   ldl rr4,#(back - %12345678)
09DA A988' 
09DC 1404  0000     393   ldl rr4,#(back - %FFFFFFFF)
09E0 0001' 
09E2 1404  0000     394   ldl rr4,#(back - 'A')
09E6 FFBF' 
09E8 1404  0000     395   ldl rr4,#(back - 'AB')
09EC BEBE' 
09EE 1404  0000     396   ldl rr4,#(back - K)
09F2 FFF9' 
09F4 1404  0000     397   ldl rr4,#(back - KN)
09F8 0003' 
09FA 1404  0000     398   ldl rr4,#(back - SIZEOF REC)
09FE FFF8' 
0A00 1404  0000     399   ldl rr4,#(back - back)
0A04 0000  
0A06 1404  FFFF     400   ldl rr4,#(back - fwd)
0A0A F39A  
0A0C 1404  0000     401   ldl rr4,#(back - xdat)
0A10 0000' 
0A12 1404  0000     402   ldl rr4,#(back - other)
0A16 0000  
0A18 1404  0000     403   ldl rr4,#(back - 33)
0A1C FFDF' 
0A1E 1404  0000     404   ldl rr4,#(back - 16)
0A22 FFF0' 
0A24 1404  0000     405   ldl rr4,#(back - 32)
0A28 FFE0' 
0A2A 1404  0000     406   ldl rr4,#(fwd - 0)
0A2E 0C66' 
0A30 1404  0000     407   ldl rr4,#(fwd - 1)
0A34 0C65' 
0A36 1404  0000     408   ldl rr4,#(fwd - 5)
0A3A 0C61' 
0A3C 1404  0000     409   ldl rr4,#(fwd - -5)
0A40 0C6B' 
0A42 1404  0000     410   ldl rr4,#(fwd - %7F)
0A46 0BE7' 
0A48 1404  0000     411   ldl rr4,#(fwd - %FF)
0A4C 0B67' 
0A4E 1404  0000     412   ldl rr4,#(fwd - %7FFF)
0A52 8C67' 
0A54 1404  0000     413   ldl rr4,#(fwd - %FFFF)
0A58 0C67' 
0A5A 1404  0000     414   ldl rr4,#(fwd - %8000)
0A5E 8C66' 
0A60 1404  0000     415   ldl rr4,#(fwd - %12345678)
0A64 B5EE' 
0A66 1404  0000     416   ldl rr4,#(fwd - %FFFFFFFF)
0A6A 0C67' 
0A6C 1404  0000     417   ldl rr4,#(fwd - 'A')
0A70 0C25' 
0A72 1404  0000     418   ldl rr4,#(fwd - 'AB')
0A76 CB24' 
0A78 1404  0000     419   ldl rr4,#(fwd - K)
0A7C 0C5F' 
0A7E 1404  0000     420   ldl rr4,#(fwd - KN)
0A82 0C69' 
0A84 1404  0000     421   ldl rr4,#(fwd - SIZEOF REC)
0A88 0C5E' 
0A8A 1404  0000     422   ldl rr4,#(fwd - back)
0A8E 0C66  
0A90 1404  0000     423   ldl rr4,#(fwd - fwd)
0A94 0000  
0A96 1404  0000     424   ldl rr4,#(fwd - xdat)
0A9A 0C66' 
0A9C 1404  0000     425   ldl rr4,#(fwd - other)
0AA0 0C66  
0AA2 1404  0000     426   ldl rr4,#(fwd - 33)
0AA6 0C45' 
0AA8 1404  0000     427   ldl rr4,#(fwd - 16)
0AAC 0C56' 
0AAE 1404  0000     428   ldl rr4,#(fwd - 32)
0AB2 0C46' 
0AB4 1404  0000     429   ldl rr4,#(xdat - 0)
0AB8 0003  
0ABA 1404  FFFF     430   ldl rr4,#(xdat - 1)
0ABE 0003  
0AC0 1404  FFFB     431   ldl rr4,#(xdat - 5)
0AC4 0003  
0AC6 1404  0005     432   ldl rr4,#(xdat - -5)
0ACA 0003  
0ACC 1404  FF81     433   ldl rr4,#(xdat - %7F)
0AD0 0003  
0AD2 1404  FF01     434   ldl rr4,#(xdat - %FF)
0AD6 0003  
0AD8 1404  8001     435   ldl rr4,#(xdat - %7FFF)
0ADC 0003  
0ADE 1404  0001     436   ldl rr4,#(xdat - %FFFF)
0AE2 0003  
0AE4 1404  8000     437   ldl rr4,#(xdat - %8000)
0AE8 0003  
0AEA 1404  A988     438   ldl rr4,#(xdat - %12345678)
0AEE 0003  
0AF0 1404  0001     439   ldl rr4,#(xdat - %FFFFFFFF)
0AF4 0003  
0AF6 1404  FFBF     440   ldl rr4,#(xdat - 'A')
0AFA 0003  
0AFC 1404  BEBE     441   ldl rr4,#(xdat - 'AB')
0B00 0003  
0B02 1404  FFF9     442   ldl rr4,#(xdat - K)
0B06 0003  
0B08 1404  0003     443   ldl rr4,#(xdat - KN)
0B0C 0003  
0B0E 1404  FFF8     444   ldl rr4,#(xdat - SIZEOF REC)
0B12 0003  
0B14 1404  0000     445   ldl rr4,#(xdat - back)
             **** ERROR  110
0B18 0000  FFFF  
0B1C FFFF  
0B1E 1404  0000     446   ldl rr4,#(xdat - fwd)
             **** ERROR  110
0B22 0000  FFFF  
0B26 FFFF  
0B28 1404  0000     447   ldl rr4,#(xdat - xdat)
             **** ERROR  110
0B2C 0000  FFFF  
0B30 FFFF  
0B32 1404  0000     448   ldl rr4,#(xdat - other)
             **** ERROR  110
0B36 0000  FFFF  
0B3A FFFF  
0B3C 1404  FFDF     449   ldl rr4,#(xdat - 33)
0B40 0003  
0B42 1404  FFF0     450   ldl rr4,#(xdat - 16)
0B46 0003  
0B48 1404  FFE0     451   ldl rr4,#(xdat - 32)
0B4C 0003  
0B4E 1404  0000     452   ldl rr4,#(other - 0)
0B52 0000' 
0B54 1404  0000     453   ldl rr4,#(other - 1)
0B58 FFFF' 
0B5A 1404  0000     454   ldl rr4,#(other - 5)
0B5E FFFB' 
0B60 1404  0000     455   ldl rr4,#(other - -5)
0B64 0005' 
0B66 1404  0000     456   ldl rr4,#(other - %7F)
0B6A FF81' 
0B6C 1404  0000     457   ldl rr4,#(other - %FF)
0B70 FF01' 
0B72 1404  0000     458   ldl rr4,#(other - %7FFF)
0B76 8001' 
0B78 1404  0000     459   ldl rr4,#(other - %FFFF)
0B7C 0001' 
0B7E 1404  0000     460   ldl rr4,#(other - %8000)
0B82 8000' 
0B84 1404  0000     461   ldl rr4,#(other - %12345678)
0B88 A988' 
0B8A 1404  0000     462   ldl rr4,#(other - %FFFFFFFF)
0B8E 0001' 
0B90 1404  0000     463   ldl rr4,#(other - 'A')
0B94 FFBF' 
0B96 1404  0000     464   ldl rr4,#(other - 'AB')
0B9A BEBE' 
0B9C 1404  0000     465   ldl rr4,#(other - K)
0BA0 FFF9' 
0BA2 1404  0000     466   ldl rr4,#(other - KN)
0BA6 0003' 
0BA8 1404  0000     467   ldl rr4,#(other - SIZEOF REC)
0BAC FFF8' 
0BAE 1404  0000     468   ldl rr4,#(other - back)
0BB2 0000  
0BB4 1404  FFFF     469   ldl rr4,#(other - fwd)
0BB8 F39A  
0BBA 1404  0000     470   ldl rr4,#(other - xdat)
0BBE 0000' 
0BC0 1404  0000     471   ldl rr4,#(other - other)
0BC4 0000  
0BC6 1404  0000     472   ldl rr4,#(other - 33)
0BCA FFDF' 
0BCC 1404  0000     473   ldl rr4,#(other - 16)
0BD0 FFF0' 
0BD2 1404  0000     474   ldl rr4,#(other - 32)
0BD6 FFE0' 
0BD8 1404  0000     475   ldl rr4,#(33 - 0)
0BDC 0021  
0BDE 1404  0000     476   ldl rr4,#(33 - 1)
0BE2 0020  
0BE4 1404  0000     477   ldl rr4,#(33 - 5)
0BE8 001C  
0BEA 1404  0000     478   ldl rr4,#(33 - -5)
0BEE 0026  
0BF0 1404  FFFF     479   ldl rr4,#(33 - %7F)
0BF4 FFA2  
0BF6 1404  FFFF     480   ldl rr4,#(33 - %FF)
0BFA FF22  
0BFC 1404  FFFF     481   ldl rr4,#(33 - %7FFF)
0C00 8022  
0C02 1404  FFFF     482   ldl rr4,#(33 - %FFFF)
0C06 0022  
0C08 1404  FFFF     483   ldl rr4,#(33 - %8000)
0C0C 8021  
0C0E 1404  EDCB     484   ldl rr4,#(33 - %12345678)
0C12 A9A9  
0C14 1404  0000     485   ldl rr4,#(33 - %FFFFFFFF)
0C18 0022  
0C1A 1404  FFFF     486   ldl rr4,#(33 - 'A')
0C1E FFE0  
0C20 1404  FFFF     487   ldl rr4,#(33 - 'AB')
0C24 BEDF  
0C26 1404  0000     488   ldl rr4,#(33 - K)
0C2A 001A  
0C2C 1404  0000     489   ldl rr4,#(33 - KN)
0C30 0024  
0C32 1404  0000     490   ldl rr4,#(33 - SIZEOF REC)
0C36 0019  
0C38 1404  0000     491   ldl rr4,#(33 - back)
             **** ERROR  110
0C3C 0000  FFFF  
0C40 FFFF  
0C42 1404  0000     492   ldl rr4,#(33 - fwd)
             **** ERROR  110
0C46 0000  FFFF  
0C4A FFFF  
0C4C 1404  0000     493   ldl rr4,#(33 - xdat)
             **** ERROR  110
0C50 0000  FFFF  
0C54 FFFF  
0C56 1404  0000     494   ldl rr4,#(33 - other)
             **** ERROR  110
0C5A 0000  FFFF  
0C5E FFFF  
0C60 1404  0000     495   ldl rr4,#(33 - 33)
0C64 0000  
0C66 1404  0000     496   ldl rr4,#(33 - 16)
0C6A 0011  
0C6C 1404  0000     497   ldl rr4,#(33 - 32)
0C70 0001  
0C72 1404  0000     498   ldl rr4,#(16 - 0)
0C76 0010  
0C78 1404  0000     499   ldl rr4,#(16 - 1)
0C7C 000F  
0C7E 1404  0000     500   ldl rr4,#(16 - 5)
0C82 000B  
0C84 1404  0000     501   ldl rr4,#(16 - -5)
0C88 0015  
0C8A 1404  FFFF     502   ldl rr4,#(16 - %7F)
0C8E FF91  
0C90 1404  FFFF     503   ldl rr4,#(16 - %FF)
0C94 FF11  
0C96 1404  FFFF     504   ldl rr4,#(16 - %7FFF)
0C9A 8011  
0C9C 1404  FFFF     505   ldl rr4,#(16 - %FFFF)
0CA0 0011  
0CA2 1404  FFFF     506   ldl rr4,#(16 - %8000)
0CA6 8010  
0CA8 1404  EDCB     507   ldl rr4,#(16 - %12345678)
0CAC A998  
0CAE 1404  0000     508   ldl rr4,#(16 - %FFFFFFFF)
0CB2 0011  
0CB4 1404  FFFF     509   ldl rr4,#(16 - 'A')
0CB8 FFCF  
0CBA 1404  FFFF     510   ldl rr4,#(16 - 'AB')
0CBE BECE  
0CC0 1404  0000     511   ldl rr4,#(16 - K)
0CC4 0009  
0CC6 1404  0000     512   ldl rr4,#(16 - KN)
0CCA 0013  
0CCC 1404  0000     513   ldl rr4,#(16 - SIZEOF REC)
0CD0 0008  
0CD2 1404  0000     514   ldl rr4,#(16 - back)
             **** ERROR  110
0CD6 0000  FFFF  
0CDA FFFF  
0CDC 1404  0000     515   ldl rr4,#(16 - fwd)
             **** ERROR  110
0CE0 0000  FFFF  
0CE4 FFFF  
0CE6 1404  0000     516   ldl rr4,#(16 - xdat)
             **** ERROR  110
0CEA 0000  FFFF  
0CEE FFFF  
0CF0 1404  0000     517   ldl rr4,#(16 - other)
             **** ERROR  110
0CF4 0000  FFFF  
0CF8 FFFF  
0CFA 1404  FFFF     518   ldl rr4,#(16 - 33)
0CFE FFEF  
0D00 1404  0000     519   ldl rr4,#(16 - 16)
0D04 0000  
0D06 1404  FFFF     520   ldl rr4,#(16 - 32)
0D0A FFF0  
0D0C 1404  0000     521   ldl rr4,#(32 - 0)
0D10 0020  
0D12 1404  0000     522   ldl rr4,#(32 - 1)
0D16 001F  
0D18 1404  0000     523   ldl rr4,#(32 - 5)
0D1C 001B  
0D1E 1404  0000     524   ldl rr4,#(32 - -5)
0D22 0025  
0D24 1404  FFFF     525   ldl rr4,#(32 - %7F)
0D28 FFA1  
0D2A 1404  FFFF     526   ldl rr4,#(32 - %FF)
0D2E FF21  
0D30 1404  FFFF     527   ldl rr4,#(32 - %7FFF)
0D34 8021  
0D36 1404  FFFF     528   ldl rr4,#(32 - %FFFF)
0D3A 0021  
0D3C 1404  FFFF     529   ldl rr4,#(32 - %8000)
0D40 8020  
0D42 1404  EDCB     530   ldl rr4,#(32 - %12345678)
0D46 A9A8  
0D48 1404  0000     531   ldl rr4,#(32 - %FFFFFFFF)
0D4C 0021  
0D4E 1404  FFFF     532   ldl rr4,#(32 - 'A')
0D52 FFDF  
0D54 1404  FFFF     533   ldl rr4,#(32 - 'AB')
0D58 BEDE  
0D5A 1404  0000     534   ldl rr4,#(32 - K)
0D5E 0019  
0D60 1404  0000     535   ldl rr4,#(32 - KN)
0D64 0023  
0D66 1404  0000     536   ldl rr4,#(32 - SIZEOF REC)
0D6A 0018  
0D6C 1404  0000     537   ldl rr4,#(32 - back)
             **** ERROR  110
0D70 0000  FFFF  
0D74 FFFF  
0D76 1404  0000     538   ldl rr4,#(32 - fwd)
             **** ERROR  110
0D7A 0000  FFFF  
0D7E FFFF  
0D80 1404  0000     539   ldl rr4,#(32 - xdat)
             **** ERROR  110
0D84 0000  FFFF  
0D88 FFFF  
0D8A 1404  0000     540   ldl rr4,#(32 - other)
             **** ERROR  110
0D8E 0000  FFFF  
0D92 FFFF  
0D94 1404  FFFF     541   ldl rr4,#(32 - 33)
0D98 FFFF  
0D9A 1404  0000     542   ldl rr4,#(32 - 16)
0D9E 0010  
0DA0 1404  0000     543   ldl rr4,#(32 - 32)
0DA4 0000  
                    544 fwd:
0DA6 9E08           545   ret
0C68                546 END tproc
                    547 END t

  80 errors
Assembly complete
