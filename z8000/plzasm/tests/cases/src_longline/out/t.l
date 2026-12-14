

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
0000 2105  0001       9 	ld r5,#1 !xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx!
0004 5F00  0000*     10 	call ext
0008 6105  0000'     11 	ld r5,dat
000C 9E08            12 	ret
000E                 13 END tproc
                     14 END t

   0 errors
Assembly complete
