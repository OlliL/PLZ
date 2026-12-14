

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] lkdata.s	2.1 09/12/83 11:41:55 - 87wega3.2!
                      2 
                      3 lkdata module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _lkdata procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 9442            15 	ldl	rr2,rr4
0006 7F31            16 	sc	#49
0008 9442            17 	ldl	rr2,rr4
000A 9E0F            18 	ret	nc
000C 5E08  0000      19 	jp	cerror
0010 0000* 
0012                 20     end _lkdata
                     21 end lkdata

   0 errors
Assembly complete
