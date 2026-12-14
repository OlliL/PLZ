

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getpid.s	2.1  09/12/83 11:41:32 - 87wega3.2 !
                      2 
                      3 getpid module
                      4 
                      5   global
0000                  6     _getpid procedure
                      7       entry
0000 7F14             8 	sc	#20
0002 A142             9 	ld	r2,r4
0004 9E08            10 	ret
0006                 11     end _getpid
                     12 end getpid

   0 errors
Assembly complete
