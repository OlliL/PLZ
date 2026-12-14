

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
                      6 	IF r1
0000 4B01             7 	CASE 0 THEN
             **** ERROR   92
0002 EE13  
                      8 	IF r2
0004 4B02             9 	CASE 1 THEN
             **** ERROR   92
0006 EE11  
                     10 	IF r3
0008 4B03            11 	CASE 2 THEN
             **** ERROR   92
000A EE0F  
                     12 	IF r4
000C 4B04            13 	CASE 3 THEN
             **** ERROR   92
000E EE0D  
                     14 	IF r5
0010 4B05            15 	CASE 4 THEN
             **** ERROR   92
0012 EE0B  
0014 8D07            16 	nop
                     17 	FI
                     18 	FI
                     19 	FI
                     20 	FI
                     21 	FI
002A                 22 END tproc
                     23 END t

   5 errors
Assembly complete
