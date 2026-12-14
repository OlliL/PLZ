

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ssgbrk.s	2.1 08/17/83 15:23:22 - 87wega3.2 !
                      2 
                      3 ssgbrk module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _ssgbrk procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 1404  0000      15 	ldl	rr4,#%00000000
0008 0000  
000A 7F2D            16 	sc	#%2D
000C 9442            17 	ldl	rr2,rr4
000E 5E07  0000      18 	jp	c,cerror
0012 0000* 
0014 9E08            19 	ret
0016                 20     end _ssgbrk
                     21 end ssgbrk

   0 errors
Assembly complete
