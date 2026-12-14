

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
                     16   $SECTION 5
0000                 17   $SECTION wv
             **** ERROR   99
             **** ERROR   91
                     18   $SECTION ext
             **** ERROR   99
             **** ERROR   91
                     19   $SECTION K
             **** ERROR   99
             **** ERROR   91
                     20   $SECTION tproc
             **** ERROR   99
             **** ERROR   91
                     21   $SECTION s1
                     22   $ABS fwdl
                     23   $IF fwdl $THEN
                     24   $FI
                     25   $IF ext $THEN
                     26   $FI
                     27   $IF wv $THEN
                     28   $FI
                     29   $REL ext
                     30   fwdl:
0002 9E08            31   ret
0004                 32 END tproc
                     33 END t

   8 errors
Assembly complete
