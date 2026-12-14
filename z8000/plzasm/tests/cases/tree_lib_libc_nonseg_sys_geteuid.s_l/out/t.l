

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] geteuid.s	2.1  09/12/83 11:41:19 - 87wega3.2 !
                      2 
                      3 geteuid module
                      4 
                      5   global
0000                  6     _geteuid procedure
                      7       entry
0000 7F18             8 	sc	#24
0002 A152             9 	ld	r2,r5
0004 9E08            10 	ret
0006                 11     end _geteuid
                     12 end geteuid

   0 errors
Assembly complete
