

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
0000 1404  0000      15   ldl rr4,#(0 LAND 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 LAND 1)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 LAND 5)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 LAND -5)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 LAND %7F)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 LAND %FF)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 LAND %7FFF)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 LAND %FFFF)
002E 0000  
0030 1404  0000      23   ldl rr4,#(0 LAND %8000)
0034 0000  
0036 1404  0000      24   ldl rr4,#(0 LAND %12345678)
003A 0000  
003C 1404  0000      25   ldl rr4,#(0 LAND %FFFFFFFF)
0040 0000  
0042 1404  0000      26   ldl rr4,#(0 LAND 'A')
0046 0000  
0048 1404  0000      27   ldl rr4,#(0 LAND 'AB')
004C 0000  
004E 1404  0000      28   ldl rr4,#(0 LAND K)
0052 0000  
0054 1404  0000      29   ldl rr4,#(0 LAND KN)
0058 0000  
005A 1404  0000      30   ldl rr4,#(0 LAND SIZEOF REC)
005E 0000  
0060 1404  0000      31   ldl rr4,#(0 LAND back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(0 LAND fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(0 LAND xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(0 LAND other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  0000      35   ldl rr4,#(0 LAND 33)
008C 0000  
008E 1404  0000      36   ldl rr4,#(0 LAND 16)
0092 0000  
0094 1404  0000      37   ldl rr4,#(0 LAND 32)
0098 0000  
009A 1404  0000      38   ldl rr4,#(1 LAND 0)
009E 0000  
00A0 1404  0000      39   ldl rr4,#(1 LAND 1)
00A4 0001  
00A6 1404  0000      40   ldl rr4,#(1 LAND 5)
00AA 0001  
00AC 1404  0000      41   ldl rr4,#(1 LAND -5)
00B0 0001  
00B2 1404  0000      42   ldl rr4,#(1 LAND %7F)
00B6 0001  
00B8 1404  0000      43   ldl rr4,#(1 LAND %FF)
00BC 0001  
00BE 1404  0000      44   ldl rr4,#(1 LAND %7FFF)
00C2 0001  
00C4 1404  0000      45   ldl rr4,#(1 LAND %FFFF)
00C8 0001  
00CA 1404  0000      46   ldl rr4,#(1 LAND %8000)
00CE 0000  
00D0 1404  0000      47   ldl rr4,#(1 LAND %12345678)
00D4 0000  
00D6 1404  0000      48   ldl rr4,#(1 LAND %FFFFFFFF)
00DA 0001  
00DC 1404  0000      49   ldl rr4,#(1 LAND 'A')
00E0 0001  
00E2 1404  0000      50   ldl rr4,#(1 LAND 'AB')
00E6 0000  
00E8 1404  0000      51   ldl rr4,#(1 LAND K)
00EC 0001  
00EE 1404  0000      52   ldl rr4,#(1 LAND KN)
00F2 0001  
00F4 1404  0000      53   ldl rr4,#(1 LAND SIZEOF REC)
00F8 0000  
00FA 1404  0000      54   ldl rr4,#(1 LAND back)
             **** ERROR  110
00FE 0000  FFFF  
0102 FFFF  
0104 1404  0000      55   ldl rr4,#(1 LAND fwd)
             **** ERROR  110
0108 0000  FFFF  
010C FFFF  
010E 1404  0000      56   ldl rr4,#(1 LAND xdat)
             **** ERROR  110
0112 0000  FFFF  
0116 FFFF  
0118 1404  0000      57   ldl rr4,#(1 LAND other)
             **** ERROR  110
011C 0000  FFFF  
0120 FFFF  
0122 1404  0000      58   ldl rr4,#(1 LAND 33)
0126 0001  
0128 1404  0000      59   ldl rr4,#(1 LAND 16)
012C 0000  
012E 1404  0000      60   ldl rr4,#(1 LAND 32)
0132 0000  
0134 1404  0000      61   ldl rr4,#(5 LAND 0)
0138 0000  
013A 1404  0000      62   ldl rr4,#(5 LAND 1)
013E 0001  
0140 1404  0000      63   ldl rr4,#(5 LAND 5)
0144 0005  
0146 1404  0000      64   ldl rr4,#(5 LAND -5)
014A 0001  
014C 1404  0000      65   ldl rr4,#(5 LAND %7F)
0150 0005  
0152 1404  0000      66   ldl rr4,#(5 LAND %FF)
0156 0005  
0158 1404  0000      67   ldl rr4,#(5 LAND %7FFF)
015C 0005  
015E 1404  0000      68   ldl rr4,#(5 LAND %FFFF)
0162 0005  
0164 1404  0000      69   ldl rr4,#(5 LAND %8000)
0168 0000  
016A 1404  0000      70   ldl rr4,#(5 LAND %12345678)
016E 0000  
0170 1404  0000      71   ldl rr4,#(5 LAND %FFFFFFFF)
0174 0005  
0176 1404  0000      72   ldl rr4,#(5 LAND 'A')
017A 0001  
017C 1404  0000      73   ldl rr4,#(5 LAND 'AB')
0180 0000  
0182 1404  0000      74   ldl rr4,#(5 LAND K)
0186 0005  
0188 1404  0000      75   ldl rr4,#(5 LAND KN)
018C 0005  
018E 1404  0000      76   ldl rr4,#(5 LAND SIZEOF REC)
0192 0000  
0194 1404  0000      77   ldl rr4,#(5 LAND back)
             **** ERROR  110
0198 0000  FFFF  
019C FFFF  
019E 1404  0000      78   ldl rr4,#(5 LAND fwd)
             **** ERROR  110
01A2 0000  FFFF  
01A6 FFFF  
01A8 1404  0000      79   ldl rr4,#(5 LAND xdat)
             **** ERROR  110
01AC 0000  FFFF  
01B0 FFFF  
01B2 1404  0000      80   ldl rr4,#(5 LAND other)
             **** ERROR  110
01B6 0000  FFFF  
01BA FFFF  
01BC 1404  0000      81   ldl rr4,#(5 LAND 33)
01C0 0001  
01C2 1404  0000      82   ldl rr4,#(5 LAND 16)
01C6 0000  
01C8 1404  0000      83   ldl rr4,#(5 LAND 32)
01CC 0000  
01CE 1404  0000      84   ldl rr4,#(-5 LAND 0)
01D2 0000  
01D4 1404  0000      85   ldl rr4,#(-5 LAND 1)
01D8 0001  
01DA 1404  0000      86   ldl rr4,#(-5 LAND 5)
01DE 0001  
01E0 1404  FFFF      87   ldl rr4,#(-5 LAND -5)
01E4 FFFB  
01E6 1404  0000      88   ldl rr4,#(-5 LAND %7F)
01EA 007B  
01EC 1404  0000      89   ldl rr4,#(-5 LAND %FF)
01F0 00FB  
01F2 1404  0000      90   ldl rr4,#(-5 LAND %7FFF)
01F6 7FFB  
01F8 1404  0000      91   ldl rr4,#(-5 LAND %FFFF)
01FC FFFB  
01FE 1404  0000      92   ldl rr4,#(-5 LAND %8000)
0202 8000  
0204 1404  1234      93   ldl rr4,#(-5 LAND %12345678)
0208 5678  
020A 1404  FFFF      94   ldl rr4,#(-5 LAND %FFFFFFFF)
020E FFFB  
0210 1404  0000      95   ldl rr4,#(-5 LAND 'A')
0214 0041  
0216 1404  0000      96   ldl rr4,#(-5 LAND 'AB')
021A 4142  
021C 1404  0000      97   ldl rr4,#(-5 LAND K)
0220 0003  
0222 1404  FFFF      98   ldl rr4,#(-5 LAND KN)
0226 FFF9  
0228 1404  0000      99   ldl rr4,#(-5 LAND SIZEOF REC)
022C 0008  
022E 1404  0000     100   ldl rr4,#(-5 LAND back)
             **** ERROR  110
