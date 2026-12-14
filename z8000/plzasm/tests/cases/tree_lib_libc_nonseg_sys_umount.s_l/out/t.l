

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] umount.s	2.1  09/12/83 11:43:51 - 87wega3.2 !
                      2 
                      3 umount module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _umount procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 8944            12 	xor	r4,r4
0004 7F16            13 	sc	#22
0006 A142            14 	ld	r2,r4
0008 9E0F            15 	ret	nc
000A 5E08  0000*     16 	jp	cerror
000E                 17     end _umount
                     18 end umount

   0 errors
Assembly complete
