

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
0000 1404  0000      15   ldl rr4,#(0 LXOR 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 LXOR 1)
000A 0001  
000C 1404  0000      17   ldl rr4,#(0 LXOR 5)
0010 0005  
0012 1404  FFFF      18   ldl rr4,#(0 LXOR -5)
0016 FFFB  
0018 1404  0000      19   ldl rr4,#(0 LXOR %7F)
001C 007F  
001E 1404  0000      20   ldl rr4,#(0 LXOR %FF)
0022 00FF  
0024 1404  0000      21   ldl rr4,#(0 LXOR %7FFF)
0028 7FFF  
002A 1404  0000      22   ldl rr4,#(0 LXOR %FFFF)
002E FFFF  
0030 1404  0000      23   ldl rr4,#(0 LXOR %8000)
0034 8000  
0036 1404  1234      24   ldl rr4,#(0 LXOR %12345678)
003A 5678  
003C 1404  FFFF      25   ldl rr4,#(0 LXOR %FFFFFFFF)
0040 FFFF  
0042 1404  0000      26   ldl rr4,#(0 LXOR 'A')
0046 0041  
0048 1404  0000      27   ldl rr4,#(0 LXOR 'AB')
004C 4142  
004E 1404  0000      28   ldl rr4,#(0 LXOR K)
0052 0007  
0054 1404  FFFF      29   ldl rr4,#(0 LXOR KN)
0058 FFFD  
005A 1404  0000      30   ldl rr4,#(0 LXOR SIZEOF REC)
005E 0008  
0060 1404  0000      31   ldl rr4,#(0 LXOR back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(0 LXOR fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(0 LXOR xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(0 LXOR other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  0000      35   ldl rr4,#(0 LXOR 33)
008C 0021  
008E 1404  0000      36   ldl rr4,#(0 LXOR 16)
0092 0010  
0094 1404  0000      37   ldl rr4,#(0 LXOR 32)
0098 0020  
009A 1404  0000      38   ldl rr4,#(1 LXOR 0)
009E 0001  
00A0 1404  0000      39   ldl rr4,#(1 LXOR 1)
00A4 0000  
00A6 1404  0000      40   ldl rr4,#(1 LXOR 5)
00AA 0004  
00AC 1404  FFFF      41   ldl rr4,#(1 LXOR -5)
00B0 FFFA  
00B2 1404  0000      42   ldl rr4,#(1 LXOR %7F)
00B6 007E  
00B8 1404  0000      43   ldl rr4,#(1 LXOR %FF)
00BC 00FE  
00BE 1404  0000      44   ldl rr4,#(1 LXOR %7FFF)
00C2 7FFE  
00C4 1404  0000      45   ldl rr4,#(1 LXOR %FFFF)
00C8 FFFE  
00CA 1404  0000      46   ldl rr4,#(1 LXOR %8000)
00CE 8001  
00D0 1404  1234      47   ldl rr4,#(1 LXOR %12345678)
00D4 5679  
00D6 1404  FFFF      48   ldl rr4,#(1 LXOR %FFFFFFFF)
00DA FFFE  
00DC 1404  0000      49   ldl rr4,#(1 LXOR 'A')
00E0 0040  
00E2 1404  0000      50   ldl rr4,#(1 LXOR 'AB')
00E6 4143  
00E8 1404  0000      51   ldl rr4,#(1 LXOR K)
00EC 0006  
00EE 1404  FFFF      52   ldl rr4,#(1 LXOR KN)
00F2 FFFC  
00F4 1404  0000      53   ldl rr4,#(1 LXOR SIZEOF REC)
00F8 0009  
00FA 1404  0000      54   ldl rr4,#(1 LXOR back)
             **** ERROR  110
00FE 0000  FFFF  
0102 FFFF  
0104 1404  0000      55   ldl rr4,#(1 LXOR fwd)
             **** ERROR  110
0108 0000  FFFF  
010C FFFF  
010E 1404  0000      56   ldl rr4,#(1 LXOR xdat)
             **** ERROR  110
0112 0000  FFFF  
0116 FFFF  
0118 1404  0000      57   ldl rr4,#(1 LXOR other)
             **** ERROR  110
011C 0000  FFFF  
0120 FFFF  
0122 1404  0000      58   ldl rr4,#(1 LXOR 33)
0126 0020  
0128 1404  0000      59   ldl rr4,#(1 LXOR 16)
012C 0011  
012E 1404  0000      60   ldl rr4,#(1 LXOR 32)
0132 0021  
0134 1404  0000      61   ldl rr4,#(5 LXOR 0)
0138 0005  
013A 1404  0000      62   ldl rr4,#(5 LXOR 1)
013E 0004  
0140 1404  0000      63   ldl rr4,#(5 LXOR 5)
0144 0000  
0146 1404  FFFF      64   ldl rr4,#(5 LXOR -5)
014A FFFE  
014C 1404  0000      65   ldl rr4,#(5 LXOR %7F)
0150 007A  
0152 1404  0000      66   ldl rr4,#(5 LXOR %FF)
0156 00FA  
0158 1404  0000      67   ldl rr4,#(5 LXOR %7FFF)
015C 7FFA  
015E 1404  0000      68   ldl rr4,#(5 LXOR %FFFF)
0162 FFFA  
0164 1404  0000      69   ldl rr4,#(5 LXOR %8000)
0168 8005  
016A 1404  1234      70   ldl rr4,#(5 LXOR %12345678)
016E 567D  
0170 1404  FFFF      71   ldl rr4,#(5 LXOR %FFFFFFFF)
0174 FFFA  
0176 1404  0000      72   ldl rr4,#(5 LXOR 'A')
017A 0044  
017C 1404  0000      73   ldl rr4,#(5 LXOR 'AB')
0180 4147  
0182 1404  0000      74   ldl rr4,#(5 LXOR K)
0186 0002  
0188 1404  FFFF      75   ldl rr4,#(5 LXOR KN)
018C FFF8  
018E 1404  0000      76   ldl rr4,#(5 LXOR SIZEOF REC)
0192 000D  
0194 1404  0000      77   ldl rr4,#(5 LXOR back)
             **** ERROR  110
0198 0000  FFFF  
019C FFFF  
019E 1404  0000      78   ldl rr4,#(5 LXOR fwd)
             **** ERROR  110
01A2 0000  FFFF  
01A6 FFFF  
01A8 1404  0000      79   ldl rr4,#(5 LXOR xdat)
             **** ERROR  110
01AC 0000  FFFF  
01B0 FFFF  
01B2 1404  0000      80   ldl rr4,#(5 LXOR other)
             **** ERROR  110
01B6 0000  FFFF  
01BA FFFF  
01BC 1404  0000      81   ldl rr4,#(5 LXOR 33)
01C0 0024  
01C2 1404  0000      82   ldl rr4,#(5 LXOR 16)
01C6 0015  
01C8 1404  0000      83   ldl rr4,#(5 LXOR 32)
01CC 0025  
01CE 1404  FFFF      84   ldl rr4,#(-5 LXOR 0)
01D2 FFFB  
01D4 1404  FFFF      85   ldl rr4,#(-5 LXOR 1)
01D8 FFFA  
01DA 1404  FFFF      86   ldl rr4,#(-5 LXOR 5)
01DE FFFE  
01E0 1404  0000      87   ldl rr4,#(-5 LXOR -5)
01E4 0000  
01E6 1404  FFFF      88   ldl rr4,#(-5 LXOR %7F)
01EA FF84  
01EC 1404  FFFF      89   ldl rr4,#(-5 LXOR %FF)
01F0 FF04  
01F2 1404  FFFF      90   ldl rr4,#(-5 LXOR %7FFF)
01F6 8004  
01F8 1404  FFFF      91   ldl rr4,#(-5 LXOR %FFFF)
01FC 0004  
01FE 1404  FFFF      92   ldl rr4,#(-5 LXOR %8000)
0202 7FFB  
0204 1404  EDCB      93   ldl rr4,#(-5 LXOR %12345678)
0208 A983  
020A 1404  0000      94   ldl rr4,#(-5 LXOR %FFFFFFFF)
020E 0004  
0210 1404  FFFF      95   ldl rr4,#(-5 LXOR 'A')
0214 FFBA  
0216 1404  FFFF      96   ldl rr4,#(-5 LXOR 'AB')
021A BEB9  
021C 1404  FFFF      97   ldl rr4,#(-5 LXOR K)
0220 FFFC  
0222 1404  0000      98   ldl rr4,#(-5 LXOR KN)
0226 0006  
0228 1404  FFFF      99   ldl rr4,#(-5 LXOR SIZEOF REC)
022C FFF3  
022E 1404  0000     100   ldl rr4,#(-5 LXOR back)
             **** ERROR  110
