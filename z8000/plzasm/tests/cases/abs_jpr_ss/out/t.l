

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4 TYPE
                      5   REC RECORD [a b BYTE w WORD]
                      6 EXTERNAL
                      7   ext WORD
                      8 GLOBAL
0000                  9   wv WORD
0002                 10   arr ARRAY [4 WORD]
000A                 11   arr2 ARRAY [2 3 BYTE]
0010                 12   rec REC
                     13 $ABS %2000
2000                 14   ab ARRAY [4 WORD]
                     15 $REL
                     16 $SECTION sd
0000                 17   sv ARRAY [3 REC]
                     18 GLOBAL
                     19 tproc PROCEDURE
                     20 ENTRY
000C                 21   $SEGMENTED
000C E802            22   jpr fw1
000E 2105  0001      23   ld r5,#1
0012 8D07            24   fw1: nop
                     25   $ABS %1000
1000 E802            26   jpr fw2
             **** ERROR    8
1002 2105  0002      27   ld r5,#2
1006 6105  8100'     28   fw2: ld r5,arr[2]
100A 0006' 
100C 6105  8100'     29   ld r5,rec.w
1010 0012' 
1012 6105  8100'     30   ld r5,ab[1]
1016 2002  
1018 6105  8100'     31   ld r5,ab.w
101C 2002  
101E 2105  FFFF      32   ld r5,#ab[1]
             **** ERROR   93
1022 FFFF  FFFF      33   lda r5,rec.w
             **** ERROR   91
1026 5E08  8200'     34   jpr fw1
102A 0012' 
                     35   $REL
0014 E803            36   jpr fw3
0016 6105  8100'     37   ld r5,ab[3]
001A 2006  
001C 8D07            38   fw3: nop
001E 6105  8200'     39   ld r5,sv[1].w
0022 0006' 
0024 6105  02' 0A'   40   ld r5,|sv[2].w|
0028 9E08            41   ret
002A                 42 END tproc
                     43 END t

   3 errors
Assembly complete
