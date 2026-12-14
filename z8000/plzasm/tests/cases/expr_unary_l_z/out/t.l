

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
0000 1404  0000      15   ldl rr4,#(-0)
0004 0000  
0006 1404  FFFF      16   ldl rr4,#(-1)
000A FFFF  
000C 1404  FFFF      17   ldl rr4,#(-5)
0010 FFFB  
0012 1404  0000      18   ldl rr4,#(--5)
0016 0005  
0018 1404  FFFF      19   ldl rr4,#(-%7F)
001C FF81  
001E 1404  FFFF      20   ldl rr4,#(-%FF)
0022 FF01  
0024 1404  FFFF      21   ldl rr4,#(-%7FFF)
0028 8001  
002A 1404  FFFF      22   ldl rr4,#(-%FFFF)
002E 0001  
0030 1404  FFFF      23   ldl rr4,#(-%8000)
0034 8000  
0036 1404  EDCB      24   ldl rr4,#(-%12345678)
003A A988  
003C 1404  0000      25   ldl rr4,#(-%FFFFFFFF)
0040 0001  
0042 1404  FFFF      26   ldl rr4,#(-'A')
0046 FFBF  
0048 1404  FFFF      27   ldl rr4,#(-'AB')
004C BEBE  
004E 1404  FFFF      28   ldl rr4,#(-K)
0052 FFF9  
0054 1404  0000      29   ldl rr4,#(-KN)
0058 0003  
005A 1404  FFFF      30   ldl rr4,#(-SIZEOF REC)
005E FFF8  
0060 1404  0000      31   ldl rr4,#(-back)
             **** ERROR  110
0064 0000  FFFF  
0068 FFFF  
006A 1404  0000      32   ldl rr4,#(-fwd)
             **** ERROR  110
006E 0000  FFFF  
0072 FFFF  
0074 1404  0000      33   ldl rr4,#(-xdat)
             **** ERROR  110
0078 0000  FFFF  
007C FFFF  
007E 1404  0000      34   ldl rr4,#(-other)
             **** ERROR  110
0082 0000  FFFF  
0086 FFFF  
0088 1404  FFFF      35   ldl rr4,#(-33)
008C FFDF  
008E 1404  FFFF      36   ldl rr4,#(-16)
0092 FFF0  
0094 1404  FFFF      37   ldl rr4,#(-32)
0098 FFE0  
009A 1404  0000      38   ldl rr4,#(+0)
009E 0000  
00A0 1404  0000      39   ldl rr4,#(+1)
00A4 0001  
00A6 1404  0000      40   ldl rr4,#(+5)
00AA 0005  
00AC 1404  FFFF      41   ldl rr4,#(+-5)
00B0 FFFB  
00B2 1404  0000      42   ldl rr4,#(+%7F)
00B6 007F  
00B8 1404  0000      43   ldl rr4,#(+%FF)
00BC 00FF  
00BE 1404  0000      44   ldl rr4,#(+%7FFF)
00C2 7FFF  
00C4 1404  0000      45   ldl rr4,#(+%FFFF)
00C8 FFFF  
00CA 1404  0000      46   ldl rr4,#(+%8000)
00CE 8000  
00D0 1404  1234      47   ldl rr4,#(+%12345678)
00D4 5678  
00D6 1404  FFFF      48   ldl rr4,#(+%FFFFFFFF)
00DA FFFF  
00DC 1404  0000      49   ldl rr4,#(+'A')
00E0 0041  
00E2 1404  0000      50   ldl rr4,#(+'AB')
00E6 4142  
00E8 1404  0000      51   ldl rr4,#(+K)
00EC 0007  
00EE 1404  FFFF      52   ldl rr4,#(+KN)
00F2 FFFD  
00F4 1404  0000      53   ldl rr4,#(+SIZEOF REC)
00F8 0008  
00FA 1404  0000      54   ldl rr4,#(+back)
00FE 0000' 
0100 1404  0000      55   ldl rr4,#(+fwd)
0104 033C' 
0106 1404  0000      56   ldl rr4,#(+xdat)
010A 0000  
010C 1404  0000      57   ldl rr4,#(+other)
0110 0000' 
0112 1404  0000      58   ldl rr4,#(+33)
0116 0021  
0118 1404  0000      59   ldl rr4,#(+16)
011C 0010  
011E 1404  0000      60   ldl rr4,#(+32)
0122 0020  
0124 1404  FFFF      61   ldl rr4,#(LNOT 0)
0128 FFFF  
012A 1404  FFFF      62   ldl rr4,#(LNOT 1)
012E FFFE  
0130 1404  FFFF      63   ldl rr4,#(LNOT 5)
0134 FFFA  
0136 1404  0000      64   ldl rr4,#(LNOT -5)
013A 0004  
013C 1404  FFFF      65   ldl rr4,#(LNOT %7F)
0140 FF80  
0142 1404  FFFF      66   ldl rr4,#(LNOT %FF)
0146 FF00  
0148 1404  FFFF      67   ldl rr4,#(LNOT %7FFF)
014C 8000  
014E 1404  FFFF      68   ldl rr4,#(LNOT %FFFF)
0152 0000  
0154 1404  FFFF      69   ldl rr4,#(LNOT %8000)
0158 7FFF  
015A 1404  EDCB      70   ldl rr4,#(LNOT %12345678)
015E A987  
0160 1404  0000      71   ldl rr4,#(LNOT %FFFFFFFF)
0164 0000  
0166 1404  FFFF      72   ldl rr4,#(LNOT 'A')
016A FFBE  
016C 1404  FFFF      73   ldl rr4,#(LNOT 'AB')
0170 BEBD  
0172 1404  FFFF      74   ldl rr4,#(LNOT K)
0176 FFF8  
0178 1404  0000      75   ldl rr4,#(LNOT KN)
017C 0002  
017E 1404  FFFF      76   ldl rr4,#(LNOT SIZEOF REC)
0182 FFF7  
0184 1404  0000      77   ldl rr4,#(LNOT back)
             **** ERROR  110
