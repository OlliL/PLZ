

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execle.s	2.1  09/12/83 11:40:35 - 87wega3.2 !
                      2 
                      3 execle module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _execle procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 14E6            14 	ldl	rr6,@rr14
0004 1DE2            15 	ldl	@rr14,rr2
0006 91E4            16 	pushl	@rr14,rr4
0008 94E4            17 	ldl	rr4,rr14
000A 91E4            18 	pushl	@rr14,rr4
000C 91E6            19 	pushl	@rr14,rr6
000E 8922            20 	xor	r2,r2
                     21 L1:
0010 1446            22 	ldl	rr6,@rr4
0012 1006  0000      23 	cpl	rr6,#%00000000
0016 0000  
0018 E606            24 	jr	z,L2
001A A920            25 	inc	r2,#1
001C 0B02  4000      26 	cp	r2,#%4000
0020 E602            27 	jr	z,L2
0022 A953            28 	inc	r5,#4
0024 E8F5            29 	jr	L1
                     30 L2:
0026 95E6            31 	popl	rr6,@rr14
0028 95E2            32 	popl	rr2,@rr14
002A A953            33 	inc	r5,#4
002C 1444            34 	ldl	rr4,@rr4
002E 7F3B            35 	sc	#59
0030 A142            36 	ld	r2,r4
0032 A9F3            37 	inc	r15,#4
0034 1DE6            38 	ldl	@rr14,rr6
0036 5E08  0000      39 	jp	cerror
003A 0000* 
003C                 40     end _execle
                     41 end execle

   0 errors
Assembly complete