0232 0000  FFFF  
0236 FFFF  
0238 1404  0000     101   ldl rr4,#(-5 LXOR fwd)
             **** ERROR  110
023C 0000  FFFF  
0240 FFFF  
0242 1404  0000     102   ldl rr4,#(-5 LXOR xdat)
             **** ERROR  110
0246 0000  FFFF  
024A FFFF  
024C 1404  0000     103   ldl rr4,#(-5 LXOR other)
             **** ERROR  110
0250 0000  FFFF  
0254 FFFF  
0256 1404  FFFF     104   ldl rr4,#(-5 LXOR 33)
025A FFDA  
025C 1404  FFFF     105   ldl rr4,#(-5 LXOR 16)
0260 FFEB  
0262 1404  FFFF     106   ldl rr4,#(-5 LXOR 32)
0266 FFDB  
0268 1404  0000     107   ldl rr4,#(%7F LXOR 0)
026C 007F  
026E 1404  0000     108   ldl rr4,#(%7F LXOR 1)
0272 007E  
0274 1404  0000     109   ldl rr4,#(%7F LXOR 5)
0278 007A  
027A 1404  FFFF     110   ldl rr4,#(%7F LXOR -5)
027E FF84  
0280 1404  0000     111   ldl rr4,#(%7F LXOR %7F)
0284 0000  
0286 1404  0000     112   ldl rr4,#(%7F LXOR %FF)
028A 0080  
028C 1404  0000     113   ldl rr4,#(%7F LXOR %7FFF)
0290 7F80  
0292 1404  0000     114   ldl rr4,#(%7F LXOR %FFFF)
0296 FF80  
0298 1404  0000     115   ldl rr4,#(%7F LXOR %8000)
029C 807F  
029E 1404  1234     116   ldl rr4,#(%7F LXOR %12345678)
02A2 5607  
02A4 1404  FFFF     117   ldl rr4,#(%7F LXOR %FFFFFFFF)
02A8 FF80  
02AA 1404  0000     118   ldl rr4,#(%7F LXOR 'A')
02AE 003E  
02B0 1404  0000     119   ldl rr4,#(%7F LXOR 'AB')
02B4 413D  
02B6 1404  0000     120   ldl rr4,#(%7F LXOR K)
02BA 0078  
02BC 1404  FFFF     121   ldl rr4,#(%7F LXOR KN)
02C0 FF82  
02C2 1404  0000     122   ldl rr4,#(%7F LXOR SIZEOF REC)
02C6 0077  
02C8 1404  0000     123   ldl rr4,#(%7F LXOR back)
             **** ERROR  110
02CC 0000  FFFF  
02D0 FFFF  
02D2 1404  0000     124   ldl rr4,#(%7F LXOR fwd)
             **** ERROR  110
02D6 0000  FFFF  
02DA FFFF  
02DC 1404  0000     125   ldl rr4,#(%7F LXOR xdat)
             **** ERROR  110
02E0 0000  FFFF  
02E4 FFFF  
02E6 1404  0000     126   ldl rr4,#(%7F LXOR other)
             **** ERROR  110
02EA 0000  FFFF  
02EE FFFF  
02F0 1404  0000     127   ldl rr4,#(%7F LXOR 33)
02F4 005E  
02F6 1404  0000     128   ldl rr4,#(%7F LXOR 16)
02FA 006F  
02FC 1404  0000     129   ldl rr4,#(%7F LXOR 32)
0300 005F  
0302 1404  0000     130   ldl rr4,#(%FF LXOR 0)
0306 00FF  
0308 1404  0000     131   ldl rr4,#(%FF LXOR 1)
030C 00FE  
030E 1404  0000     132   ldl rr4,#(%FF LXOR 5)
0312 00FA  
0314 1404  FFFF     133   ldl rr4,#(%FF LXOR -5)
0318 FF04  
031A 1404  0000     134   ldl rr4,#(%FF LXOR %7F)
031E 0080  
0320 1404  0000     135   ldl rr4,#(%FF LXOR %FF)
0324 0000  
0326 1404  0000     136   ldl rr4,#(%FF LXOR %7FFF)
032A 7F00  
032C 1404  0000     137   ldl rr4,#(%FF LXOR %FFFF)
0330 FF00  
0332 1404  0000     138   ldl rr4,#(%FF LXOR %8000)
0336 80FF  
0338 1404  1234     139   ldl rr4,#(%FF LXOR %12345678)
033C 5687  
033E 1404  FFFF     140   ldl rr4,#(%FF LXOR %FFFFFFFF)
0342 FF00  
0344 1404  0000     141   ldl rr4,#(%FF LXOR 'A')
0348 00BE  
034A 1404  0000     142   ldl rr4,#(%FF LXOR 'AB')
034E 41BD  
0350 1404  0000     143   ldl rr4,#(%FF LXOR K)
0354 00F8  
0356 1404  FFFF     144   ldl rr4,#(%FF LXOR KN)
035A FF02  
035C 1404  0000     145   ldl rr4,#(%FF LXOR SIZEOF REC)
0360 00F7  
0362 1404  0000     146   ldl rr4,#(%FF LXOR back)
             **** ERROR  110
0366 0000  FFFF  
036A FFFF  
036C 1404  0000     147   ldl rr4,#(%FF LXOR fwd)
             **** ERROR  110
0370 0000  FFFF  
0374 FFFF  
0376 1404  0000     148   ldl rr4,#(%FF LXOR xdat)
             **** ERROR  110
037A 0000  FFFF  
037E FFFF  
0380 1404  0000     149   ldl rr4,#(%FF LXOR other)
             **** ERROR  110
0384 0000  FFFF  
0388 FFFF  
038A 1404  0000     150   ldl rr4,#(%FF LXOR 33)
038E 00DE  
0390 1404  0000     151   ldl rr4,#(%FF LXOR 16)
0394 00EF  
0396 1404  0000     152   ldl rr4,#(%FF LXOR 32)
039A 00DF  
039C 1404  0000     153   ldl rr4,#(%7FFF LXOR 0)
03A0 7FFF  
03A2 1404  0000     154   ldl rr4,#(%7FFF LXOR 1)
03A6 7FFE  
03A8 1404  0000     155   ldl rr4,#(%7FFF LXOR 5)
03AC 7FFA  
03AE 1404  FFFF     156   ldl rr4,#(%7FFF LXOR -5)
03B2 8004  
03B4 1404  0000     157   ldl rr4,#(%7FFF LXOR %7F)
03B8 7F80  
03BA 1404  0000     158   ldl rr4,#(%7FFF LXOR %FF)
03BE 7F00  
03C0 1404  0000     159   ldl rr4,#(%7FFF LXOR %7FFF)
03C4 0000  
03C6 1404  0000     160   ldl rr4,#(%7FFF LXOR %FFFF)
03CA 8000  
03CC 1404  0000     161   ldl rr4,#(%7FFF LXOR %8000)
03D0 FFFF  
03D2 1404  1234     162   ldl rr4,#(%7FFF LXOR %12345678)
03D6 2987  
03D8 1404  FFFF     163   ldl rr4,#(%7FFF LXOR %FFFFFFFF)
03DC 8000  
03DE 1404  0000     164   ldl rr4,#(%7FFF LXOR 'A')
03E2 7FBE  
03E4 1404  0000     165   ldl rr4,#(%7FFF LXOR 'AB')
03E8 3EBD  
03EA 1404  0000     166   ldl rr4,#(%7FFF LXOR K)
03EE 7FF8  
03F0 1404  FFFF     167   ldl rr4,#(%7FFF LXOR KN)
03F4 8002  
03F6 1404  0000     168   ldl rr4,#(%7FFF LXOR SIZEOF REC)
03FA 7FF7  
03FC 1404  0000     169   ldl rr4,#(%7FFF LXOR back)
             **** ERROR  110
