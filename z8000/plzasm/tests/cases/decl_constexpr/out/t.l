

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3   A := 1
                      4   B := A + 1
                      5   C := B * B SHL 2
             **** ERROR   62
                      6   D := C / 0
                      7   E := %FFFF + 1
                      8   F := 'AB'
                      9 GLOBAL
0000 0001  0002      10   var1 ARRAY [6 WORD] := [A B C D E F]
             **** ERROR   42
             **** ERROR   62
                     11 END t

   3 errors
Assembly complete
