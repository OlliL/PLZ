

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getegid.s	2.1  09/12/83 11:41:15 - 87wega3.2 !
                      2 
                      3 getegid module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _getegid procedure
                      9       entry
0000 7F2F            10 	sc	#47
0002 A152            11 	ld	r2,r5
0004 9E08            12 	ret
0006                 13     end _getegid
                     14 end getegid

   0 errors
Assembly complete