0400 0000  FFFF  
0404 FFFF  
0406 1404  0000     170   ldl rr4,#(%7FFF LXOR fwd)
             **** ERROR  110
040A 0000  FFFF  
040E FFFF  
0410 1404  0000     171   ldl rr4,#(%7FFF LXOR xdat)
             **** ERROR  110
0414 0000  FFFF  
0418 FFFF  
041A 1404  0000     172   ldl rr4,#(%7FFF LXOR other)
             **** ERROR  110
041E 0000  FFFF  
0422 FFFF  
0424 1404  0000     173   ldl rr4,#(%7FFF LXOR 33)
0428 7FDE  
042A 1404  0000     174   ldl rr4,#(%7FFF LXOR 16)
042E 7FEF  
0430 1404  0000     175   ldl rr4,#(%7FFF LXOR 32)
0434 7FDF  
0436 1404  0000     176   ldl rr4,#(%FFFF LXOR 0)
043A FFFF  
043C 1404  0000     177   ldl rr4,#(%FFFF LXOR 1)
0440 FFFE  
0442 1404  0000     178   ldl rr4,#(%FFFF LXOR 5)
0446 FFFA  
0448 1404  FFFF     179   ldl rr4,#(%FFFF LXOR -5)
044C 0004  
044E 1404  0000     180   ldl rr4,#(%FFFF LXOR %7F)
0452 FF80  
0454 1404  0000     181   ldl rr4,#(%FFFF LXOR %FF)
0458 FF00  
045A 1404  0000     182   ldl rr4,#(%FFFF LXOR %7FFF)
045E 8000  
0460 1404  0000     183   ldl rr4,#(%FFFF LXOR %FFFF)
0464 0000  
0466 1404  0000     184   ldl rr4,#(%FFFF LXOR %8000)
046A 7FFF  
046C 1404  1234     185   ldl rr4,#(%FFFF LXOR %12345678)
0470 A987  
0472 1404  FFFF     186   ldl rr4,#(%FFFF LXOR %FFFFFFFF)
0476 0000  
0478 1404  0000     187   ldl rr4,#(%FFFF LXOR 'A')
047C FFBE  
047E 1404  0000     188   ldl rr4,#(%FFFF LXOR 'AB')
0482 BEBD  
0484 1404  0000     189   ldl rr4,#(%FFFF LXOR K)
0488 FFF8  
048A 1404  FFFF     190   ldl rr4,#(%FFFF LXOR KN)
048E 0002  
0490 1404  0000     191   ldl rr4,#(%FFFF LXOR SIZEOF REC)
0494 FFF7  
0496 1404  0000     192   ldl rr4,#(%FFFF LXOR back)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     193   ldl rr4,#(%FFFF LXOR fwd)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     194   ldl rr4,#(%FFFF LXOR xdat)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     195   ldl rr4,#(%FFFF LXOR other)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     196   ldl rr4,#(%FFFF LXOR 33)
04C2 FFDE  
04C4 1404  0000     197   ldl rr4,#(%FFFF LXOR 16)
04C8 FFEF  
04CA 1404  0000     198   ldl rr4,#(%FFFF LXOR 32)
04CE FFDF  
04D0 1404  0000     199   ldl rr4,#(%8000 LXOR 0)
04D4 8000  
04D6 1404  0000     200   ldl rr4,#(%8000 LXOR 1)
04DA 8001  
04DC 1404  0000     201   ldl rr4,#(%8000 LXOR 5)
04E0 8005  
04E2 1404  FFFF     202   ldl rr4,#(%8000 LXOR -5)
04E6 7FFB  
04E8 1404  0000     203   ldl rr4,#(%8000 LXOR %7F)
04EC 807F  
04EE 1404  0000     204   ldl rr4,#(%8000 LXOR %FF)
04F2 80FF  
04F4 1404  0000     205   ldl rr4,#(%8000 LXOR %7FFF)
04F8 FFFF  
04FA 1404  0000     206   ldl rr4,#(%8000 LXOR %FFFF)
04FE 7FFF  
0500 1404  0000     207   ldl rr4,#(%8000 LXOR %8000)
0504 0000  
0506 1404  1234     208   ldl rr4,#(%8000 LXOR %12345678)
050A D678  
050C 1404  FFFF     209   ldl rr4,#(%8000 LXOR %FFFFFFFF)
0510 7FFF  
0512 1404  0000     210   ldl rr4,#(%8000 LXOR 'A')
0516 8041  
0518 1404  0000     211   ldl rr4,#(%8000 LXOR 'AB')
051C C142  
051E 1404  0000     212   ldl rr4,#(%8000 LXOR K)
0522 8007  
0524 1404  FFFF     213   ldl rr4,#(%8000 LXOR KN)
0528 7FFD  
052A 1404  0000     214   ldl rr4,#(%8000 LXOR SIZEOF REC)
052E 8008  
0530 1404  0000     215   ldl rr4,#(%8000 LXOR back)
             **** ERROR  110
0534 0000  FFFF  
0538 FFFF  
053A 1404  0000     216   ldl rr4,#(%8000 LXOR fwd)
             **** ERROR  110
053E 0000  FFFF  
0542 FFFF  
0544 1404  0000     217   ldl rr4,#(%8000 LXOR xdat)
             **** ERROR  110
0548 0000  FFFF  
054C FFFF  
054E 1404  0000     218   ldl rr4,#(%8000 LXOR other)
             **** ERROR  110
0552 0000  FFFF  
0556 FFFF  
0558 1404  0000     219   ldl rr4,#(%8000 LXOR 33)
055C 8021  
055E 1404  0000     220   ldl rr4,#(%8000 LXOR 16)
0562 8010  
0564 1404  0000     221   ldl rr4,#(%8000 LXOR 32)
0568 8020  
056A 1404  1234     222   ldl rr4,#(%12345678 LXOR 0)
056E 5678  
0570 1404  1234     223   ldl rr4,#(%12345678 LXOR 1)
0574 5679  
0576 1404  1234     224   ldl rr4,#(%12345678 LXOR 5)
057A 567D  
057C 1404  EDCB     225   ldl rr4,#(%12345678 LXOR -5)
0580 A983  
0582 1404  1234     226   ldl rr4,#(%12345678 LXOR %7F)
0586 5607  
0588 1404  1234     227   ldl rr4,#(%12345678 LXOR %FF)
058C 5687  
058E 1404  1234     228   ldl rr4,#(%12345678 LXOR %7FFF)
0592 2987  
0594 1404  1234     229   ldl rr4,#(%12345678 LXOR %FFFF)
0598 A987  
059A 1404  1234     230   ldl rr4,#(%12345678 LXOR %8000)
059E D678  
05A0 1404  0000     231   ldl rr4,#(%12345678 LXOR %12345678)
05A4 0000  
05A6 1404  EDCB     232   ldl rr4,#(%12345678 LXOR %FFFFFFFF)
05AA A987  
05AC 1404  1234     233   ldl rr4,#(%12345678 LXOR 'A')
05B0 5639  
05B2 1404  1234     234   ldl rr4,#(%12345678 LXOR 'AB')
05B6 173A  
05B8 1404  1234     235   ldl rr4,#(%12345678 LXOR K)
05BC 567F  
05BE 1404  EDCB     236   ldl rr4,#(%12345678 LXOR KN)
05C2 A985  
05C4 1404  1234     237   ldl rr4,#(%12345678 LXOR SIZEOF REC)
05C8 5670  
05CA 1404  0000     238   ldl rr4,#(%12345678 LXOR back)
             **** ERROR  110
