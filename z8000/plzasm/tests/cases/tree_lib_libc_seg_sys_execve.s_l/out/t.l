

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execve.s	2.1  09/12/83 11:40:51 - 87wega3.2 !
                      2 
                      3 execve module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _execve procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 9426            14 	ldl	rr6,rr2
0004 9442            15 	ldl	rr2,rr4
0006 9464            16 	ldl	rr4,rr6
0008 7F3B            17 	sc	#59
000A A142            18 	ld	r2,r4
000C 5E08  0000      19 	jp	cerror
0010 0000* 
0012                 20     end _execve
                     21 end execve

   0 errors
Assembly complete
