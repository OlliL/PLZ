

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
0000 1404  00FF      15   ldl rr4,#(0 <= 0)
0004 00FF  
0006 1404  00FF      16   ldl rr4,#(0 <= 1)
000A 00FF  
000C 1404  00FF      17   ldl rr4,#(0 <= 5)
0010 00FF  
0012 1404  00FF      18   ldl rr4,#(0 <= -5)
0016 00FF  
0018 1404  00FF      19   ldl rr4,#(0 <= %7F)
001C 00FF  
001E 1404  00FF      20   ldl rr4,#(0 <= %FF)
0022 00FF  
0024 1404  00FF      21   ldl rr4,#(0 <= %7FFF)
0028 00FF  
002A 1404  00FF      22   ldl rr4,#(0 <= %FFFF)
002E 00FF  
0030 1404  00FF      23   ldl rr4,#(0 <= %8000)
0034 00FF  
0036 1404  00FF      24   ldl rr4,#(0 <= %12345678)
003A 00FF  
003C 1404  00FF      25   ldl rr4,#(0 <= %FFFFFFFF)
0040 00FF  
0042 1404  00FF      26   ldl rr4,#(0 <= 'A')
0046 00FF  
0048 1404  00FF      27   ldl rr4,#(0 <= 'AB')
004C 00FF  
004E 1404  00FF      28   ldl rr4,#(0 <= K)
0052 00FF  
0054 1404  00FF      29   ldl rr4,#(0 <= KN)
0058 00FF  
005A 1404  00FF      30   ldl rr4,#(0 <= SIZEOF REC)
005E 00FF  
0060 1404  0000      31   ldl rr4,#(0 <= back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(0 <= fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(0 <= xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(0 <= other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  00FF      35   ldl rr4,#(0 <= 33)
008C 00FF  
008E 1404  00FF      36   ldl rr4,#(0 <= 16)
0092 00FF  
0094 1404  00FF      37   ldl rr4,#(0 <= 32)
0098 00FF  
009A 1404  0000      38   ldl rr4,#(1 <= 0)
009E 0000  
00A0 1404  00FF      39   ldl rr4,#(1 <= 1)
00A4 00FF  
00A6 1404  00FF      40   ldl rr4,#(1 <= 5)
00AA 00FF  
00AC 1404  00FF      41   ldl rr4,#(1 <= -5)
00B0 00FF  
00B2 1404  00FF      42   ldl rr4,#(1 <= %7F)
00B6 00FF  
00B8 1404  00FF      43   ldl rr4,#(1 <= %FF)
00BC 00FF  
00BE 1404  00FF      44   ldl rr4,#(1 <= %7FFF)
00C2 00FF  
00C4 1404  00FF      45   ldl rr4,#(1 <= %FFFF)
00C8 00FF  
00CA 1404  00FF      46   ldl rr4,#(1 <= %8000)
00CE 00FF  
00D0 1404  00FF      47   ldl rr4,#(1 <= %12345678)
00D4 00FF  
00D6 1404  00FF      48   ldl rr4,#(1 <= %FFFFFFFF)
00DA 00FF  
00DC 1404  00FF      49   ldl rr4,#(1 <= 'A')
00E0 00FF  
00E2 1404  00FF      50   ldl rr4,#(1 <= 'AB')
00E6 00FF  
00E8 1404  00FF      51   ldl rr4,#(1 <= K)
00EC 00FF  
00EE 1404  00FF      52   ldl rr4,#(1 <= KN)
00F2 00FF  
00F4 1404  00FF      53   ldl rr4,#(1 <= SIZEOF REC)
00F8 00FF  
00FA 1404  0000      54   ldl rr4,#(1 <= back)
             **** ERROR  110
00FE 0000  FFFF  
0102 FFFF  
0104 1404  0000      55   ldl rr4,#(1 <= fwd)
             **** ERROR  110
0108 0000  FFFF  
010C FFFF  
010E 1404  0000      56   ldl rr4,#(1 <= xdat)
             **** ERROR  110
0112 0000  FFFF  
0116 FFFF  
0118 1404  0000      57   ldl rr4,#(1 <= other)
             **** ERROR  110
011C 0000  FFFF  
0120 FFFF  
0122 1404  00FF      58   ldl rr4,#(1 <= 33)
0126 00FF  
0128 1404  00FF      59   ldl rr4,#(1 <= 16)
012C 00FF  
012E 1404  00FF      60   ldl rr4,#(1 <= 32)
0132 00FF  
0134 1404  0000      61   ldl rr4,#(5 <= 0)
0138 0000  
013A 1404  0000      62   ldl rr4,#(5 <= 1)
013E 0000  
0140 1404  00FF      63   ldl rr4,#(5 <= 5)
0144 00FF  
0146 1404  00FF      64   ldl rr4,#(5 <= -5)
014A 00FF  
014C 1404  00FF      65   ldl rr4,#(5 <= %7F)
0150 00FF  
0152 1404  00FF      66   ldl rr4,#(5 <= %FF)
0156 00FF  
0158 1404  00FF      67   ldl rr4,#(5 <= %7FFF)
015C 00FF  
015E 1404  00FF      68   ldl rr4,#(5 <= %FFFF)
0162 00FF  
0164 1404  00FF      69   ldl rr4,#(5 <= %8000)
0168 00FF  
016A 1404  00FF      70   ldl rr4,#(5 <= %12345678)
016E 00FF  
0170 1404  00FF      71   ldl rr4,#(5 <= %FFFFFFFF)
0174 00FF  
0176 1404  00FF      72   ldl rr4,#(5 <= 'A')
017A 00FF  
017C 1404  00FF      73   ldl rr4,#(5 <= 'AB')
0180 00FF  
0182 1404  00FF      74   ldl rr4,#(5 <= K)
0186 00FF  
0188 1404  00FF      75   ldl rr4,#(5 <= KN)
018C 00FF  
018E 1404  00FF      76   ldl rr4,#(5 <= SIZEOF REC)
0192 00FF  
0194 1404  0000      77   ldl rr4,#(5 <= back)
             **** ERROR  110
0198 0000  FFFF  
019C FFFF  
019E 1404  0000      78   ldl rr4,#(5 <= fwd)
             **** ERROR  110
01A2 0000  FFFF  
01A6 FFFF  
01A8 1404  0000      79   ldl rr4,#(5 <= xdat)
             **** ERROR  110
01AC 0000  FFFF  
01B0 FFFF  
01B2 1404  0000      80   ldl rr4,#(5 <= other)
             **** ERROR  110
01B6 0000  FFFF  
01BA FFFF  
01BC 1404  00FF      81   ldl rr4,#(5 <= 33)
01C0 00FF  
01C2 1404  00FF      82   ldl rr4,#(5 <= 16)
01C6 00FF  
01C8 1404  00FF      83   ldl rr4,#(5 <= 32)
01CC 00FF  
01CE 1404  0000      84   ldl rr4,#(-5 <= 0)
01D2 0000  
01D4 1404  0000      85   ldl rr4,#(-5 <= 1)
01D8 0000  
01DA 1404  0000      86   ldl rr4,#(-5 <= 5)
01DE 0000  
01E0 1404  00FF      87   ldl rr4,#(-5 <= -5)
01E4 00FF  
01E6 1404  0000      88   ldl rr4,#(-5 <= %7F)
01EA 0000  
01EC 1404  0000      89   ldl rr4,#(-5 <= %FF)
01F0 0000  
01F2 1404  0000      90   ldl rr4,#(-5 <= %7FFF)
01F6 0000  
01F8 1404  0000      91   ldl rr4,#(-5 <= %FFFF)
01FC 0000  
01FE 1404  0000      92   ldl rr4,#(-5 <= %8000)
0202 0000  
0204 1404  0000      93   ldl rr4,#(-5 <= %12345678)
0208 0000  
020A 1404  00FF      94   ldl rr4,#(-5 <= %FFFFFFFF)
020E 00FF  
0210 1404  0000      95   ldl rr4,#(-5 <= 'A')
0214 0000  
0216 1404  0000      96   ldl rr4,#(-5 <= 'AB')
021A 0000  
021C 1404  0000      97   ldl rr4,#(-5 <= K)
0220 0000  
0222 1404  00FF      98   ldl rr4,#(-5 <= KN)
0226 00FF  
0228 1404  0000      99   ldl rr4,#(-5 <= SIZEOF REC)
022C 0000  
022E 1404  0000     100   ldl rr4,#(-5 <= back)
             **** ERROR  110
