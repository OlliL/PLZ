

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
0000 1404  0000      15   ldl rr4,#(0 SHR 0)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 SHR 1)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 SHR 5)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 SHR 'A')
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 SHR K)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 SHR SIZEOF REC)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 SHR 33)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 SHR 16)
002E 0000  
0030 1404  0000      23   ldl rr4,#(0 SHR 32)
0034 0000  
0036 1404  0000      24   ldl rr4,#(1 SHR 0)
003A 0001  
003C 1404  0000      25   ldl rr4,#(1 SHR 1)
0040 0000  
0042 1404  0000      26   ldl rr4,#(1 SHR 5)
0046 0000  
0048 1404  0000      27   ldl rr4,#(1 SHR 'A')
004C 0001  
004E 1404  0000      28   ldl rr4,#(1 SHR K)
0052 0000  
0054 1404  0000      29   ldl rr4,#(1 SHR SIZEOF REC)
0058 0000  
005A 1404  0000      30   ldl rr4,#(1 SHR 33)
005E 0001  
0060 1404  0000      31   ldl rr4,#(1 SHR 16)
0064 0000  
0066 1404  0000      32   ldl rr4,#(1 SHR 32)
006A 0001  
006C 1404  0000      33   ldl rr4,#(5 SHR 0)
0070 0005  
0072 1404  0000      34   ldl rr4,#(5 SHR 1)
0076 0002  
0078 1404  0000      35   ldl rr4,#(5 SHR 5)
007C 0000  
007E 1404  0000      36   ldl rr4,#(5 SHR 'A')
0082 0005  
0084 1404  0000      37   ldl rr4,#(5 SHR K)
0088 0000  
008A 1404  0000      38   ldl rr4,#(5 SHR SIZEOF REC)
008E 0000  
0090 1404  0000      39   ldl rr4,#(5 SHR 33)
0094 0005  
0096 1404  0000      40   ldl rr4,#(5 SHR 16)
009A 0000  
009C 1404  0000      41   ldl rr4,#(5 SHR 32)
00A0 0005  
00A2 1404  FFFF      42   ldl rr4,#(-5 SHR 0)
00A6 FFFB  
00A8 1404  7FFF      43   ldl rr4,#(-5 SHR 1)
00AC FFFD  
00AE 1404  07FF      44   ldl rr4,#(-5 SHR 5)
00B2 FFFF  
00B4 1404  FFFF      45   ldl rr4,#(-5 SHR 'A')
00B8 FFFB  
00BA 1404  01FF      46   ldl rr4,#(-5 SHR K)
00BE FFFF  
00C0 1404  00FF      47   ldl rr4,#(-5 SHR SIZEOF REC)
00C4 FFFF  
00C6 1404  FFFF      48   ldl rr4,#(-5 SHR 33)
00CA FFFB  
00CC 1404  0000      49   ldl rr4,#(-5 SHR 16)
00D0 FFFF  
00D2 1404  FFFF      50   ldl rr4,#(-5 SHR 32)
00D6 FFFB  
00D8 1404  0000      51   ldl rr4,#(%7F SHR 0)
00DC 007F  
00DE 1404  0000      52   ldl rr4,#(%7F SHR 1)
00E2 003F  
00E4 1404  0000      53   ldl rr4,#(%7F SHR 5)
00E8 0003  
00EA 1404  0000      54   ldl rr4,#(%7F SHR 'A')
00EE 007F  
00F0 1404  0000      55   ldl rr4,#(%7F SHR K)
00F4 0000  
00F6 1404  0000      56   ldl rr4,#(%7F SHR SIZEOF REC)
00FA 0000  
00FC 1404  0000      57   ldl rr4,#(%7F SHR 33)
0100 007F  
0102 1404  0000      58   ldl rr4,#(%7F SHR 16)
0106 0000  
0108 1404  0000      59   ldl rr4,#(%7F SHR 32)
010C 007F  
010E 1404  0000      60   ldl rr4,#(%FF SHR 0)
0112 00FF  
0114 1404  0000      61   ldl rr4,#(%FF SHR 1)
0118 007F  
011A 1404  0000      62   ldl rr4,#(%FF SHR 5)
011E 0007  
0120 1404  0000      63   ldl rr4,#(%FF SHR 'A')
0124 00FF  
0126 1404  0000      64   ldl rr4,#(%FF SHR K)
012A 0001  
012C 1404  0000      65   ldl rr4,#(%FF SHR SIZEOF REC)
0130 0000  
0132 1404  0000      66   ldl rr4,#(%FF SHR 33)
0136 00FF  
0138 1404  0000      67   ldl rr4,#(%FF SHR 16)
013C 0000  
013E 1404  0000      68   ldl rr4,#(%FF SHR 32)
0142 00FF  
0144 1404  0000      69   ldl rr4,#(%7FFF SHR 0)
0148 7FFF  
014A 1404  0000      70   ldl rr4,#(%7FFF SHR 1)
014E 3FFF  
0150 1404  0000      71   ldl rr4,#(%7FFF SHR 5)
0154 03FF  
0156 1404  0000      72   ldl rr4,#(%7FFF SHR 'A')
015A 7FFF  
015C 1404  0000      73   ldl rr4,#(%7FFF SHR K)
0160 00FF  
0162 1404  0000      74   ldl rr4,#(%7FFF SHR SIZEOF REC)
0166 007F  
0168 1404  0000      75   ldl rr4,#(%7FFF SHR 33)
016C 7FFF  
016E 1404  0000      76   ldl rr4,#(%7FFF SHR 16)
0172 0000  
0174 1404  0000      77   ldl rr4,#(%7FFF SHR 32)
0178 7FFF  
017A 1404  0000      78   ldl rr4,#(%FFFF SHR 0)
017E FFFF  
0180 1404  0000      79   ldl rr4,#(%FFFF SHR 1)
0184 7FFF  
0186 1404  0000      80   ldl rr4,#(%FFFF SHR 5)
018A 07FF  
018C 1404  0000      81   ldl rr4,#(%FFFF SHR 'A')
0190 FFFF  
0192 1404  0000      82   ldl rr4,#(%FFFF SHR K)
0196 01FF  
0198 1404  0000      83   ldl rr4,#(%FFFF SHR SIZEOF REC)
019C 00FF  
019E 1404  0000      84   ldl rr4,#(%FFFF SHR 33)
01A2 FFFF  
01A4 1404  0000      85   ldl rr4,#(%FFFF SHR 16)
01A8 0000  
01AA 1404  0000      86   ldl rr4,#(%FFFF SHR 32)
01AE FFFF  
01B0 1404  0000      87   ldl rr4,#(%8000 SHR 0)
01B4 8000  
01B6 1404  0000      88   ldl rr4,#(%8000 SHR 1)
01BA 4000  
01BC 1404  0000      89   ldl rr4,#(%8000 SHR 5)
01C0 0400  
01C2 1404  0000      90   ldl rr4,#(%8000 SHR 'A')
01C6 8000  
01C8 1404  0000      91   ldl rr4,#(%8000 SHR K)
01CC 0100  
01CE 1404  0000      92   ldl rr4,#(%8000 SHR SIZEOF REC)
01D2 0080  
01D4 1404  0000      93   ldl rr4,#(%8000 SHR 33)
01D8 8000  
01DA 1404  0000      94   ldl rr4,#(%8000 SHR 16)
01DE 0000  
01E0 1404  0000      95   ldl rr4,#(%8000 SHR 32)
01E4 8000  
01E6 1404  1234      96   ldl rr4,#(%12345678 SHR 0)
01EA 5678  
01EC 1404  091A      97   ldl rr4,#(%12345678 SHR 1)
01F0 2B3C  
01F2 1404  0091      98   ldl rr4,#(%12345678 SHR 5)
01F6 A2B3  
01F8 1404  1234      99   ldl rr4,#(%12345678 SHR 'A')
01FC 5678  
01FE 1404  0024     100   ldl rr4,#(%12345678 SHR K)
0202 68AC  
0204 1404  0012     101   ldl rr4,#(%12345678 SHR SIZEOF REC)
0208 3456  
020A 1404  1234     102   ldl rr4,#(%12345678 SHR 33)
020E 5678  
0210 1404  0000     103   ldl rr4,#(%12345678 SHR 16)
0214 1234  
0216 1404  1234     104   ldl rr4,#(%12345678 SHR 32)
021A 5678  
021C 1404  FFFF     105   ldl rr4,#(%FFFFFFFF SHR 0)
0220 FFFF  
0222 1404  7FFF     106   ldl rr4,#(%FFFFFFFF SHR 1)
0226 FFFF  
0228 1404  07FF     107   ldl rr4,#(%FFFFFFFF SHR 5)
022C FFFF  
022E 1404  FFFF     108   ldl rr4,#(%FFFFFFFF SHR 'A')
0232 FFFF  
0234 1404  01FF     109   ldl rr4,#(%FFFFFFFF SHR K)
0238 FFFF  
023A 1404  00FF     110   ldl rr4,#(%FFFFFFFF SHR SIZEOF REC)
023E FFFF  
0240 1404  FFFF     111   ldl rr4,#(%FFFFFFFF SHR 33)
0244 FFFF  
0246 1404  0000     112   ldl rr4,#(%FFFFFFFF SHR 16)
024A FFFF  
024C 1404  FFFF     113   ldl rr4,#(%FFFFFFFF SHR 32)
0250 FFFF  
0252 1404  0000     114   ldl rr4,#('A' SHR 0)
0256 0041  
0258 1404  0000     115   ldl rr4,#('A' SHR 1)
025C 0020  
025E 1404  0000     116   ldl rr4,#('A' SHR 5)
0262 0002  
0264 1404  0000     117   ldl rr4,#('A' SHR 'A')
0268 0041  
026A 1404  0000     118   ldl rr4,#('A' SHR K)
026E 0000  
0270 1404  0000     119   ldl rr4,#('A' SHR SIZEOF REC)
0274 0000  
0276 1404  0000     120   ldl rr4,#('A' SHR 33)
027A 0041  
027C 1404  0000     121   ldl rr4,#('A' SHR 16)
0280 0000  
0282 1404  0000     122   ldl rr4,#('A' SHR 32)
0286 0041  
0288 1404  0000     123   ldl rr4,#('AB' SHR 0)
028C 4142  
028E 1404  0000     124   ldl rr4,#('AB' SHR 1)
0292 20A1  
0294 1404  0000     125   ldl rr4,#('AB' SHR 5)
0298 020A  
029A 1404  0000     126   ldl rr4,#('AB' SHR 'A')
029E 4142  
02A0 1404  0000     127   ldl rr4,#('AB' SHR K)
02A4 0082  
02A6 1404  0000     128   ldl rr4,#('AB' SHR SIZEOF REC)
02AA 0041  
02AC 1404  0000     129   ldl rr4,#('AB' SHR 33)
02B0 4142  
02B2 1404  0000     130   ldl rr4,#('AB' SHR 16)
02B6 0000  
02B8 1404  0000     131   ldl rr4,#('AB' SHR 32)
02BC 4142  
02BE 1404  0000     132   ldl rr4,#(K SHR 0)
02C2 0007  
02C4 1404  0000     133   ldl rr4,#(K SHR 1)
02C8 0003  
02CA 1404  0000     134   ldl rr4,#(K SHR 5)
02CE 0000  
02D0 1404  0000     135   ldl rr4,#(K SHR 'A')
02D4 0007  
02D6 1404  0000     136   ldl rr4,#(K SHR K)
02DA 0000  
02DC 1404  0000     137   ldl rr4,#(K SHR SIZEOF REC)
02E0 0000  
02E2 1404  0000     138   ldl rr4,#(K SHR 33)
02E6 0007  
02E8 1404  0000     139   ldl rr4,#(K SHR 16)
02EC 0000  
02EE 1404  0000     140   ldl rr4,#(K SHR 32)
02F2 0007  
02F4 1404  FFFF     141   ldl rr4,#(KN SHR 0)
02F8 FFFD  
02FA 1404  7FFF     142   ldl rr4,#(KN SHR 1)
02FE FFFE  
0300 1404  07FF     143   ldl rr4,#(KN SHR 5)
0304 FFFF  
0306 1404  FFFF     144   ldl rr4,#(KN SHR 'A')
030A FFFD  
030C 1404  01FF     145   ldl rr4,#(KN SHR K)
0310 FFFF  
0312 1404  00FF     146   ldl rr4,#(KN SHR SIZEOF REC)
0316 FFFF  
0318 1404  FFFF     147   ldl rr4,#(KN SHR 33)
031C FFFD  
031E 1404  0000     148   ldl rr4,#(KN SHR 16)
0322 FFFF  
0324 1404  FFFF     149   ldl rr4,#(KN SHR 32)
0328 FFFD  
032A 1404  0000     150   ldl rr4,#(SIZEOF REC SHR 0)
032E 0008  
0330 1404  0000     151   ldl rr4,#(SIZEOF REC SHR 1)
0334 0004  
0336 1404  0000     152   ldl rr4,#(SIZEOF REC SHR 5)
033A 0000  
033C 1404  0000     153   ldl rr4,#(SIZEOF REC SHR 'A')
0340 0008  
0342 1404  0000     154   ldl rr4,#(SIZEOF REC SHR K)
0346 0000  
0348 1404  0000     155   ldl rr4,#(SIZEOF REC SHR SIZEOF REC)
034C 0000  
034E 1404  0000     156   ldl rr4,#(SIZEOF REC SHR 33)
0352 0008  
0354 1404  0000     157   ldl rr4,#(SIZEOF REC SHR 16)
0358 0000  
035A 1404  0000     158   ldl rr4,#(SIZEOF REC SHR 32)
035E 0008  
0360 1404  0000     159   ldl rr4,#(back SHR 0)
             **** ERROR  110
