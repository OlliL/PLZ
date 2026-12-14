

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] pipe.s	2.1  09/12/83 11:42:45 - 87wega3.2 !
                      2 
                      3 pipe module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _pipe procedure
                     12       entry
0000 7F2A            13 	sc	#42
0002 A142            14 	ld	r2,r4
0004 5E07  0000      15 	jp	c,cerror
0008 0000* 
000A 1D64            16 	ldl	@rr6,rr4
000C 8922            17 	xor	r2,r2
000E 9E08            18 	ret
0010                 19     end _pipe
                     20 end pipe

   0 errors
Assembly complete
