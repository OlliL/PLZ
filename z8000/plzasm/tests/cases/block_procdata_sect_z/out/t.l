

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 pp1 PROCEDURE
                      4 ENTRY
0000 8D07             5   nop
                      6 $DATA
                      7 $SECTION ds_b
                      8   dv WORD
             **** ERROR   62
                      9 $SDEFAULT
                     10   dw WORD := 2
             **** ERROR   62
                     11 $CODE
0002 6105  0000      12   ld r5,dv
             **** ERROR   50
0006 9E08            13   ret
0008                 14 END pp1
                     15 END t

   3 errors
Assembly complete
