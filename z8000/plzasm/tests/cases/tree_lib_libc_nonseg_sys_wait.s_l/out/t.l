

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] wait.s	2.1  09/12/83 11:44:17 - 87wega3.2 !
                      2 
                      3 wait module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _wait procedure
                     10       entry
0000 7F07            11 	sc	#7
0002 9442            12 	ldl	rr2,rr4
0004 5E07  0000*     13 	jp	c,cerror
0008 8D74            14 	test	r7
000A 9E06            15 	ret	z
000C 2F73            16 	ld	@r7,r3
000E 9E08            17 	ret
0010                 18     end _wait
                     19 end wait

   0 errors
Assembly complete
