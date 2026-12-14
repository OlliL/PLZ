

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] profil.s	2.1  09/12/83 11:42:49 - 87wega3.2 !
                      2 
                      3 profil module
                      4 
                      5   global
0000                  6     _profil procedure
                      7       entry
0000 A170             8 	ld	r0,r7
0002 A161             9 	ld	r1,r6
0004 A152            10 	ld	r2,r5
0006 A143            11 	ld	r3,r4
0008 7F2C            12 	sc	#44
000A 8922            13 	xor	r2,r2
000C 9E08            14 	ret
000E                 15     end _profil
                     16 end profil

   0 errors
Assembly complete
