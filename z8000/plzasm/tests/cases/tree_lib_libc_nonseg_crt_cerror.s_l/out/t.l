

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 cerror module
                      2 
                      3   global
0000                  4     _errno
                      5 	WORD
0002                  6     _deverr
                      7 	WORD
0000                  8     cerror procedure
                      9       entry
0000 6F02  0000'     10 	ld	_errno,r2
0004 6F05  0002'     11 	ld	_deverr,r5
0008 1402  FFFF      12 	ldl	rr2,#%ffffffff
000C FFFF  
000E 9E08            13 	ret
0010                 14     end cerror
                     15 end cerror

   0 errors
Assembly complete