0188 0000  FFFF  
018C FFFF  
018E 1404  0000      78   ldl rr4,#(LNOT fwd)
             **** ERROR  110
0192 0000  FFFF  
0196 FFFF  
0198 1404  0000      79   ldl rr4,#(LNOT xdat)
             **** ERROR  110
019C 0000  FFFF  
01A0 FFFF  
01A2 1404  0000      80   ldl rr4,#(LNOT other)
             **** ERROR  110
01A6 0000  FFFF  
01AA FFFF  
01AC 1404  FFFF      81   ldl rr4,#(LNOT 33)
01B0 FFDE  
01B2 1404  FFFF      82   ldl rr4,#(LNOT 16)
01B6 FFEF  
01B8 1404  FFFF      83   ldl rr4,#(LNOT 32)
01BC FFDF  
01BE 1404  0000      84   ldl rr4,#(- -0)
01C2 0000  
01C4 1404  0000      85   ldl rr4,#(- -1)
01C8 0001  
01CA 1404  0000      86   ldl rr4,#(- -5)
01CE 0005  
01D0 1404  FFFF      87   ldl rr4,#(- --5)
01D4 FFFB  
01D6 1404  0000      88   ldl rr4,#(- -%7F)
01DA 007F  
01DC 1404  0000      89   ldl rr4,#(- -%FF)
01E0 00FF  
01E2 1404  0000      90   ldl rr4,#(- -%7FFF)
01E6 7FFF  
01E8 1404  0000      91   ldl rr4,#(- -%FFFF)
01EC FFFF  
01EE 1404  0000      92   ldl rr4,#(- -%8000)
01F2 8000  
01F4 1404  1234      93   ldl rr4,#(- -%12345678)
01F8 5678  
01FA 1404  FFFF      94   ldl rr4,#(- -%FFFFFFFF)
01FE FFFF  
0200 1404  0000      95   ldl rr4,#(- -'A')
0204 0041  
0206 1404  0000      96   ldl rr4,#(- -'AB')
020A 4142  
020C 1404  0000      97   ldl rr4,#(- -K)
0210 0007  
0212 1404  FFFF      98   ldl rr4,#(- -KN)
0216 FFFD  
0218 1404  0000      99   ldl rr4,#(- -SIZEOF REC)
021C 0008  
021E 1404  0000     100   ldl rr4,#(- -back)
             **** ERROR  110
0222 0000  FFFF  
0226 FFFF  
0228 1404  0000     101   ldl rr4,#(- -fwd)
             **** ERROR  110
022C 0000  FFFF  
0230 FFFF  
0232 1404  0000     102   ldl rr4,#(- -xdat)
             **** ERROR  110
0236 0000  FFFF  
023A FFFF  
023C 1404  0000     103   ldl rr4,#(- -other)
             **** ERROR  110
