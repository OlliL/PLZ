

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000                  3 tproc PROCEDURE
                      4 ENTRY
0000 EE01             5 	IF z THEN
0002 8D07             6 	nop
             **** ERROR   31
0004                  7 END tproc
                      8 END t

   1 error 
Assembly complete
