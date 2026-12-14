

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
0000 1404  0000      15   ldl rr4,#(0 MOD -5)
0004 0000  
0006 1404  0000      16   ldl rr4,#(0 MOD %FFFFFFFF)
000A 0000  
000C 1404  0000      17   ldl rr4,#(0 MOD %FFFFFFFE)
0010 0000  
0012 1404  0000      18   ldl rr4,#(0 MOD %80000000)
0016 0000  
0018 1404  0000      19   ldl rr4,#(0 MOD %80000001)
001C 0000  
001E 1404  0000      20   ldl rr4,#(0 MOD KN)
0022 0000  
0024 1404  0000      21   ldl rr4,#(0 MOD 3)
0028 0000  
002A 1404  0000      22   ldl rr4,#(0 MOD 0)
002E 0000  
0030 1404  0000      23   ldl rr4,#(1 MOD -5)
0034 0001  
0036 1404  0000      24   ldl rr4,#(1 MOD %FFFFFFFF)
003A 0001  
003C 1404  0000      25   ldl rr4,#(1 MOD %FFFFFFFE)
0040 0001  
0042 1404  0000      26   ldl rr4,#(1 MOD %80000000)
0046 0001  
0048 1404  0000      27   ldl rr4,#(1 MOD %80000001)
004C 0001  
004E 1404  0000      28   ldl rr4,#(1 MOD KN)
0052 0001  
0054 1404  0000      29   ldl rr4,#(1 MOD 3)
0058 0001  
005A 1404  0000      30   ldl rr4,#(1 MOD 0)
005E 0000  
0060 1404  0000      31   ldl rr4,#(5 MOD -5)
0064 0005  
0066 1404  0000      32   ldl rr4,#(5 MOD %FFFFFFFF)
006A 0005  
006C 1404  0000      33   ldl rr4,#(5 MOD %FFFFFFFE)
0070 0005  
0072 1404  0000      34   ldl rr4,#(5 MOD %80000000)
0076 0005  
0078 1404  0000      35   ldl rr4,#(5 MOD %80000001)
007C 0005  
007E 1404  0000      36   ldl rr4,#(5 MOD KN)
0082 0005  
0084 1404  0000      37   ldl rr4,#(5 MOD 3)
0088 0002  
008A 1404  0000      38   ldl rr4,#(5 MOD 0)
008E 0000  
0090 1404  0000      39   ldl rr4,#(-5 MOD -5)
0094 0000  
0096 1404  FFFF      40   ldl rr4,#(-5 MOD %FFFFFFFF)
009A FFFB  
009C 1404  FFFF      41   ldl rr4,#(-5 MOD %FFFFFFFE)
00A0 FFFB  
00A2 1404  7FFF      42   ldl rr4,#(-5 MOD %80000000)
00A6 FFFB  
00A8 1404  7FFF      43   ldl rr4,#(-5 MOD %80000001)
00AC FFFA  
00AE 1404  FFFF      44   ldl rr4,#(-5 MOD KN)
00B2 FFFB  
00B4 1404  0000      45   ldl rr4,#(-5 MOD 3)
00B8 0002  
00BA 1404  0000      46   ldl rr4,#(-5 MOD 0)
00BE 0000  
00C0 1404  7FFF      47   ldl rr4,#(%7FFFFFFF MOD -5)
00C4 FFFF  
00C6 1404  7FFF      48   ldl rr4,#(%7FFFFFFF MOD %FFFFFFFF)
00CA FFFF  
00CC 1404  7FFF      49   ldl rr4,#(%7FFFFFFF MOD %FFFFFFFE)
00D0 FFFF  
00D2 1404  7FFF      50   ldl rr4,#(%7FFFFFFF MOD %80000000)
00D6 FFFF  
00D8 1404  7FFF      51   ldl rr4,#(%7FFFFFFF MOD %80000001)
00DC FFFF  
00DE 1404  7FFF      52   ldl rr4,#(%7FFFFFFF MOD KN)
00E2 FFFF  
00E4 1404  0000      53   ldl rr4,#(%7FFFFFFF MOD 3)
00E8 0001  
00EA 1404  0000      54   ldl rr4,#(%7FFFFFFF MOD 0)
00EE 0000  
00F0 1404  8000      55   ldl rr4,#(%80000000 MOD -5)
00F4 0000  
00F6 1404  8000      56   ldl rr4,#(%80000000 MOD %FFFFFFFF)
00FA 0000  
00FC 1404  8000      57   ldl rr4,#(%80000000 MOD %FFFFFFFE)
0100 0000  
0102 1404  0000      58   ldl rr4,#(%80000000 MOD %80000000)
0106 0000  
0108 1404  8000      59   ldl rr4,#(%80000000 MOD %80000001)
010C 0000  
010E 1404  8000      60   ldl rr4,#(%80000000 MOD KN)
0112 0000  
0114 1404  0000      61   ldl rr4,#(%80000000 MOD 3)
0118 0002  
011A 1404  0000      62   ldl rr4,#(%80000000 MOD 0)
011E 0000  
0120 1404  0000      63   ldl rr4,#(%FFFFFFFE MOD -5)
0124 0003  
0126 1404  FFFF      64   ldl rr4,#(%FFFFFFFE MOD %FFFFFFFF)
012A FFFE  
012C 1404  0000      65   ldl rr4,#(%FFFFFFFE MOD %FFFFFFFE)
0130 0000  
0132 1404  7FFF      66   ldl rr4,#(%FFFFFFFE MOD %80000000)
0136 FFFE  
0138 1404  7FFF      67   ldl rr4,#(%FFFFFFFE MOD %80000001)
013C FFFD  
013E 1404  0000      68   ldl rr4,#(%FFFFFFFE MOD KN)
0142 0001  
0144 1404  0000      69   ldl rr4,#(%FFFFFFFE MOD 3)
0148 0002  
014A 1404  0000      70   ldl rr4,#(%FFFFFFFE MOD 0)
014E 0000  
0150 1404  0000      71   ldl rr4,#(%FFFFFFFF MOD -5)
0154 0004  
0156 1404  0000      72   ldl rr4,#(%FFFFFFFF MOD %FFFFFFFF)
015A 0000  
015C 1404  0000      73   ldl rr4,#(%FFFFFFFF MOD %FFFFFFFE)
0160 0001  
0162 1404  7FFF      74   ldl rr4,#(%FFFFFFFF MOD %80000000)
0166 FFFF  
0168 1404  7FFF      75   ldl rr4,#(%FFFFFFFF MOD %80000001)
016C FFFE  
016E 1404  0000      76   ldl rr4,#(%FFFFFFFF MOD KN)
0172 0002  
0174 1404  0000      77   ldl rr4,#(%FFFFFFFF MOD 3)
0178 0000  
017A 1404  0000      78   ldl rr4,#(%FFFFFFFF MOD 0)
017E 0000  
0180 1404  0000      79   ldl rr4,#(K MOD -5)
0184 0007  
0186 1404  0000      80   ldl rr4,#(K MOD %FFFFFFFF)
018A 0007  
018C 1404  0000      81   ldl rr4,#(K MOD %FFFFFFFE)
0190 0007  
0192 1404  0000      82   ldl rr4,#(K MOD %80000000)
0196 0007  
0198 1404  0000      83   ldl rr4,#(K MOD %80000001)
019C 0007  
019E 1404  0000      84   ldl rr4,#(K MOD KN)
01A2 0007  
01A4 1404  0000      85   ldl rr4,#(K MOD 3)
01A8 0001  
01AA 1404  0000      86   ldl rr4,#(K MOD 0)
01AE 0000  
                     87 fwd:
01B0 9E08            88   ret
01B2                 89 END tproc
                     90 END t

   0 errors
Assembly complete
