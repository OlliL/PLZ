

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] setret.s	2.1  09/12/83 11:30:27 - 87wega3.2 !
                      2 
                      3 setret module
                      4 
                      5   global
0000                  6     _setret procedure
                      7       entry
0000 A172             8 	ld	r2,r7
0002 21F7             9 	ld	r7,@r15
0004 1C29  0708      10 	ldm	@r2,r7,#9
0008 8D28            11 	clr	r2
000A 9E08            12 	ret
000C                 13     end _setret
                     14 
000C                 15     _saveret procedure
                     16       entry
000C 5C79  0805      17 	ldm	%0002(r7),r8,#6
0010 0002  
0012 9E08            18 	ret
0014                 19     end _saveret
                     20 
0014                 21     _longret procedure
                     22       entry
0014 A173            23 	ld	r3,r7
0016 A162            24 	ld	r2,r6
0018 1C31  0708      25 	ldm	r7,@r3,#9
001C 2FF7            26 	ld	@r15,r7
001E 9E08            27 	ret
0020                 28     end _longret
                     29 end setret

   0 errors
Assembly complete