0232 0000  FFFF  
0236 FFFF  
0238 1404  0000     101   ldl rr4,#(-5 <= fwd)
             **** ERROR  110
023C 0000  FFFF  
0240 FFFF  
0242 1404  0000     102   ldl rr4,#(-5 <= xdat)
             **** ERROR  110
0246 0000  FFFF  
024A FFFF  
024C 1404  0000     103   ldl rr4,#(-5 <= other)
             **** ERROR  110
0250 0000  FFFF  
0254 FFFF  
0256 1404  0000     104   ldl rr4,#(-5 <= 33)
025A 0000  
025C 1404  0000     105   ldl rr4,#(-5 <= 16)
0260 0000  
0262 1404  0000     106   ldl rr4,#(-5 <= 32)
0266 0000  
0268 1404  0000     107   ldl rr4,#(%7F <= 0)
026C 0000  
026E 1404  0000     108   ldl rr4,#(%7F <= 1)
0272 0000  
0274 1404  0000     109   ldl rr4,#(%7F <= 5)
0278 0000  
027A 1404  00FF     110   ldl rr4,#(%7F <= -5)
027E 00FF  
0280 1404  00FF     111   ldl rr4,#(%7F <= %7F)
0284 00FF  
0286 1404  00FF     112   ldl rr4,#(%7F <= %FF)
028A 00FF  
028C 1404  00FF     113   ldl rr4,#(%7F <= %7FFF)
0290 00FF  
0292 1404  00FF     114   ldl rr4,#(%7F <= %FFFF)
0296 00FF  
0298 1404  00FF     115   ldl rr4,#(%7F <= %8000)
029C 00FF  
029E 1404  00FF     116   ldl rr4,#(%7F <= %12345678)
02A2 00FF  
02A4 1404  00FF     117   ldl rr4,#(%7F <= %FFFFFFFF)
02A8 00FF  
02AA 1404  0000     118   ldl rr4,#(%7F <= 'A')
02AE 0000  
02B0 1404  00FF     119   ldl rr4,#(%7F <= 'AB')
02B4 00FF  
02B6 1404  0000     120   ldl rr4,#(%7F <= K)
02BA 0000  
02BC 1404  00FF     121   ldl rr4,#(%7F <= KN)
02C0 00FF  
02C2 1404  0000     122   ldl rr4,#(%7F <= SIZEOF REC)
02C6 0000  
02C8 1404  0000     123   ldl rr4,#(%7F <= back)
             **** ERROR  110
02CC 0000  FFFF  
02D0 FFFF  
02D2 1404  0000     124   ldl rr4,#(%7F <= fwd)
             **** ERROR  110
02D6 0000  FFFF  
02DA FFFF  
02DC 1404  0000     125   ldl rr4,#(%7F <= xdat)
             **** ERROR  110
02E0 0000  FFFF  
02E4 FFFF  
02E6 1404  0000     126   ldl rr4,#(%7F <= other)
             **** ERROR  110
02EA 0000  FFFF  
02EE FFFF  
02F0 1404  0000     127   ldl rr4,#(%7F <= 33)
02F4 0000  
02F6 1404  0000     128   ldl rr4,#(%7F <= 16)
02FA 0000  
02FC 1404  0000     129   ldl rr4,#(%7F <= 32)
0300 0000  
0302 1404  0000     130   ldl rr4,#(%FF <= 0)
0306 0000  
0308 1404  0000     131   ldl rr4,#(%FF <= 1)
030C 0000  
030E 1404  0000     132   ldl rr4,#(%FF <= 5)
0312 0000  
0314 1404  00FF     133   ldl rr4,#(%FF <= -5)
0318 00FF  
031A 1404  0000     134   ldl rr4,#(%FF <= %7F)
031E 0000  
0320 1404  00FF     135   ldl rr4,#(%FF <= %FF)
0324 00FF  
0326 1404  00FF     136   ldl rr4,#(%FF <= %7FFF)
032A 00FF  
032C 1404  00FF     137   ldl rr4,#(%FF <= %FFFF)
0330 00FF  
0332 1404  00FF     138   ldl rr4,#(%FF <= %8000)
0336 00FF  
0338 1404  00FF     139   ldl rr4,#(%FF <= %12345678)
033C 00FF  
033E 1404  00FF     140   ldl rr4,#(%FF <= %FFFFFFFF)
0342 00FF  
0344 1404  0000     141   ldl rr4,#(%FF <= 'A')
0348 0000  
034A 1404  00FF     142   ldl rr4,#(%FF <= 'AB')
034E 00FF  
0350 1404  0000     143   ldl rr4,#(%FF <= K)
0354 0000  
0356 1404  00FF     144   ldl rr4,#(%FF <= KN)
035A 00FF  
035C 1404  0000     145   ldl rr4,#(%FF <= SIZEOF REC)
0360 0000  
0362 1404  0000     146   ldl rr4,#(%FF <= back)
             **** ERROR  110
0366 0000  FFFF  
036A FFFF  
036C 1404  0000     147   ldl rr4,#(%FF <= fwd)
             **** ERROR  110
0370 0000  FFFF  
0374 FFFF  
0376 1404  0000     148   ldl rr4,#(%FF <= xdat)
             **** ERROR  110
037A 0000  FFFF  
037E FFFF  
0380 1404  0000     149   ldl rr4,#(%FF <= other)
             **** ERROR  110
0384 0000  FFFF  
0388 FFFF  
038A 1404  0000     150   ldl rr4,#(%FF <= 33)
038E 0000  
0390 1404  0000     151   ldl rr4,#(%FF <= 16)
0394 0000  
0396 1404  0000     152   ldl rr4,#(%FF <= 32)
039A 0000  
039C 1404  0000     153   ldl rr4,#(%7FFF <= 0)
03A0 0000  
03A2 1404  0000     154   ldl rr4,#(%7FFF <= 1)
03A6 0000  
03A8 1404  0000     155   ldl rr4,#(%7FFF <= 5)
03AC 0000  
03AE 1404  00FF     156   ldl rr4,#(%7FFF <= -5)
03B2 00FF  
03B4 1404  0000     157   ldl rr4,#(%7FFF <= %7F)
03B8 0000  
03BA 1404  0000     158   ldl rr4,#(%7FFF <= %FF)
03BE 0000  
03C0 1404  00FF     159   ldl rr4,#(%7FFF <= %7FFF)
03C4 00FF  
03C6 1404  00FF     160   ldl rr4,#(%7FFF <= %FFFF)
03CA 00FF  
03CC 1404  00FF     161   ldl rr4,#(%7FFF <= %8000)
03D0 00FF  
03D2 1404  00FF     162   ldl rr4,#(%7FFF <= %12345678)
03D6 00FF  
03D8 1404  00FF     163   ldl rr4,#(%7FFF <= %FFFFFFFF)
03DC 00FF  
03DE 1404  0000     164   ldl rr4,#(%7FFF <= 'A')
03E2 0000  
03E4 1404  0000     165   ldl rr4,#(%7FFF <= 'AB')
03E8 0000  
03EA 1404  0000     166   ldl rr4,#(%7FFF <= K)
03EE 0000  
03F0 1404  00FF     167   ldl rr4,#(%7FFF <= KN)
03F4 00FF  
03F6 1404  0000     168   ldl rr4,#(%7FFF <= SIZEOF REC)
03FA 0000  
03FC 1404  0000     169   ldl rr4,#(%7FFF <= back)
             **** ERROR  110
