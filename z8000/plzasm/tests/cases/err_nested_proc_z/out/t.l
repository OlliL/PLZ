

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
                     16   q PROCEDURE
             **** ERROR   91
                     17   ENTRY
             **** ERROR   91
0000                 18   END q
             **** ERROR    4
0000 9E08            19   ret
             **** ERROR   62
                     20 END tproc
                     21 END t

   4 errors
Assembly complete
