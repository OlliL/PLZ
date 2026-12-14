

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] dup2.s	2.1  09/12/83 11:40:25 - 87wega3.2 !
                      2 
                      3 dup2 module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _dup2 procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A161            12 	ld	r1,r6
0004 A506            13 	set	r0,#6
0006 7F29            14 	sc	#41
0008 A142            15 	ld	r2,r4
000A 9E0F            16 	ret	nc
000C 5E08  0000*     17 	jp	cerror
0010                 18     end _dup2
                     19 end dup2

   0 errors
Assembly complete
