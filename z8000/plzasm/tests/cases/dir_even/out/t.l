

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 EXTERNAL
                      5 ext WORD
                      6 GLOBAL
0000                  7 tproc PROCEDURE
                      8 ENTRY
0000 01               9 	bval 1
0002                 10 	$EVEN
0002 8D07            11 	nop
0004 01              12 	bval 1
0005 02              13 	bval 2
0006                 14 	$EVEN
0006 8D07            15 	nop
0008                 16 END tproc
                     17 END t

   0 errors
Assembly complete
