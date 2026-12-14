

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] time.s	2.1  09/12/83 11:43:35 - 87wega3.2 !
                      2 
                      3 time module
                      4 
                      5   global
0000                  6     _time procedure
                      7       entry
0000 7F0D             8 	sc	#13
0002 9442             9 	ldl	rr2,rr4
0004 8D74            10 	test	r7
0006 9E06            11 	ret	z
0008 1D72            12 	ldl	@r7,rr2
000A 9E08            13 	ret
000C                 14     end _time
                     15 end time

   0 errors
Assembly complete
