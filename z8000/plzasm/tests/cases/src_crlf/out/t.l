

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 
                      3 EXTERNAL
                      4 
                      5 ext PROCEDURE
                      6 
                      7 GLOBAL
                      8 
0000 0005             9   dat WORD := 5
                     10 
                     11 GLOBAL
                     12 
0000                 13 tproc PROCEDURE
                     14 
                     15 ENTRY
                     16 
0000 2105  0001      17 	ld r5,#1
                     18 
0004 5F00  0000*     19 	call ext
                     20 
0008 6105  0000'     21 	ld r5,dat
                     22 
000C 9E08            23 	ret
                     24 
000E                 25 END tproc
                     26 
                     27 END t
                     28 

   0 errors
Assembly complete
