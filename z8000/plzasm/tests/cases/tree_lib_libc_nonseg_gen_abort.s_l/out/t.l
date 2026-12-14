

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] abort.s	2.1  09/12/83 11:19:15 - 87wega3.2 !
                      2 
                      3 abort_s module
                      4 
                      5   global
0000                  6     _abort procedure
                      7       entry
0000 7F14             8 	sc	#20
0002 A140             9 	ld	r0,r4
0004 BD16            10 	ldk	r1,#6
0006 7F25            11 	sc	#37
0008 8922            12 	xor	r2,r2
000A 9E08            13 	ret
000C                 14     end _abort
                     15 end abort_s

   0 errors
Assembly complete
