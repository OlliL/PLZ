

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4   K := 7
                      5   KN := -3
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD l LONG]
                      8 EXTERNAL
                      9   xdat WORD
                     10 GLOBAL
0000                 11   other WORD
                     12 GLOBAL
0000                 13 tproc PROCEDURE
                     14 ENTRY
                     15 back:
0000 1404  FFFF      16   ldl rr4,#SEG back
             **** ERROR   92
0004 FFFF  FFFF  
0008 FFFF  
000A 2105  0000'     17   ld r5,#OFFSET back
000E FF              18   ldb rl5,#SEG back
             **** ERROR   93
000F 0021  8000'     19   ld r5,#SEG back
             **** ERROR  255/0000
0013 1404  8000'     20   ldl rr4,#back
0017 0000' 
0019 6105  8000'     21   ld r5,back
001D 0000' 
                     22   ld r5,<<5>>back
001F 6105  8500      23   ld r5,|back|
             **** ERROR  112
0023 00FF  
0025 6105  00' 00' 
0029 1404  FFFF      24   ldl rr4,#SEG fwd
             **** ERROR   92
002D FFFF  FFFF  
0031 FFFF  
0033 2105  00E4'     25   ld r5,#OFFSET fwd
0037 FF              26   ldb rl5,#SEG fwd
             **** ERROR   93
0038 0021  8000'     27   ld r5,#SEG fwd
             **** ERROR  255/0000
003C 1404  8000'     28   ldl rr4,#fwd
0040 00E4' 
0042 6105  8000'     29   ld r5,fwd
0046 00E4' 
                     30   ld r5,<<5>>fwd
0048 6105  8500      31   ld r5,|fwd|
             **** ERROR  112
004C 00FF  
004E 6105  00' E4' 
0052 1404  FFFF      32   ldl rr4,#SEG xdat
             **** ERROR   92
0056 FFFF  FFFF  
005A FFFF  
005C 2105  0000*     33   ld r5,#OFFSET xdat
0060 FF              34   ldb rl5,#SEG xdat
             **** ERROR   93
0061 0021  0000*     35   ld r5,#SEG xdat
             **** ERROR  255/0000
0065 1404  0000      36   ldl rr4,#xdat
0069 0000* 
006B 6105  0000      37   ld r5,xdat
006F 0000* 
                     38   ld r5,<<5>>xdat
0071 6105  8500      39   ld r5,|xdat|
             **** ERROR  112
0075 00FF  
0077 6105  0000* 
007B 1404  FFFF      40   ldl rr4,#SEG other
             **** ERROR   92
007F FFFF  FFFF  
0083 FFFF  
0085 2105  0000'     41   ld r5,#OFFSET other
0089 FF              42   ldb rl5,#SEG other
             **** ERROR   93
008A 0021  8100'     43   ld r5,#SEG other
             **** ERROR  255/0000
008E 1404  8100'     44   ldl rr4,#other
0092 0000' 
0094 6105  8100'     45   ld r5,other
0098 0000' 
                     46   ld r5,<<5>>other
009A 6105  8500      47   ld r5,|other|
             **** ERROR  112
009E 00FF  
00A0 6105  01' 00' 
00A4 1404  FFFF      48   ldl rr4,#SEG %12345678
             **** ERROR   92
00A8 FFFF  
00AA 2105            49   ld r5,#OFFSET %12345678
             **** ERROR   92
00AC CD78            50   ldb rl5,#SEG %12345678
             **** ERROR  120
00AE 2105            51   ld r5,#SEG %12345678
             **** ERROR   92
00B0 1404  1234      52   ldl rr4,#%12345678
00B4 5678  
00B6 6105  1234      53   ld r5,%12345678
00BA 5678  
                     54   ld r5,<<5>>%12345678
00BC 6105  8500      55   ld r5,|%12345678|
             **** ERROR  121
00C0 5678  
00C2 6105  FF  78  
00C6 1404  FFFF      56   ldl rr4,#SEG 5
             **** ERROR   92
00CA FFFF  
00CC 2105            57   ld r5,#OFFSET 5
             **** ERROR   92
00CE CD05            58   ldb rl5,#SEG 5
00D0 2105            59   ld r5,#SEG 5
             **** ERROR   92
00D2 1404  0000      60   ldl rr4,#5
00D6 0005  
00D8 6105            61   ld r5,5
             **** ERROR   92
00DA 6105  8500      62   ld r5,<<5>>5
00DE 0005  
00E0 6105            63   ld r5,|5|
                     64 fwd:
00E2 9E08            65   ret
00E6                 66 END tproc
                     67 END t

  25 errors
Assembly complete
