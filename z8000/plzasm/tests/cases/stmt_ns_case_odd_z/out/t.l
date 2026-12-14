

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	IF r5
0000 4B05  0001       6 	CASE 1 THEN
0004 EE01  
0006 E804             7 	CASE 1 THEN
0008 4B05  0001  
000C EE01  
000E 8D07             8 	  nop
                      9 	FI
                     10 	IF r5
                     11 	ELSE
0010 8D07            12 	  nop
                     13 	FI
                     14 	IF rl5
0012 4A0D  012C      15 	CASE 300 THEN
0016 EE00  
                     16 	FI
                     17 	IF r5
0018 4B05  0000      18 	CASE ext THEN
             **** ERROR   50
001C EE00  
                     19 	FI
                     20 	IF r5
001E 4B05  0024'     21 	CASE fwdlab THEN
0022 EE00  
                     22 	FI
                     23 	fwdlab:
0024                 24 END tproc
                     25 END t

   1 error 
Assembly complete
