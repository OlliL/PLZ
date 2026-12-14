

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
0000 6105  0000*     17   ld r5,|ext
             **** ERROR  171
0004 6105  0002*     18   ld r5,|ext+2
             **** ERROR  171
0008 6135  0000*     19   ld r5,|ext(r3)
             **** ERROR  171
                     20   ld r5,#|ext
000C 2105  0000*     21   ld r5,|ext|(r3)
             **** ERROR  171
0010 6135  0000* 
0014 6105  8300      22   ld r5,<<3 5
             **** ERROR  172
0018 0005  
                     23   ld r5,<<3>5
001A 6105  8000      24   ld r5,<<3>>5
             **** ERROR  172
             **** ERROR  112
001E 00FF  
0020 6105  8300  
0024 0005  
0026 9E08            25   ret
0028                 26 END tproc
                     27 END t

   7 errors
Assembly complete
