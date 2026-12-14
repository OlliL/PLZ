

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
0000 6105  0000'     16   ld r5,wv%
             **** ERROR    1
             **** ERROR   13
             **** ERROR   91
0004 6105  0000'     17   ld r5,wv'a'
             **** ERROR    1
             **** ERROR   91
0008 2105  6162      18   ld r5,#'ab'x
             **** ERROR    1
             **** ERROR   91
000C 2105  6162      19   ld r5,#'ab'5
             **** ERROR    1
             **** ERROR   91
0010 2105  0001      20   ld r5,#1 ^
             **** ERROR   11
             **** ERROR   91
0014                 21   ret
                     22 END tproc

  11 errors
Assembly complete
