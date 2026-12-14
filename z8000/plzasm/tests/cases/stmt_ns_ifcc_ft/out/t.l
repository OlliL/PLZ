

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	IF f THEN
             **** ERROR   90
             **** ERROR   91
0000 A930             6 	  inc r3
                      7 	FI
             **** ERROR   91
                      8 	IF f THEN
             **** ERROR   90
             **** ERROR   91
0002 A930             9 	  inc r3
                     10 	ELSE
             **** ERROR   91
0004 AB30            11 	  dec r3
                     12 	FI
             **** ERROR   91
                     13 	IF t THEN
             **** ERROR   90
             **** ERROR   91
0006 A930            14 	  inc r3
                     15 	FI
             **** ERROR   91
                     16 	IF t THEN
             **** ERROR   90
             **** ERROR   91
0008 A930            17 	  inc r3
                     18 	ELSE
             **** ERROR   91
000A AB30            19 	  dec r3
                     20 	FI
             **** ERROR   91
000C                 21 END tproc
                     22 END t

  14 errors
Assembly complete
