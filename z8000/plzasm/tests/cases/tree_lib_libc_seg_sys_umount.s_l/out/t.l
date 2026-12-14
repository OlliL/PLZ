

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] umount.s	2.1  09/12/83 11:43:51 - 87wega3.2 !
                      2 
                      3 umount module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _umount procedure
                     12       entry
0000 2102  0016      13 	ld	r2,#%0016
0004 9460            14 	ldl	rr0,rr6
0006 8944            15 	xor	r4,r4
0008 7F16            16 	sc	#22
000A A142            17 	ld	r2,r4
000C 9E0F            18 	ret	nc
000E 5E08  0000      19 	jp	cerror
0012 0000* 
0014                 20     end _umount
                     21 end umount

   0 errors
Assembly complete
