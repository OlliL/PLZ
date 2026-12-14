

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] getpgrp.s	1.1  09/12/83 11:41:27 - 87wega3.2 !
                      2 
                      3 getpgrp module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _getpgrp procedure
                     10       entry
0000 8900            11 	xor	r0,r0
0002 8944            12 	xor	r4,r4
0004 7F27            13 	sc	#39
0006 A142            14 	ld	r2,r4
0008 9E0F            15 	ret	nc
000A 5E08  0000*     16 	jp	cerror
000E                 17     end _getpgrp
                     18 end getpgrp

   0 errors
Assembly complete
