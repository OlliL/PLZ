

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
                     13   p2 PROCEDURE
                     14   p3 PROCEDURE
             **** ERROR   70
                     15   ENTRY
                     16   END p4
             **** ERROR    5
             **** ERROR  198
                     17   p5 PROCEDURE
                     18   LOCAL
                     19   x WORD := 1
                     20   ENTRY
                     21   END p5
                     22   tproc PROCEDURE
                     23   ENTRY
                     24   END tproc
                     25 GLOBAL
                     26 tproc PROCEDURE
                     27 ENTRY
                     28 
                     29   ret
                     30 END tproc
                     31 END t

   3 errors
Assembly complete