0400 0000  FFFF  
0404 FFFF  
0406 1404  0000     170   ldl rr4,#(%7FFF <= fwd)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     171   ldl rr4,#(%7FFF <= xdat)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     172   ldl rr4,#(%7FFF <= other)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0000     173   ldl rr4,#(%7FFF <= 33)
0428 0000  
042A 1404  0000     174   ldl rr4,#(%7FFF <= 16)
042E 0000  
0430 1404  0000     175   ldl rr4,#(%7FFF <= 32)
0434 0000  
0436 1404  0000     176   ldl rr4,#(%FFFF <= 0)
043A 0000  
043C 1404  0000     177   ldl rr4,#(%FFFF <= 1)
0440 0000  
0442 1404  0000     178   ldl rr4,#(%FFFF <= 5)
0446 0000  
0448 1404  00FF     179   ldl rr4,#(%FFFF <= -5)
044C 00FF  
044E 1404  0000     180   ldl rr4,#(%FFFF <= %7F)
0452 0000  
0454 1404  0000     181   ldl rr4,#(%FFFF <= %FF)
0458 0000  
045A 1404  0000     182   ldl rr4,#(%FFFF <= %7FFF)
045E 0000  
0460 1404  00FF     183   ldl rr4,#(%FFFF <= %FFFF)
0464 00FF  
0466 1404  0000     184   ldl rr4,#(%FFFF <= %8000)
046A 0000  
046C 1404  00FF     185   ldl rr4,#(%FFFF <= %12345678)
0470 00FF  
0472 1404  00FF     186   ldl rr4,#(%FFFF <= %FFFFFFFF)
0476 00FF  
0478 1404  0000     187   ldl rr4,#(%FFFF <= 'A')
047C 0000  
047E 1404  0000     188   ldl rr4,#(%FFFF <= 'AB')
0482 0000  
0484 1404  0000     189   ldl rr4,#(%FFFF <= K)
0488 0000  
048A 1404  00FF     190   ldl rr4,#(%FFFF <= KN)
048E 00FF  
0490 1404  0000     191   ldl rr4,#(%FFFF <= SIZEOF REC)
0494 0000  
0496 1404  0000     192   ldl rr4,#(%FFFF <= back)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     193   ldl rr4,#(%FFFF <= fwd)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     194   ldl rr4,#(%FFFF <= xdat)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     195   ldl rr4,#(%FFFF <= other)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     196   ldl rr4,#(%FFFF <= 33)
04C2 0000  
04C4 1404  0000     197   ldl rr4,#(%FFFF <= 16)
04C8 0000  
04CA 1404  0000     198   ldl rr4,#(%FFFF <= 32)
04CE 0000  
04D0 1404  0000     199   ldl rr4,#(%8000 <= 0)
04D4 0000  
04D6 1404  0000     200   ldl rr4,#(%8000 <= 1)
04DA 0000  
04DC 1404  0000     201   ldl rr4,#(%8000 <= 5)
04E0 0000  
04E2 1404  00FF     202   ldl rr4,#(%8000 <= -5)
04E6 00FF  
04E8 1404  0000     203   ldl rr4,#(%8000 <= %7F)
04EC 0000  
04EE 1404  0000     204   ldl rr4,#(%8000 <= %FF)
04F2 0000  
04F4 1404  0000     205   ldl rr4,#(%8000 <= %7FFF)
04F8 0000  
04FA 1404  00FF     206   ldl rr4,#(%8000 <= %FFFF)
04FE 00FF  
0500 1404  00FF     207   ldl rr4,#(%8000 <= %8000)
0504 00FF  
0506 1404  00FF     208   ldl rr4,#(%8000 <= %12345678)
050A 00FF  
050C 1404  00FF     209   ldl rr4,#(%8000 <= %FFFFFFFF)
0510 00FF  
0512 1404  0000     210   ldl rr4,#(%8000 <= 'A')
0516 0000  
0518 1404  0000     211   ldl rr4,#(%8000 <= 'AB')
051C 0000  
051E 1404  0000     212   ldl rr4,#(%8000 <= K)
0522 0000  
0524 1404  00FF     213   ldl rr4,#(%8000 <= KN)
0528 00FF  
052A 1404  0000     214   ldl rr4,#(%8000 <= SIZEOF REC)
052E 0000  
0530 1404  0000     215   ldl rr4,#(%8000 <= back)
             **** ERROR  110
0534 0000  FFFF  
0538 FFFF  
053A 1404  0000     216   ldl rr4,#(%8000 <= fwd)
             **** ERROR  110
053E 0000  FFFF  
0542 FFFF  
0544 1404  0000     217   ldl rr4,#(%8000 <= xdat)
             **** ERROR  110
0548 0000  FFFF  
054C FFFF  
054E 1404  0000     218   ldl rr4,#(%8000 <= other)
             **** ERROR  110
0552 0000  FFFF  
0556 FFFF  
0558 1404  0000     219   ldl rr4,#(%8000 <= 33)
055C 0000  
055E 1404  0000     220   ldl rr4,#(%8000 <= 16)
0562 0000  
0564 1404  0000     221   ldl rr4,#(%8000 <= 32)
0568 0000  
056A 1404  0000     222   ldl rr4,#(%12345678 <= 0)
056E 0000  
0570 1404  0000     223   ldl rr4,#(%12345678 <= 1)
0574 0000  
0576 1404  0000     224   ldl rr4,#(%12345678 <= 5)
057A 0000  
057C 1404  00FF     225   ldl rr4,#(%12345678 <= -5)
0580 00FF  
0582 1404  0000     226   ldl rr4,#(%12345678 <= %7F)
0586 0000  
0588 1404  0000     227   ldl rr4,#(%12345678 <= %FF)
058C 0000  
058E 1404  0000     228   ldl rr4,#(%12345678 <= %7FFF)
0592 0000  
0594 1404  0000     229   ldl rr4,#(%12345678 <= %FFFF)
0598 0000  
059A 1404  0000     230   ldl rr4,#(%12345678 <= %8000)
059E 0000  
05A0 1404  00FF     231   ldl rr4,#(%12345678 <= %12345678)
05A4 00FF  
05A6 1404  00FF     232   ldl rr4,#(%12345678 <= %FFFFFFFF)
05AA 00FF  
05AC 1404  0000     233   ldl rr4,#(%12345678 <= 'A')
05B0 0000  
05B2 1404  0000     234   ldl rr4,#(%12345678 <= 'AB')
05B6 0000  
05B8 1404  0000     235   ldl rr4,#(%12345678 <= K)
05BC 0000  
05BE 1404  00FF     236   ldl rr4,#(%12345678 <= KN)
05C2 00FF  
05C4 1404  0000     237   ldl rr4,#(%12345678 <= SIZEOF REC)
05C8 0000  
05CA 1404  0000     238   ldl rr4,#(%12345678 <= back)
             **** ERROR  110
