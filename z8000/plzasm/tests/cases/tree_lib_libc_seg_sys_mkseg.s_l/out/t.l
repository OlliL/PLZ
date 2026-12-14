

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] mkseg.s	2.1 08/17/83 15:18:50 - 87wega3.2 !
                      2 
                      3 mkseg module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _mkseg procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 7F37            15 	sc	#%37
0006 9442            16 	ldl	rr2,rr4
0008 5E07  0000      17 	jp	c,cerror
000C 0000* 
000E 9E08            18 	ret
0010                 19     end _mkseg
                     20 end mkseg

   0 errors
Assembly complete
