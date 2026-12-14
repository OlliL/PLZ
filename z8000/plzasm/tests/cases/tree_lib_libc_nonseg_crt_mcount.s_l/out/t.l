

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 mcount_s module
                      2 
                      3   external
                      4     countbase
                      5       WORD
                      6 
                      7   global
0000                  8     mcount procedure
                      9       entry
0000 61F1  0002      10 	ld	r1,%0002(r15)
0004 2110            11 	ld	r0,@r1
0006 8D04            12 	test	r0
0008 EE0D            13 	jr	nz,havestruct
000A 6101  0000*     14 	ld	r1,countbase
000E 8D14            15 	test	r1
0010 9E06            16 	ret	z
0012 6905  0000*     17 	inc	countbase,#6
0016 21F0            18 	ld	r0,@r15
0018 2F10            19 	ld	@r1,r0
001A 7610  0002      20 	lda	r0,%0002(r1)
001E 61F1  0002      21 	ld	r1,%0002(r15)
0022 2F10            22 	ld	@r1,r0
                     23 havestruct:
0024 A101            24 	ld	r1,r0
0026 6910  0002      25 	inc	%0002(r1),#1
002A 9E0E            26 	ret	nz
002C 2910            27 	inc	@r1,#1
002E 9E08            28 	ret
0030                 29     end mcount
                     30 end mcount_s

   0 errors
Assembly complete
