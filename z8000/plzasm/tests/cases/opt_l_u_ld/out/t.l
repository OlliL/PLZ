

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 EXTERNAL
                      3 ext PROCEDURE
                      4 GLOBAL
0000 0005             5   dat WORD := 5
                      6 GLOBAL
0000                  7 tproc PROCEDURE
                      8 ENTRY
0000 2105  0001       9 	ld r5,#1
0004 8D07            10 	nop
0006 6105  0000'     11 	ld r5,dat
000A 9E08            12 	ret
000C                 13 END tproc
                     14 END t

   0 errors
Assembly complete
