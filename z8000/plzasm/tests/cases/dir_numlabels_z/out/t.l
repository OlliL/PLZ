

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
                      9 	$1:
0000 E800            10 	jr $2
                     11 	$2:
0002 E8FE            12 	jr $1
                     13 	DO
0004 8D07            14 	$3: nop
0006 E8FE            15 	OD
0008                 16 END tproc
                     17 END t

   0 errors
Assembly complete
