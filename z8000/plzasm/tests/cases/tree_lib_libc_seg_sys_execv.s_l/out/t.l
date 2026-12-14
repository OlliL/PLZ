

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execv.s	2.1  09/12/83 11:40:45 - 87wega3.2 !
                      2 
                      3 execv module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _environ	procedure
                      9     cerror	procedure
                     10 
                     11   global
0000                 12     _execv procedure
                     13       entry
0000 9460            14 	ldl	rr0,rr6
0002 9442            15 	ldl	rr2,rr4
0004 5404  0000      16 	ldl	rr4,_environ
0008 0000* 
000A 7F3B            17 	sc	#59
000C A142            18 	ld	r2,r4
000E 5E08  0000      19 	jp	cerror
0012 0000* 
0014                 20     end _execv
                     21 end execv

   0 errors
Assembly complete
