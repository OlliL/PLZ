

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
0014                 13   wv WORD
             **** ERROR   99
0016                 14   arr BYTE
             **** ERROR   99
                     15 TYPE
                     16   REC WORD
             **** ERROR   62
                     17   WORD BYTE
                     18 GLOBAL
0018                 19   K WORD
             **** ERROR   99
001A                 20   ext WORD
                     21 GLOBAL
0000                 22 tproc PROCEDURE
                     23 ENTRY
0000 6105  0000'     24   ld r5,wv
0004 9E08            25   ret
0006                 26 END tproc
                     27 END t

   4 errors
Assembly complete
