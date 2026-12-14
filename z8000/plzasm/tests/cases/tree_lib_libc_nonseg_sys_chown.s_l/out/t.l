

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] chown.s	2.1  09/12/83 11:39:58 - 87wega3.2 !
                      2 
                      3 chown module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _chown procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A161            12 	ld	r1,r6
0004 A152            13 	ld	r2,r5
0006 8944            14 	xor	r4,r4
0008 7F10            15 	sc	#16
000A A142            16 	ld	r2,r4
000C 9E0F            17 	ret	nc
000E 5E08  0000*     18 	jp	cerror
0012                 19     end _chown
                     20 end chown

   0 errors
Assembly complete