05CE 0000  FFFF  
05D2 FFFF  
05D4 1404  0000     239   ldl rr4,#(%12345678 LXOR fwd)
             **** ERROR  110
05D8 0000  FFFF  
05DC FFFF  
05DE 1404  0000     240   ldl rr4,#(%12345678 LXOR xdat)
             **** ERROR  110
05E2 0000  FFFF  
05E6 FFFF  
05E8 1404  0000     241   ldl rr4,#(%12345678 LXOR other)
             **** ERROR  110
05EC 0000  FFFF  
05F0 FFFF  
05F2 1404  1234     242   ldl rr4,#(%12345678 LXOR 33)
05F6 5659  
05F8 1404  1234     243   ldl rr4,#(%12345678 LXOR 16)
05FC 5668  
05FE 1404  1234     244   ldl rr4,#(%12345678 LXOR 32)
0602 5658  
0604 1404  FFFF     245   ldl rr4,#(%FFFFFFFF LXOR 0)
0608 FFFF  
060A 1404  FFFF     246   ldl rr4,#(%FFFFFFFF LXOR 1)
060E FFFE  
0610 1404  FFFF     247   ldl rr4,#(%FFFFFFFF LXOR 5)
0614 FFFA  
0616 1404  0000     248   ldl rr4,#(%FFFFFFFF LXOR -5)
061A 0004  
061C 1404  FFFF     249   ldl rr4,#(%FFFFFFFF LXOR %7F)
0620 FF80  
0622 1404  FFFF     250   ldl rr4,#(%FFFFFFFF LXOR %FF)
0626 FF00  
0628 1404  FFFF     251   ldl rr4,#(%FFFFFFFF LXOR %7FFF)
062C 8000  
062E 1404  FFFF     252   ldl rr4,#(%FFFFFFFF LXOR %FFFF)
0632 0000  
0634 1404  FFFF     253   ldl rr4,#(%FFFFFFFF LXOR %8000)
0638 7FFF  
063A 1404  EDCB     254   ldl rr4,#(%FFFFFFFF LXOR %12345678)
063E A987  
0640 1404  0000     255   ldl rr4,#(%FFFFFFFF LXOR %FFFFFFFF)
0644 0000  
0646 1404  FFFF     256   ldl rr4,#(%FFFFFFFF LXOR 'A')
064A FFBE  
064C 1404  FFFF     257   ldl rr4,#(%FFFFFFFF LXOR 'AB')
0650 BEBD  
0652 1404  FFFF     258   ldl rr4,#(%FFFFFFFF LXOR K)
0656 FFF8  
0658 1404  0000     259   ldl rr4,#(%FFFFFFFF LXOR KN)
065C 0002  
065E 1404  FFFF     260   ldl rr4,#(%FFFFFFFF LXOR SIZEOF REC)
0662 FFF7  
0664 1404  0000     261   ldl rr4,#(%FFFFFFFF LXOR back)
             **** ERROR  110
0668 0000  FFFF  
066C FFFF  
066E 1404  0000     262   ldl rr4,#(%FFFFFFFF LXOR fwd)
             **** ERROR  110
0672 0000  FFFF  
0676 FFFF  
0678 1404  0000     263   ldl rr4,#(%FFFFFFFF LXOR xdat)
             **** ERROR  110
067C 0000  FFFF  
0680 FFFF  
0682 1404  0000     264   ldl rr4,#(%FFFFFFFF LXOR other)
             **** ERROR  110
0686 0000  FFFF  
068A FFFF  
068C 1404  FFFF     265   ldl rr4,#(%FFFFFFFF LXOR 33)
0690 FFDE  
0692 1404  FFFF     266   ldl rr4,#(%FFFFFFFF LXOR 16)
0696 FFEF  
0698 1404  FFFF     267   ldl rr4,#(%FFFFFFFF LXOR 32)
069C FFDF  
069E 1404  0000     268   ldl rr4,#('A' LXOR 0)
06A2 0041  
06A4 1404  0000     269   ldl rr4,#('A' LXOR 1)
06A8 0040  
06AA 1404  0000     270   ldl rr4,#('A' LXOR 5)
06AE 0044  
06B0 1404  FFFF     271   ldl rr4,#('A' LXOR -5)
06B4 FFBA  
06B6 1404  0000     272   ldl rr4,#('A' LXOR %7F)
06BA 003E  
06BC 1404  0000     273   ldl rr4,#('A' LXOR %FF)
06C0 00BE  
06C2 1404  0000     274   ldl rr4,#('A' LXOR %7FFF)
06C6 7FBE  
06C8 1404  0000     275   ldl rr4,#('A' LXOR %FFFF)
06CC FFBE  
06CE 1404  0000     276   ldl rr4,#('A' LXOR %8000)
06D2 8041  
06D4 1404  1234     277   ldl rr4,#('A' LXOR %12345678)
06D8 5639  
06DA 1404  FFFF     278   ldl rr4,#('A' LXOR %FFFFFFFF)
06DE FFBE  
06E0 1404  0000     279   ldl rr4,#('A' LXOR 'A')
06E4 0000  
06E6 1404  0000     280   ldl rr4,#('A' LXOR 'AB')
06EA 4103  
06EC 1404  0000     281   ldl rr4,#('A' LXOR K)
06F0 0046  
06F2 1404  FFFF     282   ldl rr4,#('A' LXOR KN)
06F6 FFBC  
06F8 1404  0000     283   ldl rr4,#('A' LXOR SIZEOF REC)
06FC 0049  
06FE 1404  0000     284   ldl rr4,#('A' LXOR back)
             **** ERROR  110
0702 0000  FFFF  
0706 FFFF  
0708 1404  0000     285   ldl rr4,#('A' LXOR fwd)
             **** ERROR  110
070C 0000  FFFF  
0710 FFFF  
0712 1404  0000     286   ldl rr4,#('A' LXOR xdat)
             **** ERROR  110
0716 0000  FFFF  
071A FFFF  
071C 1404  0000     287   ldl rr4,#('A' LXOR other)
             **** ERROR  110
0720 0000  FFFF  
0724 FFFF  
0726 1404  0000     288   ldl rr4,#('A' LXOR 33)
072A 0060  
072C 1404  0000     289   ldl rr4,#('A' LXOR 16)
0730 0051  
0732 1404  0000     290   ldl rr4,#('A' LXOR 32)
0736 0061  
0738 1404  0000     291   ldl rr4,#('AB' LXOR 0)
073C 4142  
073E 1404  0000     292   ldl rr4,#('AB' LXOR 1)
0742 4143  
0744 1404  0000     293   ldl rr4,#('AB' LXOR 5)
0748 4147  
074A 1404  FFFF     294   ldl rr4,#('AB' LXOR -5)
074E BEB9  
0750 1404  0000     295   ldl rr4,#('AB' LXOR %7F)
0754 413D  
0756 1404  0000     296   ldl rr4,#('AB' LXOR %FF)
075A 41BD  
075C 1404  0000     297   ldl rr4,#('AB' LXOR %7FFF)
0760 3EBD  
0762 1404  0000     298   ldl rr4,#('AB' LXOR %FFFF)
0766 BEBD  
0768 1404  0000     299   ldl rr4,#('AB' LXOR %8000)
076C C142  
076E 1404  1234     300   ldl rr4,#('AB' LXOR %12345678)
0772 173A  
0774 1404  FFFF     301   ldl rr4,#('AB' LXOR %FFFFFFFF)
0778 BEBD  
077A 1404  0000     302   ldl rr4,#('AB' LXOR 'A')
077E 4103  
0780 1404  0000     303   ldl rr4,#('AB' LXOR 'AB')
0784 0000  
0786 1404  0000     304   ldl rr4,#('AB' LXOR K)
078A 4145  
078C 1404  FFFF     305   ldl rr4,#('AB' LXOR KN)
0790 BEBF  
0792 1404  0000     306   ldl rr4,#('AB' LXOR SIZEOF REC)
0796 414A  
0798 1404  0000     307   ldl rr4,#('AB' LXOR back)
             **** ERROR  110
