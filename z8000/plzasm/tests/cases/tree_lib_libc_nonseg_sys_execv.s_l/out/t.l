

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execv.s	2.1  09/12/83 11:40:45 - 87wega3.2 !
                      2 
                      3 execv module
                      4 
                      5   external
                      6     _environ	procedure
                      7     cerror	procedure
                      8 
                      9   global
0000                 10     _execv procedure
                     11       entry
0000 A170            12 	ld	r0,r7
0002 A161            13 	ld	r1,r6
0004 6102  0000*     14 	ld	r2,_environ
0008 7F3B            15 	sc	#59
000A A142            16 	ld	r2,r4
000C 5E08  0000*     17 	jp	cerror
0010                 18     end _execv
                     19 end execv

   0 errors
Assembly complete
