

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
                     15   l1 l2 LABEL
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 glab:
0000 5E08  0004'     20   jp l1
                     21 l1:
0004 E800            22   jr l2
                     23 l2:
0006 9E08            24   ret
0008                 25 END tproc
                     26 END t

   0 errors
Assembly complete
