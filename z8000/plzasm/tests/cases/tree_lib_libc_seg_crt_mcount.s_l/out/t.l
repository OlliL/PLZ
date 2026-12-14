

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 mcount_s module
                      2 
                      3 $segmented
                      4 
                      5   external
                      6     _stkseg	procedure
                      7     _ctbase
                      8       LONG
                      9 
                     10   global
0000                 11     _cntno
                     12       WORD
                     13 
0000                 14     mcount procedure
                     15       entry
0000 ABF7            16 	dec	r15,#8
0002 5CF9  0203      17 	ldm	|_stkseg|(r15),r2,#4
0006 0000* 
0008 54F2  000C*     18 	ldl	rr2,|_stkseg+12|(r15)
000C 1420            19 	ldl	rr0,@rr2
000E 9C08            20 	testl	rr0
0010 EE18            21 	jr	nz,havestruct
0012 6102  8100'     22 	ld	r2,_cntno
0016 0000' 
0018 8D24            23 	test	r2
001A E61B            24 	jr	z,done
001C 6B00  8100'     25 	dec	_cntno,#1
0020 0000' 
0022 5402  0000      26 	ldl	rr2,_ctbase
0026 0000* 
0028 6907  0000      27 	inc	_ctbase+2,#8
002C 0002* 
002E 54F4  0008*     28 	ldl	rr4,|_stkseg+8|(r15)
0032 0704  7FFF      29 	and	r4,#%7fff
0036 1D24            30 	ldl	@rr2,rr4
0038 3420  0004      31 	lda	rr0,rr2(#4)
003C 54F4  000C*     32 	ldl	rr4,|_stkseg+12|(r15)
0040 1D40            33 	ldl	@rr4,rr0
                     34 havestruct:
0042 9402            35 	ldl	rr2,rr0
0044 0103  0002      36 	add	r3,#2
0048 2920            37 	inc	@rr2,#1
004A EE03            38 	jr	nz,done
004C 0303  0002      39 	sub	r3,#2
0050 2920            40 	inc	@rr2,#1
                     41 done:
0052 5CF1  0203      42 	ldm	r2,|_stkseg|(r15),#4
0056 0000* 
0058 A9F7            43 	inc	r15,#8
005A 9E08            44 	ret
005C                 45     end mcount
                     46 end mcount_s

   0 errors
Assembly complete