0232 0000  FFFF  
0236 FFFF  
0238 1404  0000     101   ldl rr4,#(-5 LAND fwd)
             **** ERROR  110
023C 0000  FFFF  
0240 FFFF  
0242 1404  0000     102   ldl rr4,#(-5 LAND xdat)
             **** ERROR  110
0246 0000  FFFF  
024A FFFF  
024C 1404  0000     103   ldl rr4,#(-5 LAND other)
             **** ERROR  110
0250 0000  FFFF  
0254 FFFF  
0256 1404  0000     104   ldl rr4,#(-5 LAND 33)
025A 0021  
025C 1404  0000     105   ldl rr4,#(-5 LAND 16)
0260 0010  
0262 1404  0000     106   ldl rr4,#(-5 LAND 32)
0266 0020  
0268 1404  0000     107   ldl rr4,#(%7F LAND 0)
026C 0000  
026E 1404  0000     108   ldl rr4,#(%7F LAND 1)
0272 0001  
0274 1404  0000     109   ldl rr4,#(%7F LAND 5)
0278 0005  
027A 1404  0000     110   ldl rr4,#(%7F LAND -5)
027E 007B  
0280 1404  0000     111   ldl rr4,#(%7F LAND %7F)
0284 007F  
0286 1404  0000     112   ldl rr4,#(%7F LAND %FF)
028A 007F  
028C 1404  0000     113   ldl rr4,#(%7F LAND %7FFF)
0290 007F  
0292 1404  0000     114   ldl rr4,#(%7F LAND %FFFF)
0296 007F  
0298 1404  0000     115   ldl rr4,#(%7F LAND %8000)
029C 0000  
029E 1404  0000     116   ldl rr4,#(%7F LAND %12345678)
02A2 0078  
02A4 1404  0000     117   ldl rr4,#(%7F LAND %FFFFFFFF)
02A8 007F  
02AA 1404  0000     118   ldl rr4,#(%7F LAND 'A')
02AE 0041  
02B0 1404  0000     119   ldl rr4,#(%7F LAND 'AB')
02B4 0042  
02B6 1404  0000     120   ldl rr4,#(%7F LAND K)
02BA 0007  
02BC 1404  0000     121   ldl rr4,#(%7F LAND KN)
02C0 007D  
02C2 1404  0000     122   ldl rr4,#(%7F LAND SIZEOF REC)
02C6 0008  
02C8 1404  0000     123   ldl rr4,#(%7F LAND back)
             **** ERROR  110
02CC 0000  FFFF  
02D0 FFFF  
02D2 1404  0000     124   ldl rr4,#(%7F LAND fwd)
             **** ERROR  110
02D6 0000  FFFF  
02DA FFFF  
02DC 1404  0000     125   ldl rr4,#(%7F LAND xdat)
             **** ERROR  110
02E0 0000  FFFF  
02E4 FFFF  
02E6 1404  0000     126   ldl rr4,#(%7F LAND other)
             **** ERROR  110
02EA 0000  FFFF  
02EE FFFF  
02F0 1404  0000     127   ldl rr4,#(%7F LAND 33)
02F4 0021  
02F6 1404  0000     128   ldl rr4,#(%7F LAND 16)
02FA 0010  
02FC 1404  0000     129   ldl rr4,#(%7F LAND 32)
0300 0020  
0302 1404  0000     130   ldl rr4,#(%FF LAND 0)
0306 0000  
0308 1404  0000     131   ldl rr4,#(%FF LAND 1)
030C 0001  
030E 1404  0000     132   ldl rr4,#(%FF LAND 5)
0312 0005  
0314 1404  0000     133   ldl rr4,#(%FF LAND -5)
0318 00FB  
031A 1404  0000     134   ldl rr4,#(%FF LAND %7F)
031E 007F  
0320 1404  0000     135   ldl rr4,#(%FF LAND %FF)
0324 00FF  
0326 1404  0000     136   ldl rr4,#(%FF LAND %7FFF)
032A 00FF  
032C 1404  0000     137   ldl rr4,#(%FF LAND %FFFF)
0330 00FF  
0332 1404  0000     138   ldl rr4,#(%FF LAND %8000)
0336 0000  
0338 1404  0000     139   ldl rr4,#(%FF LAND %12345678)
033C 0078  
033E 1404  0000     140   ldl rr4,#(%FF LAND %FFFFFFFF)
0342 00FF  
0344 1404  0000     141   ldl rr4,#(%FF LAND 'A')
0348 0041  
034A 1404  0000     142   ldl rr4,#(%FF LAND 'AB')
034E 0042  
0350 1404  0000     143   ldl rr4,#(%FF LAND K)
0354 0007  
0356 1404  0000     144   ldl rr4,#(%FF LAND KN)
035A 00FD  
035C 1404  0000     145   ldl rr4,#(%FF LAND SIZEOF REC)
0360 0008  
0362 1404  0000     146   ldl rr4,#(%FF LAND back)
             **** ERROR  110
0366 0000  FFFF  
036A FFFF  
036C 1404  0000     147   ldl rr4,#(%FF LAND fwd)
             **** ERROR  110
0370 0000  FFFF  
0374 FFFF  
0376 1404  0000     148   ldl rr4,#(%FF LAND xdat)
             **** ERROR  110
037A 0000  FFFF  
037E FFFF  
0380 1404  0000     149   ldl rr4,#(%FF LAND other)
             **** ERROR  110
0384 0000  FFFF  
0388 FFFF  
038A 1404  0000     150   ldl rr4,#(%FF LAND 33)
038E 0021  
0390 1404  0000     151   ldl rr4,#(%FF LAND 16)
0394 0010  
0396 1404  0000     152   ldl rr4,#(%FF LAND 32)
039A 0020  
039C 1404  0000     153   ldl rr4,#(%7FFF LAND 0)
03A0 0000  
03A2 1404  0000     154   ldl rr4,#(%7FFF LAND 1)
03A6 0001  
03A8 1404  0000     155   ldl rr4,#(%7FFF LAND 5)
03AC 0005  
03AE 1404  0000     156   ldl rr4,#(%7FFF LAND -5)
03B2 7FFB  
03B4 1404  0000     157   ldl rr4,#(%7FFF LAND %7F)
03B8 007F  
03BA 1404  0000     158   ldl rr4,#(%7FFF LAND %FF)
03BE 00FF  
03C0 1404  0000     159   ldl rr4,#(%7FFF LAND %7FFF)
03C4 7FFF  
03C6 1404  0000     160   ldl rr4,#(%7FFF LAND %FFFF)
03CA 7FFF  
03CC 1404  0000     161   ldl rr4,#(%7FFF LAND %8000)
03D0 0000  
03D2 1404  0000     162   ldl rr4,#(%7FFF LAND %12345678)
03D6 5678  
03D8 1404  0000     163   ldl rr4,#(%7FFF LAND %FFFFFFFF)
03DC 7FFF  
03DE 1404  0000     164   ldl rr4,#(%7FFF LAND 'A')
03E2 0041  
03E4 1404  0000     165   ldl rr4,#(%7FFF LAND 'AB')
03E8 4142  
03EA 1404  0000     166   ldl rr4,#(%7FFF LAND K)
03EE 0007  
03F0 1404  0000     167   ldl rr4,#(%7FFF LAND KN)
03F4 7FFD  
03F6 1404  0000     168   ldl rr4,#(%7FFF LAND SIZEOF REC)
03FA 0008  
03FC 1404  0000     169   ldl rr4,#(%7FFF LAND back)
             **** ERROR  110
