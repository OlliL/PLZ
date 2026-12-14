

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
0002 01  02  0003    15   var1 ARRAY [3 REC] := [[1 2 3 4] [5 6 7 8] [9 10 11 12]]
0006 0000  0004  
000A 05  06  0007  
000E 0000  0008  
0012 09  0A  000B  
0016 0000  000C  
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 glab:
0000 6105  000C'     20   ld r5,var1[1].w
0004 9E08            21   ret
0006                 22 END tproc
                     23 END t

   0 errors
Assembly complete
