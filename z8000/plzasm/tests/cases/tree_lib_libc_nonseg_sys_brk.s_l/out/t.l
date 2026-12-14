

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 brk module
                      2 
                      3   external
                      4     _end	procedure
                      5     cerror	procedure
                      6 
                      7   global
0000 0000*            8     nd
                      9 	word    := _end
                     10   
0000                 11     _brk procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 8944            14 	xor	r4,r4
0004 7F11            15 	sc	#17
0006 A142            16 	ld	r2,r4
0008 5E07  0000*     17 	jp	c,cerror
000C 6F00  0000'     18 	ld	nd,r0
0010 9E08            19 	ret
0012                 20     end _brk
                     21 
0012                 22     _sbrk procedure
                     23       entry
0012 A170            24 	ld	r0,r7
0014 6102  0000'     25 	ld	r2,nd
0018 8120            26 	add	r0,r2
001A A101            27 	ld	r1,r0
001C AB10            28 	dec	r1,#1
001E AB20            29 	dec	r2,#1
0020 8A21            30 	cpb	rh1,rh2
0022 E604            31 	jr	z,t1
0024 7F11            32 	sc	#17
0026 A142            33 	ld	r2,r4
0028 5E07  0000*     34 	jp	c,cerror
                     35 t1:
002C 6102  0000'     36 	ld	r2,nd
0030 6F00  0000'     37 	ld	nd,r0
0034 9E08            38 	ret
0036                 39    end _sbrk
                     40 end brk

   0 errors
Assembly complete
