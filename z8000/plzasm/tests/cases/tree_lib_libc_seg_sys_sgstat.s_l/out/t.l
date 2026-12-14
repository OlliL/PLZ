

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sgstat.s	2.2  08/17/83 15:23:09 - 87wega3.2 !
                      2 
                      3 sgstat module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _sgstat procedure
                     12       entry
0000 A160            13 	ld	r0,r6
0002 A171            14 	ld	r1,r7
0004 2104  0000      15 	ld	r4,#%0000
0008 7F38            16 	sc	#%38
000A A142            17 	ld	r2,r4
000C 5E07  0000      18 	jp	c,cerror
0010 0000* 
0012 9E08            19 	ret
0014                 20     end _sgstat
                     21 end sgstat

   0 errors
Assembly complete
