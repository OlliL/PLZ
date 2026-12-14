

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
0000                  9 	$IF 1 $THEN
0000 8D07            10 	nop
                     11 	$ELSE
                     12 	$ELSE
                     13 	$FI
                     14 	$FI
             **** ERROR  182
                     15 	$THEN
             **** ERROR  182
                     16 	$IF ext $THEN
                     17 	$FI
0002                 18 END tproc
                     19 END t

   2 errors
Assembly complete
