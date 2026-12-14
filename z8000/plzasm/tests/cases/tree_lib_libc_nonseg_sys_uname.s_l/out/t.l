

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] uname.s	1.1  09/12/83 11:43:55 - 87wega3.2 !
                      2 
                      3 uname module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _uname procedure
                     10       entry
0000 A170            11 	ld	r0,r7
0002 2102  0000      12 	ld	r2,#0
0006 7F39            13 	sc	#57
0008 A142            14 	ld	r2,r4
000A 9E0F            15 	ret	nc
000C 5E08  0000*     16 	jp	cerror
0010                 17     end _uname
                     18 end uname

   0 errors
Assembly complete
