

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execve.s	2.1  09/12/83 11:40:51 - 87wega3.2 !
                      2 
                      3 execve module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _execve procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 A161            12 	ld	r1,r6
0004 A152            13 	ld	r2,r5
0006 7F3B            14 	sc	#59
0008 A142            15 	ld	r2,r4
000A 5E08  0000*     16 	jp	cerror
000E                 17     end _execve
                     18 end execve

   0 errors
Assembly complete
