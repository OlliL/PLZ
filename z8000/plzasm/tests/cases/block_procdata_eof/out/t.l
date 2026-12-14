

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
                    6 $DATA
                      7   dv WORD := 1
             **** ERROR   62
             **** ERROR  199
   
   4 errors
Assembly complete
