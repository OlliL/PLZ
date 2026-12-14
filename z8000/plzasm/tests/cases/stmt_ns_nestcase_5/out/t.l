

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	IF r1
0000 4B01  0000       6 	CASE 0 THEN
0004 EE0D  
                      7 	IF r2
0006 4B02  0001       8 	CASE 1 THEN
000A EE0A  
                      9 	IF r3
000C 4B03  0002      10 	CASE 2 THEN
0010 EE07  
                     11 	IF r4
0012 4B04  0003      12 	CASE 3 THEN
0016 EE04  
                     13 	IF r5
0018 4B05  0004      14 	CASE 4 THEN
001C EE01  
001E 8D07            15 	nop
                     16 	FI
                     17 	FI
                     18 	FI
                     19 	FI
                     20 	FI
0020                 21 END tproc
                     22 END t

   0 errors
Assembly complete