05CE 0000  FFFF  
05D2 FFFF  
05D4 1404  0000     239   ldl rr4,#(%12345678 <= fwd)
             **** ERROR  110
05D8 0000  FFFF  
05DC FFFF  
05DE 1404  0000     240   ldl rr4,#(%12345678 <= xdat)
             **** ERROR  110
05E2 0000  FFFF  
05E6 FFFF  
05E8 1404  0000     241   ldl rr4,#(%12345678 <= other)
             **** ERROR  110
05EC 0000  FFFF  
05F0 FFFF  
05F2 1404  0000     242   ldl rr4,#(%12345678 <= 33)
05F6 0000  
05F8 1404  0000     243   ldl rr4,#(%12345678 <= 16)
05FC 0000  
05FE 1404  0000     244   ldl rr4,#(%12345678 <= 32)
0602 0000  
0604 1404  0000     245   ldl rr4,#(%FFFFFFFF <= 0)
0608 0000  
060A 1404  0000     246   ldl rr4,#(%FFFFFFFF <= 1)
060E 0000  
0610 1404  0000     247   ldl rr4,#(%FFFFFFFF <= 5)
0614 0000  
0616 1404  0000     248   ldl rr4,#(%FFFFFFFF <= -5)
061A 0000  
061C 1404  0000     249   ldl rr4,#(%FFFFFFFF <= %7F)
0620 0000  
0622 1404  0000     250   ldl rr4,#(%FFFFFFFF <= %FF)
0626 0000  
0628 1404  0000     251   ldl rr4,#(%FFFFFFFF <= %7FFF)
062C 0000  
062E 1404  0000     252   ldl rr4,#(%FFFFFFFF <= %FFFF)
0632 0000  
0634 1404  0000     253   ldl rr4,#(%FFFFFFFF <= %8000)
0638 0000  
063A 1404  0000     254   ldl rr4,#(%FFFFFFFF <= %12345678)
063E 0000  
0640 1404  00FF     255   ldl rr4,#(%FFFFFFFF <= %FFFFFFFF)
0644 00FF  
0646 1404  0000     256   ldl rr4,#(%FFFFFFFF <= 'A')
064A 0000  
064C 1404  0000     257   ldl rr4,#(%FFFFFFFF <= 'AB')
0650 0000  
0652 1404  0000     258   ldl rr4,#(%FFFFFFFF <= K)
0656 0000  
0658 1404  0000     259   ldl rr4,#(%FFFFFFFF <= KN)
065C 0000  
065E 1404  0000     260   ldl rr4,#(%FFFFFFFF <= SIZEOF REC)
0662 0000  
0664 1404  0000     261   ldl rr4,#(%FFFFFFFF <= back)
             **** ERROR  110
0668 0000  FFFF  
066C FFFF  
066E 1404  0000     262   ldl rr4,#(%FFFFFFFF <= fwd)
             **** ERROR  110
0672 0000  FFFF  
0676 FFFF  
0678 1404  0000     263   ldl rr4,#(%FFFFFFFF <= xdat)
             **** ERROR  110
067C 0000  FFFF  
0680 FFFF  
0682 1404  0000     264   ldl rr4,#(%FFFFFFFF <= other)
             **** ERROR  110
0686 0000  FFFF  
068A FFFF  
068C 1404  0000     265   ldl rr4,#(%FFFFFFFF <= 33)
0690 0000  
0692 1404  0000     266   ldl rr4,#(%FFFFFFFF <= 16)
0696 0000  
0698 1404  0000     267   ldl rr4,#(%FFFFFFFF <= 32)
069C 0000  
069E 1404  0000     268   ldl rr4,#('A' <= 0)
06A2 0000  
06A4 1404  0000     269   ldl rr4,#('A' <= 1)
06A8 0000  
06AA 1404  0000     270   ldl rr4,#('A' <= 5)
06AE 0000  
06B0 1404  00FF     271   ldl rr4,#('A' <= -5)
06B4 00FF  
06B6 1404  00FF     272   ldl rr4,#('A' <= %7F)
06BA 00FF  
06BC 1404  00FF     273   ldl rr4,#('A' <= %FF)
06C0 00FF  
06C2 1404  00FF     274   ldl rr4,#('A' <= %7FFF)
06C6 00FF  
06C8 1404  00FF     275   ldl rr4,#('A' <= %FFFF)
06CC 00FF  
06CE 1404  00FF     276   ldl rr4,#('A' <= %8000)
06D2 00FF  
06D4 1404  00FF     277   ldl rr4,#('A' <= %12345678)
06D8 00FF  
06DA 1404  00FF     278   ldl rr4,#('A' <= %FFFFFFFF)
06DE 00FF  
06E0 1404  00FF     279   ldl rr4,#('A' <= 'A')
06E4 00FF  
06E6 1404  00FF     280   ldl rr4,#('A' <= 'AB')
06EA 00FF  
06EC 1404  0000     281   ldl rr4,#('A' <= K)
06F0 0000  
06F2 1404  00FF     282   ldl rr4,#('A' <= KN)
06F6 00FF  
06F8 1404  0000     283   ldl rr4,#('A' <= SIZEOF REC)
06FC 0000  
06FE 1404  0000     284   ldl rr4,#('A' <= back)
             **** ERROR  110
0702 0000  FFFF  
0706 FFFF  
0708 1404  0000     285   ldl rr4,#('A' <= fwd)
             **** ERROR  110
070C 0000  FFFF  
0710 FFFF  
0712 1404  0000     286   ldl rr4,#('A' <= xdat)
             **** ERROR  110
0716 0000  FFFF  
071A FFFF  
071C 1404  0000     287   ldl rr4,#('A' <= other)
             **** ERROR  110
0720 0000  FFFF  
0724 FFFF  
0726 1404  0000     288   ldl rr4,#('A' <= 33)
072A 0000  
072C 1404  0000     289   ldl rr4,#('A' <= 16)
0730 0000  
0732 1404  0000     290   ldl rr4,#('A' <= 32)
0736 0000  
0738 1404  0000     291   ldl rr4,#('AB' <= 0)
073C 0000  
073E 1404  0000     292   ldl rr4,#('AB' <= 1)
0742 0000  
0744 1404  0000     293   ldl rr4,#('AB' <= 5)
0748 0000  
074A 1404  00FF     294   ldl rr4,#('AB' <= -5)
074E 00FF  
0750 1404  0000     295   ldl rr4,#('AB' <= %7F)
0754 0000  
0756 1404  0000     296   ldl rr4,#('AB' <= %FF)
075A 0000  
075C 1404  00FF     297   ldl rr4,#('AB' <= %7FFF)
0760 00FF  
0762 1404  00FF     298   ldl rr4,#('AB' <= %FFFF)
0766 00FF  
0768 1404  00FF     299   ldl rr4,#('AB' <= %8000)
076C 00FF  
076E 1404  00FF     300   ldl rr4,#('AB' <= %12345678)
0772 00FF  
0774 1404  00FF     301   ldl rr4,#('AB' <= %FFFFFFFF)
0778 00FF  
077A 1404  0000     302   ldl rr4,#('AB' <= 'A')
077E 0000  
0780 1404  00FF     303   ldl rr4,#('AB' <= 'AB')
0784 00FF  
0786 1404  0000     304   ldl rr4,#('AB' <= K)
078A 0000  
078C 1404  00FF     305   ldl rr4,#('AB' <= KN)
0790 00FF  
0792 1404  0000     306   ldl rr4,#('AB' <= SIZEOF REC)
0796 0000  
0798 1404  0000     307   ldl rr4,#('AB' <= back)
             **** ERROR  110