079C 0000  FFFF  
07A0 FFFF  
07A2 1404  0000     308   ldl rr4,#('AB' LXOR fwd)
             **** ERROR  110
07A6 0000  FFFF  
07AA FFFF  
07AC 1404  0000     309   ldl rr4,#('AB' LXOR xdat)
             **** ERROR  110
07B0 0000  FFFF  
07B4 FFFF  
07B6 1404  0000     310   ldl rr4,#('AB' LXOR other)
             **** ERROR  110
07BA 0000  FFFF  
07BE FFFF  
07C0 1404  0000     311   ldl rr4,#('AB' LXOR 33)
07C4 4163  
07C6 1404  0000     312   ldl rr4,#('AB' LXOR 16)
07CA 4152  
07CC 1404  0000     313   ldl rr4,#('AB' LXOR 32)
07D0 4162  
07D2 1404  0000     314   ldl rr4,#(K LXOR 0)
07D6 0007  
07D8 1404  0000     315   ldl rr4,#(K LXOR 1)
07DC 0006  
07DE 1404  0000     316   ldl rr4,#(K LXOR 5)
07E2 0002  
07E4 1404  FFFF     317   ldl rr4,#(K LXOR -5)
07E8 FFFC  
07EA 1404  0000     318   ldl rr4,#(K LXOR %7F)
07EE 0078  
07F0 1404  0000     319   ldl rr4,#(K LXOR %FF)
07F4 00F8  
07F6 1404  0000     320   ldl rr4,#(K LXOR %7FFF)
07FA 7FF8  
07FC 1404  0000     321   ldl rr4,#(K LXOR %FFFF)
0800 FFF8  
0802 1404  0000     322   ldl rr4,#(K LXOR %8000)
0806 8007  
0808 1404  1234     323   ldl rr4,#(K LXOR %12345678)
080C 567F  
080E 1404  FFFF     324   ldl rr4,#(K LXOR %FFFFFFFF)
0812 FFF8  
0814 1404  0000     325   ldl rr4,#(K LXOR 'A')
0818 0046  
081A 1404  0000     326   ldl rr4,#(K LXOR 'AB')
081E 4145  
0820 1404  0000     327   ldl rr4,#(K LXOR K)
0824 0000  
0826 1404  FFFF     328   ldl rr4,#(K LXOR KN)
082A FFFA  
082C 1404  0000     329   ldl rr4,#(K LXOR SIZEOF REC)
0830 000F  
0832 1404  0000     330   ldl rr4,#(K LXOR back)
             **** ERROR  110
0836 0000  FFFF  
083A FFFF  
083C 1404  0000     331   ldl rr4,#(K LXOR fwd)
             **** ERROR  110
0840 0000  FFFF  
0844 FFFF  
0846 1404  0000     332   ldl rr4,#(K LXOR xdat)
             **** ERROR  110
084A 0000  FFFF  
084E FFFF  
0850 1404  0000     333   ldl rr4,#(K LXOR other)
             **** ERROR  110
0854 0000  FFFF  
0858 FFFF  
085A 1404  0000     334   ldl rr4,#(K LXOR 33)
085E 0026  
0860 1404  0000     335   ldl rr4,#(K LXOR 16)
0864 0017  
0866 1404  0000     336   ldl rr4,#(K LXOR 32)
086A 0027  
086C 1404  FFFF     337   ldl rr4,#(KN LXOR 0)
0870 FFFD  
0872 1404  FFFF     338   ldl rr4,#(KN LXOR 1)
0876 FFFC  
0878 1404  FFFF     339   ldl rr4,#(KN LXOR 5)
087C FFF8  
087E 1404  0000     340   ldl rr4,#(KN LXOR -5)
0882 0006  
0884 1404  FFFF     341   ldl rr4,#(KN LXOR %7F)
0888 FF82  
088A 1404  FFFF     342   ldl rr4,#(KN LXOR %FF)
088E FF02  
0890 1404  FFFF     343   ldl rr4,#(KN LXOR %7FFF)
0894 8002  
0896 1404  FFFF     344   ldl rr4,#(KN LXOR %FFFF)
089A 0002  
089C 1404  FFFF     345   ldl rr4,#(KN LXOR %8000)
08A0 7FFD  
08A2 1404  EDCB     346   ldl rr4,#(KN LXOR %12345678)
08A6 A985  
08A8 1404  0000     347   ldl rr4,#(KN LXOR %FFFFFFFF)
08AC 0002  
08AE 1404  FFFF     348   ldl rr4,#(KN LXOR 'A')
08B2 FFBC  
08B4 1404  FFFF     349   ldl rr4,#(KN LXOR 'AB')
08B8 BEBF  
08BA 1404  FFFF     350   ldl rr4,#(KN LXOR K)
08BE FFFA  
08C0 1404  0000     351   ldl rr4,#(KN LXOR KN)
08C4 0000  
08C6 1404  FFFF     352   ldl rr4,#(KN LXOR SIZEOF REC)
08CA FFF5  
08CC 1404  0000     353   ldl rr4,#(KN LXOR back)
             **** ERROR  110
08D0 0000  FFFF  
08D4 FFFF  
08D6 1404  0000     354   ldl rr4,#(KN LXOR fwd)
             **** ERROR  110
08DA 0000  FFFF  
08DE FFFF  
08E0 1404  0000     355   ldl rr4,#(KN LXOR xdat)
             **** ERROR  110
08E4 0000  FFFF  
08E8 FFFF  
08EA 1404  0000     356   ldl rr4,#(KN LXOR other)
             **** ERROR  110
08EE 0000  FFFF  
08F2 FFFF  
08F4 1404  FFFF     357   ldl rr4,#(KN LXOR 33)
08F8 FFDC  
08FA 1404  FFFF     358   ldl rr4,#(KN LXOR 16)
08FE FFED  
0900 1404  FFFF     359   ldl rr4,#(KN LXOR 32)
0904 FFDD  
0906 1404  0000     360   ldl rr4,#(SIZEOF REC LXOR 0)
090A 0008  
090C 1404  0000     361   ldl rr4,#(SIZEOF REC LXOR 1)
0910 0009  
0912 1404  0000     362   ldl rr4,#(SIZEOF REC LXOR 5)
0916 000D  
0918 1404  FFFF     363   ldl rr4,#(SIZEOF REC LXOR -5)
091C FFF3  
091E 1404  0000     364   ldl rr4,#(SIZEOF REC LXOR %7F)
0922 0077  
0924 1404  0000     365   ldl rr4,#(SIZEOF REC LXOR %FF)
0928 00F7  
092A 1404  0000     366   ldl rr4,#(SIZEOF REC LXOR %7FFF)
092E 7FF7  
0930 1404  0000     367   ldl rr4,#(SIZEOF REC LXOR %FFFF)
0934 FFF7  
0936 1404  0000     368   ldl rr4,#(SIZEOF REC LXOR %8000)
093A 8008  
093C 1404  1234     369   ldl rr4,#(SIZEOF REC LXOR %12345678)
0940 5670  
0942 1404  FFFF     370   ldl rr4,#(SIZEOF REC LXOR %FFFFFFFF)
0946 FFF7  
0948 1404  0000     371   ldl rr4,#(SIZEOF REC LXOR 'A')
094C 0049  
094E 1404  0000     372   ldl rr4,#(SIZEOF REC LXOR 'AB')
0952 414A  
0954 1404  0000     373   ldl rr4,#(SIZEOF REC LXOR K)
0958 000F  
095A 1404  FFFF     374   ldl rr4,#(SIZEOF REC LXOR KN)
095E FFF5  
0960 1404  0000     375   ldl rr4,#(SIZEOF REC LXOR SIZEOF REC)
0964 0000  
0966 1404  0000     376   ldl rr4,#(SIZEOF REC LXOR back)
             **** ERROR  110
096A 0000  FFFF  
096E FFFF  
0970 1404  0000     377   ldl rr4,#(SIZEOF REC LXOR fwd)
             **** ERROR  110