0400 0000  FFFF  
0404 FFFF  
0406 1404  0000     170   ldl rr4,#(%7FFF LAND fwd)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     171   ldl rr4,#(%7FFF LAND xdat)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     172   ldl rr4,#(%7FFF LAND other)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0000     173   ldl rr4,#(%7FFF LAND 33)
0428 0021  
042A 1404  0000     174   ldl rr4,#(%7FFF LAND 16)
042E 0010  
0430 1404  0000     175   ldl rr4,#(%7FFF LAND 32)
0434 0020  
0436 1404  0000     176   ldl rr4,#(%FFFF LAND 0)
043A 0000  
043C 1404  0000     177   ldl rr4,#(%FFFF LAND 1)
0440 0001  
0442 1404  0000     178   ldl rr4,#(%FFFF LAND 5)
0446 0005  
0448 1404  0000     179   ldl rr4,#(%FFFF LAND -5)
044C FFFB  
044E 1404  0000     180   ldl rr4,#(%FFFF LAND %7F)
0452 007F  
0454 1404  0000     181   ldl rr4,#(%FFFF LAND %FF)
0458 00FF  
045A 1404  0000     182   ldl rr4,#(%FFFF LAND %7FFF)
045E 7FFF  
0460 1404  0000     183   ldl rr4,#(%FFFF LAND %FFFF)
0464 FFFF  
0466 1404  0000     184   ldl rr4,#(%FFFF LAND %8000)
046A 8000  
046C 1404  0000     185   ldl rr4,#(%FFFF LAND %12345678)
0470 5678  
0472 1404  0000     186   ldl rr4,#(%FFFF LAND %FFFFFFFF)
0476 FFFF  
0478 1404  0000     187   ldl rr4,#(%FFFF LAND 'A')
047C 0041  
047E 1404  0000     188   ldl rr4,#(%FFFF LAND 'AB')
0482 4142  
0484 1404  0000     189   ldl rr4,#(%FFFF LAND K)
0488 0007  
048A 1404  0000     190   ldl rr4,#(%FFFF LAND KN)
048E FFFD  
0490 1404  0000     191   ldl rr4,#(%FFFF LAND SIZEOF REC)
0494 0008  
0496 1404  0000     192   ldl rr4,#(%FFFF LAND back)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     193   ldl rr4,#(%FFFF LAND fwd)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     194   ldl rr4,#(%FFFF LAND xdat)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     195   ldl rr4,#(%FFFF LAND other)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     196   ldl rr4,#(%FFFF LAND 33)
04C2 0021  
04C4 1404  0000     197   ldl rr4,#(%FFFF LAND 16)
04C8 0010  
04CA 1404  0000     198   ldl rr4,#(%FFFF LAND 32)
04CE 0020  
04D0 1404  0000     199   ldl rr4,#(%8000 LAND 0)
04D4 0000  
04D6 1404  0000     200   ldl rr4,#(%8000 LAND 1)
04DA 0000  
04DC 1404  0000     201   ldl rr4,#(%8000 LAND 5)
04E0 0000  
04E2 1404  0000     202   ldl rr4,#(%8000 LAND -5)
04E6 8000  
04E8 1404  0000     203   ldl rr4,#(%8000 LAND %7F)
04EC 0000  
04EE 1404  0000     204   ldl rr4,#(%8000 LAND %FF)
04F2 0000  
04F4 1404  0000     205   ldl rr4,#(%8000 LAND %7FFF)
04F8 0000  
04FA 1404  0000     206   ldl rr4,#(%8000 LAND %FFFF)
04FE 8000  
0500 1404  0000     207   ldl rr4,#(%8000 LAND %8000)
0504 8000  
0506 1404  0000     208   ldl rr4,#(%8000 LAND %12345678)
050A 0000  
050C 1404  0000     209   ldl rr4,#(%8000 LAND %FFFFFFFF)
0510 8000  
0512 1404  0000     210   ldl rr4,#(%8000 LAND 'A')
0516 0000  
0518 1404  0000     211   ldl rr4,#(%8000 LAND 'AB')
051C 0000  
051E 1404  0000     212   ldl rr4,#(%8000 LAND K)
0522 0000  
0524 1404  0000     213   ldl rr4,#(%8000 LAND KN)
0528 8000  
052A 1404  0000     214   ldl rr4,#(%8000 LAND SIZEOF REC)
052E 0000  
0530 1404  0000     215   ldl rr4,#(%8000 LAND back)
             **** ERROR  110
0534 0000  FFFF  
0538 FFFF  
053A 1404  0000     216   ldl rr4,#(%8000 LAND fwd)
             **** ERROR  110
053E 0000  FFFF  
0542 FFFF  
0544 1404  0000     217   ldl rr4,#(%8000 LAND xdat)
             **** ERROR  110
0548 0000  FFFF  
054C FFFF  
054E 1404  0000     218   ldl rr4,#(%8000 LAND other)
             **** ERROR  110
0552 0000  FFFF  
0556 FFFF  
0558 1404  0000     219   ldl rr4,#(%8000 LAND 33)
055C 0000  
055E 1404  0000     220   ldl rr4,#(%8000 LAND 16)
0562 0000  
0564 1404  0000     221   ldl rr4,#(%8000 LAND 32)
0568 0000  
056A 1404  0000     222   ldl rr4,#(%12345678 LAND 0)
056E 0000  
0570 1404  0000     223   ldl rr4,#(%12345678 LAND 1)
0574 0000  
0576 1404  0000     224   ldl rr4,#(%12345678 LAND 5)
057A 0000  
057C 1404  1234     225   ldl rr4,#(%12345678 LAND -5)
0580 5678  
0582 1404  0000     226   ldl rr4,#(%12345678 LAND %7F)
0586 0078  
0588 1404  0000     227   ldl rr4,#(%12345678 LAND %FF)
058C 0078  
058E 1404  0000     228   ldl rr4,#(%12345678 LAND %7FFF)
0592 5678  
0594 1404  0000     229   ldl rr4,#(%12345678 LAND %FFFF)
0598 5678  
059A 1404  0000     230   ldl rr4,#(%12345678 LAND %8000)
059E 0000  
05A0 1404  1234     231   ldl rr4,#(%12345678 LAND %12345678)
05A4 5678  
05A6 1404  1234     232   ldl rr4,#(%12345678 LAND %FFFFFFFF)
05AA 5678  
05AC 1404  0000     233   ldl rr4,#(%12345678 LAND 'A')
05B0 0040  
05B2 1404  0000     234   ldl rr4,#(%12345678 LAND 'AB')
05B6 4040  
05B8 1404  0000     235   ldl rr4,#(%12345678 LAND K)
05BC 0000  
05BE 1404  1234     236   ldl rr4,#(%12345678 LAND KN)
05C2 5678  
05C4 1404  0000     237   ldl rr4,#(%12345678 LAND SIZEOF REC)
05C8 0008  
05CA 1404  0000     238   ldl rr4,#(%12345678 LAND back)
             **** ERROR  110
05CE 0000  FFFF  
05D2 FFFF  
05D4 1404  0000     239   ldl rr4,#(%12345678 LAND fwd)
             **** ERROR  110
05D8 0000  FFFF  
05DC FFFF  
05DE 1404  0000     240   ldl rr4,#(%12345678 LAND xdat)
             **** ERROR  110
