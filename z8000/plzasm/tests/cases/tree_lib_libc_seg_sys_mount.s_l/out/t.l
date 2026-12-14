

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] mount.s	2.1  09/12/83 11:42:30 - 87wega3.2 !
                      2 
                      3 mount module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _mount procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 A137            14 	ld	r7,r3
0004 9442            15 	ldl	rr2,rr4
0006 A174            16 	ld	r4,r7
0008 7F15            17 	sc	#21
000A A142            18 	ld	r2,r4
000C 9E0F            19 	ret	nc
000E 5E08  0000      20 	jp	cerror
0012 0000* 
0014                 21     end _mount
                     22 end mount

   0 errors
Assembly complete
