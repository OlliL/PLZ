

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sptrace.s	2.2  09/12/83 11:43:19 - 87wega3.2 !
                      2 
                      3 sptrace module
                      4 
                      5   external
                      6     cerror	procedure
                      7     _errno	word
                      8 
                      9   global
0000                 10     _sptrace procedure
                     11       entry
0000 8900            12 	xor	r0,r0
0002 6F00  0000*     13 	ld	_errno,r0
0006 A170            14 	ld	r0,r7
0008 A161            15 	ld	r1,r6
000A A136            16 	ld	r6,r3
000C 9442            17 	ldl	rr2,rr4
000E A164            18 	ld	r4,r6
0010 7F3A            19 	sc	#58
0012 A142            20 	ld	r2,r4
0014 9E0F            21 	ret	nc
0016 5E08  0000*     22 	jp	cerror
001A                 23     end _sptrace
                     24 end sptrace

   0 errors
Assembly complete