0974 0000  FFFF  
0978 FFFF  
097A 1404  0000     378   ldl rr4,#(SIZEOF REC LXOR xdat)
             **** ERROR  110
097E 0000  FFFF  
0982 FFFF  
0984 1404  0000     379   ldl rr4,#(SIZEOF REC LXOR other)
             **** ERROR  110
0988 0000  FFFF  
098C FFFF  
098E 1404  0000     380   ldl rr4,#(SIZEOF REC LXOR 33)
0992 0029  
0994 1404  0000     381   ldl rr4,#(SIZEOF REC LXOR 16)
0998 0018  
099A 1404  0000     382   ldl rr4,#(SIZEOF REC LXOR 32)
099E 0028  
09A0 1404  0000     383   ldl rr4,#(back LXOR 0)
             **** ERROR  110
09A4 0000  FFFF  
09A8 FFFF  
09AA 1404  0000     384   ldl rr4,#(back LXOR 1)
             **** ERROR  110
09AE 0000  FFFF  
09B2 FFFF  
09B4 1404  0000     385   ldl rr4,#(back LXOR 5)
             **** ERROR  110
09B8 0000  FFFF  
09BC FFFF  
09BE 1404  0000     386   ldl rr4,#(back LXOR -5)
             **** ERROR  110
09C2 0000  FFFF  
09C6 FFFF  
09C8 1404  0000     387   ldl rr4,#(back LXOR %7F)
             **** ERROR  110
09CC 0000  FFFF  
09D0 FFFF  
09D2 1404  0000     388   ldl rr4,#(back LXOR %FF)
             **** ERROR  110
09D6 0000  FFFF  
09DA FFFF  
09DC 1404  0000     389   ldl rr4,#(back LXOR %7FFF)
             **** ERROR  110
09E0 0000  FFFF  
09E4 FFFF  
09E6 1404  0000     390   ldl rr4,#(back LXOR %FFFF)
             **** ERROR  110
09EA 0000  FFFF  
09EE FFFF  
09F0 1404  0000     391   ldl rr4,#(back LXOR %8000)
             **** ERROR  110
09F4 0000  FFFF  
09F8 FFFF  
09FA 1404  0000     392   ldl rr4,#(back LXOR %12345678)
             **** ERROR  110
09FE 0000  FFFF  
0A02 FFFF  
0A04 1404  0000     393   ldl rr4,#(back LXOR %FFFFFFFF)
             **** ERROR  110
0A08 0000  FFFF  
0A0C FFFF  
0A0E 1404  0000     394   ldl rr4,#(back LXOR 'A')
             **** ERROR  110
0A12 0000  FFFF  
0A16 FFFF  
0A18 1404  0000     395   ldl rr4,#(back LXOR 'AB')
             **** ERROR  110
0A1C 0000  FFFF  
0A20 FFFF  
0A22 1404  0000     396   ldl rr4,#(back LXOR K)
             **** ERROR  110
0A26 0000  FFFF  
0A2A FFFF  
0A2C 1404  0000     397   ldl rr4,#(back LXOR KN)
             **** ERROR  110
0A30 0000  FFFF  
0A34 FFFF  
0A36 1404  0000     398   ldl rr4,#(back LXOR SIZEOF REC)
             **** ERROR  110
0A3A 0000  FFFF  
0A3E FFFF  
0A40 1404  0000     399   ldl rr4,#(back LXOR back)
             **** ERROR  110
0A44 0000  FFFF  
0A48 FFFF  
0A4A 1404  0000     400   ldl rr4,#(back LXOR fwd)
             **** ERROR  110
0A4E 0000  FFFF  
0A52 FFFF  
0A54 1404  0000     401   ldl rr4,#(back LXOR xdat)
             **** ERROR  110
0A58 0000  FFFF  
0A5C FFFF  
0A5E 1404  0000     402   ldl rr4,#(back LXOR other)
             **** ERROR  110
0A62 0000  FFFF  
0A66 FFFF  
0A68 1404  0000     403   ldl rr4,#(back LXOR 33)
             **** ERROR  110
0A6C 0000  FFFF  
0A70 FFFF  
0A72 1404  0000     404   ldl rr4,#(back LXOR 16)
             **** ERROR  110
0A76 0000  FFFF  
0A7A FFFF  
0A7C 1404  0000     405   ldl rr4,#(back LXOR 32)
             **** ERROR  110
0A80 0000  FFFF  
0A84 FFFF  
0A86 1404  0000     406   ldl rr4,#(fwd LXOR 0)
             **** ERROR  110
0A8A 0000  FFFF  
0A8E FFFF  
0A90 1404  0000     407   ldl rr4,#(fwd LXOR 1)
             **** ERROR  110
0A94 0000  FFFF  
0A98 FFFF  
0A9A 1404  0000     408   ldl rr4,#(fwd LXOR 5)
             **** ERROR  110
0A9E 0000  FFFF  
0AA2 FFFF  
0AA4 1404  0000     409   ldl rr4,#(fwd LXOR -5)
             **** ERROR  110
0AA8 0000  FFFF  
0AAC FFFF  
0AAE 1404  0000     410   ldl rr4,#(fwd LXOR %7F)
             **** ERROR  110
0AB2 0000  FFFF  
0AB6 FFFF  
0AB8 1404  0000     411   ldl rr4,#(fwd LXOR %FF)
             **** ERROR  110
0ABC 0000  FFFF  
0AC0 FFFF  
0AC2 1404  0000     412   ldl rr4,#(fwd LXOR %7FFF)
             **** ERROR  110
0AC6 0000  FFFF  
0ACA FFFF  
0ACC 1404  0000     413   ldl rr4,#(fwd LXOR %FFFF)
             **** ERROR  110
0AD0 0000  FFFF  
0AD4 FFFF  
0AD6 1404  0000     414   ldl rr4,#(fwd LXOR %8000)
             **** ERROR  110
0ADA 0000  FFFF  
0ADE FFFF  
0AE0 1404  0000     415   ldl rr4,#(fwd LXOR %12345678)
             **** ERROR  110
0AE4 0000  FFFF  
0AE8 FFFF  
0AEA 1404  0000     416   ldl rr4,#(fwd LXOR %FFFFFFFF)
             **** ERROR  110
0AEE 0000  FFFF  
0AF2 FFFF  
0AF4 1404  0000     417   ldl rr4,#(fwd LXOR 'A')
             **** ERROR  110
0AF8 0000  FFFF  
0AFC FFFF  
0AFE 1404  0000     418   ldl rr4,#(fwd LXOR 'AB')
             **** ERROR  110
0B02 0000  FFFF  
0B06 FFFF  
0B08 1404  0000     419   ldl rr4,#(fwd LXOR K)
             **** ERROR  110
0B0C 0000  FFFF  
0B10 FFFF  
0B12 1404  0000     420   ldl rr4,#(fwd LXOR KN)
             **** ERROR  110
0B16 0000  FFFF  
0B1A FFFF  
0B1C 1404  0000     421   ldl rr4,#(fwd LXOR SIZEOF REC)
             **** ERROR  110
0B20 0000  FFFF  
0B24 FFFF  
0B26 1404  0000     422   ldl rr4,#(fwd LXOR back)
             **** ERROR  110
0B2A 0000  FFFF  
0B2E FFFF  
0B30 1404  0000     423   ldl rr4,#(fwd LXOR fwd)
             **** ERROR  110
0B34 0000  FFFF  
0B38 FFFF  
0B3A 1404  0000     424   ldl rr4,#(fwd LXOR xdat)
             **** ERROR  110
0B3E 0000  FFFF  
0B42 FFFF  
0B44 1404  0000     425   ldl rr4,#(fwd LXOR other)
             **** ERROR  110
0B48 0000  FFFF  
0B4C FFFF  
0B4E 1404  0000     426   ldl rr4,#(fwd LXOR 33)
             **** ERROR  110
