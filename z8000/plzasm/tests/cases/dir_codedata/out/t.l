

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
                      9 	$DATA
0000 8D07            10 	nop
             **** ERROR   62
                     11 	$CODE
0002 8D07            12 	nop
0004                 13 END tproc
0004                 14 END t
             **** ERROR    4

   3 errors
Assembly complete
