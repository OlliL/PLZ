

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] setpgrp.s	1.1  09/12/83 11:43:08 - 87wega3.2 !
                      2 
                      3 setpgrp module
                      4 
                      5   external
                      6     cerror	procedure
                      7 
                      8   global
0000                  9     _setpgrp procedure
                     10       entry
0000 2100  0001      11 	ld	r0,#%0001
0004 8944            12 	xor	r4,r4
0006 7F27            13 	sc	#39
0008 A142            14 	ld	r2,r4
000A 9E0F            15 	ret	nc
000C 5E08  0000*     16 	jp	cerror
0010                 17     end _setpgrp
                     18 end setpgrp

   0 errors
Assembly complete
