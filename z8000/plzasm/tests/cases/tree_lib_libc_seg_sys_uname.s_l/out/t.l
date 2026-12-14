

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] uname.s	1.1  09/12/83 11:43:55 - 87wega3.2 !
                      2 
                      3 uname module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _uname procedure
                     12       entry
0000 2102  0016      13 	ld	r2,#%0016
0004 5E06  0000      14 	jp	z,cerror
0008 0000* 
000A 9460            15 	ldl	rr0,rr6
000C 2103  0000      16 	ld	r3,#%0000
0010 7F39            17 	sc	#57
0012 A142            18 	ld	r2,r4
0014 9E0F            19 	ret	nc
0016 5E08  0000      20 	jp	cerror
001A 0000* 
001C                 21     end _uname
                     22 end uname

   0 errors
Assembly complete
