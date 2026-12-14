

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
                     16   IF rq0 CASE 1 THEN
             **** ERROR   90
             **** ERROR   91
                     17   FI
             **** ERROR   91
                     18   IF rr4
0000 5004  0001      19   CASE 1 THEN
0004 EE00  
                     20   FI
                     21   IF @rr4
             **** ERROR   92
             **** ERROR   90
             **** ERROR   91
                     22   CASE 1 THEN
             **** ERROR   91
                     23   FI
             **** ERROR   91
                     24   IF #3
             **** ERROR   90
                     25   CASE 1 THEN
             **** ERROR   91
                     26   FI
             **** ERROR   91
                     27   IF wv
             **** ERROR   90
                     28   CASE 1 THEN
             **** ERROR   91
                     29   FI
             **** ERROR   91
                     30   IF fcw
             **** ERROR   90
                     31   CASE 1 THEN
             **** ERROR   91
                     32   FI
             **** ERROR   91
0006 9E08            33   ret
0008                 34 END tproc
                     35 END t

  17 errors
Assembly complete
