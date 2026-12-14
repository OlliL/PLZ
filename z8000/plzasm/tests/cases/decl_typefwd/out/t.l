

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 TYPE
                      3   A1 ARRAY [2 B1]
             **** ERROR   60
                      4   B1 WORD
             **** ERROR   42
             **** ERROR   62
                      5 GLOBAL
0000                  6   var1 A1
                      7 END t

   3 errors
Assembly complete
