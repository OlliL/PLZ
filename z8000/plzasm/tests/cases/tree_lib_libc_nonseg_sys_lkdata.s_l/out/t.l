

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] lkdata.s	2.1 09/12/83 11:41:55 - 87wega3.2!
                      2 
                      3 lkdata module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _lkdata procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A161            12 	ld	r1,r6
0004 A152            13 	ld	r2,r5
0006 7F31            14 	sc	#49
0008 9442            15 	ldl	rr2,rr4
000A 9E0F            16 	ret	nc
000C 5E08  0000*     17 	jp	cerror
0010                 18     end _lkdata
                     19 end lkdata

   0 errors
Assembly complete