05E2 0000  FFFF  
05E6 FFFF  
05E8 1404  0000     241   ldl rr4,#(%12345678 LAND other)
             **** ERROR  110
05EC 0000  FFFF  
05F0 FFFF  
05F2 1404  0000     242   ldl rr4,#(%12345678 LAND 33)
05F6 0020  
05F8 1404  0000     243   ldl rr4,#(%12345678 LAND 16)
05FC 0010  
05FE 1404  0000     244   ldl rr4,#(%12345678 LAND 32)
0602 0020  
0604 1404  0000     245   ldl rr4,#(%FFFFFFFF LAND 0)
0608 0000  
060A 1404  0000     246   ldl rr4,#(%FFFFFFFF LAND 1)
060E 0001  
0610 1404  0000     247   ldl rr4,#(%FFFFFFFF LAND 5)
0614 0005  
0616 1404  FFFF     248   ldl rr4,#(%FFFFFFFF LAND -5)
061A FFFB  
061C 1404  0000     249   ldl rr4,#(%FFFFFFFF LAND %7F)
0620 007F  
0622 1404  0000     250   ldl rr4,#(%FFFFFFFF LAND %FF)
0626 00FF  
0628 1404  0000     251   ldl rr4,#(%FFFFFFFF LAND %7FFF)
062C 7FFF  
062E 1404  0000     252   ldl rr4,#(%FFFFFFFF LAND %FFFF)
0632 FFFF  
0634 1404  0000     253   ldl rr4,#(%FFFFFFFF LAND %8000)
0638 8000  
063A 1404  1234     254   ldl rr4,#(%FFFFFFFF LAND %12345678)
063E 5678  
0640 1404  FFFF     255   ldl rr4,#(%FFFFFFFF LAND %FFFFFFFF)
0644 FFFF  
0646 1404  0000     256   ldl rr4,#(%FFFFFFFF LAND 'A')
064A 0041  
064C 1404  0000     257   ldl rr4,#(%FFFFFFFF LAND 'AB')
0650 4142  
0652 1404  0000     258   ldl rr4,#(%FFFFFFFF LAND K)
0656 0007  
0658 1404  FFFF     259   ldl rr4,#(%FFFFFFFF LAND KN)
065C FFFD  
065E 1404  0000     260   ldl rr4,#(%FFFFFFFF LAND SIZEOF REC)
0662 0008  
0664 1404  0000     261   ldl rr4,#(%FFFFFFFF LAND back)
             **** ERROR  110
0668 0000  FFFF  
066C FFFF  
066E 1404  0000     262   ldl rr4,#(%FFFFFFFF LAND fwd)
             **** ERROR  110
0672 0000  FFFF  
0676 FFFF  
0678 1404  0000     263   ldl rr4,#(%FFFFFFFF LAND xdat)
             **** ERROR  110
067C 0000  FFFF  
0680 FFFF  
0682 1404  0000     264   ldl rr4,#(%FFFFFFFF LAND other)
             **** ERROR  110
0686 0000  FFFF  
068A FFFF  
068C 1404  0000     265   ldl rr4,#(%FFFFFFFF LAND 33)
0690 0021  
0692 1404  0000     266   ldl rr4,#(%FFFFFFFF LAND 16)
0696 0010  
0698 1404  0000     267   ldl rr4,#(%FFFFFFFF LAND 32)
069C 0020  
069E 1404  0000     268   ldl rr4,#('A' LAND 0)
06A2 0000  
06A4 1404  0000     269   ldl rr4,#('A' LAND 1)
06A8 0001  
06AA 1404  0000     270   ldl rr4,#('A' LAND 5)
06AE 0001  
06B0 1404  0000     271   ldl rr4,#('A' LAND -5)
06B4 0041  
06B6 1404  0000     272   ldl rr4,#('A' LAND %7F)
06BA 0041  
06BC 1404  0000     273   ldl rr4,#('A' LAND %FF)
06C0 0041  
06C2 1404  0000     274   ldl rr4,#('A' LAND %7FFF)
06C6 0041  
06C8 1404  0000     275   ldl rr4,#('A' LAND %FFFF)
06CC 0041  
06CE 1404  0000     276   ldl rr4,#('A' LAND %8000)
06D2 0000  
06D4 1404  0000     277   ldl rr4,#('A' LAND %12345678)
06D8 0040  
06DA 1404  0000     278   ldl rr4,#('A' LAND %FFFFFFFF)
06DE 0041  
06E0 1404  0000     279   ldl rr4,#('A' LAND 'A')
06E4 0041  
06E6 1404  0000     280   ldl rr4,#('A' LAND 'AB')
06EA 0040  
06EC 1404  0000     281   ldl rr4,#('A' LAND K)
06F0 0001  
06F2 1404  0000     282   ldl rr4,#('A' LAND KN)
06F6 0041  
06F8 1404  0000     283   ldl rr4,#('A' LAND SIZEOF REC)
06FC 0000  
06FE 1404  0000     284   ldl rr4,#('A' LAND back)
             **** ERROR  110
0702 0000  FFFF  
0706 FFFF  
0708 1404  0000     285   ldl rr4,#('A' LAND fwd)
             **** ERROR  110
070C 0000  FFFF  
0710 FFFF  
0712 1404  0000     286   ldl rr4,#('A' LAND xdat)
             **** ERROR  110
0716 0000  FFFF  
071A FFFF  
071C 1404  0000     287   ldl rr4,#('A' LAND other)
             **** ERROR  110
0720 0000  FFFF  
0724 FFFF  
0726 1404  0000     288   ldl rr4,#('A' LAND 33)
072A 0001  
072C 1404  0000     289   ldl rr4,#('A' LAND 16)
0730 0000  
0732 1404  0000     290   ldl rr4,#('A' LAND 32)
0736 0000  
0738 1404  0000     291   ldl rr4,#('AB' LAND 0)
073C 0000  
073E 1404  0000     292   ldl rr4,#('AB' LAND 1)
0742 0000  
0744 1404  0000     293   ldl rr4,#('AB' LAND 5)
0748 0000  
074A 1404  0000     294   ldl rr4,#('AB' LAND -5)
074E 4142  
0750 1404  0000     295   ldl rr4,#('AB' LAND %7F)
0754 0042  
0756 1404  0000     296   ldl rr4,#('AB' LAND %FF)
075A 0042  
075C 1404  0000     297   ldl rr4,#('AB' LAND %7FFF)
0760 4142  
0762 1404  0000     298   ldl rr4,#('AB' LAND %FFFF)
0766 4142  
0768 1404  0000     299   ldl rr4,#('AB' LAND %8000)
076C 0000  
076E 1404  0000     300   ldl rr4,#('AB' LAND %12345678)
0772 4040  
0774 1404  0000     301   ldl rr4,#('AB' LAND %FFFFFFFF)
0778 4142  
077A 1404  0000     302   ldl rr4,#('AB' LAND 'A')
077E 0040  
0780 1404  0000     303   ldl rr4,#('AB' LAND 'AB')
0784 4142  
0786 1404  0000     304   ldl rr4,#('AB' LAND K)
078A 0002  
078C 1404  0000     305   ldl rr4,#('AB' LAND KN)
0790 4140  
0792 1404  0000     306   ldl rr4,#('AB' LAND SIZEOF REC)
0796 0000  
0798 1404  0000     307   ldl rr4,#('AB' LAND back)
             **** ERROR  110
079C 0000  FFFF  
07A0 FFFF  
07A2 1404  0000     308   ldl rr4,#('AB' LAND fwd)
             **** ERROR  110
