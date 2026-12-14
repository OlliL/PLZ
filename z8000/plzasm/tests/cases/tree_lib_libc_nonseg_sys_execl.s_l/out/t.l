

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] execl.s	2.1  09/12/83 11:40:29 - 87wega3.2 !
                      2 
                      3 execl module
                      4 
                      5   external
                      6     _environ	procedure
                      7     cerror	procedure
                      8 
                      9   global
0000                 10     _execl procedure
                     11       entry
0000 21F0            12 	ld	r0,@r15
0002 AD70            13 	ex	r0,r7
0004 2FF2            14 	ld	@r15,r2
0006 93F3            15 	push	@r15,r3
0008 93F4            16 	push	@r15,r4
000A 93F5            17 	push	@r15,r5
000C 93F6            18  	push	@r15,r6
000E A1F1            19 	ld	r1,r15
0010 6102  0000*     20 	ld	r2,_environ
0014 7F3B            21 	sc	#59
0016 A142            22 	ld	r2,r4
0018 A9F7            23 	inc	r15,#8
001A 2FF7            24 	ld	@r15,r7
001C 5E08  0000*     25 	jp	cerror
0020                 26     end _execl
                     27 end execl
                     28 

   0 errors
Assembly complete
