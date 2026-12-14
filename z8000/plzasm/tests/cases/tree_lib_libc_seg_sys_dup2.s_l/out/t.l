

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] dup2.s	2.1  09/12/83 11:40:25 - 87wega3.2 !
                      2 
                      3 dup2 module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _dup2 procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 A506            15 	set	r0,#6
0006 7F29            16 	sc	#41
0008 A142            17 	ld	r2,r4
000A 9E0F            18 	ret	nc
000C 5E08  0000      19 	jp	cerror
0010 0000* 
0012                 20     end _dup2
                     21 end dup2

   0 errors
Assembly complete
