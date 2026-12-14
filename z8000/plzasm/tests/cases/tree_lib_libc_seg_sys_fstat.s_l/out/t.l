

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fstat.s	2.1  09/12/83 11:41:08 - 87wega3.2 !
                      2 
                      3 fstat module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _fstat procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 A141            14 	ld	r1,r4
0004 A152            15 	ld	r2,r5
0006 8944            16 	xor	r4,r4
0008 7F1C            17 	sc	#28
000A A142            18 	ld	r2,r4
000C 9E0F            19 	ret	nc
000E 5E08  0000      20 	jp	cerror
0012 0000* 
0014                 21     end _fstat
                     22 end fstat

   0 errors
Assembly complete
