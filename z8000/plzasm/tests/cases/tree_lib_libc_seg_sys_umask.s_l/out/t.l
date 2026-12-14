

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] umask.s	2.1  09/12/83 11:43:47 - 87wega3.2 !
                      2 
                      3 umask module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _umask procedure
                      9       entry
0000 A170            10 	ld	r0,r7
0002 7F3C            11 	sc	#60
0004 A142            12 	ld	r2,r4
0006 9E08            13 	ret
0008                 14     end _umask
                     15 end umask

   0 errors
Assembly complete
