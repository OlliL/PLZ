

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] pipe.s	2.1  09/12/83 11:42:45 - 87wega3.2 !
                      2 
                      3 pipe module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _pipe procedure
                     10       entry
0000 7F2A            11 	sc	#42
0002 A142            12 	ld	r2,r4
0004 5E07  0000*     13 	jp	c,cerror
0008 1D74            14 	ldl	@r7,rr4
000A 8922            15 	xor	r2,r2
000C 9E08            16 	ret
000E                 17     end _pipe
                     18 end pipe

   0 errors
Assembly complete
