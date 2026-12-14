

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
0000                  9 	$FOO
             **** ERROR  100
             **** ERROR   91
                     10 	$
             **** ERROR   91
                     11 	$ABS ext
                     12 	$SECTION
                     13 	$REL fwd
             **** ERROR   91
                     14 	fwd:
0000                 15 END tproc
                     16 END t

   4 errors
Assembly complete
