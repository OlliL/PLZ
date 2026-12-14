

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
                      6 	IF f THEN
             **** ERROR   90
             **** ERROR   91
0000 A930             7 	  inc r3
                      8 	FI
             **** ERROR   91
                      9 	IF f THEN
             **** ERROR   90
             **** ERROR   91
0002 A930            10 	  inc r3
                     11 	ELSE
             **** ERROR   91
0004 AB30            12 	  dec r3
                     13 	FI
             **** ERROR   91
                     14 	IF t THEN
             **** ERROR   90
             **** ERROR   91
0006 A930            15 	  inc r3
                     16 	FI
             **** ERROR   91
                     17 	IF t THEN
             **** ERROR   90
             **** ERROR   91
0008 A930            18 	  inc r3
                     19 	ELSE
             **** ERROR   91
000A AB30            20 	  dec r3
                     21 	FI
             **** ERROR   91
000C                 22 END tproc
                     23 END t

  14 errors
Assembly complete
