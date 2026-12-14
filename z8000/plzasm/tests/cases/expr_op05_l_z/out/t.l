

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
0000 1404  0000      15   ldl rr4,#(0 SHL 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 SHL 1)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 SHL 5)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 SHL 'A')
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 SHL K)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 SHL SIZEOF REC)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 SHL 33)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 SHL 16)
002E 0000  
0030 1404  0000      23   ldl rr4,#(0 SHL 32)
0034 0000  
0036 1404  0000      24   ldl rr4,#(1 SHL 0)
003A 0001  
003C 1404  0000      25   ldl rr4,#(1 SHL 1)
0040 0002  
0042 1404  0000      26   ldl rr4,#(1 SHL 5)
0046 0020  
0048 1404  0000      27   ldl rr4,#(1 SHL 'A')
004C 0000  
004E 1404  0000      28   ldl rr4,#(1 SHL K)
0052 0080  
0054 1404  0000      29   ldl rr4,#(1 SHL SIZEOF REC)
0058 0100  
005A 1404  0000      30   ldl rr4,#(1 SHL 33)
005E 0000  
0060 1404  0001      31   ldl rr4,#(1 SHL 16)
0064 0000  
0066 1404  0000      32   ldl rr4,#(1 SHL 32)
006A 0000  
006C 1404  0000      33   ldl rr4,#(5 SHL 0)
0070 0005  
0072 1404  0000      34   ldl rr4,#(5 SHL 1)
0076 000A  
0078 1404  0000      35   ldl rr4,#(5 SHL 5)
007C 00A0  
007E 1404  0000      36   ldl rr4,#(5 SHL 'A')
0082 0000  
0084 1404  0000      37   ldl rr4,#(5 SHL K)
0088 0280  
008A 1404  0000      38   ldl rr4,#(5 SHL SIZEOF REC)
008E 0500  
0090 1404  0000      39   ldl rr4,#(5 SHL 33)
0094 0000  
0096 1404  0005      40   ldl rr4,#(5 SHL 16)
009A 0000  
009C 1404  0000      41   ldl rr4,#(5 SHL 32)
00A0 0000  
00A2 1404  FFFF      42   ldl rr4,#(-5 SHL 0)
00A6 FFFB  
00A8 1404  FFFF      43   ldl rr4,#(-5 SHL 1)
00AC FFF6  
00AE 1404  FFFF      44   ldl rr4,#(-5 SHL 5)
00B2 FF60  
00B4 1404  0000      45   ldl rr4,#(-5 SHL 'A')
00B8 0000  
00BA 1404  FFFF      46   ldl rr4,#(-5 SHL K)
00BE FD80  
00C0 1404  FFFF      47   ldl rr4,#(-5 SHL SIZEOF REC)
00C4 FB00  
00C6 1404  0000      48   ldl rr4,#(-5 SHL 33)
00CA 0000  
00CC 1404  FFFB      49   ldl rr4,#(-5 SHL 16)
00D0 0000  
00D2 1404  0000      50   ldl rr4,#(-5 SHL 32)
00D6 0000  
00D8 1404  0000      51   ldl rr4,#(%7F SHL 0)
00DC 007F  
00DE 1404  0000      52   ldl rr4,#(%7F SHL 1)
00E2 00FE  
00E4 1404  0000      53   ldl rr4,#(%7F SHL 5)
00E8 0FE0  
00EA 1404  0000      54   ldl rr4,#(%7F SHL 'A')
00EE 0000  
00F0 1404  0000      55   ldl rr4,#(%7F SHL K)
00F4 3F80  
00F6 1404  0000      56   ldl rr4,#(%7F SHL SIZEOF REC)
00FA 7F00  
00FC 1404  0000      57   ldl rr4,#(%7F SHL 33)
0100 0000  
0102 1404  007F      58   ldl rr4,#(%7F SHL 16)
0106 0000  
0108 1404  0000      59   ldl rr4,#(%7F SHL 32)
010C 0000  
010E 1404  0000      60   ldl rr4,#(%FF SHL 0)
0112 00FF  
0114 1404  0000      61   ldl rr4,#(%FF SHL 1)
0118 01FE  
011A 1404  0000      62   ldl rr4,#(%FF SHL 5)
011E 1FE0  
0120 1404  0000      63   ldl rr4,#(%FF SHL 'A')
0124 0000  
0126 1404  0000      64   ldl rr4,#(%FF SHL K)
012A 7F80  
012C 1404  0000      65   ldl rr4,#(%FF SHL SIZEOF REC)
0130 FF00  
0132 1404  0000      66   ldl rr4,#(%FF SHL 33)
0136 0000  
0138 1404  00FF      67   ldl rr4,#(%FF SHL 16)
013C 0000  
013E 1404  0000      68   ldl rr4,#(%FF SHL 32)
0142 0000  
0144 1404  0000      69   ldl rr4,#(%7FFF SHL 0)
0148 7FFF  
014A 1404  0000      70   ldl rr4,#(%7FFF SHL 1)
014E FFFE  
0150 1404  000F      71   ldl rr4,#(%7FFF SHL 5)
0154 FFE0  
0156 1404  0000      72   ldl rr4,#(%7FFF SHL 'A')
015A 0000  
015C 1404  003F      73   ldl rr4,#(%7FFF SHL K)
0160 FF80  
0162 1404  007F      74   ldl rr4,#(%7FFF SHL SIZEOF REC)
0166 FF00  
0168 1404  0000      75   ldl rr4,#(%7FFF SHL 33)
016C 0000  
016E 1404  7FFF      76   ldl rr4,#(%7FFF SHL 16)
0172 0000  
0174 1404  0000      77   ldl rr4,#(%7FFF SHL 32)
0178 0000  
017A 1404  0000      78   ldl rr4,#(%FFFF SHL 0)
017E FFFF  
0180 1404  0001      79   ldl rr4,#(%FFFF SHL 1)
0184 FFFE  
0186 1404  001F      80   ldl rr4,#(%FFFF SHL 5)
018A FFE0  
018C 1404  0000      81   ldl rr4,#(%FFFF SHL 'A')
0190 0000  
0192 1404  007F      82   ldl rr4,#(%FFFF SHL K)
0196 FF80  
0198 1404  00FF      83   ldl rr4,#(%FFFF SHL SIZEOF REC)
019C FF00  
019E 1404  0000      84   ldl rr4,#(%FFFF SHL 33)
01A2 0000  
01A4 1404  FFFF      85   ldl rr4,#(%FFFF SHL 16)
01A8 0000  
01AA 1404  0000      86   ldl rr4,#(%FFFF SHL 32)
01AE 0000  
01B0 1404  0000      87   ldl rr4,#(%8000 SHL 0)
01B4 8000  
01B6 1404  0001      88   ldl rr4,#(%8000 SHL 1)
01BA 0000  
01BC 1404  0010      89   ldl rr4,#(%8000 SHL 5)
01C0 0000  
01C2 1404  0000      90   ldl rr4,#(%8000 SHL 'A')
01C6 0000  
01C8 1404  0040      91   ldl rr4,#(%8000 SHL K)
01CC 0000  
01CE 1404  0080      92   ldl rr4,#(%8000 SHL SIZEOF REC)
01D2 0000  
01D4 1404  0000      93   ldl rr4,#(%8000 SHL 33)
01D8 0000  
01DA 1404  8000      94   ldl rr4,#(%8000 SHL 16)
01DE 0000  
01E0 1404  0000      95   ldl rr4,#(%8000 SHL 32)
01E4 0000  
01E6 1404  1234      96   ldl rr4,#(%12345678 SHL 0)
01EA 5678  
01EC 1404  2468      97   ldl rr4,#(%12345678 SHL 1)
01F0 ACF0  
01F2 1404  468A      98   ldl rr4,#(%12345678 SHL 5)
01F6 CF00  
01F8 1404  0000      99   ldl rr4,#(%12345678 SHL 'A')
01FC 0000  
01FE 1404  1A2B     100   ldl rr4,#(%12345678 SHL K)
0202 3C00  
0204 1404  3456     101   ldl rr4,#(%12345678 SHL SIZEOF REC)
0208 7800  
020A 1404  0000     102   ldl rr4,#(%12345678 SHL 33)
020E 0000  
0210 1404  5678     103   ldl rr4,#(%12345678 SHL 16)
0214 0000  
0216 1404  0000     104   ldl rr4,#(%12345678 SHL 32)
021A 0000  
021C 1404  FFFF     105   ldl rr4,#(%FFFFFFFF SHL 0)
0220 FFFF  
0222 1404  FFFF     106   ldl rr4,#(%FFFFFFFF SHL 1)
0226 FFFE  
0228 1404  FFFF     107   ldl rr4,#(%FFFFFFFF SHL 5)
022C FFE0  
022E 1404  0000     108   ldl rr4,#(%FFFFFFFF SHL 'A')
0232 0000  
0234 1404  FFFF     109   ldl rr4,#(%FFFFFFFF SHL K)
0238 FF80  
023A 1404  FFFF     110   ldl rr4,#(%FFFFFFFF SHL SIZEOF REC)
023E FF00  
0240 1404  0000     111   ldl rr4,#(%FFFFFFFF SHL 33)
0244 0000  
0246 1404  FFFF     112   ldl rr4,#(%FFFFFFFF SHL 16)
024A 0000  
024C 1404  0000     113   ldl rr4,#(%FFFFFFFF SHL 32)
0250 0000  
0252 1404  0000     114   ldl rr4,#('A' SHL 0)
0256 0041  
0258 1404  0000     115   ldl rr4,#('A' SHL 1)
025C 0082  
025E 1404  0000     116   ldl rr4,#('A' SHL 5)
0262 0820  
0264 1404  0000     117   ldl rr4,#('A' SHL 'A')
0268 0000  
026A 1404  0000     118   ldl rr4,#('A' SHL K)
026E 2080  
0270 1404  0000     119   ldl rr4,#('A' SHL SIZEOF REC)
0274 4100  
0276 1404  0000     120   ldl rr4,#('A' SHL 33)
027A 0000  
027C 1404  0041     121   ldl rr4,#('A' SHL 16)
0280 0000  
0282 1404  0000     122   ldl rr4,#('A' SHL 32)
0286 0000  
0288 1404  0000     123   ldl rr4,#('AB' SHL 0)
028C 4142  
028E 1404  0000     124   ldl rr4,#('AB' SHL 1)
0292 8284  
0294 1404  0008     125   ldl rr4,#('AB' SHL 5)
0298 2840  
029A 1404  0000     126   ldl rr4,#('AB' SHL 'A')
029E 0000  
02A0 1404  0020     127   ldl rr4,#('AB' SHL K)
02A4 A100  
02A6 1404  0041     128   ldl rr4,#('AB' SHL SIZEOF REC)
02AA 4200  
02AC 1404  0000     129   ldl rr4,#('AB' SHL 33)
02B0 0000  
02B2 1404  4142     130   ldl rr4,#('AB' SHL 16)
02B6 0000  
02B8 1404  0000     131   ldl rr4,#('AB' SHL 32)
02BC 0000  
02BE 1404  0000     132   ldl rr4,#(K SHL 0)
02C2 0007  
02C4 1404  0000     133   ldl rr4,#(K SHL 1)
02C8 000E  
02CA 1404  0000     134   ldl rr4,#(K SHL 5)
02CE 00E0  
02D0 1404  0000     135   ldl rr4,#(K SHL 'A')
02D4 0000  
02D6 1404  0000     136   ldl rr4,#(K SHL K)
02DA 0380  
02DC 1404  0000     137   ldl rr4,#(K SHL SIZEOF REC)
02E0 0700  
02E2 1404  0000     138   ldl rr4,#(K SHL 33)
02E6 0000  
02E8 1404  0007     139   ldl rr4,#(K SHL 16)
02EC 0000  
02EE 1404  0000     140   ldl rr4,#(K SHL 32)
02F2 0000  
02F4 1404  FFFF     141   ldl rr4,#(KN SHL 0)
02F8 FFFD  
02FA 1404  FFFF     142   ldl rr4,#(KN SHL 1)
02FE FFFA  
0300 1404  FFFF     143   ldl rr4,#(KN SHL 5)
0304 FFA0  
0306 1404  0000     144   ldl rr4,#(KN SHL 'A')
030A 0000  
030C 1404  FFFF     145   ldl rr4,#(KN SHL K)
0310 FE80  
0312 1404  FFFF     146   ldl rr4,#(KN SHL SIZEOF REC)
0316 FD00  
0318 1404  0000     147   ldl rr4,#(KN SHL 33)
031C 0000  
031E 1404  FFFD     148   ldl rr4,#(KN SHL 16)
0322 0000  
0324 1404  0000     149   ldl rr4,#(KN SHL 32)
0328 0000  
032A 1404  0000     150   ldl rr4,#(SIZEOF REC SHL 0)
032E 0008  
0330 1404  0000     151   ldl rr4,#(SIZEOF REC SHL 1)
0334 0010  
0336 1404  0000     152   ldl rr4,#(SIZEOF REC SHL 5)
033A 0100  
033C 1404  0000     153   ldl rr4,#(SIZEOF REC SHL 'A')
0340 0000  
0342 1404  0000     154   ldl rr4,#(SIZEOF REC SHL K)
0346 0400  
0348 1404  0000     155   ldl rr4,#(SIZEOF REC SHL SIZEOF REC)
034C 0800  
034E 1404  0000     156   ldl rr4,#(SIZEOF REC SHL 33)
0352 0000  
0354 1404  0008     157   ldl rr4,#(SIZEOF REC SHL 16)
0358 0000  
035A 1404  0000     158   ldl rr4,#(SIZEOF REC SHL 32)
035E 0000  
0360 1404  0000     159   ldl rr4,#(back SHL 0)
             **** ERROR  110
