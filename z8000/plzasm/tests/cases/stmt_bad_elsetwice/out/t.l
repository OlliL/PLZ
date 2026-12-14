

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
0000 EE01             5 	IF z THEN
0002 E800             6 	ELSE
                      7 	ELSE
             **** ERROR   91
                      8 	FI
0004                  9 END tproc
                     10 END t

   1 error 
Assembly complete