0B52 0000  FFFF  
0B56 FFFF  
0B58 1404  0000     427   ldl rr4,#(fwd LXOR 16)
             **** ERROR  110
0B5C 0000  FFFF  
0B60 FFFF  
0B62 1404  0000     428   ldl rr4,#(fwd LXOR 32)
             **** ERROR  110
0B66 0000  FFFF  
0B6A FFFF  
0B6C 1404  0000     429   ldl rr4,#(xdat LXOR 0)
             **** ERROR  110
0B70 0000  FFFF  
0B74 FFFF  
0B76 1404  0000     430   ldl rr4,#(xdat LXOR 1)
             **** ERROR  110
0B7A 0000  FFFF  
0B7E FFFF  
0B80 1404  0000     431   ldl rr4,#(xdat LXOR 5)
             **** ERROR  110
0B84 0000  FFFF  
0B88 FFFF  
0B8A 1404  0000     432   ldl rr4,#(xdat LXOR -5)
             **** ERROR  110
0B8E 0000  FFFF  
0B92 FFFF  
0B94 1404  0000     433   ldl rr4,#(xdat LXOR %7F)
             **** ERROR  110
0B98 0000  FFFF  
0B9C FFFF  
0B9E 1404  0000     434   ldl rr4,#(xdat LXOR %FF)
             **** ERROR  110
0BA2 0000  FFFF  
0BA6 FFFF  
0BA8 1404  0000     435   ldl rr4,#(xdat LXOR %7FFF)
             **** ERROR  110
0BAC 0000  FFFF  
0BB0 FFFF  
0BB2 1404  0000     436   ldl rr4,#(xdat LXOR %FFFF)
             **** ERROR  110
0BB6 0000  FFFF  
0BBA FFFF  
0BBC 1404  0000     437   ldl rr4,#(xdat LXOR %8000)
             **** ERROR  110
0BC0 0000  FFFF  
0BC4 FFFF  
0BC6 1404  0000     438   ldl rr4,#(xdat LXOR %12345678)
             **** ERROR  110
0BCA 0000  FFFF  
0BCE FFFF  
0BD0 1404  0000     439   ldl rr4,#(xdat LXOR %FFFFFFFF)
             **** ERROR  110
0BD4 0000  FFFF  
0BD8 FFFF  
0BDA 1404  0000     440   ldl rr4,#(xdat LXOR 'A')
             **** ERROR  110
0BDE 0000  FFFF  
0BE2 FFFF  
0BE4 1404  0000     441   ldl rr4,#(xdat LXOR 'AB')
             **** ERROR  110
0BE8 0000  FFFF  
0BEC FFFF  
0BEE 1404  0000     442   ldl rr4,#(xdat LXOR K)
             **** ERROR  110
0BF2 0000  FFFF  
0BF6 FFFF  
0BF8 1404  0000     443   ldl rr4,#(xdat LXOR KN)
             **** ERROR  110
0BFC 0000  FFFF  
0C00 FFFF  
0C02 1404  0000     444   ldl rr4,#(xdat LXOR SIZEOF REC)
             **** ERROR  110
0C06 0000  FFFF  
0C0A FFFF  
0C0C 1404  0000     445   ldl rr4,#(xdat LXOR back)
             **** ERROR  110
0C10 0000  FFFF  
0C14 FFFF  
0C16 1404  0000     446   ldl rr4,#(xdat LXOR fwd)
             **** ERROR  110
0C1A 0000  FFFF  
0C1E FFFF  
0C20 1404  0000     447   ldl rr4,#(xdat LXOR xdat)
             **** ERROR  110
0C24 0000  FFFF  
0C28 FFFF  
0C2A 1404  0000     448   ldl rr4,#(xdat LXOR other)
             **** ERROR  110
0C2E 0000  FFFF  
0C32 FFFF  
0C34 1404  0000     449   ldl rr4,#(xdat LXOR 33)
             **** ERROR  110
0C38 0000  FFFF  
0C3C FFFF  
0C3E 1404  0000     450   ldl rr4,#(xdat LXOR 16)
             **** ERROR  110
0C42 0000  FFFF  
0C46 FFFF  
0C48 1404  0000     451   ldl rr4,#(xdat LXOR 32)
             **** ERROR  110
0C4C 0000  FFFF  
0C50 FFFF  
0C52 1404  0000     452   ldl rr4,#(other LXOR 0)
             **** ERROR  110
0C56 0000  FFFF  
0C5A FFFF  
0C5C 1404  0000     453   ldl rr4,#(other LXOR 1)
             **** ERROR  110
0C60 0000  FFFF  
0C64 FFFF  
0C66 1404  0000     454   ldl rr4,#(other LXOR 5)
             **** ERROR  110
0C6A 0000  FFFF  
0C6E FFFF  
0C70 1404  0000     455   ldl rr4,#(other LXOR -5)
             **** ERROR  110
0C74 0000  FFFF  
0C78 FFFF  
0C7A 1404  0000     456   ldl rr4,#(other LXOR %7F)
             **** ERROR  110
0C7E 0000  FFFF  
0C82 FFFF  
0C84 1404  0000     457   ldl rr4,#(other LXOR %FF)
             **** ERROR  110
0C88 0000  FFFF  
0C8C FFFF  
0C8E 1404  0000     458   ldl rr4,#(other LXOR %7FFF)
             **** ERROR  110
0C92 0000  FFFF  
0C96 FFFF  
0C98 1404  0000     459   ldl rr4,#(other LXOR %FFFF)
             **** ERROR  110
0C9C 0000  FFFF  
0CA0 FFFF  
0CA2 1404  0000     460   ldl rr4,#(other LXOR %8000)
             **** ERROR  110
0CA6 0000  FFFF  
0CAA FFFF  
0CAC 1404  0000     461   ldl rr4,#(other LXOR %12345678)
             **** ERROR  110
0CB0 0000  FFFF  
0CB4 FFFF  
0CB6 1404  0000     462   ldl rr4,#(other LXOR %FFFFFFFF)
             **** ERROR  110
0CBA 0000  FFFF  
0CBE FFFF  
0CC0 1404  0000     463   ldl rr4,#(other LXOR 'A')
             **** ERROR  110
0CC4 0000  FFFF  
0CC8 FFFF  
0CCA 1404  0000     464   ldl rr4,#(other LXOR 'AB')
             **** ERROR  110
0CCE 0000  FFFF  
0CD2 FFFF  
0CD4 1404  0000     465   ldl rr4,#(other LXOR K)
             **** ERROR  110
0CD8 0000  FFFF  
0CDC FFFF  
0CDE 1404  0000     466   ldl rr4,#(other LXOR KN)
             **** ERROR  110
0CE2 0000  FFFF  
0CE6 FFFF  
0CE8 1404  0000     467   ldl rr4,#(other LXOR SIZEOF REC)
             **** ERROR  110
0CEC 0000  FFFF  
0CF0 FFFF  
0CF2 1404  0000     468   ldl rr4,#(other LXOR back)
             **** ERROR  110
0CF6 0000  FFFF  
0CFA FFFF  
0CFC 1404  0000     469   ldl rr4,#(other LXOR fwd)
             **** ERROR  110
0D00 0000  FFFF  
0D04 FFFF  
0D06 1404  0000     470   ldl rr4,#(other LXOR xdat)
             **** ERROR  110
0D0A 0000  FFFF  
0D0E FFFF  
0D10 1404  0000     471   ldl rr4,#(other LXOR other)
             **** ERROR  110
0D14 0000  FFFF  
0D18 FFFF  
0D1A 1404  0000     472   ldl rr4,#(other LXOR 33)
             **** ERROR  110
0D1E 0000  FFFF  
0D22 FFFF  
0D24 1404  0000     473   ldl rr4,#(other LXOR 16)
             **** ERROR  110
0D28 0000  FFFF  
0D2C FFFF  
0D2E 1404  0000     474   ldl rr4,#(other LXOR 32)
             **** ERROR  110
