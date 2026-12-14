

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
0000 1404  0000      15   ldl rr4,#(0 / -5)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 / %FFFFFFFF)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 / %FFFFFFFE)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 / %80000000)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 / %80000001)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 / KN)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 / 3)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 / 0)
002E 0000  
0030 1404  0000      23   ldl rr4,#(1 / -5)
0034 0000  
0036 1404  0000      24   ldl rr4,#(1 / %FFFFFFFF)
003A 0000  
003C 1404  0000      25   ldl rr4,#(1 / %FFFFFFFE)
0040 0000  
0042 1404  0000      26   ldl rr4,#(1 / %80000000)
0046 0000  
0048 1404  0000      27   ldl rr4,#(1 / %80000001)
004C 0000  
004E 1404  0000      28   ldl rr4,#(1 / KN)
0052 0000  
0054 1404  0000      29   ldl rr4,#(1 / 3)
0058 0000  
005A 1404  0000      30   ldl rr4,#(1 / 0)
005E 0001  
0060 1404  0000      31   ldl rr4,#(5 / -5)
0064 0000  
0066 1404  0000      32   ldl rr4,#(5 / %FFFFFFFF)
006A 0000  
006C 1404  0000      33   ldl rr4,#(5 / %FFFFFFFE)
0070 0000  
0072 1404  0000      34   ldl rr4,#(5 / %80000000)
0076 0000  
0078 1404  0000      35   ldl rr4,#(5 / %80000001)
007C 0000  
007E 1404  0000      36   ldl rr4,#(5 / KN)
0082 0000  
0084 1404  0000      37   ldl rr4,#(5 / 3)
0088 0001  
008A 1404  0000      38   ldl rr4,#(5 / 0)
008E 0005  
0090 1404  0000      39   ldl rr4,#(-5 / -5)
0094 0001  
0096 1404  0000      40   ldl rr4,#(-5 / %FFFFFFFF)
009A 0000  
009C 1404  0000      41   ldl rr4,#(-5 / %FFFFFFFE)
00A0 0000  
00A2 1404  0000      42   ldl rr4,#(-5 / %80000000)
00A6 0001  
00A8 1404  0000      43   ldl rr4,#(-5 / %80000001)
00AC 0001  
00AE 1404  0000      44   ldl rr4,#(-5 / KN)
00B2 0000  
00B4 1404  5555      45   ldl rr4,#(-5 / 3)
00B8 5553  
00BA 1404  FFFF      46   ldl rr4,#(-5 / 0)
00BE FFFB  
00C0 1404  0000      47   ldl rr4,#(%7FFFFFFF / -5)
00C4 0000  
00C6 1404  0000      48   ldl rr4,#(%7FFFFFFF / %FFFFFFFF)
00CA 0000  
00CC 1404  0000      49   ldl rr4,#(%7FFFFFFF / %FFFFFFFE)
00D0 0000  
00D2 1404  0000      50   ldl rr4,#(%7FFFFFFF / %80000000)
00D6 0000  
00D8 1404  0000      51   ldl rr4,#(%7FFFFFFF / %80000001)
00DC 0000  
00DE 1404  0000      52   ldl rr4,#(%7FFFFFFF / KN)
00E2 0000  
00E4 1404  2AAA      53   ldl rr4,#(%7FFFFFFF / 3)
00E8 AAAA  
00EA 1404  7FFF      54   ldl rr4,#(%7FFFFFFF / 0)
00EE FFFF  
00F0 1404  0000      55   ldl rr4,#(%80000000 / -5)
00F4 0000  
00F6 1404  0000      56   ldl rr4,#(%80000000 / %FFFFFFFF)
00FA 0000  
00FC 1404  0000      57   ldl rr4,#(%80000000 / %FFFFFFFE)
0100 0000  
0102 1404  0000      58   ldl rr4,#(%80000000 / %80000000)
0106 0001  
0108 1404  0000      59   ldl rr4,#(%80000000 / %80000001)
010C 0000  
010E 1404  0000      60   ldl rr4,#(%80000000 / KN)
0112 0000  
0114 1404  2AAA      61   ldl rr4,#(%80000000 / 3)
0118 AAAA  
011A 1404  8000      62   ldl rr4,#(%80000000 / 0)
011E 0000  
0120 1404  0000      63   ldl rr4,#(%FFFFFFFE / -5)
0124 0001  
0126 1404  0000      64   ldl rr4,#(%FFFFFFFE / %FFFFFFFF)
012A 0000  
012C 1404  0000      65   ldl rr4,#(%FFFFFFFE / %FFFFFFFE)
0130 0001  
0132 1404  0000      66   ldl rr4,#(%FFFFFFFE / %80000000)
0136 0001  
0138 1404  0000      67   ldl rr4,#(%FFFFFFFE / %80000001)
013C 0001  
013E 1404  0000      68   ldl rr4,#(%FFFFFFFE / KN)
0142 0001  
0144 1404  5555      69   ldl rr4,#(%FFFFFFFE / 3)
0148 5554  
014A 1404  FFFF      70   ldl rr4,#(%FFFFFFFE / 0)
014E FFFE  
0150 1404  0000      71   ldl rr4,#(%FFFFFFFF / -5)
0154 0001  
0156 1404  0000      72   ldl rr4,#(%FFFFFFFF / %FFFFFFFF)
015A 0001  
015C 1404  0000      73   ldl rr4,#(%FFFFFFFF / %FFFFFFFE)
0160 0001  
0162 1404  0000      74   ldl rr4,#(%FFFFFFFF / %80000000)
0166 0001  
0168 1404  0000      75   ldl rr4,#(%FFFFFFFF / %80000001)
016C 0001  
016E 1404  0000      76   ldl rr4,#(%FFFFFFFF / KN)
0172 0001  
0174 1404  5555      77   ldl rr4,#(%FFFFFFFF / 3)
0178 5555  
017A 1404  FFFF      78   ldl rr4,#(%FFFFFFFF / 0)
017E FFFF  
0180 1404  0000      79   ldl rr4,#(K / -5)
0184 0000  
0186 1404  0000      80   ldl rr4,#(K / %FFFFFFFF)
018A 0000  
018C 1404  0000      81   ldl rr4,#(K / %FFFFFFFE)
0190 0000  
0192 1404  0000      82   ldl rr4,#(K / %80000000)
0196 0000  
0198 1404  0000      83   ldl rr4,#(K / %80000001)
019C 0000  
019E 1404  0000      84   ldl rr4,#(K / KN)
01A2 0000  
01A4 1404  0000      85   ldl rr4,#(K / 3)
01A8 0002  
01AA 1404  0000      86   ldl rr4,#(K / 0)
01AE 0007  
                     87 fwd:
01B0 9E08            88   ret
01B2                 89 END tproc
                     90 END t

   0 errors
Assembly complete
