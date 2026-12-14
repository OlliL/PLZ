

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
                     14 tproc PROCEDURE
                     15 ENTRY
                     16   $IF REC $THEN
             **** ERROR  183
                     17   $FI
             **** ERROR  182
                     18   $IF $LISTON $THEN
             **** ERROR  183
                     19   $FI
             **** ERROR  182
                     20   $IF ARRAY $THEN
             **** ERROR  183
                     21   $FI
             **** ERROR  182
                     22   $IF r3 $THEN
             **** ERROR  183
                     23   $FI
             **** ERROR  182
0000                 24   $IF tproc $THEN
                     25   $FI
0000 9E08            26   ret
0002                 27 END tproc
                     28 END t

   8 errors
Assembly complete
