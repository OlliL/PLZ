

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
                      5 	DO
0000 EE00             6 	IF z THEN
                      7 	OD
             **** ERROR   91
                      8 	FI
0002 E8FE             9 END tproc
0004              **** ERROR   21
                     10 END t

   2 errors
Assembly complete
