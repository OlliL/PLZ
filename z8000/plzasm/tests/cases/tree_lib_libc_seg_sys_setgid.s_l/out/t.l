

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] setgid.s	2.1  09/12/83 11:43:05 - 87wega3.2 !
                      2 
                      3 setgid module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _setgid procedure
                     12       entry
0000 A170            13 	ld	r0,r7
0002 8944            14 	xor	r4,r4
0004 7F2E            15 	sc	#46
0006 A142            16 	ld	r2,r4
0008 9E0F            17 	ret	nc
000A 5E08  0000      18 	jp	cerror
000E 0000* 
0010                 19     end _setgid
                     20 end setgid

   0 errors
Assembly complete
