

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
                     13 TYPE
                     14   T1 WORD := 1
             **** ERROR   82
             **** ERROR   62
                     15   T2 ARRAY [2 WORD] := [1 2]
                     16 GLOBAL
                     17 GLOBAL
0000                 18 tproc PROCEDURE
                     19 ENTRY
                     20 
0000 9E08            21   ret
0002                 22 END tproc
                     23 END t

   2 errors
Assembly complete
