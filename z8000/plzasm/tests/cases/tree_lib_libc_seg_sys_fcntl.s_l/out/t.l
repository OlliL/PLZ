

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fcntl.s	1.1  09/12/83 11:40:59 - 87wega3.2 !
                      2 
                      3 fcntl module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _fcntl procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A161            14 	ld	r1,r6
0004 A152            15 	ld	r2,r5
0006 8344            16 	sub	r4,r4
0008 7F26            17 	sc	#38
000A A142            18 	ld	r2,r4
000C 9E0F            19 	ret	nc
000E 5E08  0000      20 	jp	cerror
0012 0000* 
0014                 21     end _fcntl
                     22 end fcntl

   0 errors
Assembly complete
