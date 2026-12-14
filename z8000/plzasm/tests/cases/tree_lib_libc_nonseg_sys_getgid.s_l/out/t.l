

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getgid.s	2.1  09/12/83 11:41:23 - 87wega3.2 !
                      2 
                      3 getgid module
                      4 
                      5   global
0000                  6     _getgid procedure
                      7       entry
0000 7F2F             8 	sc	#47
0002 A142             9 	ld	r2,r4
0004 9E08            10 	ret
0006                 11     end _getgid
                     12 end getgid

   0 errors
Assembly complete
