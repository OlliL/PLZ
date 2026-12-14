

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
                     10 	CASE 1 THEN
             **** ERROR   91
0002 A931            11 	  inc r3,#2
                     12 	CASE 1000 2000 %FFFF THEN
             **** ERROR   91
0004 8D07            13 	  nop
                     14 	CASE K K+1 THEN
             **** ERROR   91
0006 8D07            15 	  nop
                     16 	ELSE
             **** ERROR   91
0008 AB30            17 	  dec r3
                     18 	FI
             **** ERROR   91
000A                 19 END tproc
                     20 END t

   7 errors
Assembly complete
