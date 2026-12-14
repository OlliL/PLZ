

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
0000 2105  0000      16   ld r5,#SIZEOF 5
             **** ERROR  101
0004 2105  0000      17   ld r5,#SIZEOF wv
             **** ERROR  101
0008 2105  0000      18   ld r5,#SIZEOF [
             **** ERROR  101
000C 2105  0000      19   ld r5,#SIZEOF ]
             **** ERROR  101
                     20   ld r5,#SIZEOF
0010 2105  0000      21   ld r5,#SIZEOF K
             **** ERROR  101
             **** ERROR   91
0014 2105  0000      22   ld r5,#SIZEOF ext
             **** ERROR  101
0018 9E08            23   ret
001A                 24 END tproc
                     25 END t

   7 errors
Assembly complete
