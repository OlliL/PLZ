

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
0014 01              13   bval 1
0016 0002            14   wval 2
0018 0000  0003      15   lval 3
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 
0000 9E08            20   ret
0002                 21 END tproc
                     22 END t

   0 errors
Assembly complete
