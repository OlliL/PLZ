

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 t MODULE
                      2 CONSTANT
                      3 K := 7
                      4 EXTERNAL
                      5 ext WORD
                      6 GLOBAL
                      7 tproc PROCEDURE
                      8 ENTRY
0000                  9 	$SEGMENTED
0000 6105  0000      10 	ld r5,ext
0004 0000* 
0006 5F00  0000      11 	call ext
000A 0000* 
                     12 	$NONSEGMENTED
             **** ERROR  184
000C 6105  0000      13 	ld r5,ext
0010 0000* 
0012 5F00  0000      14 	call ext
0016 0000* 
0018                 15 END tproc
                     16 END t

   1 error 
Assembly complete