079C 0000  FFFF  
07A0 FFFF  
07A2 1404  0000     308   ldl rr4,#('AB' <= fwd)
             **** ERROR  110
07A6 0000  FFFF  
07AA FFFF  
07AC 1404  0000     309   ldl rr4,#('AB' <= xdat)
             **** ERROR  110
07B0 0000  FFFF  
07B4 FFFF  
07B6 1404  0000     310   ldl rr4,#('AB' <= other)
             **** ERROR  110
07BA 0000  FFFF  
07BE FFFF  
07C0 1404  0000     311   ldl rr4,#('AB' <= 33)
07C4 0000  
07C6 1404  0000     312   ldl rr4,#('AB' <= 16)
07CA 0000  
07CC 1404  0000     313   ldl rr4,#('AB' <= 32)
07D0 0000  
07D2 1404  0000     314   ldl rr4,#(K <= 0)
07D6 0000  
07D8 1404  0000     315   ldl rr4,#(K <= 1)
07DC 0000  
07DE 1404  0000     316   ldl rr4,#(K <= 5)
07E2 0000  
07E4 1404  00FF     317   ldl rr4,#(K <= -5)
07E8 00FF  
07EA 1404  00FF     318   ldl rr4,#(K <= %7F)
07EE 00FF  
07F0 1404  00FF     319   ldl rr4,#(K <= %FF)
07F4 00FF  
07F6 1404  00FF     320   ldl rr4,#(K <= %7FFF)
07FA 00FF  
07FC 1404  00FF     321   ldl rr4,#(K <= %FFFF)
0800 00FF  
0802 1404  00FF     322   ldl rr4,#(K <= %8000)
0806 00FF  
0808 1404  00FF     323   ldl rr4,#(K <= %12345678)
080C 00FF  
080E 1404  00FF     324   ldl rr4,#(K <= %FFFFFFFF)
0812 00FF  
0814 1404  00FF     325   ldl rr4,#(K <= 'A')
0818 00FF  
081A 1404  00FF     326   ldl rr4,#(K <= 'AB')
081E 00FF  
0820 1404  00FF     327   ldl rr4,#(K <= K)
0824 00FF  
0826 1404  00FF     328   ldl rr4,#(K <= KN)
082A 00FF  
082C 1404  00FF     329   ldl rr4,#(K <= SIZEOF REC)
0830 00FF  
0832 1404  0000     330   ldl rr4,#(K <= back)
             **** ERROR  110
0836 0000  FFFF  
083A FFFF  
083C 1404  0000     331   ldl rr4,#(K <= fwd)
             **** ERROR  110
0840 0000  FFFF  
0844 FFFF  
0846 1404  0000     332   ldl rr4,#(K <= xdat)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     333   ldl rr4,#(K <= other)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  00FF     334   ldl rr4,#(K <= 33)
085E 00FF  
0860 1404  00FF     335   ldl rr4,#(K <= 16)
0864 00FF  
0866 1404  00FF     336   ldl rr4,#(K <= 32)
086A 00FF  
086C 1404  0000     337   ldl rr4,#(KN <= 0)
0870 0000  
0872 1404  0000     338   ldl rr4,#(KN <= 1)
0876 0000  
0878 1404  0000     339   ldl rr4,#(KN <= 5)
087C 0000  
087E 1404  0000     340   ldl rr4,#(KN <= -5)
0882 0000  
0884 1404  0000     341   ldl rr4,#(KN <= %7F)
0888 0000  
088A 1404  0000     342   ldl rr4,#(KN <= %FF)
088E 0000  
0890 1404  0000     343   ldl rr4,#(KN <= %7FFF)
0894 0000  
0896 1404  0000     344   ldl rr4,#(KN <= %FFFF)
089A 0000  
089C 1404  0000     345   ldl rr4,#(KN <= %8000)
08A0 0000  
08A2 1404  0000     346   ldl rr4,#(KN <= %12345678)
08A6 0000  
08A8 1404  00FF     347   ldl rr4,#(KN <= %FFFFFFFF)
08AC 00FF  
08AE 1404  0000     348   ldl rr4,#(KN <= 'A')
08B2 0000  
08B4 1404  0000     349   ldl rr4,#(KN <= 'AB')
08B8 0000  
08BA 1404  0000     350   ldl rr4,#(KN <= K)
08BE 0000  
08C0 1404  00FF     351   ldl rr4,#(KN <= KN)
08C4 00FF  
08C6 1404  0000     352   ldl rr4,#(KN <= SIZEOF REC)
08CA 0000  
08CC 1404  0000     353   ldl rr4,#(KN <= back)
             **** ERROR  110
08D0 0000  FFFF  
08D4 FFFF  
08D6 1404  0000     354   ldl rr4,#(KN <= fwd)
             **** ERROR  110
08DA 0000  FFFF  
08DE FFFF  
08E0 1404  0000     355   ldl rr4,#(KN <= xdat)
             **** ERROR  110
08E4 0000  FFFF  
08E8 FFFF  
08EA 1404  0000     356   ldl rr4,#(KN <= other)
             **** ERROR  110
08EE 0000  FFFF  
08F2 FFFF  
08F4 1404  0000     357   ldl rr4,#(KN <= 33)
08F8 0000  
08FA 1404  0000     358   ldl rr4,#(KN <= 16)
08FE 0000  
0900 1404  0000     359   ldl rr4,#(KN <= 32)
0904 0000  
0906 1404  0000     360   ldl rr4,#(SIZEOF REC <= 0)
090A 0000  
090C 1404  0000     361   ldl rr4,#(SIZEOF REC <= 1)
0910 0000  
0912 1404  0000     362   ldl rr4,#(SIZEOF REC <= 5)
0916 0000  
0918 1404  00FF     363   ldl rr4,#(SIZEOF REC <= -5)
091C 00FF  
091E 1404  00FF     364   ldl rr4,#(SIZEOF REC <= %7F)
0922 00FF  
0924 1404  00FF     365   ldl rr4,#(SIZEOF REC <= %FF)
0928 00FF  
092A 1404  00FF     366   ldl rr4,#(SIZEOF REC <= %7FFF)
092E 00FF  
0930 1404  00FF     367   ldl rr4,#(SIZEOF REC <= %FFFF)
0934 00FF  
0936 1404  00FF     368   ldl rr4,#(SIZEOF REC <= %8000)
093A 00FF  
093C 1404  00FF     369   ldl rr4,#(SIZEOF REC <= %12345678)
0940 00FF  
0942 1404  00FF     370   ldl rr4,#(SIZEOF REC <= %FFFFFFFF)
0946 00FF  
0948 1404  00FF     371   ldl rr4,#(SIZEOF REC <= 'A')
094C 00FF  
094E 1404  00FF     372   ldl rr4,#(SIZEOF REC <= 'AB')
0952 00FF  
0954 1404  0000     373   ldl rr4,#(SIZEOF REC <= K)
0958 0000  
095A 1404  00FF     374   ldl rr4,#(SIZEOF REC <= KN)
095E 00FF  
0960 1404  00FF     375   ldl rr4,#(SIZEOF REC <= SIZEOF REC)
0964 00FF  
0966 1404  0000     376   ldl rr4,#(SIZEOF REC <= back)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     377   ldl rr4,#(SIZEOF REC <= fwd)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     378   ldl rr4,#(SIZEOF REC <= xdat)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     379   ldl rr4,#(SIZEOF REC <= other)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  00FF     380   ldl rr4,#(SIZEOF REC <= 33)
0992 00FF  
0994 1404  00FF     381   ldl rr4,#(SIZEOF REC <= 16)
0998 00FF  
099A 1404  00FF     382   ldl rr4,#(SIZEOF REC <= 32)
099E 00FF  
09A0 1404  0000     383   ldl rr4,#(back <= 0)
             **** ERROR  110
