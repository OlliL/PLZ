

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 EXTERNAL
                      5 ext WORD
                      6 GLOBAL
                      7 tproc PROCEDURE
                      8 ENTRY
0000                  9 	$SECTION s1
0000 8D07            10 	nop
                     11 	$SECTION s2
0000 8D07            12 	nop
                     13 	$SECTION s1
0002 8D07            14 	nop
                     15 	$SDEFAULT
0000 8D07            16 	nop
0002                 17 END tproc
                     18 END t

   0 errors
Assembly complete
