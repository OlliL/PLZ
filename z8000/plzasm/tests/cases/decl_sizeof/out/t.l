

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
0002                 15   x WORD
                     16 GLOBAL
0000                 17 tproc PROCEDURE
                     18 ENTRY
                     19 glab:
0000 2105  0001      20   ld r5,#SIZEOF BYTE
0004 2105  0002      21   ld r5,#SIZEOF WORD
0008 2105  0004      22   ld r5,#SIZEOF LONG
000C 2105  0002      23   ld r5,#SIZEOF TW
0010 2105  0001      24   ld r5,#SIZEOF TB
0014 2105  0008      25   ld r5,#SIZEOF REC
0018 2105  0008      26   ld r5,#SIZEOF ARR
001C 2105  0002      27   ld r5,#SIZEOF INTEGER
0020 9E08            28   ret
0022                 29 END tproc
                     30 END t

   0 errors
Assembly complete
