

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] ustat.s	1.1  09/12/83 11:44:09 - 87wega3.2 !
                      2 
                      3 ustat module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _ustat procedure
                     10       entry
0000 A160            11 	ld	r0,r6
0002 A171            12 	ld	r1,r7
0004 2102  0002      13 	ld	r2,#2
0008 7F39            14 	sc	#57
000A A142            15 	ld	r2,r4
000C 9E0F            16 	ret	nc
000E 5E08  0000*     17 	jp	cerror
0012                 18     end _ustat
                     19 end ustat

   0 errors
Assembly complete