0364 0000  FFFF  
0368 FFFF  
036A 1404  0000     160   ldl rr4,#(back SHR 1)
             **** ERROR  110
036E 0000  FFFF  
0372 FFFF  
0374 1404  0000     161   ldl rr4,#(back SHR 5)
             **** ERROR  110
0378 0000  FFFF  
037C FFFF  
037E 1404  0000     162   ldl rr4,#(back SHR 'A')
             **** ERROR  110
0382 0000  FFFF  
0386 FFFF  
0388 1404  0000     163   ldl rr4,#(back SHR K)
             **** ERROR  110
038C 0000  FFFF  
0390 FFFF  
0392 1404  0000     164   ldl rr4,#(back SHR SIZEOF REC)
             **** ERROR  110
0396 0000  FFFF  
039A FFFF  
039C 1404  0000     165   ldl rr4,#(back SHR 33)
             **** ERROR  110
03A0 0000  FFFF  
03A4 FFFF  
03A6 1404  0000     166   ldl rr4,#(back SHR 16)
             **** ERROR  110
03AA 0000  FFFF  
03AE FFFF  
03B0 1404  0000     167   ldl rr4,#(back SHR 32)
             **** ERROR  110
03B4 0000  FFFF  
03B8 FFFF  
03BA 1404  0000     168   ldl rr4,#(fwd SHR 0)
             **** ERROR  110
