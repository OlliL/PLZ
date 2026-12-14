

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
0000 2105  0027      16   ld r5,#'%q'
0004 2105  4731      17   ld r5,#'%G1'
             **** ERROR   12
0008 2105  3330      18   ld r5,#'%(300)'
             **** ERROR   12
000C 2105  630D      19   ld r5,#'abc
             **** ERROR    1
             **** ERROR   13
                     20   ld r5,#''
                     21   ld r5,#'%%%'
             **** ERROR   91
             **** ERROR   13
             **** ERROR    1
                     22   ld r5,#'%R%L%T%P%Q%%'
             **** ERROR   91
             **** ERROR    1
             **** ERROR   13
                     23   ld r5,#'%41'
             **** ERROR   91
             **** ERROR    1
                     24   ld r5,#'ABC'
             **** ERROR   91
             **** ERROR  199
                     25   ret
                     26 END tproc
                     27 END t
             25   ret
                     26 END tproc
                     27 END t
             **** ERROR   91
             
  17 errors
Assembly complete
