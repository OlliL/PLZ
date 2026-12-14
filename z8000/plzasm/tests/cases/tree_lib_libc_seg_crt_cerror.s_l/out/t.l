

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 cerror module
                      2 
                      3 $segmented
                      4 
                      5   global
0000                  6     _errno
                      7 	WORD
0002                  8     _deverr
                      9 	WORD
0000                 10     cerror procedure
                     11       entry
0000 6F02  8100'     12 	ld	_errno,r2
0004 0000' 
0006 6F05  8100'     13 	ld	_deverr,r5
000A 0002' 
000C 1402  FFFF      14 	ldl	rr2,#%ffffffff
0010 FFFF  
0012 9E08            15 	ret
0014                 16     end cerror
                     17 end cerror

   0 errors
Assembly complete
