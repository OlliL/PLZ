

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 CONSTANT
                      4 K := 7
                      5 GLOBAL
0000                  6 tproc PROCEDURE
                      7 ENTRY
                      8 	IF @r5
             **** ERROR   90
                      9 	CASE 0 THEN
             **** ERROR   91
0000 A930            10 	  inc r3,#1
                     11 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0002 8D07            12 	  nop
                     13 	CASE K K+1 THEN
             **** ERROR   91
0004 8D07            14 	  nop
                     15 	ELSE
             **** ERROR   91
0006 AB30            16 	  dec r3
                     17 	FI
             **** ERROR   91
0008                 18 END tproc
                     19 END t

   6 errors
Assembly complete
