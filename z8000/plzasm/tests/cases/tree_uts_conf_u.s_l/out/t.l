

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 u module
                      2 $segmented
                      3 
                      4 constant
                      5 	BASE := %f600
                      6 
                      7 global
                      8 	$abs BASE		! the segment of _u (62) is set by mku.sh !
F600                  9 	_u array [%572 byte]
                     10 
                     11 
                     12 end u

   0 errors
Assembly complete
