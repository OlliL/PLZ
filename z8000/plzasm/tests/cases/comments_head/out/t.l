

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! before the module !
                      2 // line
                      3 t MODULE
                      4 CONSTANT
                      5   K := 7
                      6 TYPE
                      7   REC RECORD [a b BYTE w WORD]
                      8 EXTERNAL
                      9   ext WORD
                     10 GLOBAL
0000                 11   wv WORD
0002                 12   arr ARRAY [4 WORD]
000A                 13   arr2 ARRAY [2 3 BYTE]
0010                 14   rec REC
                     15 GLOBAL
0000                 16 tproc PROCEDURE
                     17 ENTRY
0000 8D07            18   nop
0002 9E08            19   ret
0004                 20 END tproc
                     21 END t

   0 errors
Assembly complete
