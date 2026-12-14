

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
                     14 INTERNAL
0002 0000  0001      15   var1 ARRAY [3 LONG] := [1 2 3]
0006 0000  0002  
000A 0000  0003  
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 glab:
0000 5404  0006'     20   ldl rr4,var1[1]
0004 9E08            21   ret
0006                 22 END tproc
                     23 END t

   0 errors
Assembly complete
