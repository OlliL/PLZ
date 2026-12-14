

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] geteuid.s	2.1  09/12/83 11:41:19 - 87wega3.2 !
                      2 
                      3 geteuid module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _geteuid procedure
                      9       entry
0000 7F18            10 	sc	#24
0002 A152            11 	ld	r2,r5
0004 9E08            12 	ret
0006                 13     end _geteuid
                     14 end geteuid

   0 errors
Assembly complete
