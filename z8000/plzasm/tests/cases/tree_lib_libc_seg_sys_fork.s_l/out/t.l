

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] fork.s	2.1  09/12/83 11:41:04 - 87wega3.2 !
                      2 
                      3 fork module
                      4 
                      5 $segmented
                      6 
                      7   external
                      8     cerror	procedure
                      9 
                     10   global
0000                 11     _par_uid
                     12       word
                     13 
0000                 14     _fork procedure
                     15       entry
0000 7F02            16 	sc	#2
0002 E805            17 	jr	uid
0004 A142            18 	ld	r2,r4
0006 9E0F            19 	ret	nc
0008 5E08  0000      20 	jp	cerror
000C 0000* 
                     21 uid:
000E 6F04  8100'     22 	ld	_par_uid,r4
0012 0000' 
0014 8922            23 	xor	r2,r2
0016 9E08            24 	ret
0018                 25     end _fork
                     26 end fork

   0 errors
Assembly complete
