

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 pp1 PROCEDURE
                      4 ENTRY
0000 8D07             5   nop
                      6 $DATA
                      7   dv WORD := 1
             **** ERROR   62
0002                  8 END pp1
                      9 END t

   1 error 
Assembly complete