07A6 0000  FFFF  
07AA FFFF  
07AC 1404  0000     309   ldl rr4,#('AB' LAND xdat)
             **** ERROR  110
07B0 0000  FFFF  
07B4 FFFF  
07B6 1404  0000     310   ldl rr4,#('AB' LAND other)
             **** ERROR  110
07BA 0000  FFFF  
07BE FFFF  
07C0 1404  0000     311   ldl rr4,#('AB' LAND 33)
07C4 0000  
07C6 1404  0000     312   ldl rr4,#('AB' LAND 16)
07CA 0000  
07CC 1404  0000     313   ldl rr4,#('AB' LAND 32)
07D0 0000  
07D2 1404  0000     314   ldl rr4,#(K LAND 0)
07D6 0000  
07D8 1404  0000     315   ldl rr4,#(K LAND 1)
07DC 0001  
07DE 1404  0000     316   ldl rr4,#(K LAND 5)
07E2 0005  
07E4 1404  0000     317   ldl rr4,#(K LAND -5)
07E8 0003  
07EA 1404  0000     318   ldl rr4,#(K LAND %7F)
07EE 0007  
07F0 1404  0000     319   ldl rr4,#(K LAND %FF)
07F4 0007  
07F6 1404  0000     320   ldl rr4,#(K LAND %7FFF)
07FA 0007  
07FC 1404  0000     321   ldl rr4,#(K LAND %FFFF)
0800 0007  
0802 1404  0000     322   ldl rr4,#(K LAND %8000)
0806 0000  
0808 1404  0000     323   ldl rr4,#(K LAND %12345678)
080C 0000  
080E 1404  0000     324   ldl rr4,#(K LAND %FFFFFFFF)
0812 0007  
0814 1404  0000     325   ldl rr4,#(K LAND 'A')
0818 0001  
081A 1404  0000     326   ldl rr4,#(K LAND 'AB')
081E 0002  
0820 1404  0000     327   ldl rr4,#(K LAND K)
0824 0007  
0826 1404  0000     328   ldl rr4,#(K LAND KN)
082A 0005  
082C 1404  0000     329   ldl rr4,#(K LAND SIZEOF REC)
0830 0000  
0832 1404  0000     330   ldl rr4,#(K LAND back)
             **** ERROR  110
0836 0000  FFFF  
083A FFFF  
083C 1404  0000     331   ldl rr4,#(K LAND fwd)
             **** ERROR  110
0840 0000  FFFF  
0844 FFFF  
0846 1404  0000     332   ldl rr4,#(K LAND xdat)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     333   ldl rr4,#(K LAND other)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  0000     334   ldl rr4,#(K LAND 33)
085E 0001  
0860 1404  0000     335   ldl rr4,#(K LAND 16)
0864 0000  
0866 1404  0000     336   ldl rr4,#(K LAND 32)
086A 0000  
086C 1404  0000     337   ldl rr4,#(KN LAND 0)
0870 0000  
0872 1404  0000     338   ldl rr4,#(KN LAND 1)
0876 0001  
0878 1404  0000     339   ldl rr4,#(KN LAND 5)
087C 0005  
087E 1404  FFFF     340   ldl rr4,#(KN LAND -5)
0882 FFF9  
0884 1404  0000     341   ldl rr4,#(KN LAND %7F)
0888 007D  
088A 1404  0000     342   ldl rr4,#(KN LAND %FF)
088E 00FD  
0890 1404  0000     343   ldl rr4,#(KN LAND %7FFF)
0894 7FFD  
0896 1404  0000     344   ldl rr4,#(KN LAND %FFFF)
089A FFFD  
089C 1404  0000     345   ldl rr4,#(KN LAND %8000)
08A0 8000  
08A2 1404  1234     346   ldl rr4,#(KN LAND %12345678)
08A6 5678  
08A8 1404  FFFF     347   ldl rr4,#(KN LAND %FFFFFFFF)
08AC FFFD  
08AE 1404  0000     348   ldl rr4,#(KN LAND 'A')
08B2 0041  
08B4 1404  0000     349   ldl rr4,#(KN LAND 'AB')
08B8 4140  
08BA 1404  0000     350   ldl rr4,#(KN LAND K)
08BE 0005  
08C0 1404  FFFF     351   ldl rr4,#(KN LAND KN)
08C4 FFFD  
08C6 1404  0000     352   ldl rr4,#(KN LAND SIZEOF REC)
08CA 0008  
08CC 1404  0000     353   ldl rr4,#(KN LAND back)
             **** ERROR  110
08D0 0000  FFFF  
08D4 FFFF  
08D6 1404  0000     354   ldl rr4,#(KN LAND fwd)
             **** ERROR  110
08DA 0000  FFFF  
08DE FFFF  
08E0 1404  0000     355   ldl rr4,#(KN LAND xdat)
             **** ERROR  110
08E4 0000  FFFF  
08E8 FFFF  
08EA 1404  0000     356   ldl rr4,#(KN LAND other)
             **** ERROR  110
08EE 0000  FFFF  
08F2 FFFF  
08F4 1404  0000     357   ldl rr4,#(KN LAND 33)
08F8 0021  
08FA 1404  0000     358   ldl rr4,#(KN LAND 16)
08FE 0010  
0900 1404  0000     359   ldl rr4,#(KN LAND 32)
0904 0020  
0906 1404  0000     360   ldl rr4,#(SIZEOF REC LAND 0)
090A 0000  
090C 1404  0000     361   ldl rr4,#(SIZEOF REC LAND 1)
0910 0000  
0912 1404  0000     362   ldl rr4,#(SIZEOF REC LAND 5)
0916 0000  
0918 1404  0000     363   ldl rr4,#(SIZEOF REC LAND -5)
091C 0008  
091E 1404  0000     364   ldl rr4,#(SIZEOF REC LAND %7F)
0922 0008  
0924 1404  0000     365   ldl rr4,#(SIZEOF REC LAND %FF)
0928 0008  
092A 1404  0000     366   ldl rr4,#(SIZEOF REC LAND %7FFF)
092E 0008  
0930 1404  0000     367   ldl rr4,#(SIZEOF REC LAND %FFFF)
0934 0008  
0936 1404  0000     368   ldl rr4,#(SIZEOF REC LAND %8000)
093A 0000  
093C 1404  0000     369   ldl rr4,#(SIZEOF REC LAND %12345678)
0940 0008  
0942 1404  0000     370   ldl rr4,#(SIZEOF REC LAND %FFFFFFFF)
0946 0008  
0948 1404  0000     371   ldl rr4,#(SIZEOF REC LAND 'A')
094C 0000  
094E 1404  0000     372   ldl rr4,#(SIZEOF REC LAND 'AB')
0952 0000  
0954 1404  0000     373   ldl rr4,#(SIZEOF REC LAND K)
0958 0000  
095A 1404  0000     374   ldl rr4,#(SIZEOF REC LAND KN)
095E 0008  
0960 1404  0000     375   ldl rr4,#(SIZEOF REC LAND SIZEOF REC)
0964 0008  
0966 1404  0000     376   ldl rr4,#(SIZEOF REC LAND back)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     377   ldl rr4,#(SIZEOF REC LAND fwd)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     378   ldl rr4,#(SIZEOF REC LAND xdat)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     379   ldl rr4,#(SIZEOF REC LAND other)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  0000     380   ldl rr4,#(SIZEOF REC LAND 33)
0992 0000  
0994 1404  0000     381   ldl rr4,#(SIZEOF REC LAND 16)
0998 0000  
099A 1404  0000     382   ldl rr4,#(SIZEOF REC LAND 32)
099E 0000  
09A0 1404  0000     383   ldl rr4,#(back LAND 0)
             **** ERROR  110
