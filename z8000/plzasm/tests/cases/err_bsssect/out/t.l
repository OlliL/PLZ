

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
0000                 16   $SECTION d_b
0000 8D07            17   nop
             **** ERROR   84
0002 0001            18   wval 1
             **** ERROR   84
0004 01              19   bval 1
             **** ERROR   84
                     20   $SECTION d_B
0000 0000  0001      21   lval 1
             **** ERROR   84
0004 2105  0001      22   ld r5,#1
             **** ERROR   84
0008 9E08            23   ret
             **** ERROR   84
000A                 24 END tproc
                     25 END t

   6 errors
Assembly complete