03BE 0000  FFFF  
03C2 FFFF  
03C4 1404  0000     169   ldl rr4,#(fwd SHR 1)
             **** ERROR  110
03C8 0000  FFFF  
03CC FFFF  
03CE 1404  0000     170   ldl rr4,#(fwd SHR 5)
             **** ERROR  110
03D2 0000  FFFF  
03D6 FFFF  
03D8 1404  0000     171   ldl rr4,#(fwd SHR 'A')
             **** ERROR  110
03DC 0000  FFFF  
03E0 FFFF  
03E2 1404  0000     172   ldl rr4,#(fwd SHR K)
             **** ERROR  110
03E6 0000  FFFF  
03EA FFFF  
03EC 1404  0000     173   ldl rr4,#(fwd SHR SIZEOF REC)
             **** ERROR  110
03F0 0000  FFFF  
03F4 FFFF  
03F6 1404  0000     174   ldl rr4,#(fwd SHR 33)
             **** ERROR  110
03FA 0000  FFFF  
03FE FFFF  
0400 1404  0000     175   ldl rr4,#(fwd SHR 16)
             **** ERROR  110
0404 0000  FFFF  
0408 FFFF  
040A 1404  0000     176   ldl rr4,#(fwd SHR 32)
             **** ERROR  110
040E 0000  FFFF  
0412 FFFF  
0414 1404  0000     177   ldl rr4,#(xdat SHR 0)
             **** ERROR  110