0240 0000  FFFF  
0244 FFFF  
0246 1404  0000     104   ldl rr4,#(- -33)
024A 0021  
024C 1404  0000     105   ldl rr4,#(- -16)
0250 0010  
0252 1404  0000     106   ldl rr4,#(- -32)
0256 0020  
0258 1404  0000     107   ldl rr4,#(LNOT LNOT 0)
025C 0000  
025E 1404  0000     108   ldl rr4,#(LNOT LNOT 1)
0262 0001  
0264 1404  0000     109   ldl rr4,#(LNOT LNOT 5)
0268 0005  
026A 1404  FFFF     110   ldl rr4,#(LNOT LNOT -5)
026E FFFB  
0270 1404  0000     111   ldl rr4,#(LNOT LNOT %7F)
0274 007F  
0276 1404  0000     112   ldl rr4,#(LNOT LNOT %FF)
027A 00FF  
027C 1404  0000     113   ldl rr4,#(LNOT LNOT %7FFF)
0280 7FFF  
0282 1404  0000     114   ldl rr4,#(LNOT LNOT %FFFF)
0286 FFFF  
0288 1404  0000     115   ldl rr4,#(LNOT LNOT %8000)
028C 8000  
028E 1404  1234     116   ldl rr4,#(LNOT LNOT %12345678)
0292 5678  
0294 1404  FFFF     117   ldl rr4,#(LNOT LNOT %FFFFFFFF)
0298 FFFF  
029A 1404  0000     118   ldl rr4,#(LNOT LNOT 'A')
029E 0041  
02A0 1404  0000     119   ldl rr4,#(LNOT LNOT 'AB')
02A4 4142  
02A6 1404  0000     120   ldl rr4,#(LNOT LNOT K)
02AA 0007  
02AC 1404  FFFF     121   ldl rr4,#(LNOT LNOT KN)
02B0 FFFD  
02B2 1404  0000     122   ldl rr4,#(LNOT LNOT SIZEOF REC)
02B6 0008  
02B8 1404  0000     123   ldl rr4,#(LNOT LNOT back)
             **** ERROR  110
02BC 0000  FFFF  
02C0 FFFF  
02C2 1404  0000     124   ldl rr4,#(LNOT LNOT fwd)
             **** ERROR  110
02C6 0000  FFFF  
02CA FFFF  
02CC 1404  0000     125   ldl rr4,#(LNOT LNOT xdat)
             **** ERROR  110
02D0 0000  FFFF  
02D4 FFFF  
02D6 1404  0000     126   ldl rr4,#(LNOT LNOT other)
             **** ERROR  110
02DA 0000  FFFF  
02DE FFFF  
02E0 1404  0000     127   ldl rr4,#(LNOT LNOT 33)
02E4 0021  
02E6 1404  0000     128   ldl rr4,#(LNOT LNOT 16)
02EA 0010  
02EC 1404  0000     129   ldl rr4,#(LNOT LNOT 32)
02F0 0020  
02F2 1404  0000     130   ldl rr4,#(-(0))
02F6 0000  
02F8 1404  FFFF     131   ldl rr4,#(-(1))
02FC FFFF  
02FE 1404  FFFF     132   ldl rr4,#(-(5))
0302 FFFB  
0304 1404  0000     133   ldl rr4,#(-(-5))
0308 0005  
030A 1404  FFFF     134   ldl rr4,#(-(%7F))
030E FF81  
0310 1404  FFFF     135   ldl rr4,#(-(%FF))
0314 FF01  
0316 1404  FFFF     136   ldl rr4,#(-(%7FFF))
031A 8001  
031C 1404  FFFF     137   ldl rr4,#(-(%FFFF))
0320 0001  
0322 1404  FFFF     138   ldl rr4,#(-(%8000))
0326 8000  
0328 1404  EDCB     139   ldl rr4,#(-(%12345678))
032C A988  
032E 1404  0000     140   ldl rr4,#(-(%FFFFFFFF))
0332 0001  
0334 1404  FFFF     141   ldl rr4,#(-('A'))
0338 FFBF  
033A 1404  FFFF     142   ldl rr4,#(-('AB'))
033E BEBE  
0340 1404  FFFF     143   ldl rr4,#(-(K))
0344 FFF9  
0346 1404  0000     144   ldl rr4,#(-(KN))
034A 0003  
034C 1404  FFFF     145   ldl rr4,#(-(SIZEOF REC))
0350 FFF8  
0352 1404  0000     146   ldl rr4,#(-(back))
             **** ERROR  110
0356 0000  FFFF  
035A FFFF  
035C 1404  0000     147   ldl rr4,#(-(fwd))
             **** ERROR  110
0360 0000  FFFF  
0364 FFFF  
0366 1404  0000     148   ldl rr4,#(-(xdat))
             **** ERROR  110
036A 0000  FFFF  
036E FFFF  
0370 1404  0000     149   ldl rr4,#(-(other))
             **** ERROR  110
0374 0000  FFFF  
0378 FFFF  
037A 1404  FFFF     150   ldl rr4,#(-(33))
037E FFDF  
0380 1404  FFFF     151   ldl rr4,#(-(16))
0384 FFF0  
0386 1404  FFFF     152   ldl rr4,#(-(32))
038A FFE0  
                    153 fwd:
038C 9E08           154   ret
033E                155 END tproc
                    156 END t

  20 errors
Assembly complete
