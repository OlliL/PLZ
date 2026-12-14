

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sgbrk.s	2.2  08/17/83 15:23:01 - 87wega3.2 !
                      2 
                      3 sgbrk module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _sgbrk procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 8944            14 	xor	r4,r4
0004 7F11            15 	sc	#%11
0006 9442            16 	ldl	rr2,rr4
0008 5E07  0000      17 	jp	c,cerror
000C 0000* 
000E 9E08            18 	ret
0010                 19     end _sgbrk
                     20 end sgbrk

   0 errors
Assembly complete
