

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
                     12   x000 := dZ SHL 1
             **** ERROR  112
                     13   x001 := dZ SHL 5
             **** ERROR  112
                     14   x002 := dY SHL 1
             **** ERROR  112
                     15   x003 := dY SHL 5
             **** ERROR  112
                     16   x004 := (dZ + 2) SHL 1
             **** ERROR  112
                     17   x005 := (dZ + 2) SHL 5
             **** ERROR  112
                     18   x006 := (2 + dY) SHL 1
             **** ERROR  112
                     19   x007 := (2 + dY) SHL 5
             **** ERROR  112
                     20   x008 := (dZ - 2) SHL 1
             **** ERROR  112
                     21   x009 := (dZ - 2) SHL 5
             **** ERROR  112
                     22   x010 := (dZ - dY) SHL 1
             **** ERROR  112
                     23   x011 := (dZ - dY) SHL 5
             **** ERROR  112
                     24   x012 := (dY + 2 - dZ) SHL 1
             **** ERROR  112
                     25   x013 := (dY + 2 - dZ) SHL 5
             **** ERROR  112
                     26   x014 := 3 SHL 1
                     27   x015 := 3 SHL 5
                     28   x016 := xdat SHL 1
             **** ERROR  112
                     29   x017 := xdat SHL 5
             **** ERROR  112
                     30   x018 := (xdat + 1) SHL 1
             **** ERROR  112
                     31   x019 := (xdat + 1) SHL 5
             **** ERROR  112
                     32   x020 := dA SHL 1
             **** ERROR  112
                     33   x021 := dA SHL 5
             **** ERROR  112
                     34   x022 := (dA + 2) SHL 1
             **** ERROR  112
                     35   x023 := (dA + 2) SHL 5
             **** ERROR  112
                     36 GLOBAL
0002                 37   dA WORD
0004                 38   dB ARRAY [3 WORD]
                     39 GLOBAL
0000                 40 tproc PROCEDURE
                     41 ENTRY
                     42 back:
0000 1404  0000      43   ldl rr4,#x000
0004 0000  
0006 1404  0000      44   ldl rr4,#x001
000A 0000  
000C 1404  0000      45   ldl rr4,#x002
0010 0000  
0012 1404  0000      46   ldl rr4,#x003
0016 0000  
0018 1404  0000      47   ldl rr4,#x004
001C 0000  
001E 1404  0000      48   ldl rr4,#x005
0022 0000  
0024 1404  0000      49   ldl rr4,#x006
0028 0000  
002A 1404  0000      50   ldl rr4,#x007
002E 0000  
0030 1404  0000      51   ldl rr4,#x008
0034 0000  
0036 1404  0000      52   ldl rr4,#x009
003A 0000  
003C 1404  0000      53   ldl rr4,#x010
0040 0000  
0042 1404  0000      54   ldl rr4,#x011
0046 0000  
0048 1404  0000      55   ldl rr4,#x012
004C 0000  
004E 1404  0000      56   ldl rr4,#x013
0052 0000  
0054 1404  0000      57   ldl rr4,#x014
0058 0006  
005A 1404  0000      58   ldl rr4,#x015
005E 0060  
0060 1404  0000      59   ldl rr4,#x016
0064 0000  
0066 1404  0000      60   ldl rr4,#x017
006A 0000  
006C 1404  0000      61   ldl rr4,#x018
0070 0000  
0072 1404  0000      62   ldl rr4,#x019
0076 0000  
0078 1404  0000      63   ldl rr4,#x020
007C 0000  
007E 1404  0000      64   ldl rr4,#x021
0082 0000  
0084 1404  0000      65   ldl rr4,#x022
0088 0000  
008A 1404  0000      66   ldl rr4,#x023
008E 0000  
                     67 fwd:
0090 9E08            68   ret
0092                 69 END tproc
                     70 GLOBAL
000A                 71   dY WORD
000C                 72   dZ WORD
                     73 END t

  22 errors
Assembly complete
