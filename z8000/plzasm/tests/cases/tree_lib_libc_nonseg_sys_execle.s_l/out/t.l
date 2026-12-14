

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execle.s	2.1  09/12/83 11:40:35 - 87wega3.2 !
                      2 
                      3 execle module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _execle procedure
                     10       entry
0000 21F0            11 	ld	r0,@r15
0002 AD70            12 	ex	r0,r7
0004 2FF2            13 	ld	@r15,r2
0006 93F3            14 	push	@r15,r3
0008 93F4            15 	push	@r15,r4
000A 93F5            16 	push	@r15,r5
000C 93F6            17 	push	@r15,r6
000E A1F1            18 	ld	r1,r15
0010 A112            19 	ld	r2,r1
0012 2103  8000      20 	ld	r3,#%8000
0016 8944            21 	xor	r4,r4
0018 BB24  0346      22 	cpir	r4,@r2,r3,z
001C 2122            23 	ld	r2,@r2
001E 7F3B            24 	sc	#59
0020 A142            25 	ld	r2,r4
0022 A9F7            26 	inc	r15,#8
0024 2FF7            27 	ld	@r15,r7
0026 5E08  0000*     28 	jp	cerror
002A                 29     end _execle
                     30 end execle

   0 errors
Assembly complete
