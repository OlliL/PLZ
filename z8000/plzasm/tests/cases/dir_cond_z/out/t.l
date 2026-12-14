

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
                     12 	inc r3
                     13 	$FI
                     14 	$IF 0 $THEN
                     15 	nop
                     16 	$ELSE
0002 A930            17 	inc r3
                     18 	$FI
                     19 	$IF K = 7 $THEN
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
                     20 	$IF K > 8 $THEN
             **** ERROR   91
             **** ERROR  185
             **** ERROR  182
0004 8D07            21 	nop
                     22 	$FI
                     23 	$FI
                     24 	$IF 0 $THEN
                     25 	$IF 1 $THEN
                     26 	nop
                     27 	$ELSE
                     28 	nop
                     29 	$FI
                     30 	$FI
0006                 31 END tproc
                     32 END t

   6 errors
Assembly complete
