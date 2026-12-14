

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sync.s	2.1  09/12/83 11:43:31 - 87wega3.2 !
                      2 
                      3 sync module
                      4 
                      5 $segmented
                      6 
                      7   global
0000                  8     _sync procedure
                      9       entry
0000 7F24            10 	sc	#36
0002 9E08            11 	ret
0004                 12     end _sync
                     13 end sync

   0 errors
Assembly complete
