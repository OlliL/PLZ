

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] profil.s	2.1  09/12/83 11:42:49 - 87wega3.2 !
                      2 
                      3 profil module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _profil procedure
                      9       entry
0000 9460            10 	ldl	rr0,rr6
0002 A152            11 	ld	r2,r5
0004 A137            12 	ld	r7,r3
0006 A143            13 	ld	r3,r4
0008 A174            14 	ld	r4,r7
000A 7F2C            15 	sc	#44
000C 8922            16 	xor	r2,r2
000E 9E08            17 	ret
0010                 18     end _profil
                     19 end profil

   0 errors
Assembly complete
