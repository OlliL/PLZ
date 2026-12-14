

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] wait.s	2.1  09/12/83 11:44:17 - 87wega3.2 !
                      2 
                      3 wait module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _wait procedure
                     12       entry
0000 7F07            13 	sc	#7
0002 9442            14 	ldl	rr2,rr4
0004 5E07  0000      15 	jp	c,cerror
0008 0000* 
000A 8D64            16 	test	r6
000C 9E06            17 	ret	z
000E 2F63            18 	ld	@rr6,r3
0010 9E08            19 	ret
0012                 20     end _wait
                     21 end wait

   0 errors
Assembly complete