0364 0000  FFFF  
0368 FFFF  
036A 1404  0000     160   ldl rr4,#(back SHL 1)
             **** ERROR  110
036E 0000  FFFF  
0372 FFFF  
0374 1404  0000     161   ldl rr4,#(back SHL 5)
             **** ERROR  110
0378 0000  FFFF  
037C FFFF  
037E 1404  0000     162   ldl rr4,#(back SHL 'A')
             **** ERROR  110
0382 0000  FFFF  
0386 FFFF  
0388 1404  0000     163   ldl rr4,#(back SHL K)
             **** ERROR  110
038C 0000  FFFF  
0390 FFFF  
0392 1404  0000     164   ldl rr4,#(back SHL SIZEOF REC)
             **** ERROR  110
0396 0000  FFFF  
039A FFFF  
039C 1404  0000     165   ldl rr4,#(back SHL 33)
             **** ERROR  110
03A0 0000  FFFF  
03A4 FFFF  
03A6 1404  0000     166   ldl rr4,#(back SHL 16)
             **** ERROR  110
03AA 0000  FFFF  
03AE FFFF  
03B0 1404  0000     167   ldl rr4,#(back SHL 32)
             **** ERROR  110
03B4 0000  FFFF  
03B8 FFFF  
03BA 1404  0000     168   ldl rr4,#(fwd SHL 0)
             **** ERROR  110
