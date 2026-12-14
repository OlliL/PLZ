

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] setret.s	2.1  09/12/83 11:30:27 - 87wega3.2 !
                      2 
                      3 setret module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _stkseg	procedure
                      9 
                     10   global
0000                 11     _setret procedure
                     12       entry
0000 9462            13 	ldl	rr2,rr6
0002 54F6  0000*     14 	ldl	rr6,|_stkseg|(r15)
0006 1C29  0609      15 	ldm	@rr2,r6,#10
000A 8D28            16 	clr	r2
000C 9E08            17 	ret
000E                 18     end _setret
                     19 
000E                 20     _saveret procedure
                     21       entry
000E 1606  0000      22 	addl	rr6,#%00000004
0012 0004  
0014 1C69  0805      23 	ldm	@rr6,r8,#6
0018 9E08            24 	ret
001A                 25     end _saveret
                     26 
001A                 27     _longret procedure
                     28       entry
001A A152            29 	ld	r2,r5
001C 9464            30 	ldl	rr4,rr6
001E 1C41  0609      31 	ldm	r6,@rr4,#10
0022 5DF6  0000*     32 	ldl	|_stkseg|(r15),rr6
0026 9E08            33 	ret
0028                 34     end _longret
                     35 end setret

   0 errors
Assembly complete