09A4 0000  FFFF  
09A8 FFFF  
09AA 1404  0000     384   ldl rr4,#(back LAND 1)
             **** ERROR  110
09AE 0000  FFFF  
09B2 FFFF  
09B4 1404  0000     385   ldl rr4,#(back LAND 5)
             **** ERROR  110
09B8 0000  FFFF  
09BC FFFF  
09BE 1404  0000     386   ldl rr4,#(back LAND -5)
             **** ERROR  110
09C2 0000  FFFF  
09C6 FFFF  
09C8 1404  0000     387   ldl rr4,#(back LAND %7F)
             **** ERROR  110
09CC 0000  FFFF  
09D0 FFFF  
09D2 1404  0000     388   ldl rr4,#(back LAND %FF)
             **** ERROR  110
09D6 0000  FFFF  
09DA FFFF  
09DC 1404  0000     389   ldl rr4,#(back LAND %7FFF)
             **** ERROR  110
09E0 0000  FFFF  
09E4 FFFF  
09E6 1404  0000     390   ldl rr4,#(back LAND %FFFF)
             **** ERROR  110
09EA 0000  FFFF  
09EE FFFF  
09F0 1404  0000     391   ldl rr4,#(back LAND %8000)
             **** ERROR  110
09F4 0000  FFFF  
09F8 FFFF  
09FA 1404  0000     392   ldl rr4,#(back LAND %12345678)
             **** ERROR  110
09FE 0000  FFFF  
0A02 FFFF  
0A04 1404  0000     393   ldl rr4,#(back LAND %FFFFFFFF)
             **** ERROR  110
0A08 0000  FFFF  
0A0C FFFF  
0A0E 1404  0000     394   ldl rr4,#(back LAND 'A')
             **** ERROR  110
0A12 0000  FFFF  
0A16 FFFF  
0A18 1404  0000     395   ldl rr4,#(back LAND 'AB')
             **** ERROR  110
0A1C 0000  FFFF  
0A20 FFFF  
0A22 1404  0000     396   ldl rr4,#(back LAND K)
             **** ERROR  110
0A26 0000  FFFF  
0A2A FFFF  
0A2C 1404  0000     397   ldl rr4,#(back LAND KN)
             **** ERROR  110
0A30 0000  FFFF  
0A34 FFFF  
0A36 1404  0000     398   ldl rr4,#(back LAND SIZEOF REC)
             **** ERROR  110
0A3A 0000  FFFF  
0A3E FFFF  
0A40 1404  0000     399   ldl rr4,#(back LAND back)
             **** ERROR  110
0A44 0000  FFFF  
0A48 FFFF  
0A4A 1404  0000     400   ldl rr4,#(back LAND fwd)
             **** ERROR  110
0A4E 0000  FFFF  
0A52 FFFF  
0A54 1404  0000     401   ldl rr4,#(back LAND xdat)
             **** ERROR  110
0A58 0000  FFFF  
0A5C FFFF  
0A5E 1404  0000     402   ldl rr4,#(back LAND other)
             **** ERROR  110
0A62 0000  FFFF  
0A66 FFFF  
0A68 1404  0000     403   ldl rr4,#(back LAND 33)
             **** ERROR  110
0A6C 0000  FFFF  
0A70 FFFF  
0A72 1404  0000     404   ldl rr4,#(back LAND 16)
             **** ERROR  110
0A76 0000  FFFF  
0A7A FFFF  
0A7C 1404  0000     405   ldl rr4,#(back LAND 32)
             **** ERROR  110
0A80 0000  FFFF  
0A84 FFFF  
0A86 1404  0000     406   ldl rr4,#(fwd LAND 0)
             **** ERROR  110
0A8A 0000  FFFF  
0A8E FFFF  
0A90 1404  0000     407   ldl rr4,#(fwd LAND 1)
             **** ERROR  110
0A94 0000  FFFF  
0A98 FFFF  
0A9A 1404  0000     408   ldl rr4,#(fwd LAND 5)
             **** ERROR  110
0A9E 0000  FFFF  
0AA2 FFFF  
0AA4 1404  0000     409   ldl rr4,#(fwd LAND -5)
             **** ERROR  110
0AA8 0000  FFFF  
0AAC FFFF  
0AAE 1404  0000     410   ldl rr4,#(fwd LAND %7F)
             **** ERROR  110
0AB2 0000  FFFF  
0AB6 FFFF  
0AB8 1404  0000     411   ldl rr4,#(fwd LAND %FF)
             **** ERROR  110
0ABC 0000  FFFF  
0AC0 FFFF  
0AC2 1404  0000     412   ldl rr4,#(fwd LAND %7FFF)
             **** ERROR  110
0AC6 0000  FFFF  
0ACA FFFF  
0ACC 1404  0000     413   ldl rr4,#(fwd LAND %FFFF)
             **** ERROR  110
0AD0 0000  FFFF  
0AD4 FFFF  
0AD6 1404  0000     414   ldl rr4,#(fwd LAND %8000)
             **** ERROR  110
0ADA 0000  FFFF  
0ADE FFFF  
0AE0 1404  0000     415   ldl rr4,#(fwd LAND %12345678)
             **** ERROR  110
0AE4 0000  FFFF  
0AE8 FFFF  
0AEA 1404  0000     416   ldl rr4,#(fwd LAND %FFFFFFFF)
             **** ERROR  110
0AEE 0000  FFFF  
0AF2 FFFF  
0AF4 1404  0000     417   ldl rr4,#(fwd LAND 'A')
             **** ERROR  110
0AF8 0000  FFFF  
0AFC FFFF  
0AFE 1404  0000     418   ldl rr4,#(fwd LAND 'AB')
             **** ERROR  110
0B02 0000  FFFF  
0B06 FFFF  
0B08 1404  0000     419   ldl rr4,#(fwd LAND K)
             **** ERROR  110
0B0C 0000  FFFF  
0B10 FFFF  
0B12 1404  0000     420   ldl rr4,#(fwd LAND KN)
             **** ERROR  110
0B16 0000  FFFF  
0B1A FFFF  
0B1C 1404  0000     421   ldl rr4,#(fwd LAND SIZEOF REC)
             **** ERROR  110
0B20 0000  FFFF  
0B24 FFFF  
0B26 1404  0000     422   ldl rr4,#(fwd LAND back)
             **** ERROR  110
0B2A 0000  FFFF  
0B2E FFFF  
0B30 1404  0000     423   ldl rr4,#(fwd LAND fwd)
             **** ERROR  110
0B34 0000  FFFF  
0B38 FFFF  
0B3A 1404  0000     424   ldl rr4,#(fwd LAND xdat)
             **** ERROR  110
0B3E 0000  FFFF  
0B42 FFFF  
0B44 1404  0000     425   ldl rr4,#(fwd LAND other)
             **** ERROR  110
0B48 0000  FFFF  
0B4C FFFF  
0B4E 1404  0000     426   ldl rr4,#(fwd LAND 33)
             **** ERROR  110
0B52 0000  FFFF  
0B56 FFFF  
0B58 1404  0000     427   ldl rr4,#(fwd LAND 16)
             **** ERROR  110
0B5C 0000  FFFF  
0B60 FFFF  
0B62 1404  0000     428   ldl rr4,#(fwd LAND 32)
             **** ERROR  110
0B66 0000  FFFF  
0B6A FFFF  
0B6C 1404  0000     429   ldl rr4,#(xdat LAND 0)
             **** ERROR  110
