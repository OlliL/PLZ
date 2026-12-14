

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ustat.s	1.1  09/12/83 11:44:09 - 87wega3.2 !
                      2 
                      3 ustat module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _ustat procedure
                     12       entry
0000 9440            13 	ldl	rr0,rr4
0002 A172            14 	ld	r2,r7
0004 2103  0002      15 	ld	r3,#%0002
0008 7F39            16 	sc	#57
000A A142            17 	ld	r2,r4
000C 9E0F            18 	ret	nc
000E 5E08  0000      19 	jp	cerror
0012 0000* 
0014                 20     end _ustat
                     21 end ustat

   0 errors
Assembly complete
