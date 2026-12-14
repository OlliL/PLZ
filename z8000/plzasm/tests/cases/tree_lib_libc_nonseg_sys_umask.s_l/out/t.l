

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] umask.s	2.1  09/12/83 11:43:47 - 87wega3.2 !
                      2 
                      3 umask module
                      4 
                      5   global
0000                  6     _umask procedure
                      7       entry
0000 A170             8 	ld	r0,r7
0002 7F3C             9 	sc	#60
0004 A142            10 	ld	r2,r4
0006 9E08            11 	ret
0008                 12     end _umask
                     13 end umask

   0 errors
Assembly complete