03BE 0000  FFFF  
03C2 FFFF  
03C4 1404  0000     169   ldl rr4,#(fwd SHL 1)
             **** ERROR  110
03C8 0000  FFFF  
03CC FFFF  
03CE 1404  0000     170   ldl rr4,#(fwd SHL 5)
             **** ERROR  110
03D2 0000  FFFF  
03D6 FFFF  
03D8 1404  0000     171   ldl rr4,#(fwd SHL 'A')
             **** ERROR  110
03DC 0000  FFFF  
03E0 FFFF  
03E2 1404  0000     172   ldl rr4,#(fwd SHL K)
             **** ERROR  110
03E6 0000  FFFF  
03EA FFFF  
03EC 1404  0000     173   ldl rr4,#(fwd SHL SIZEOF REC)
             **** ERROR  110
03F0 0000  FFFF  
03F4 FFFF  
03F6 1404  0000     174   ldl rr4,#(fwd SHL 33)
             **** ERROR  110
03FA 0000  FFFF  
03FE FFFF  
0400 1404  0000     175   ldl rr4,#(fwd SHL 16)
             **** ERROR  110
0404 0000  FFFF  
0408 FFFF  
040A 1404  0000     176   ldl rr4,#(fwd SHL 32)
             **** ERROR  110
040E 0000  FFFF  
0412 FFFF  
0414 1404  0000     177   ldl rr4,#(xdat SHL 0)
             **** ERROR  110
