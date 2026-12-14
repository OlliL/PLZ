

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
                     11 CONSTANT
                     12   l00 := dB - dA
             **** ERROR  112
                     13   l01 := dA - dB
             **** ERROR  112
                     14   l02 := dZ - dA
             **** ERROR  112
                     15   l03 := dA + 2
             **** ERROR  112
                     16   l04 := dB - 2
             **** ERROR  112
                     17   l05 := dA - xdat
             **** ERROR  112
                     18   l06 := xdat - dA
             **** ERROR  112
                     19   l07 := xdat - xdat
                     20   l08 := dA + dB
             **** ERROR  112
                     21   l09 := dA * 2
             **** ERROR  112
                     22   l10 := dA - other
             **** ERROR  112
                     23   l11 := other - dA
             **** ERROR  112
                     24   l12 := dZ - dB + 1
             **** ERROR  112
                     25   l13 := (dB - dA) * 3
             **** ERROR  112
                     26   l14 := dA = dA
             **** ERROR  112
                     27   l15 := dA < dB
             **** ERROR  112
                     28   l16 := SIZEOF dB - 2
             **** ERROR  101
                     29 GLOBAL
0002                 30   dA WORD
0004                 31   dB ARRAY [3 WORD]
                     32 GLOBAL
0000                 33 tproc PROCEDURE
                     34 ENTRY
                     35 back:
0000 1404  0000      36   ldl rr4,#l00
0004 0000  
0006 1404  0000      37   ldl rr4,#l01
000A 0000  
000C 1404  0000      38   ldl rr4,#l02
0010 0000  
0012 1404  0000      39   ldl rr4,#l03
0016 0000  
0018 1404  0000      40   ldl rr4,#l04
001C 0000  
001E 1404  0000      41   ldl rr4,#l05
0022 0000  
0024 1404  0000      42   ldl rr4,#l06
0028 0000  
002A 1404  0000      43   ldl rr4,#l07
002E 0000  
0030 1404  0000      44   ldl rr4,#l08
0034 0000  
0036 1404  0000      45   ldl rr4,#l09
003A 0000  
003C 1404  0000      46   ldl rr4,#l10
0040 0000  
0042 1404  0000      47   ldl rr4,#l11
0046 0000  
0048 1404  0000      48   ldl rr4,#l12
004C 0000  
004E 1404  0000      49   ldl rr4,#l13
0052 0000  
0054 1404  0000      50   ldl rr4,#l14
0058 0000  
005A 1404  0000      51   ldl rr4,#l15
005E 0000  
0060 1404  FFFF      52   ldl rr4,#l16
0064 FFFE  
0066 6105  0000      53   ld r5,l00
006A 6105  0000      54   ld r5,l01
006E 6105  0000      55   ld r5,l02
0072 6105  0000      56   ld r5,l03
0076 6105  0000      57   ld r5,l04
007A 6105  0000      58   ld r5,l05
007E 6105  0000      59   ld r5,l06
0082 6105  0000      60   ld r5,l07
0086 6105  0000      61   ld r5,l08
008A 6105  0000      62   ld r5,l09
008E 6105  0000      63   ld r5,l10
0092 6105  0000      64   ld r5,l11
0096 6105  0000      65   ld r5,l12
009A 6105  0000      66   ld r5,l13
009E 6105  0000      67   ld r5,l14
00A2 6105  0000      68   ld r5,l15
00A6 6105  FFFE      69   ld r5,l16
                     70 fwd:
00AA 9E08            71   ret
00AC                 72 END tproc
                     73 GLOBAL
000A                 74   dZ WORD
                     75 END t

  16 errors
Assembly complete
