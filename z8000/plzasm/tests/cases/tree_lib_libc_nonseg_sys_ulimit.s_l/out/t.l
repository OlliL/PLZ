

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ulimit.s	1.1  09/12/83 11:43:44 - 87wega3.2 !
                      2 
                      3 ulimit module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _ulimit procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A141            12 	ld	r1,r4
0004 A152            13 	ld	r2,r5
0006 1404  0000      14 	ldl	rr4,#%00000000
000A 0000  
000C 7F36            15 	sc	#54
000E 9442            16 	ldl	rr2,rr4
0010 9E0F            17 	ret	nc
0012 5E08  0000*     18 	jp	cerror
0016                 19     end _ulimit
                     20 end ulimit

   0 errors
Assembly complete