09A4 0000  FFFF  
09A8 FFFF  
09AA 1404  0000     384   ldl rr4,#(back <= 1)
             **** ERROR  110
09AE 0000  FFFF  
09B2 FFFF  
09B4 1404  0000     385   ldl rr4,#(back <= 5)
             **** ERROR  110
09B8 0000  FFFF  
09BC FFFF  
09BE 1404  0000     386   ldl rr4,#(back <= -5)
             **** ERROR  110
09C2 0000  FFFF  
09C6 FFFF  
09C8 1404  0000     387   ldl rr4,#(back <= %7F)
             **** ERROR  110
09CC 0000  FFFF  
09D0 FFFF  
09D2 1404  0000     388   ldl rr4,#(back <= %FF)
             **** ERROR  110
09D6 0000  FFFF  
09DA FFFF  
09DC 1404  0000     389   ldl rr4,#(back <= %7FFF)
             **** ERROR  110
09E0 0000  FFFF  
09E4 FFFF  
09E6 1404  0000     390   ldl rr4,#(back <= %FFFF)
             **** ERROR  110
09EA 0000  FFFF  
09EE FFFF  
09F0 1404  0000     391   ldl rr4,#(back <= %8000)
             **** ERROR  110
09F4 0000  FFFF  
09F8 FFFF  
09FA 1404  0000     392   ldl rr4,#(back <= %12345678)
             **** ERROR  110
09FE 0000  FFFF  
0A02 FFFF  
0A04 1404  0000     393   ldl rr4,#(back <= %FFFFFFFF)
             **** ERROR  110
0A08 0000  FFFF  
0A0C FFFF  
0A0E 1404  0000     394   ldl rr4,#(back <= 'A')
             **** ERROR  110
0A12 0000  FFFF  
0A16 FFFF  
0A18 1404  0000     395   ldl rr4,#(back <= 'AB')
             **** ERROR  110
0A1C 0000  FFFF  
0A20 FFFF  
0A22 1404  0000     396   ldl rr4,#(back <= K)
             **** ERROR  110
0A26 0000  FFFF  
0A2A FFFF  
0A2C 1404  0000     397   ldl rr4,#(back <= KN)
             **** ERROR  110
0A30 0000  FFFF  
0A34 FFFF  
0A36 1404  0000     398   ldl rr4,#(back <= SIZEOF REC)
             **** ERROR  110
0A3A 0000  FFFF  
0A3E FFFF  
0A40 1404  0000     399   ldl rr4,#(back <= back)
             **** ERROR  110
0A44 0000  FFFF  
0A48 FFFF  
0A4A 1404  0000     400   ldl rr4,#(back <= fwd)
             **** ERROR  110
0A4E 0000  FFFF  
0A52 FFFF  
0A54 1404  0000     401   ldl rr4,#(back <= xdat)
             **** ERROR  110
0A58 0000  FFFF  
0A5C FFFF  
0A5E 1404  0000     402   ldl rr4,#(back <= other)
             **** ERROR  110
0A62 0000  FFFF  
0A66 FFFF  
0A68 1404  0000     403   ldl rr4,#(back <= 33)
             **** ERROR  110
0A6C 0000  FFFF  
0A70 FFFF  
0A72 1404  0000     404   ldl rr4,#(back <= 16)
             **** ERROR  110
0A76 0000  FFFF  
0A7A FFFF  
0A7C 1404  0000     405   ldl rr4,#(back <= 32)
             **** ERROR  110
0A80 0000  FFFF  
0A84 FFFF  
0A86 1404  0000     406   ldl rr4,#(fwd <= 0)
             **** ERROR  110
0A8A 0000  FFFF  
0A8E FFFF  
0A90 1404  0000     407   ldl rr4,#(fwd <= 1)
             **** ERROR  110
0A94 0000  FFFF  
0A98 FFFF  
0A9A 1404  0000     408   ldl rr4,#(fwd <= 5)
             **** ERROR  110
0A9E 0000  FFFF  
0AA2 FFFF  
0AA4 1404  0000     409   ldl rr4,#(fwd <= -5)
             **** ERROR  110
0AA8 0000  FFFF  
0AAC FFFF  
0AAE 1404  0000     410   ldl rr4,#(fwd <= %7F)
             **** ERROR  110
0AB2 0000  FFFF  
0AB6 FFFF  
0AB8 1404  0000     411   ldl rr4,#(fwd <= %FF)
             **** ERROR  110
0ABC 0000  FFFF  
0AC0 FFFF  
0AC2 1404  0000     412   ldl rr4,#(fwd <= %7FFF)
             **** ERROR  110
0AC6 0000  FFFF  
0ACA FFFF  
0ACC 1404  0000     413   ldl rr4,#(fwd <= %FFFF)
             **** ERROR  110
0AD0 0000  FFFF  
0AD4 FFFF  
0AD6 1404  0000     414   ldl rr4,#(fwd <= %8000)
             **** ERROR  110
0ADA 0000  FFFF  
0ADE FFFF  
0AE0 1404  0000     415   ldl rr4,#(fwd <= %12345678)
             **** ERROR  110
0AE4 0000  FFFF  
0AE8 FFFF  
0AEA 1404  0000     416   ldl rr4,#(fwd <= %FFFFFFFF)
             **** ERROR  110
0AEE 0000  FFFF  
0AF2 FFFF  
0AF4 1404  0000     417   ldl rr4,#(fwd <= 'A')
             **** ERROR  110
0AF8 0000  FFFF  
0AFC FFFF  
0AFE 1404  0000     418   ldl rr4,#(fwd <= 'AB')
             **** ERROR  110
0B02 0000  FFFF  
0B06 FFFF  
0B08 1404  0000     419   ldl rr4,#(fwd <= K)
             **** ERROR  110
0B0C 0000  FFFF  
0B10 FFFF  
0B12 1404  0000     420   ldl rr4,#(fwd <= KN)
             **** ERROR  110
0B16 0000  FFFF  
0B1A FFFF  
0B1C 1404  0000     421   ldl rr4,#(fwd <= SIZEOF REC)
             **** ERROR  110
0B20 0000  FFFF  
0B24 FFFF  
0B26 1404  0000     422   ldl rr4,#(fwd <= back)
             **** ERROR  110
0B2A 0000  FFFF  
0B2E FFFF  
0B30 1404  0000     423   ldl rr4,#(fwd <= fwd)
             **** ERROR  110
0B34 0000  FFFF  
0B38 FFFF  
0B3A 1404  0000     424   ldl rr4,#(fwd <= xdat)
             **** ERROR  110
0B3E 0000  FFFF  
0B42 FFFF  
0B44 1404  0000     425   ldl rr4,#(fwd <= other)
             **** ERROR  110
0B48 0000  FFFF  
0B4C FFFF  
0B4E 1404  0000     426   ldl rr4,#(fwd <= 33)
             **** ERROR  110
0B52 0000  FFFF  
0B56 FFFF  
0B58 1404  0000     427   ldl rr4,#(fwd <= 16)
             **** ERROR  110
0B5C 0000  FFFF  
0B60 FFFF  
0B62 1404  0000     428   ldl rr4,#(fwd <= 32)
             **** ERROR  110
0B66 0000  FFFF  
0B6A FFFF  
0B6C 1404  0000     429   ldl rr4,#(xdat <= 0)
             **** ERROR  110
