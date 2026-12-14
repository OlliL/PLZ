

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
0000                 16   $SECTION wv
             **** ERROR   99
             **** ERROR   91
                     17   $SECTION ext
             **** ERROR   99
             **** ERROR   91
                     18   $SECTION K
             **** ERROR   99
             **** ERROR   91
                     19   $SECTION tproc
             **** ERROR   99
             **** ERROR   91
                     20   $SECTION s1
                     21   $ABS fwdl
                     22   $IF fwdl $THEN
                     23   $FI
                     24   $IF ext $THEN
                     25   $FI
                     26   $IF wv $THEN
                     27   $FI
                     28   $REL ext
                     29   fwdl:
0002 9E08            30   ret
0004                 31 END tproc
                     32 END t

   8 errors
Assembly complete
