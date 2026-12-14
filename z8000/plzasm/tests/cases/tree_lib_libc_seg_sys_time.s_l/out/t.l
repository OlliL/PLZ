

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] time.s	2.1  09/12/83 11:43:35 - 87wega3.2 !
                      2 
                      3 time module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _time procedure
                      9       entry
0000 7F0D            10 	sc	#13
0002 9442            11 	ldl	rr2,rr4
0004 9C68            12 	testl	rr6
0006 9E06            13 	ret	z
0008 1D62            14 	ldl	@rr6,rr2
000A 9E08            15 	ret
000C                 16     end _time
                     17 end time

   0 errors
Assembly complete
