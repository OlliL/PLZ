

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   K := 7
                      4   KC := 'A'
                      5   KN := -3
                      6 TYPE
                      7   TW WORD
                      8   TB BYTE
                      9   REC RECORD [a b BYTE w WORD l LONG]
                     10   ARR ARRAY [4 WORD]
                     11 GLOBAL
0000                 12   other WORD
                     13   glab LABEL
                     14 GLOBAL
                     15 tproc PROCEDURE
                     16 LOCAL
0002 0001  0002      17   var1 RECORD [x WORD y ARRAY [2 WORD]] := [1 [2 3]]
             **** ERROR  255/0000
             **** ERROR  255/0000
0006 0003  
0000                 18 ENTRY
                     19 glab:
0000 6105  0006'     20   ld r5,var1.y[1]
0004 9E08            21   ret
0006                 22 END tproc
                     23 END t

   2 errors
Assembly complete
