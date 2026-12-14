

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 $SEGMENTED
                      3 GLOBAL
0000                  4 tproc PROCEDURE
                      5 ENTRY
                      6 	IF r5
0000 4B05             7 	CASE 1 THEN
             **** ERROR   92
0002 EE03  
0004 E807             8 	CASE 1 THEN
0006 4B05  
0008 EE05  
             **** ERROR   92
000A 8D07             9 	  nop
                     10 	FI
                     11 	IF r5
                     12 	ELSE
000C 8D07            13 	  nop
                     14 	FI
                     15 	IF rl5
000E 4A0D            16 	CASE 300 THEN
             **** ERROR   92
0010 EE06  
                     17 	FI
                     18 	IF r5
0012 4B05            19 	CASE ext THEN
             **** ERROR   50
             **** ERROR   92
0014 EE08  
                     20 	FI
                     21 	IF r5
0016 4B05  8000'     22 	CASE fwdlab THEN
001A 002E' 
001C EE08  
                     23 	FI
                     24 	fwdlab:
002E                 25 END tproc
                     26 END t

   5 errors
Assembly complete
