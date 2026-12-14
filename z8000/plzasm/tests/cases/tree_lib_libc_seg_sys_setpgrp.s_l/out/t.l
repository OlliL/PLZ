

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] setpgrp.s	1.1  09/12/83 11:43:08 - 87wega3.2 !
                      2 
                      3 setpgrp module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _setpgrp procedure
                      9       entry
0000 2100  0000      10 	ld	r0,#%0000
0004 7F27            11 	sc	#39
0006 A142            12 	ld	r2,r4
0008 9E08            13 	ret
000A                 14     end _setpgrp
                     15 end setpgrp

   0 errors
Assembly complete
