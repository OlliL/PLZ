

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 GLOBAL
0000                  5 tproc PROCEDURE
                      6 ENTRY
                      7 	IF @r5
             **** ERROR   90
                      8 	CASE 0 THEN
             **** ERROR   91
0000 A930             9 	  inc r3,#1
                     10 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0002 8D07            11 	  nop
                     12 	CASE K K+1 THEN
             **** ERROR   91
0004 8D07            13 	  nop
                     14 	ELSE
             **** ERROR   91
0006 AB30            15 	  dec r3
                     16 	FI
             **** ERROR   91
0008                 17 END tproc
                     18 END t

   6 errors
Assembly complete
