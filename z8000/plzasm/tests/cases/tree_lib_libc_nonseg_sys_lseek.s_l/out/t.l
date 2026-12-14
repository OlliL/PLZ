

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] lseek.s	2.1  09/12/83 11:42:12 - 87wega3.2 !
                      2 
                      3 lseek module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _lseek procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A141            12 	ld	r1,r4
0004 A152            13 	ld	r2,r5
0006 9244            14 	subl	rr4,rr4
0008 7F13            15 	sc	#19
000A 9442            16 	ldl	rr2,rr4
000C 9E0F            17 	ret	nc
000E 5E08  0000*     18 	jp	cerror
0012                 19     end _lseek
                     20 end lseek

   0 errors
Assembly complete