0B70 0000  FFFF  
0B74 FFFF  
0B76 1404  0000     430   ldl rr4,#(xdat <= 1)
             **** ERROR  110
0B7A 0000  FFFF  
0B7E FFFF  
0B80 1404  0000     431   ldl rr4,#(xdat <= 5)
             **** ERROR  110
0B84 0000  FFFF  
0B88 FFFF  
0B8A 1404  0000     432   ldl rr4,#(xdat <= -5)
             **** ERROR  110
0B8E 0000  FFFF  
0B92 FFFF  
0B94 1404  0000     433   ldl rr4,#(xdat <= %7F)
             **** ERROR  110
0B98 0000  FFFF  
0B9C FFFF  
0B9E 1404  0000     434   ldl rr4,#(xdat <= %FF)
             **** ERROR  110
0BA2 0000  FFFF  
0BA6 FFFF  
0BA8 1404  0000     435   ldl rr4,#(xdat <= %7FFF)
             **** ERROR  110
0BAC 0000  FFFF  
0BB0 FFFF  
0BB2 1404  0000     436   ldl rr4,#(xdat <= %FFFF)
             **** ERROR  110
0BB6 0000  FFFF  
0BBA FFFF  
0BBC 1404  0000     437   ldl rr4,#(xdat <= %8000)
             **** ERROR  110
0BC0 0000  FFFF  
0BC4 FFFF  
0BC6 1404  0000     438   ldl rr4,#(xdat <= %12345678)
             **** ERROR  110
0BCA 0000  FFFF  
0BCE FFFF  
0BD0 1404  0000     439   ldl rr4,#(xdat <= %FFFFFFFF)
             **** ERROR  110
0BD4 0000  FFFF  
0BD8 FFFF  
0BDA 1404  0000     440   ldl rr4,#(xdat <= 'A')
             **** ERROR  110
0BDE 0000  FFFF  
0BE2 FFFF  
0BE4 1404  0000     441   ldl rr4,#(xdat <= 'AB')
             **** ERROR  110
0BE8 0000  FFFF  
0BEC FFFF  
0BEE 1404  0000     442   ldl rr4,#(xdat <= K)
             **** ERROR  110
0BF2 0000  FFFF  
0BF6 FFFF  
0BF8 1404  0000     443   ldl rr4,#(xdat <= KN)
             **** ERROR  110
0BFC 0000  FFFF  
0C00 FFFF  
0C02 1404  0000     444   ldl rr4,#(xdat <= SIZEOF REC)
             **** ERROR  110
0C06 0000  FFFF  
0C0A FFFF  
0C0C 1404  0000     445   ldl rr4,#(xdat <= back)
             **** ERROR  110
0C10 0000  FFFF  
0C14 FFFF  
0C16 1404  0000     446   ldl rr4,#(xdat <= fwd)
             **** ERROR  110
0C1A 0000  FFFF  
0C1E FFFF  
0C20 1404  0000     447   ldl rr4,#(xdat <= xdat)
             **** ERROR  110
0C24 0000  FFFF  
0C28 FFFF  
0C2A 1404  0000     448   ldl rr4,#(xdat <= other)
             **** ERROR  110
0C2E 0000  FFFF  
0C32 FFFF  
0C34 1404  0000     449   ldl rr4,#(xdat <= 33)
             **** ERROR  110
0C38 0000  FFFF  
0C3C FFFF  
0C3E 1404  0000     450   ldl rr4,#(xdat <= 16)
             **** ERROR  110
0C42 0000  FFFF  
0C46 FFFF  
0C48 1404  0000     451   ldl rr4,#(xdat <= 32)
             **** ERROR  110
0C4C 0000  FFFF  
0C50 FFFF  
0C52 1404  0000     452   ldl rr4,#(other <= 0)
             **** ERROR  110
0C56 0000  FFFF  
0C5A FFFF  
0C5C 1404  0000     453   ldl rr4,#(other <= 1)
             **** ERROR  110
0C60 0000  FFFF  
0C64 FFFF  
0C66 1404  0000     454   ldl rr4,#(other <= 5)
             **** ERROR  110
0C6A 0000  FFFF  
0C6E FFFF  
0C70 1404  0000     455   ldl rr4,#(other <= -5)
             **** ERROR  110
0C74 0000  FFFF  
0C78 FFFF  
0C7A 1404  0000     456   ldl rr4,#(other <= %7F)
             **** ERROR  110
0C7E 0000  FFFF  
0C82 FFFF  
0C84 1404  0000     457   ldl rr4,#(other <= %FF)
             **** ERROR  110
0C88 0000  FFFF  
0C8C FFFF  
0C8E 1404  0000     458   ldl rr4,#(other <= %7FFF)
             **** ERROR  110
0C92 0000  FFFF  
0C96 FFFF  
0C98 1404  0000     459   ldl rr4,#(other <= %FFFF)
             **** ERROR  110
0C9C 0000  FFFF  
0CA0 FFFF  
0CA2 1404  0000     460   ldl rr4,#(other <= %8000)
             **** ERROR  110
0CA6 0000  FFFF  
0CAA FFFF  
0CAC 1404  0000     461   ldl rr4,#(other <= %12345678)
             **** ERROR  110
0CB0 0000  FFFF  
0CB4 FFFF  
0CB6 1404  0000     462   ldl rr4,#(other <= %FFFFFFFF)
             **** ERROR  110
0CBA 0000  FFFF  
0CBE FFFF  
0CC0 1404  0000     463   ldl rr4,#(other <= 'A')
             **** ERROR  110
0CC4 0000  FFFF  
0CC8 FFFF  
0CCA 1404  0000     464   ldl rr4,#(other <= 'AB')
             **** ERROR  110
0CCE 0000  FFFF  
0CD2 FFFF  
0CD4 1404  0000     465   ldl rr4,#(other <= K)
             **** ERROR  110
0CD8 0000  FFFF  
0CDC FFFF  
0CDE 1404  0000     466   ldl rr4,#(other <= KN)
             **** ERROR  110
0CE2 0000  FFFF  
0CE6 FFFF  
0CE8 1404  0000     467   ldl rr4,#(other <= SIZEOF REC)
             **** ERROR  110
0CEC 0000  FFFF  
0CF0 FFFF  
0CF2 1404  0000     468   ldl rr4,#(other <= back)
             **** ERROR  110
0CF6 0000  FFFF  
0CFA FFFF  
0CFC 1404  0000     469   ldl rr4,#(other <= fwd)
             **** ERROR  110
0D00 0000  FFFF  
0D04 FFFF  
0D06 1404  0000     470   ldl rr4,#(other <= xdat)
             **** ERROR  110
0D0A 0000  FFFF  
0D0E FFFF  
0D10 1404  0000     471   ldl rr4,#(other <= other)
             **** ERROR  110
0D14 0000  FFFF  
0D18 FFFF  
0D1A 1404  0000     472   ldl rr4,#(other <= 33)
             **** ERROR  110
0D1E 0000  FFFF  
0D22 FFFF  
0D24 1404  0000     473   ldl rr4,#(other <= 16)
             **** ERROR  110
0D28 0000  FFFF  
0D2C FFFF  
0D2E 1404  0000     474   ldl rr4,#(other <= 32)
             **** ERROR  110
