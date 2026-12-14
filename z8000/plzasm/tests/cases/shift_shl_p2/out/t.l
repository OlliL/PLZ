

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
0000 1404  0000      15   ldl rr4,#(5 SHL 0)
0004 0005  
0006 1404  0000      16   ldl rr4,#(5 SHL 1)
000A 000A  
000C 1404  0000      17   ldl rr4,#(5 SHL 2)
0010 0014  
0012 1404  4000      18   ldl rr4,#(5 SHL 30)
0016 0000  
0018 1404  8000      19   ldl rr4,#(5 SHL 31)
001C 0000  
001E 1404  0000      20   ldl rr4,#(5 SHL 32)
0022 0000  
0024 1404  0000      21   ldl rr4,#(5 SHL 33)
0028 0000  
002A 1404  0000      22   ldl rr4,#(5 SHL 40)
002E 0000  
0030 1404  0000      23   ldl rr4,#(5 SHL -1)
0034 0002  
0036 1404  0000      24   ldl rr4,#(5 SHL -31)
003A 0000  
003C 1404  0000      25   ldl rr4,#(5 SHL -32)
0040 0000  
0042 1404  0000      26   ldl rr4,#(5 SHL %FFFFFFFF)
0046 0002  
0048 1404  0000      27   ldl rr4,#(5 SHL 'A')
004C 0000  
004E 1404  FFFF      28   ldl rr4,#(-5 SHL 0)
0052 FFFB  
0054 1404  FFFF      29   ldl rr4,#(-5 SHL 1)
0058 FFF6  
005A 1404  FFFF      30   ldl rr4,#(-5 SHL 2)
005E FFEC  
0060 1404  C000      31   ldl rr4,#(-5 SHL 30)
0064 0000  
0066 1404  8000      32   ldl rr4,#(-5 SHL 31)
006A 0000  
006C 1404  0000      33   ldl rr4,#(-5 SHL 32)
0070 0000  
0072 1404  0000      34   ldl rr4,#(-5 SHL 33)
0076 0000  
0078 1404  0000      35   ldl rr4,#(-5 SHL 40)
007C 0000  
007E 1404  7FFF      36   ldl rr4,#(-5 SHL -1)
0082 FFFD  
0084 1404  0000      37   ldl rr4,#(-5 SHL -31)
0088 0001  
008A 1404  0000      38   ldl rr4,#(-5 SHL -32)
008E 0000  
0090 1404  7FFF      39   ldl rr4,#(-5 SHL %FFFFFFFF)
0094 FFFD  
0096 1404  0000      40   ldl rr4,#(-5 SHL 'A')
009A 0000  
009C 1404  8000      41   ldl rr4,#(%80000001 SHL 0)
00A0 0001  
00A2 1404  0000      42   ldl rr4,#(%80000001 SHL 1)
00A6 0002  
00A8 1404  0000      43   ldl rr4,#(%80000001 SHL 2)
00AC 0004  
00AE 1404  4000      44   ldl rr4,#(%80000001 SHL 30)
00B2 0000  
00B4 1404  8000      45   ldl rr4,#(%80000001 SHL 31)
00B8 0000  
00BA 1404  0000      46   ldl rr4,#(%80000001 SHL 32)
00BE 0000  
00C0 1404  0000      47   ldl rr4,#(%80000001 SHL 33)
00C4 0000  
00C6 1404  0000      48   ldl rr4,#(%80000001 SHL 40)
00CA 0000  
00CC 1404  4000      49   ldl rr4,#(%80000001 SHL -1)
00D0 0000  
00D2 1404  0000      50   ldl rr4,#(%80000001 SHL -31)
00D6 0001  
00D8 1404  0000      51   ldl rr4,#(%80000001 SHL -32)
00DC 0000  
00DE 1404  4000      52   ldl rr4,#(%80000001 SHL %FFFFFFFF)
00E2 0000  
00E4 1404  0000      53   ldl rr4,#(%80000001 SHL 'A')
00E8 0000  
00EA 1404  7FFF      54   ldl rr4,#(%7FFFFFFF SHL 0)
00EE FFFF  
00F0 1404  FFFF      55   ldl rr4,#(%7FFFFFFF SHL 1)
00F4 FFFE  
00F6 1404  FFFF      56   ldl rr4,#(%7FFFFFFF SHL 2)
00FA FFFC  
00FC 1404  C000      57   ldl rr4,#(%7FFFFFFF SHL 30)
0100 0000  
0102 1404  8000      58   ldl rr4,#(%7FFFFFFF SHL 31)
0106 0000  
0108 1404  0000      59   ldl rr4,#(%7FFFFFFF SHL 32)
010C 0000  
010E 1404  0000      60   ldl rr4,#(%7FFFFFFF SHL 33)
0112 0000  
0114 1404  0000      61   ldl rr4,#(%7FFFFFFF SHL 40)
0118 0000  
011A 1404  3FFF      62   ldl rr4,#(%7FFFFFFF SHL -1)
011E FFFF  
0120 1404  0000      63   ldl rr4,#(%7FFFFFFF SHL -31)
0124 0000  
0126 1404  0000      64   ldl rr4,#(%7FFFFFFF SHL -32)
012A 0000  
012C 1404  3FFF      65   ldl rr4,#(%7FFFFFFF SHL %FFFFFFFF)
0130 FFFF  
0132 1404  0000      66   ldl rr4,#(%7FFFFFFF SHL 'A')
0136 0000  
0138 1404  0000      67   ldl rr4,#(0 SHL 0)
013C 0000  
013E 1404  0000      68   ldl rr4,#(0 SHL 1)
0142 0000  
0144 1404  0000      69   ldl rr4,#(0 SHL 2)
0148 0000  
014A 1404  0000      70   ldl rr4,#(0 SHL 30)
014E 0000  
0150 1404  0000      71   ldl rr4,#(0 SHL 31)
0154 0000  
0156 1404  0000      72   ldl rr4,#(0 SHL 32)
015A 0000  
015C 1404  0000      73   ldl rr4,#(0 SHL 33)
0160 0000  
0162 1404  0000      74   ldl rr4,#(0 SHL 40)
0166 0000  
0168 1404  0000      75   ldl rr4,#(0 SHL -1)
016C 0000  
016E 1404  0000      76   ldl rr4,#(0 SHL -31)
0172 0000  
0174 1404  0000      77   ldl rr4,#(0 SHL -32)
0178 0000  
017A 1404  0000      78   ldl rr4,#(0 SHL %FFFFFFFF)
017E 0000  
0180 1404  0000      79   ldl rr4,#(0 SHL 'A')
0184 0000  
                     80 fwd:
0186 9E08            81   ret
0188                 82 END tproc
                     83 END t

   0 errors
Assembly complete
