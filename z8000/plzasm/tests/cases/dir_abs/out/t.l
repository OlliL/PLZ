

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
0000                  9 	$ABS
0000 8D07            10 	nop
             **** ERROR    8
                     11 	$ABS %100
0100 8D07            12 	nop
             **** ERROR    8
                     13 	$REL
0000 8D07            14 	nop
                     15 	$REL %20
0020 8D07            16 	nop
                     17 	$ABS K
0008 8D07            18 	nop
             **** ERROR    8
                     19 	$REL
0022                 20 END tproc
                     21 END t

   3 errors
Assembly complete