0D32 0000  FFFF  
0D36 FFFF  
0D38 1404  0000     475   ldl rr4,#(33 LXOR 0)
0D3C 0021  
0D3E 1404  0000     476   ldl rr4,#(33 LXOR 1)
0D42 0020  
0D44 1404  0000     477   ldl rr4,#(33 LXOR 5)
0D48 0024  
0D4A 1404  FFFF     478   ldl rr4,#(33 LXOR -5)
0D4E FFDA  
0D50 1404  0000     479   ldl rr4,#(33 LXOR %7F)
0D54 005E  
0D56 1404  0000     480   ldl rr4,#(33 LXOR %FF)
0D5A 00DE  
0D5C 1404  0000     481   ldl rr4,#(33 LXOR %7FFF)
0D60 7FDE  
0D62 1404  0000     482   ldl rr4,#(33 LXOR %FFFF)
0D66 FFDE  
0D68 1404  0000     483   ldl rr4,#(33 LXOR %8000)
0D6C 8021  
0D6E 1404  1234     484   ldl rr4,#(33 LXOR %12345678)
0D72 5659  
0D74 1404  FFFF     485   ldl rr4,#(33 LXOR %FFFFFFFF)
0D78 FFDE  
0D7A 1404  0000     486   ldl rr4,#(33 LXOR 'A')
0D7E 0060  
0D80 1404  0000     487   ldl rr4,#(33 LXOR 'AB')
0D84 4163  
0D86 1404  0000     488   ldl rr4,#(33 LXOR K)
0D8A 0026  
0D8C 1404  FFFF     489   ldl rr4,#(33 LXOR KN)
0D90 FFDC  
0D92 1404  0000     490   ldl rr4,#(33 LXOR SIZEOF REC)
0D96 0029  
0D98 1404  0000     491   ldl rr4,#(33 LXOR back)
             **** ERROR  110
0D9C 0000  FFFF  
0DA0 FFFF  
0DA2 1404  0000     492   ldl rr4,#(33 LXOR fwd)
             **** ERROR  110
0DA6 0000  FFFF  
0DAA FFFF  
0DAC 1404  0000     493   ldl rr4,#(33 LXOR xdat)
             **** ERROR  110
0DB0 0000  FFFF  
0DB4 FFFF  
0DB6 1404  0000     494   ldl rr4,#(33 LXOR other)
             **** ERROR  110
0DBA 0000  FFFF  
0DBE FFFF  
0DC0 1404  0000     495   ldl rr4,#(33 LXOR 33)
0DC4 0000  
0DC6 1404  0000     496   ldl rr4,#(33 LXOR 16)
0DCA 0031  
0DCC 1404  0000     497   ldl rr4,#(33 LXOR 32)
0DD0 0001  
0DD2 1404  0000     498   ldl rr4,#(16 LXOR 0)
0DD6 0010  
0DD8 1404  0000     499   ldl rr4,#(16 LXOR 1)
0DDC 0011  
0DDE 1404  0000     500   ldl rr4,#(16 LXOR 5)
0DE2 0015  
0DE4 1404  FFFF     501   ldl rr4,#(16 LXOR -5)
0DE8 FFEB  
0DEA 1404  0000     502   ldl rr4,#(16 LXOR %7F)
0DEE 006F  
0DF0 1404  0000     503   ldl rr4,#(16 LXOR %FF)
0DF4 00EF  
0DF6 1404  0000     504   ldl rr4,#(16 LXOR %7FFF)
0DFA 7FEF  
0DFC 1404  0000     505   ldl rr4,#(16 LXOR %FFFF)
0E00 FFEF  
0E02 1404  0000     506   ldl rr4,#(16 LXOR %8000)
0E06 8010  
0E08 1404  1234     507   ldl rr4,#(16 LXOR %12345678)
0E0C 5668  
0E0E 1404  FFFF     508   ldl rr4,#(16 LXOR %FFFFFFFF)
0E12 FFEF  
0E14 1404  0000     509   ldl rr4,#(16 LXOR 'A')
0E18 0051  
0E1A 1404  0000     510   ldl rr4,#(16 LXOR 'AB')
0E1E 4152  
0E20 1404  0000     511   ldl rr4,#(16 LXOR K)
0E24 0017  
0E26 1404  FFFF     512   ldl rr4,#(16 LXOR KN)
0E2A FFED  
0E2C 1404  0000     513   ldl rr4,#(16 LXOR SIZEOF REC)
0E30 0018  
0E32 1404  0000     514   ldl rr4,#(16 LXOR back)
             **** ERROR  110
0E36 0000  FFFF  
0E3A FFFF  
0E3C 1404  0000     515   ldl rr4,#(16 LXOR fwd)
             **** ERROR  110
0E40 0000  FFFF  
0E44 FFFF  
0E46 1404  0000     516   ldl rr4,#(16 LXOR xdat)
             **** ERROR  110
0E4A 0000  FFFF  
0E4E FFFF  
0E50 1404  0000     517   ldl rr4,#(16 LXOR other)
             **** ERROR  110
0E54 0000  FFFF  
0E58 FFFF  
0E5A 1404  0000     518   ldl rr4,#(16 LXOR 33)
0E5E 0031  
0E60 1404  0000     519   ldl rr4,#(16 LXOR 16)
0E64 0000  
0E66 1404  0000     520   ldl rr4,#(16 LXOR 32)
0E6A 0030  
0E6C 1404  0000     521   ldl rr4,#(32 LXOR 0)
0E70 0020  
0E72 1404  0000     522   ldl rr4,#(32 LXOR 1)
0E76 0021  
0E78 1404  0000     523   ldl rr4,#(32 LXOR 5)
0E7C 0025  
0E7E 1404  FFFF     524   ldl rr4,#(32 LXOR -5)
0E82 FFDB  
0E84 1404  0000     525   ldl rr4,#(32 LXOR %7F)
0E88 005F  
0E8A 1404  0000     526   ldl rr4,#(32 LXOR %FF)
0E8E 00DF  
0E90 1404  0000     527   ldl rr4,#(32 LXOR %7FFF)
0E94 7FDF  
0E96 1404  0000     528   ldl rr4,#(32 LXOR %FFFF)
0E9A FFDF  
0E9C 1404  0000     529   ldl rr4,#(32 LXOR %8000)
0EA0 8020  
0EA2 1404  1234     530   ldl rr4,#(32 LXOR %12345678)
0EA6 5658  
0EA8 1404  FFFF     531   ldl rr4,#(32 LXOR %FFFFFFFF)
0EAC FFDF  
0EAE 1404  0000     532   ldl rr4,#(32 LXOR 'A')
0EB2 0061  
0EB4 1404  0000     533   ldl rr4,#(32 LXOR 'AB')
0EB8 4162  
0EBA 1404  0000     534   ldl rr4,#(32 LXOR K)
0EBE 0027  
0EC0 1404  FFFF     535   ldl rr4,#(32 LXOR KN)
0EC4 FFDD  
0EC6 1404  0000     536   ldl rr4,#(32 LXOR SIZEOF REC)
0ECA 0028  
0ECC 1404  0000     537   ldl rr4,#(32 LXOR back)
             **** ERROR  110
0ED0 0000  FFFF  
0ED4 FFFF  
0ED6 1404  0000     538   ldl rr4,#(32 LXOR fwd)
             **** ERROR  110
0EDA 0000  FFFF  
0EDE FFFF  
0EE0 1404  0000     539   ldl rr4,#(32 LXOR xdat)
             **** ERROR  110
0EE4 0000  FFFF  
0EE8 FFFF  
0EEA 1404  0000     540   ldl rr4,#(32 LXOR other)
             **** ERROR  110
0EEE 0000  FFFF  
0EF2 FFFF  
0EF4 1404  0000     541   ldl rr4,#(32 LXOR 33)
0EF8 0001  
0EFA 1404  0000     542   ldl rr4,#(32 LXOR 16)
0EFE 0030  
0F00 1404  0000     543   ldl rr4,#(32 LXOR 32)
0F04 0000  
                    544 fwd:
0F06 9E08           545   ret
0C68                546 END tproc
                    547 END t

 168 errors
Assembly complete
