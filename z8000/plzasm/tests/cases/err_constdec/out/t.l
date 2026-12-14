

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
                     13 CONSTANT
                     14   c1 := ext
             **** ERROR  112
                     15   c2 := fwdl
             **** ERROR  112
                     16   c3 WORD
             **** ERROR   44
             **** ERROR   62
                     17   c4 :=
                     18   c5 := wv
                     19   K := 8
                     20   c6 := c6 + 1
                     21 GLOBAL
0000                 22 tproc PROCEDURE
                     23 ENTRY
                     24 
0000 9E08            25   ret
0002                 26 END tproc
                     27 END t

   4 errors
Assembly complete
