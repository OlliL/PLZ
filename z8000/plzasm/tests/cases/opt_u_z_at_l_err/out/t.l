

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 GLOBAL
0000 0005             3   dat WORD := 5
                      4 GLOBAL
0000                  5 tproc PROCEDURE
                      6 ENTRY
0000 2105  0001       7 	ld r5,#1
0004 5F00  0000       8 	call undef
             **** ERROR   50/0000
0008 FFFF  FFFF       9 	ld r99,dat
             **** ERROR   91/0000
000C 9E08            10 	ret
000E                 11 END tproc
                     12 END t

   2 errors
Assembly complete
