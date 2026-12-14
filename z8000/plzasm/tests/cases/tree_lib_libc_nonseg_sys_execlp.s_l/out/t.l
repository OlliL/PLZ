

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execlp.s	2.2  09/12/83 11:23:49 - 87wega3.2 !
                      2 
                      3 execlp module
                      4 
                      5   external
                      6     _execvp	procedure
                      7 
                      8   global
0000                  9     _execlp procedure
                     10       entry
0000 2DF2            11 	ex	r2,@r15
0002 93F3            12 	push	@r15,r3
0004 93F4            13 	push	@r15,r4
0006 93F5            14 	push	@r15,r5
0008 93F6            15  	push	@r15,r6
000A A1F6            16 	ld	r6,r15
000C 93F2            17 	push	@r15,r2
000E 5F00  0000*     18 	call	_execvp
0012 21F1            19 	ld	r1,@r15
0014 A9FB            20 	inc	r15,#12
0016 1E18            21 	jp	@r1
0018                 22     end _execlp
                     23 end execlp
                     24 

   0 errors
Assembly complete
