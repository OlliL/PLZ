

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] open.s	3.1  09/12/83 11:42:38 - 87wega3.2 !
                      2 
                      3 open module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _open procedure
                     12       entry
0000 9460            13 	ldl	rr0,rr6
0002 A152            14 	ld	r2,r5
0004 A143            15 	ld	r3,r4
0006 7F05            16 	sc	#5
0008 A142            17 	ld	r2,r4
000A 9E0F            18 	ret	nc
000C 5E08  0000      19 	jp	cerror
0010 0000* 
0012                 20     end _open
                     21 end open

   0 errors
Assembly complete
