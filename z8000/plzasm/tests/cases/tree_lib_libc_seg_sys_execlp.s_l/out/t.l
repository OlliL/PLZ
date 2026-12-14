

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execlp.s	2.2  09/12/83 11:23:49 - 87wega3.2 !
                      2 
                      3 execlp module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _execvp	procedure
                      9 
                     10   global
0000                 11     _execlp procedure
                     12       entry
0000 14E0            13 	ldl	rr0,@rr14
0002 1DE2            14 	ldl	@rr14,rr2
0004 91E4            15 	pushl	@rr14,rr4
0006 94E4            16 	ldl	rr4,rr14
0008 91E0            17 	pushl	@rr14,rr0
000A 5F00  0000      18 	call	_execvp
000E 0000* 
0010 95E6            19 	popl	rr6,@rr14
0012 A9F7            20 	inc	r15,#8
0014 1E68            21 	jp	@rr6
0016                 22     end _execlp
                     23 end execlp
                     24 

   0 errors
Assembly complete