0B70 0000  FFFF  
0B74 FFFF  
0B76 1404  0000     430   ldl rr4,#(xdat LAND 1)
             **** ERROR  110
0B7A 0000  FFFF  
0B7E FFFF  
0B80 1404  0000     431   ldl rr4,#(xdat LAND 5)
             **** ERROR  110
0B84 0000  FFFF  
0B88 FFFF  
0B8A 1404  0000     432   ldl rr4,#(xdat LAND -5)
             **** ERROR  110
0B8E 0000  FFFF  
0B92 FFFF  
0B94 1404  0000     433   ldl rr4,#(xdat LAND %7F)
             **** ERROR  110
0B98 0000  FFFF  
0B9C FFFF  
0B9E 1404  0000     434   ldl rr4,#(xdat LAND %FF)
             **** ERROR  110
0BA2 0000  FFFF  
0BA6 FFFF  
0BA8 1404  0000     435   ldl rr4,#(xdat LAND %7FFF)
             **** ERROR  110
0BAC 0000  FFFF  
0BB0 FFFF  
0BB2 1404  0000     436   ldl rr4,#(xdat LAND %FFFF)
             **** ERROR  110
0BB6 0000  FFFF  
0BBA FFFF  
0BBC 1404  0000     437   ldl rr4,#(xdat LAND %8000)
             **** ERROR  110
0BC0 0000  FFFF  
0BC4 FFFF  
0BC6 1404  0000     438   ldl rr4,#(xdat LAND %12345678)
             **** ERROR  110
0BCA 0000  FFFF  
0BCE FFFF  
0BD0 1404  0000     439   ldl rr4,#(xdat LAND %FFFFFFFF)
             **** ERROR  110
0BD4 0000  FFFF  
0BD8 FFFF  
0BDA 1404  0000     440   ldl rr4,#(xdat LAND 'A')
             **** ERROR  110
0BDE 0000  FFFF  
0BE2 FFFF  
0BE4 1404  0000     441   ldl rr4,#(xdat LAND 'AB')
             **** ERROR  110
0BE8 0000  FFFF  
0BEC FFFF  
0BEE 1404  0000     442   ldl rr4,#(xdat LAND K)
             **** ERROR  110
0BF2 0000  FFFF  
0BF6 FFFF  
0BF8 1404  0000     443   ldl rr4,#(xdat LAND KN)
             **** ERROR  110
0BFC 0000  FFFF  
0C00 FFFF  
0C02 1404  0000     444   ldl rr4,#(xdat LAND SIZEOF REC)
             **** ERROR  110
0C06 0000  FFFF  
0C0A FFFF  
0C0C 1404  0000     445   ldl rr4,#(xdat LAND back)
             **** ERROR  110
0C10 0000  FFFF  
0C14 FFFF  
0C16 1404  0000     446   ldl rr4,#(xdat LAND fwd)
             **** ERROR  110
0C1A 0000  FFFF  
0C1E FFFF  
0C20 1404  0000     447   ldl rr4,#(xdat LAND xdat)
             **** ERROR  110
0C24 0000  FFFF  
0C28 FFFF  
0C2A 1404  0000     448   ldl rr4,#(xdat LAND other)
             **** ERROR  110
0C2E 0000  FFFF  
0C32 FFFF  
0C34 1404  0000     449   ldl rr4,#(xdat LAND 33)
             **** ERROR  110
0C38 0000  FFFF  
0C3C FFFF  
0C3E 1404  0000     450   ldl rr4,#(xdat LAND 16)
             **** ERROR  110
0C42 0000  FFFF  
0C46 FFFF  
0C48 1404  0000     451   ldl rr4,#(xdat LAND 32)
             **** ERROR  110
0C4C 0000  FFFF  
0C50 FFFF  
0C52 1404  0000     452   ldl rr4,#(other LAND 0)
             **** ERROR  110
0C56 0000  FFFF  
0C5A FFFF  
0C5C 1404  0000     453   ldl rr4,#(other LAND 1)
             **** ERROR  110
0C60 0000  FFFF  
0C64 FFFF  
0C66 1404  0000     454   ldl rr4,#(other LAND 5)
             **** ERROR  110
0C6A 0000  FFFF  
0C6E FFFF  
0C70 1404  0000     455   ldl rr4,#(other LAND -5)
             **** ERROR  110
0C74 0000  FFFF  
0C78 FFFF  
0C7A 1404  0000     456   ldl rr4,#(other LAND %7F)
             **** ERROR  110
0C7E 0000  FFFF  
0C82 FFFF  
0C84 1404  0000     457   ldl rr4,#(other LAND %FF)
             **** ERROR  110
0C88 0000  FFFF  
0C8C FFFF  
0C8E 1404  0000     458   ldl rr4,#(other LAND %7FFF)
             **** ERROR  110
0C92 0000  FFFF  
0C96 FFFF  
0C98 1404  0000     459   ldl rr4,#(other LAND %FFFF)
             **** ERROR  110
0C9C 0000  FFFF  
0CA0 FFFF  
0CA2 1404  0000     460   ldl rr4,#(other LAND %8000)
             **** ERROR  110
0CA6 0000  FFFF  
0CAA FFFF  
0CAC 1404  0000     461   ldl rr4,#(other LAND %12345678)
             **** ERROR  110
0CB0 0000  FFFF  
0CB4 FFFF  
0CB6 1404  0000     462   ldl rr4,#(other LAND %FFFFFFFF)
             **** ERROR  110
0CBA 0000  FFFF  
0CBE FFFF  
0CC0 1404  0000     463   ldl rr4,#(other LAND 'A')
             **** ERROR  110
0CC4 0000  FFFF  
0CC8 FFFF  
0CCA 1404  0000     464   ldl rr4,#(other LAND 'AB')
             **** ERROR  110
0CCE 0000  FFFF  
0CD2 FFFF  
0CD4 1404  0000     465   ldl rr4,#(other LAND K)
             **** ERROR  110
0CD8 0000  FFFF  
0CDC FFFF  
0CDE 1404  0000     466   ldl rr4,#(other LAND KN)
             **** ERROR  110
0CE2 0000  FFFF  
0CE6 FFFF  
0CE8 1404  0000     467   ldl rr4,#(other LAND SIZEOF REC)
             **** ERROR  110
0CEC 0000  FFFF  
0CF0 FFFF  
0CF2 1404  0000     468   ldl rr4,#(other LAND back)
             **** ERROR  110
0CF6 0000  FFFF  
0CFA FFFF  
0CFC 1404  0000     469   ldl rr4,#(other LAND fwd)
             **** ERROR  110
0D00 0000  FFFF  
0D04 FFFF  
0D06 1404  0000     470   ldl rr4,#(other LAND xdat)
             **** ERROR  110
0D0A 0000  FFFF  
0D0E FFFF  
0D10 1404  0000     471   ldl rr4,#(other LAND other)
             **** ERROR  110
0D14 0000  FFFF  
0D18 FFFF  
0D1A 1404  0000     472   ldl rr4,#(other LAND 33)
             **** ERROR  110
0D1E 0000  FFFF  
0D22 FFFF  
0D24 1404  0000     473   ldl rr4,#(other LAND 16)
             **** ERROR  110
0D28 0000  FFFF  
0D2C FFFF  
0D2E 1404  0000     474   ldl rr4,#(other LAND 32)
             **** ERROR  110
