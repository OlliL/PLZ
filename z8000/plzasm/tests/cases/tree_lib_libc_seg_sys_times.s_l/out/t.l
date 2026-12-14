

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] times.s	2.2  09/12/83 11:43:39 - 87wega3.2 !
                      2 
                      3 times module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _times procedure
                     12       entry
0000 2102  0016      13 	ld	r2,#%0016
0004 9460            14 	ldl	rr0,rr6
0006 9244            15 	subl	rr4,rr4
0008 7F2B            16 	sc	#43
000A 9442            17 	ldl	rr2,rr4
000C 9E0F            18 	ret	nc
000E 5E08  0000      19 	jp	cerror
0012 0000* 
0014                 20     end _times
                     21 end times

   0 errors
Assembly complete
