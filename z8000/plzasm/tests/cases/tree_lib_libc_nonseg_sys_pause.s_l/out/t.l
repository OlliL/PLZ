

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] pause.s	2.1  09/12/83 11:42:42 - 87wega3.2 !
                      2 
                      3 pause module
                      4 
                      5   global
0000                  6     _pause procedure
                      7       entry
0000 7F1D             8         sc	#29
0002 9E08             9         ret
0004                 10     end _pause
                     11 end pause

   0 errors
Assembly complete
