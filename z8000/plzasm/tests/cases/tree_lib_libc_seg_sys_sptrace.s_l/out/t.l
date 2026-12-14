

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sptrace.s	2.2  09/12/83 11:43:19 - 87wega3.2 !
                      2 
                      3 sptrace module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9     _errno	word
                     10 
                     11   global
0000                 12     _sptrace procedure
                     13       entry
0000 8900            14 	xor	r0,r0
0002 6F00  0000      15 	ld	_errno,r0
0006 0000* 
0008 A170            16 	ld	r0,r7
000A A161            17 	ld	r1,r6
000C A142            18 	ld	r2,r4
000E A134            19 	ld	r4,r3
0010 A153            20 	ld	r3,r5
0012 7F3A            21 	sc	#58
0014 A142            22 	ld	r2,r4
0016 9E0F            23 	ret	nc
0018 5E08  0000      24 	jp	cerror
001C 0000* 
001E                 25     end _sptrace
                     26 end sptrace

   0 errors
Assembly complete
