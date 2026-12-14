

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getppid.s	1.1  09/12/83 11:41:37 - 87wega3.2 !
                      2 
                      3 getppid module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _getppid procedure
                      9       entry
0000 7F14            10 	sc	#20
0002 A152            11 	ld	r2,r5
0004 9E08            12 	ret
0006                 13     end _getppid
                     14 end getppid

   0 errors
Assembly complete
