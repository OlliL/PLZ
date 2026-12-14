

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] exit.s	2.1  09/12/83 11:40:55 - 87wega3.2 !
                      2 
                      3 exxit module
                      4 
                      5   global
0000                  6     __exit procedure
                      7       entry
0000 A170             8 	ld	r0,r7
0002 7F01             9 	sc	#1
0004 A142            10 	ld	r2,r4
0006                 11     end __exit
                     12 end exxit

   0 errors
Assembly complete
