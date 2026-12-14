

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
                     13 GLOBAL
                     14 tproc PROCEDURE
                     15 ENTRY
0000                 16   $SEGMENTED
0000 6105  00FF*     17   ld r5,|ext+%FF|
0004 6105  0100*     18   ld r5,|ext+%100|
             **** ERROR  226
0008 6105  012C*     19   ld r5,|ext+300|
             **** ERROR  226
000C 6105  0000*     20   ld r5,|ext+%10000|
0010 6105  FFFF*     21   ld r5,|ext-1|
             **** ERROR  226
0014 5404  0100*     22   ldl rr4,|ext+%100|
             **** ERROR  226
0018 9E08            23   ret
001A                 24 END tproc
                     25 END t

   4 errors
Assembly complete