0D32 0000  FFFF  
0D36 FFFF  
0D38 1404  0000     475   ldl rr4,#(33 <= 0)
0D3C 0000  
0D3E 1404  0000     476   ldl rr4,#(33 <= 1)
0D42 0000  
0D44 1404  0000     477   ldl rr4,#(33 <= 5)
0D48 0000  
0D4A 1404  00FF     478   ldl rr4,#(33 <= -5)
0D4E 00FF  
0D50 1404  00FF     479   ldl rr4,#(33 <= %7F)
0D54 00FF  
0D56 1404  00FF     480   ldl rr4,#(33 <= %FF)
0D5A 00FF  
0D5C 1404  00FF     481   ldl rr4,#(33 <= %7FFF)
0D60 00FF  
0D62 1404  00FF     482   ldl rr4,#(33 <= %FFFF)
0D66 00FF  
0D68 1404  00FF     483   ldl rr4,#(33 <= %8000)
0D6C 00FF  
0D6E 1404  00FF     484   ldl rr4,#(33 <= %12345678)
0D72 00FF  
0D74 1404  00FF     485   ldl rr4,#(33 <= %FFFFFFFF)
0D78 00FF  
0D7A 1404  00FF     486   ldl rr4,#(33 <= 'A')
0D7E 00FF  
0D80 1404  00FF     487   ldl rr4,#(33 <= 'AB')
0D84 00FF  
0D86 1404  0000     488   ldl rr4,#(33 <= K)
0D8A 0000  
0D8C 1404  00FF     489   ldl rr4,#(33 <= KN)
0D90 00FF  
0D92 1404  0000     490   ldl rr4,#(33 <= SIZEOF REC)
0D96 0000  
0D98 1404  0000     491   ldl rr4,#(33 <= back)
             **** ERROR  110
0D9C 0000  FFFF  
0DA0 FFFF  
0DA2 1404  0000     492   ldl rr4,#(33 <= fwd)
             **** ERROR  110
0DA6 0000  FFFF  
0DAA FFFF  
0DAC 1404  0000     493   ldl rr4,#(33 <= xdat)
             **** ERROR  110
0DB0 0000  FFFF  
0DB4 FFFF  
0DB6 1404  0000     494   ldl rr4,#(33 <= other)
             **** ERROR  110
0DBA 0000  FFFF  
0DBE FFFF  
0DC0 1404  00FF     495   ldl rr4,#(33 <= 33)
0DC4 00FF  
0DC6 1404  0000     496   ldl rr4,#(33 <= 16)
0DCA 0000  
0DCC 1404  0000     497   ldl rr4,#(33 <= 32)
0DD0 0000  
0DD2 1404  0000     498   ldl rr4,#(16 <= 0)
0DD6 0000  
0DD8 1404  0000     499   ldl rr4,#(16 <= 1)
0DDC 0000  
0DDE 1404  0000     500   ldl rr4,#(16 <= 5)
0DE2 0000  
0DE4 1404  00FF     501   ldl rr4,#(16 <= -5)
0DE8 00FF  
0DEA 1404  00FF     502   ldl rr4,#(16 <= %7F)
0DEE 00FF  
0DF0 1404  00FF     503   ldl rr4,#(16 <= %FF)
0DF4 00FF  
0DF6 1404  00FF     504   ldl rr4,#(16 <= %7FFF)
0DFA 00FF  
0DFC 1404  00FF     505   ldl rr4,#(16 <= %FFFF)
0E00 00FF  
0E02 1404  00FF     506   ldl rr4,#(16 <= %8000)
0E06 00FF  
0E08 1404  00FF     507   ldl rr4,#(16 <= %12345678)
0E0C 00FF  
0E0E 1404  00FF     508   ldl rr4,#(16 <= %FFFFFFFF)
0E12 00FF  
0E14 1404  00FF     509   ldl rr4,#(16 <= 'A')
0E18 00FF  
0E1A 1404  00FF     510   ldl rr4,#(16 <= 'AB')
0E1E 00FF  
0E20 1404  0000     511   ldl rr4,#(16 <= K)
0E24 0000  
0E26 1404  00FF     512   ldl rr4,#(16 <= KN)
0E2A 00FF  
0E2C 1404  0000     513   ldl rr4,#(16 <= SIZEOF REC)
0E30 0000  
0E32 1404  0000     514   ldl rr4,#(16 <= back)
             **** ERROR  110
0E36 0000  FFFF  
0E3A FFFF  
0E3C 1404  0000     515   ldl rr4,#(16 <= fwd)
             **** ERROR  110
0E40 0000  FFFF  
0E44 FFFF  
0E46 1404  0000     516   ldl rr4,#(16 <= xdat)
             **** ERROR  110
0E4A 0000  FFFF  
0E4E FFFF  
0E50 1404  0000     517   ldl rr4,#(16 <= other)
             **** ERROR  110
0E54 0000  FFFF  
0E58 FFFF  
0E5A 1404  00FF     518   ldl rr4,#(16 <= 33)
0E5E 00FF  
0E60 1404  00FF     519   ldl rr4,#(16 <= 16)
0E64 00FF  
0E66 1404  00FF     520   ldl rr4,#(16 <= 32)
0E6A 00FF  
0E6C 1404  0000     521   ldl rr4,#(32 <= 0)
0E70 0000  
0E72 1404  0000     522   ldl rr4,#(32 <= 1)
0E76 0000  
0E78 1404  0000     523   ldl rr4,#(32 <= 5)
0E7C 0000  
0E7E 1404  00FF     524   ldl rr4,#(32 <= -5)
0E82 00FF  
0E84 1404  00FF     525   ldl rr4,#(32 <= %7F)
0E88 00FF  
0E8A 1404  00FF     526   ldl rr4,#(32 <= %FF)
0E8E 00FF  
0E90 1404  00FF     527   ldl rr4,#(32 <= %7FFF)
0E94 00FF  
0E96 1404  00FF     528   ldl rr4,#(32 <= %FFFF)
0E9A 00FF  
0E9C 1404  00FF     529   ldl rr4,#(32 <= %8000)
0EA0 00FF  
0EA2 1404  00FF     530   ldl rr4,#(32 <= %12345678)
0EA6 00FF  
0EA8 1404  00FF     531   ldl rr4,#(32 <= %FFFFFFFF)
0EAC 00FF  
0EAE 1404  00FF     532   ldl rr4,#(32 <= 'A')
0EB2 00FF  
0EB4 1404  00FF     533   ldl rr4,#(32 <= 'AB')
0EB8 00FF  
0EBA 1404  0000     534   ldl rr4,#(32 <= K)
0EBE 0000  
0EC0 1404  00FF     535   ldl rr4,#(32 <= KN)
0EC4 00FF  
0EC6 1404  0000     536   ldl rr4,#(32 <= SIZEOF REC)
0ECA 0000  
0ECC 1404  0000     537   ldl rr4,#(32 <= back)
             **** ERROR  110
0ED0 0000  FFFF  
0ED4 FFFF  
0ED6 1404  0000     538   ldl rr4,#(32 <= fwd)
             **** ERROR  110
0EDA 0000  FFFF  
0EDE FFFF  
0EE0 1404  0000     539   ldl rr4,#(32 <= xdat)
             **** ERROR  110
0EE4 0000  FFFF  
0EE8 FFFF  
0EEA 1404  0000     540   ldl rr4,#(32 <= other)
             **** ERROR  110
0EEE 0000  FFFF  
0EF2 FFFF  
0EF4 1404  00FF     541   ldl rr4,#(32 <= 33)
0EF8 00FF  
0EFA 1404  0000     542   ldl rr4,#(32 <= 16)
0EFE 0000  
0F00 1404  00FF     543   ldl rr4,#(32 <= 32)
0F04 00FF  
                    544 fwd:
0F06 9E08           545   ret
0C68                546 END tproc
                    547 END t

 168 errors
Assembly complete
