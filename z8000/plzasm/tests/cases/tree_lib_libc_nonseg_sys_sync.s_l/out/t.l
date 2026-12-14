

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! @[$] sync.s	2.1  09/12/83 11:43:31 - 87wega3.2 !
                      2 
                      3 sync module
                      4 
                      5   global
0000                  6     _sync procedure
                      7       entry
0000 7F24             8 	sc	#36
0002 9E08             9 	ret
0004                 10     end _sync
                     11 end sync

   0 errors
Assembly complete
