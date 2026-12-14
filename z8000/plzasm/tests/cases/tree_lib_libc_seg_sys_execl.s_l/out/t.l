

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execl.s	2.1  09/12/83 11:40:29 - 87wega3.2 !
                      2 
                      3 execl module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     _environ	procedure
                      9     cerror	procedure
                     10 
                     11   global
0000                 12     _execl procedure
                     13       entry
0000 9460            14 	ldl	rr0,rr6
0002 14E6            15 	ldl	rr6,@rr14
0004 1DE2            16 	ldl	@rr14,rr2
0006 91E4            17 	pushl	@rr14,rr4
0008 94E2            18 	ldl	rr2,rr14
000A 5404  0000      19 	ldl	rr4,_environ
000E 0000* 
0010 7F3B            20 	sc	#59
0012 A142            21 	ld	r2,r4
0014 A9F7            22 	inc	r15,#8
0016 91E6            23 	pushl	@rr14,rr6
0018 5E08  0000      24 	jp	cerror
001C 0000* 
001E                 25     end _execl
                     26 end execl
                     27 

   0 errors
Assembly complete