0418 0000  FFFF  
041C FFFF  
041E 1404  0000     178   ldl rr4,#(xdat SHL 1)
             **** ERROR  110
0422 0000  FFFF  
0426 FFFF  
0428 1404  0000     179   ldl rr4,#(xdat SHL 5)
             **** ERROR  110
042C 0000  FFFF  
0430 FFFF  
0432 1404  0000     180   ldl rr4,#(xdat SHL 'A')
             **** ERROR  110
0436 0000  FFFF  
043A FFFF  
043C 1404  0000     181   ldl rr4,#(xdat SHL K)
             **** ERROR  110
0440 0000  FFFF  
0444 FFFF  
0446 1404  0000     182   ldl rr4,#(xdat SHL SIZEOF REC)
             **** ERROR  110
044A 0000  FFFF  
044E FFFF  
0450 1404  0000     183   ldl rr4,#(xdat SHL 33)
             **** ERROR  110
0454 0000  FFFF  
0458 FFFF  
045A 1404  0000     184   ldl rr4,#(xdat SHL 16)
             **** ERROR  110
045E 0000  FFFF  
0462 FFFF  
0464 1404  0000     185   ldl rr4,#(xdat SHL 32)
             **** ERROR  110
0468 0000  FFFF  
046C FFFF  
046E 1404  0000     186   ldl rr4,#(other SHL 0)
             **** ERROR  110