0418 0000  FFFF  
041C FFFF  
041E 1404  0000     178   ldl rr4,#(xdat SHR 1)
             **** ERROR  110
0422 0000  FFFF  
0426 FFFF  
0428 1404  0000     179   ldl rr4,#(xdat SHR 5)
             **** ERROR  110
042C 0000  FFFF  
0430 FFFF  
0432 1404  0000     180   ldl rr4,#(xdat SHR 'A')
             **** ERROR  110
0436 0000  FFFF  
043A FFFF  
043C 1404  0000     181   ldl rr4,#(xdat SHR K)
             **** ERROR  110
0440 0000  FFFF  
0444 FFFF  
0446 1404  0000     182   ldl rr4,#(xdat SHR SIZEOF REC)
             **** ERROR  110
044A 0000  FFFF  
044E FFFF  
0450 1404  0000     183   ldl rr4,#(xdat SHR 33)
             **** ERROR  110
0454 0000  FFFF  
0458 FFFF  
045A 1404  0000     184   ldl rr4,#(xdat SHR 16)
             **** ERROR  110
045E 0000  FFFF  
0462 FFFF  
0464 1404  0000     185   ldl rr4,#(xdat SHR 32)
             **** ERROR  110
0468 0000  FFFF  
046C FFFF  
046E 1404  0000     186   ldl rr4,#(other SHR 0)
             **** ERROR  110
