

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3   wv WORD
0002                  4 $CODE
0002 2105  0001       5 lab1: ld r5,#1
0006 5E08  0002'      6   jp lab1
000A 6105  0000'      7   ld r5,wv
                      8 $SECTION cs
0000 8D07             9   nop
                     10 $CODE
0002 8D07            11   nop
                     12 $DATA
000E 0003            13   w2 WORD := 3
0010                 14 $CODE
0010 9E08            15   ret
                     16 $DATA
                     17 GLOBAL
0000                 18 pp1 PROCEDURE
                     19 ENTRY
0000 5F00  0002'     20   call lab1
0004 9E08            21   ret
0006                 22 END pp1
                     23 END t

   0 errors
Assembly complete
