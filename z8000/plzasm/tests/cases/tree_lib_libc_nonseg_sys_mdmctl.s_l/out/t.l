

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] mdmctl.s	2.2  09/12/83 11:42:19 - 87wega3.2 !
                      2 
                      3 mdmctl module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _mdmctl procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A161            12 	ld	r1,r6
0004 A152            13 	ld	r2,r5
0006 7F3E            14 	sc	#62
0008 5E07  0000*     15 	jp	c,cerror
000C 8922            16 	xor	r2,r2
000E 9E08            17 	ret
0010                 18     end _mdmctl
                     19 end mdmctl

   0 errors
Assembly complete