0472 0000  FFFF  
0476 FFFF  
0478 1404  0000     187   ldl rr4,#(other SHR 1)
             **** ERROR  110
047C 0000  FFFF  
0480 FFFF  
0482 1404  0000     188   ldl rr4,#(other SHR 5)
             **** ERROR  110
0486 0000  FFFF  
048A FFFF  
048C 1404  0000     189   ldl rr4,#(other SHR 'A')
             **** ERROR  110
0490 0000  FFFF  
0494 FFFF  
0496 1404  0000     190   ldl rr4,#(other SHR K)
             **** ERROR  110
049A 0000  FFFF  
049E FFFF  
04A0 1404  0000     191   ldl rr4,#(other SHR SIZEOF REC)
             **** ERROR  110
04A4 0000  FFFF  
04A8 FFFF  
04AA 1404  0000     192   ldl rr4,#(other SHR 33)
             **** ERROR  110
04AE 0000  FFFF  
04B2 FFFF  
04B4 1404  0000     193   ldl rr4,#(other SHR 16)
             **** ERROR  110
04B8 0000  FFFF  
04BC FFFF  
04BE 1404  0000     194   ldl rr4,#(other SHR 32)
             **** ERROR  110
04C2 0000  FFFF  
04C6 FFFF  
04C8 1404  0000     195   ldl rr4,#(33 SHR 0)
04CC 0021  
04CE 1404  0000     196   ldl rr4,#(33 SHR 1)
04D2 0010  
04D4 1404  0000     197   ldl rr4,#(33 SHR 5)
04D8 0001  
04DA 1404  0000     198   ldl rr4,#(33 SHR 'A')
04DE 0021  
04E0 1404  0000     199   ldl rr4,#(33 SHR K)
04E4 0000  
04E6 1404  0000     200   ldl rr4,#(33 SHR SIZEOF REC)
04EA 0000  
04EC 1404  0000     201   ldl rr4,#(33 SHR 33)
04F0 0021  
04F2 1404  0000     202   ldl rr4,#(33 SHR 16)
04F6 0000  
04F8 1404  0000     203   ldl rr4,#(33 SHR 32)
04FC 0021  
04FE 1404  0000     204   ldl rr4,#(16 SHR 0)
0502 0010  
0504 1404  0000     205   ldl rr4,#(16 SHR 1)
0508 0008  
050A 1404  0000     206   ldl rr4,#(16 SHR 5)
050E 0000  
0510 1404  0000     207   ldl rr4,#(16 SHR 'A')
0514 0010  
0516 1404  0000     208   ldl rr4,#(16 SHR K)
051A 0000  
051C 1404  0000     209   ldl rr4,#(16 SHR SIZEOF REC)
0520 0000  
0522 1404  0000     210   ldl rr4,#(16 SHR 33)
0526 0010  
0528 1404  0000     211   ldl rr4,#(16 SHR 16)
052C 0000  
052E 1404  0000     212   ldl rr4,#(16 SHR 32)
0532 0010  
0534 1404  0000     213   ldl rr4,#(32 SHR 0)
0538 0020  
053A 1404  0000     214   ldl rr4,#(32 SHR 1)
053E 0010  
0540 1404  0000     215   ldl rr4,#(32 SHR 5)
0544 0001  
0546 1404  0000     216   ldl rr4,#(32 SHR 'A')
054A 0020  
054C 1404  0000     217   ldl rr4,#(32 SHR K)
0550 0000  
0552 1404  0000     218   ldl rr4,#(32 SHR SIZEOF REC)
0556 0000  
0558 1404  0000     219   ldl rr4,#(32 SHR 33)
055C 0020  
055E 1404  0000     220   ldl rr4,#(32 SHR 16)
0562 0000  
0564 1404  0000     221   ldl rr4,#(32 SHR 32)
0568 0020  
                    222 fwd:
056A 9E08           223   ret
04DC                224 END tproc
                    225 END t

  36 errors
Assembly complete
