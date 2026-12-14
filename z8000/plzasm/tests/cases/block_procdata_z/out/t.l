

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 pp1 PROCEDURE
                      4 ENTRY
0000 6105  0000       5   ld r5,dv
             **** ERROR   50
                      6 $DATA
                      7   dv WORD := 1
             **** ERROR   62
                      8   da ARRAY [3 BYTE] := [1 2 3]
                      9 $CODE
0004 6105  0000      10   ld r5,da[1]
             **** ERROR  103
             **** ERROR   50
             **** ERROR   91
                     11 $DATA
                     12 $DATA
                     13   dw WORD
             **** ERROR   62
                     14 $CODE
0008 9E08            15   ret
000A                 16 END pp1
                     17 END t

   6 errors
Assembly complete
