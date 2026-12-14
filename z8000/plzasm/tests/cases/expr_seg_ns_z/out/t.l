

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
0000 1404  FFFF      15   ldl rr4,#SEG back
             **** ERROR  170
             **** ERROR   92
0004 FFFF  
0006 2105            16   ld r5,#OFFSET back
             **** ERROR  170
             **** ERROR   92
0008 CD00            17   ldb rl5,#SEG back
             **** ERROR  170
             **** ERROR   93
000A 2105            18   ld r5,#SEG back
             **** ERROR  170
             **** ERROR   92
000C 1404  0000      19   ldl rr4,#back
0010 0000' 
0012 6105  0000'     20   ld r5,back
                     21   ld r5,<<5>>back
             **** ERROR  170
0016 6105            22   ld r5,|back|
             **** ERROR  112
             **** ERROR   92
0018 6105  
             **** ERROR  170
             **** ERROR   92
001A 1404  FFFF      23   ldl rr4,#SEG fwd
             **** ERROR  170
             **** ERROR   92
001E FFFF  
0020 2105            24   ld r5,#OFFSET fwd
             **** ERROR  170
             **** ERROR   92
0022 CD00            25   ldb rl5,#SEG fwd
             **** ERROR  170
             **** ERROR   93
0024 2105            26   ld r5,#SEG fwd
             **** ERROR  170
             **** ERROR   92
0026 1404  0000      27   ldl rr4,#fwd
002A 00CC' 
002C 6105  00CC'     28   ld r5,fwd
                     29   ld r5,<<5>>fwd
             **** ERROR  170
0030 6105            30   ld r5,|fwd|
             **** ERROR  112
             **** ERROR   92
0032 6105  
             **** ERROR  170
             **** ERROR   92
0034 1404  FFFF      31   ldl rr4,#SEG xdat
             **** ERROR  170
             **** ERROR   92
0038 FFFF  
003A 2105            32   ld r5,#OFFSET xdat
             **** ERROR  170
             **** ERROR   92
003C CD00            33   ldb rl5,#SEG xdat
             **** ERROR  170
             **** ERROR   93
003E 2105            34   ld r5,#SEG xdat
             **** ERROR  170
             **** ERROR   92
0040 1404  0000      35   ldl rr4,#xdat
0044 0000  
0046 6105  0000*     36   ld r5,xdat
                     37   ld r5,<<5>>xdat
             **** ERROR  170
004A 6105            38   ld r5,|xdat|
             **** ERROR  112
             **** ERROR   92
004C 6105  
             **** ERROR  170
             **** ERROR   92
004E 1404  FFFF      39   ldl rr4,#SEG other
             **** ERROR  170
             **** ERROR   92
0052 FFFF  
0054 2105            40   ld r5,#OFFSET other
             **** ERROR  170
             **** ERROR   92
0056 CD00            41   ldb rl5,#SEG other
             **** ERROR  170
             **** ERROR   93
0058 2105            42   ld r5,#SEG other
             **** ERROR  170
             **** ERROR   92
005A 1404  0000      43   ldl rr4,#other
005E 0000' 
0060 6105  0000'     44   ld r5,other
                     45   ld r5,<<5>>other
             **** ERROR  170
0064 6105            46   ld r5,|other|
             **** ERROR  112
             **** ERROR   92
0066 6105  
             **** ERROR  170
             **** ERROR   92
0068 1404  FFFF      47   ldl rr4,#SEG %12345678
             **** ERROR  170
             **** ERROR   92
006C FFFF  
006E 2105            48   ld r5,#OFFSET %12345678
             **** ERROR  170
             **** ERROR   92
0070 CD78            49   ldb rl5,#SEG %12345678
             **** ERROR  170
             **** ERROR  120
0072 2105            50   ld r5,#SEG %12345678
             **** ERROR  170
             **** ERROR   92
0074 1404  1234      51   ldl rr4,#%12345678
0078 5678  
007A 6105  5678      52   ld r5,%12345678
                     53   ld r5,<<5>>%12345678
             **** ERROR  170
007E 6105            54   ld r5,|%12345678|
             **** ERROR  121
             **** ERROR   92
0080 6105  
             **** ERROR  170
             **** ERROR   92
0082 1404  FFFF      55   ldl rr4,#SEG 5
             **** ERROR  170
             **** ERROR   92
0086 FFFF  
0088 2105            56   ld r5,#OFFSET 5
             **** ERROR  170
             **** ERROR   92
008A CD05            57   ldb rl5,#SEG 5
             **** ERROR  170
008C 2105            58   ld r5,#SEG 5
             **** ERROR  170
             **** ERROR   92
008E 1404  0000      59   ldl rr4,#5
0092 0005  
0094 6105  0005      60   ld r5,5
0098 6105            61   ld r5,<<5>>5
             **** ERROR  170
             **** ERROR   92
009A 6105            62   ld r5,|5|
             **** ERROR  170
             **** ERROR   92
                     63 fwd:
009C 9E08            64   ret
00CE                 65 END tproc
                     66 END t

  76 errors
Assembly complete
