

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getppid.s	1.1  09/12/83 11:41:37 - 87wega3.2 !
                      2 
                      3 getppid module
                      4 
                      5   global
0000                  6     _getppid procedure
                      7       entry
0000 8944             8 	xor	r4,r4
0002 8955             9 	xor	r5,r5
0004 7F14            10 	sc	#20
0006 A152            11 	ld	r2,r5
0008 9E08            12 	ret
000A                 13     end _getppid
                     14 end getppid

   0 errors
Assembly complete
