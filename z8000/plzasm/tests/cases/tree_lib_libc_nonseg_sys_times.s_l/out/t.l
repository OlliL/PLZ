

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] times.s	2.2  09/12/83 11:43:39 - 87wega3.2 !
                      2 
                      3 times module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _times procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 9244            12 	subl	rr4,rr4
0004 7F2B            13 	sc	#43
0006 9442            14 	ldl	rr2,rr4
0008 9E0F            15 	ret	nc
000A 5E08  0000*     16 	jp	cerror
000E                 17     end _times
                     18 end times

   0 errors
Assembly complete
