

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] mknod.s	2.1  09/12/83 11:42:25 - 87wega3.2 !
                      2 
                      3 mknod module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _mknod procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 A152            14 	ld	r2,r5
0004 A143            15 	ld	r3,r4
0006 8944            16 	xor	r4,r4
0008 7F0E            17 	sc	#14
000A A142            18 	ld	r2,r4
000C 9E0F            19 	ret	nc
000E 5E08  0000      20 	jp	cerror
0012 0000* 
0014                 21     end _mknod
                     22 end mknod

   0 errors
Assembly complete
