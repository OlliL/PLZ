

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] chkseg.s	2.1 08/17/83 10:24:33 - 87wega3.2 !
                      2 
                      3 chkseg module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     chkseg procedure
                      9       entry
0000 A008            10 	ldb	rl0,rh0
0002 A089            11 	ldb	rl1,rl0
0004 0700  007C      12 	and	r0,#%007C
0008 E604            13 	jr	z,L1
000A 0701  003E      14 	and	r1,#%003E
000E E601            15 	jr	z,L1
0010 9E08            16 	ret
                     17 L1:
0012 2100  FFFF      18 	ld	r0,#%FFFF
0016 9E08            19 	ret
0018                 20     end chkseg
                     21 end chkseg

   0 errors
Assembly complete
