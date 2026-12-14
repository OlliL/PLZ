

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 exit_s module
                      2 
                      3   external
                      4     __cleanup	procedure
                      5 
                      6   global
0000                  7     _exit procedure
                      8       entry
0000 A178             9 	ld	r8,r7
0002 5F00  0000*     10 	call	__cleanup
0006 A180            11 	ld	r0,r8
0008 7F01            12 	sc	#1
000A                 13     end _exit
                     14 end exit_s

   0 errors
Assembly complete
