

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
                     13   a1 ARRAY 4 WORD
             **** ERROR   43
             **** ERROR   65
                     14   a2 ARRAY (4 WORD)
             **** ERROR   43
             **** ERROR   42
0014                 15   r1 RECORD a WORD
             **** ERROR   42
             **** ERROR   43
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 
0000 9E08            20   ret
0002                 21 END tproc
                     22 END t

   6 errors
Assembly complete
