

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ulimit.s	1.1  09/12/83 11:43:44 - 87wega3.2 !
                      2 
                      3 ulimit module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _ulimit procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A141            14 	ld	r1,r4
0004 A152            15 	ld	r2,r5
0006 1404  0000      16 	ldl	rr4,#%00000000
000A 0000  
000C 7F41            17 	sc	#65
000E 9442            18 	ldl	rr2,rr4
0010 9E0F            19 	ret	nc
0012 5E08  0000      20 	jp	cerror
0016 0000* 
0018                 21     end _ulimit
                     22 end ulimit

   0 errors
Assembly complete