0472 0000  FFFF  
0476 FFFF  
0478 1404  0000     187   ldl rr4,#(other SHL 1)
             **** ERROR  110
047C 0000  FFFF  
0480 FFFF  
0482 1404  0000     188   ldl rr4,#(other SHL 5)
             **** ERROR  110
0486 0000  FFFF  
048A FFFF  
048C 1404  0000     189   ldl rr4,#(other SHL 'A')
             **** ERROR  110
0490 0000  FFFF  
0494 FFFF  
0496 1404  0000     190   ldl rr4,#(other SHL K)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     191   ldl rr4,#(other SHL SIZEOF REC)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     192   ldl rr4,#(other SHL 33)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     193   ldl rr4,#(other SHL 16)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     194   ldl rr4,#(other SHL 32)
             **** ERROR  110
04C2 0000  FFFF  
04C6 FFFF  
04C8 1404  0000     195   ldl rr4,#(33 SHL 0)
04CC 0021  
04CE 1404  0000     196   ldl rr4,#(33 SHL 1)
04D2 0042  
04D4 1404  0000     197   ldl rr4,#(33 SHL 5)
04D8 0420  
04DA 1404  0000     198   ldl rr4,#(33 SHL 'A')
04DE 0000  
04E0 1404  0000     199   ldl rr4,#(33 SHL K)
04E4 1080  
04E6 1404  0000     200   ldl rr4,#(33 SHL SIZEOF REC)
04EA 2100  
04EC 1404  0000     201   ldl rr4,#(33 SHL 33)
04F0 0000  
04F2 1404  0021     202   ldl rr4,#(33 SHL 16)
04F6 0000  
04F8 1404  0000     203   ldl rr4,#(33 SHL 32)
04FC 0000  
04FE 1404  0000     204   ldl rr4,#(16 SHL 0)
0502 0010  
0504 1404  0000     205   ldl rr4,#(16 SHL 1)
0508 0020  
050A 1404  0000     206   ldl rr4,#(16 SHL 5)
050E 0200  
0510 1404  0000     207   ldl rr4,#(16 SHL 'A')
0514 0000  
0516 1404  0000     208   ldl rr4,#(16 SHL K)
051A 0800  
051C 1404  0000     209   ldl rr4,#(16 SHL SIZEOF REC)
0520 1000  
0522 1404  0000     210   ldl rr4,#(16 SHL 33)
0526 0000  
0528 1404  0010     211   ldl rr4,#(16 SHL 16)
052C 0000  
052E 1404  0000     212   ldl rr4,#(16 SHL 32)
0532 0000  
0534 1404  0000     213   ldl rr4,#(32 SHL 0)
0538 0020  
053A 1404  0000     214   ldl rr4,#(32 SHL 1)
053E 0040  
0540 1404  0000     215   ldl rr4,#(32 SHL 5)
0544 0400  
0546 1404  0000     216   ldl rr4,#(32 SHL 'A')
054A 0000  
054C 1404  0000     217   ldl rr4,#(32 SHL K)
0550 1000  
0552 1404  0000     218   ldl rr4,#(32 SHL SIZEOF REC)
0556 2000  
0558 1404  0000     219   ldl rr4,#(32 SHL 33)
055C 0000  
055E 1404  0020     220   ldl rr4,#(32 SHL 16)
0562 0000  
0564 1404  0000     221   ldl rr4,#(32 SHL 32)
0568 0000  
                    222 fwd:
056A 9E08           223   ret
04DC                224 END tproc
                    225 END t

  36 errors
Assembly complete
