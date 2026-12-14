

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 exit_s module
                      2 
                      3 $segmented
                      4 
                      5   external
                      6     __cleanup	procedure
                      7 
                      8   global
0000                  9     _exit procedure
                     10       entry
0000 A178            11 	ld	r8,r7
0002 5F00  0000      12 	call	__cleanup
0006 0000* 
0008 A180            13 	ld	r0,r8
000A 7F01            14 	sc	#1
000C                 15     end _exit
                     16 end exit_s

   0 errors
Assembly complete