0D32 0000  FFFF  
0D36 FFFF  
0D38 1404  0000     475   ldl rr4,#(33 LAND 0)
0D3C 0000  
0D3E 1404  0000     476   ldl rr4,#(33 LAND 1)
0D42 0001  
0D44 1404  0000     477   ldl rr4,#(33 LAND 5)
0D48 0001  
0D4A 1404  0000     478   ldl rr4,#(33 LAND -5)
0D4E 0021  
0D50 1404  0000     479   ldl rr4,#(33 LAND %7F)
0D54 0021  
0D56 1404  0000     480   ldl rr4,#(33 LAND %FF)
0D5A 0021  
0D5C 1404  0000     481   ldl rr4,#(33 LAND %7FFF)
0D60 0021  
0D62 1404  0000     482   ldl rr4,#(33 LAND %FFFF)
0D66 0021  
0D68 1404  0000     483   ldl rr4,#(33 LAND %8000)
0D6C 0000  
0D6E 1404  0000     484   ldl rr4,#(33 LAND %12345678)
0D72 0020  
0D74 1404  0000     485   ldl rr4,#(33 LAND %FFFFFFFF)
0D78 0021  
0D7A 1404  0000     486   ldl rr4,#(33 LAND 'A')
0D7E 0001  
0D80 1404  0000     487   ldl rr4,#(33 LAND 'AB')
0D84 0000  
0D86 1404  0000     488   ldl rr4,#(33 LAND K)
0D8A 0001  
0D8C 1404  0000     489   ldl rr4,#(33 LAND KN)
0D90 0021  
0D92 1404  0000     490   ldl rr4,#(33 LAND SIZEOF REC)
0D96 0000  
0D98 1404  0000     491   ldl rr4,#(33 LAND back)
             **** ERROR  110
0D9C 0000  FFFF  
0DA0 FFFF  
0DA2 1404  0000     492   ldl rr4,#(33 LAND fwd)
             **** ERROR  110
0DA6 0000  FFFF  
0DAA FFFF  
0DAC 1404  0000     493   ldl rr4,#(33 LAND xdat)
             **** ERROR  110
0DB0 0000  FFFF  
0DB4 FFFF  
0DB6 1404  0000     494   ldl rr4,#(33 LAND other)
             **** ERROR  110
0DBA 0000  FFFF  
0DBE FFFF  
0DC0 1404  0000     495   ldl rr4,#(33 LAND 33)
0DC4 0021  
0DC6 1404  0000     496   ldl rr4,#(33 LAND 16)
0DCA 0000  
0DCC 1404  0000     497   ldl rr4,#(33 LAND 32)
0DD0 0020  
0DD2 1404  0000     498   ldl rr4,#(16 LAND 0)
0DD6 0000  
0DD8 1404  0000     499   ldl rr4,#(16 LAND 1)
0DDC 0000  
0DDE 1404  0000     500   ldl rr4,#(16 LAND 5)
0DE2 0000  
0DE4 1404  0000     501   ldl rr4,#(16 LAND -5)
0DE8 0010  
0DEA 1404  0000     502   ldl rr4,#(16 LAND %7F)
0DEE 0010  
0DF0 1404  0000     503   ldl rr4,#(16 LAND %FF)
0DF4 0010  
0DF6 1404  0000     504   ldl rr4,#(16 LAND %7FFF)
0DFA 0010  
0DFC 1404  0000     505   ldl rr4,#(16 LAND %FFFF)
0E00 0010  
0E02 1404  0000     506   ldl rr4,#(16 LAND %8000)
0E06 0000  
0E08 1404  0000     507   ldl rr4,#(16 LAND %12345678)
0E0C 0010  
0E0E 1404  0000     508   ldl rr4,#(16 LAND %FFFFFFFF)
0E12 0010  
0E14 1404  0000     509   ldl rr4,#(16 LAND 'A')
0E18 0000  
0E1A 1404  0000     510   ldl rr4,#(16 LAND 'AB')
0E1E 0000  
0E20 1404  0000     511   ldl rr4,#(16 LAND K)
0E24 0000  
0E26 1404  0000     512   ldl rr4,#(16 LAND KN)
0E2A 0010  
0E2C 1404  0000     513   ldl rr4,#(16 LAND SIZEOF REC)
0E30 0000  
0E32 1404  0000     514   ldl rr4,#(16 LAND back)
             **** ERROR  110
0E36 0000  FFFF  
0E3A FFFF  
0E3C 1404  0000     515   ldl rr4,#(16 LAND fwd)
             **** ERROR  110
0E40 0000  FFFF  
0E44 FFFF  
0E46 1404  0000     516   ldl rr4,#(16 LAND xdat)
             **** ERROR  110
0E4A 0000  FFFF  
0E4E FFFF  
0E50 1404  0000     517   ldl rr4,#(16 LAND other)
             **** ERROR  110
0E54 0000  FFFF  
0E58 FFFF  
0E5A 1404  0000     518   ldl rr4,#(16 LAND 33)
0E5E 0000  
0E60 1404  0000     519   ldl rr4,#(16 LAND 16)
0E64 0010  
0E66 1404  0000     520   ldl rr4,#(16 LAND 32)
0E6A 0000  
0E6C 1404  0000     521   ldl rr4,#(32 LAND 0)
0E70 0000  
0E72 1404  0000     522   ldl rr4,#(32 LAND 1)
0E76 0000  
0E78 1404  0000     523   ldl rr4,#(32 LAND 5)
0E7C 0000  
0E7E 1404  0000     524   ldl rr4,#(32 LAND -5)
0E82 0020  
0E84 1404  0000     525   ldl rr4,#(32 LAND %7F)
0E88 0020  
0E8A 1404  0000     526   ldl rr4,#(32 LAND %FF)
0E8E 0020  
0E90 1404  0000     527   ldl rr4,#(32 LAND %7FFF)
0E94 0020  
0E96 1404  0000     528   ldl rr4,#(32 LAND %FFFF)
0E9A 0020  
0E9C 1404  0000     529   ldl rr4,#(32 LAND %8000)
0EA0 0000  
0EA2 1404  0000     530   ldl rr4,#(32 LAND %12345678)
0EA6 0020  
0EA8 1404  0000     531   ldl rr4,#(32 LAND %FFFFFFFF)
0EAC 0020  
0EAE 1404  0000     532   ldl rr4,#(32 LAND 'A')
0EB2 0000  
0EB4 1404  0000     533   ldl rr4,#(32 LAND 'AB')
0EB8 0000  
0EBA 1404  0000     534   ldl rr4,#(32 LAND K)
0EBE 0000  
0EC0 1404  0000     535   ldl rr4,#(32 LAND KN)
0EC4 0020  
0EC6 1404  0000     536   ldl rr4,#(32 LAND SIZEOF REC)
0ECA 0000  
0ECC 1404  0000     537   ldl rr4,#(32 LAND back)
             **** ERROR  110
0ED0 0000  FFFF  
0ED4 FFFF  
0ED6 1404  0000     538   ldl rr4,#(32 LAND fwd)
             **** ERROR  110
0EDA 0000  FFFF  
0EDE FFFF  
0EE0 1404  0000     539   ldl rr4,#(32 LAND xdat)
             **** ERROR  110
0EE4 0000  FFFF  
0EE8 FFFF  
0EEA 1404  0000     540   ldl rr4,#(32 LAND other)
             **** ERROR  110
0EEE 0000  FFFF  
0EF2 FFFF  
0EF4 1404  0000     541   ldl rr4,#(32 LAND 33)
0EF8 0020  
0EFA 1404  0000     542   ldl rr4,#(32 LAND 16)
0EFE 0000  
0F00 1404  0000     543   ldl rr4,#(32 LAND 32)
0F04 0020  
                    544 fwd:
0F06 9E08           545   ret
0C68                546 END tproc
                    547 END t

 168 errors
Assembly complete
