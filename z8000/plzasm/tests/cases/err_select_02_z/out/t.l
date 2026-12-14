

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
0000                 14 tproc PROCEDURE
                     15 ENTRY
                     16   IF rr4
0000 5E0E  001F      17   ret
             **** ERROR   32
             **** ERROR   50
0004 9E08  
             **** ERROR   31
0006                 18 END tproc
                     19 END t

   3 errors
Assembly complete
