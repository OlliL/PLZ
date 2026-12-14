

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fork.s	2.1  09/12/83 11:41:04 - 87wega3.2 !
                      2 
                      3 fork module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _par_uid
                     10       word
                     11 
0000                 12     _fork procedure
                     13       entry
0000 7F02            14 	sc	#2
0002 E804            15 	jr	uid
0004 A142            16 	ld	r2,r4
0006 9E0F            17 	ret	nc
0008 5E08  0000*     18 	jp	cerror
                     19 uid:
000C 6F04  0000'     20 	ld	_par_uid,r4
0010 8922            21 	xor	r2,r2
0012 9E08            22 	ret
0014                 23     end _fork
                     24 end fork

   0 errors
Assembly complete
